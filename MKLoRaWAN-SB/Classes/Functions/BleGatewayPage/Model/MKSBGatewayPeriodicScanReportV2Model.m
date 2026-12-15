//
//  MKSBGatewayPeriodicScanReportV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定期扫描&定期上报数据源
//
//  0x0728:6字节，Byte0~1扫描时长，Byte2~3扫描间隔，Byte4~5上报间隔，
//  范围均为3~65535s，扫描时长≤扫描间隔≤上报间隔
//

#import "MKSBGatewayPeriodicScanReportV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayPeriodicScanReportV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayPeriodicScanReportV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readScanReportParams]) {
            [self operationFailedBlockWithMsg:@"Read Scan Parameters Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configScanReportParams]) {
            [self operationFailedBlockWithMsg:@"Config Scan Parameters Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readScanReportParams {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0728" taskID:mk_sb_v2_taskReadGatewayPeriodicScanReportParamsOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.scanDuration = returnData[@"result"][@"duration"];
        self.scanInterval = returnData[@"result"][@"interval"];
        self.reportInterval = returnData[@"result"][@"reportInterval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configScanReportParams {
    __block BOOL success = NO;
    NSString *value = [NSString stringWithFormat:@"%@%@%@",
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.scanDuration integerValue] byteLen:2],
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.scanInterval integerValue] byteLen:2],
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.reportInterval integerValue] byteLen:2]];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0728" data:value taskID:mk_sb_v2_taskConfigGatewayPeriodicScanReportParamsOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (BOOL)validParams {
    if (!ValidStr(self.scanDuration) || [self.scanDuration integerValue] < 3 || [self.scanDuration integerValue] > 65535) {
        return NO;
    }
    if (!ValidStr(self.scanInterval) || [self.scanInterval integerValue] < 3 || [self.scanInterval integerValue] > 65535) {
        return NO;
    }
    if (!ValidStr(self.reportInterval) || [self.reportInterval integerValue] < 3 || [self.reportInterval integerValue] > 65535) {
        return NO;
    }
    //扫描时长≤扫描间隔≤上报间隔
    if ([self.scanDuration integerValue] > [self.scanInterval integerValue]) {
        return NO;
    }
    if ([self.scanInterval integerValue] > [self.reportInterval integerValue]) {
        return NO;
    }
    return YES;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayPeriodicScanReportParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)v2Semaphore {
    if (!_v2Semaphore) {
        _v2Semaphore = dispatch_semaphore_create(0);
    }
    return _v2Semaphore;
}

- (dispatch_queue_t)v2ReadQueue {
    if (!_v2ReadQueue) {
        _v2ReadQueue = dispatch_queue_create("gatewayPeriodicScanReportV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
