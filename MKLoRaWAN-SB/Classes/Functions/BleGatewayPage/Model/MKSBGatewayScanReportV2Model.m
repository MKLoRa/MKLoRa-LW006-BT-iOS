//
//  MKSBGatewayScanReportV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Scan&Report Strategies数据源
//
//  网关策略0x0701在此页面读写，7个子页面分别对应0x0710~0x0741
//

#import "MKSBGatewayScanReportV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

#import "MKSBGatewayTimingScanV2Model.h"
#import "MKSBGatewayPeriodicScanV2Model.h"
#import "MKSBGatewayScanAlwaysV2Model.h"
#import "MKSBGatewayPeriodicScanReportV2Model.h"
#import "MKSBGatewayScanAlwaysReportV2Model.h"
#import "MKSBGatewayTimingReportV2Model.h"
#import "MKSBGatewayPeriodicTimingV2Model.h"

@interface MKSBGatewayScanReportV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayScanReportV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Gateway Strategy Error" block:failedBlock];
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
        if (![self configStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Gateway Strategy Error" block:failedBlock];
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
- (BOOL)readStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0701" taskID:mk_sb_v2_taskReadGatewayStrategyOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.strategy = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configStrategy {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.strategy byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0701" data:value taskID:mk_sb_v2_taskConfigGatewayStrategyOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayScanReportParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayScanReportV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaScanReportPageProtocol optional
- (id)scanReportPageChildProtocolWithRow:(NSInteger)row {
    if (row == 0) {
        //定时扫描&立即上报
        return [[MKSBGatewayTimingScanV2Model alloc] init];
    }
    if (row == 1) {
        //定期扫描&立即上报
        return [[MKSBGatewayPeriodicScanV2Model alloc] init];
    }
    if (row == 2) {
        //扫描常开&定期上报
        return [[MKSBGatewayScanAlwaysV2Model alloc] init];
    }
    if (row == 3) {
        //定期扫描&定期上报
        return [[MKSBGatewayPeriodicScanReportV2Model alloc] init];
    }
    if (row == 4) {
        //扫描常开&定时上报
        return [[MKSBGatewayScanAlwaysReportV2Model alloc] init];
    }
    if (row == 5) {
        //定时扫描&定时上报
        return [[MKSBGatewayTimingReportV2Model alloc] init];
    }
    if (row == 6) {
        //定期扫描&定时上报
        return [[MKSBGatewayPeriodicTimingV2Model alloc] init];
    }
    return nil;
}

@end
