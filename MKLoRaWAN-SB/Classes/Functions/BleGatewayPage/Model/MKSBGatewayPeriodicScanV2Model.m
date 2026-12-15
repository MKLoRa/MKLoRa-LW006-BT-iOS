//
//  MKSBGatewayPeriodicScanV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定期扫描&立即上报数据源
//
//  0x0718:4字节，Byte0~1扫描时长(3~65535s)，Byte2~3扫描间隔(3~65535s)，扫描时长≤扫描间隔
//

#import "MKSBGatewayPeriodicScanV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayPeriodicScanV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayPeriodicScanV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readScanParams]) {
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
        if (![self configScanParams]) {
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
- (BOOL)readScanParams {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0718" taskID:mk_sb_v2_taskReadGatewayPeriodicScanParamsOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.duration = returnData[@"result"][@"duration"];
        self.interval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configScanParams {
    __block BOOL success = NO;
    NSString *value = [NSString stringWithFormat:@"%@%@",
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.duration integerValue] byteLen:2],
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.interval integerValue] byteLen:2]];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0718" data:value taskID:mk_sb_v2_taskConfigGatewayPeriodicScanParamsOperation sucBlock:^{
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
    if (!ValidStr(self.duration) || [self.duration integerValue] < 3 || [self.duration integerValue] > 65535) {
        return NO;
    }
    if (!ValidStr(self.interval) || [self.interval integerValue] < 3 || [self.interval integerValue] > 65535) {
        return NO;
    }
    //扫描时长不能大于扫描间隔
    if ([self.duration integerValue] > [self.interval integerValue]) {
        return NO;
    }
    return YES;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayPeriodicScanParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayPeriodicScanV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
