//
//  MKSBGatewayAlarmPayloadV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关告警负载设置数据源
//

#import "MKSBGatewayAlarmPayloadV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayAlarmPayloadV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayAlarmPayloadV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readAlarmSwitch]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Switch Error" block:failedBlock];
            return;
        }
        if (![self readDuplicateAlarmFilter]) {
            [self operationFailedBlockWithMsg:@"Read Duplicate Alarm Data Filter Error" block:failedBlock];
            return;
        }
        if (![self readAlarmFilterPeriod]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Data Filter Period Error" block:failedBlock];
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
        if (![self configAlarmSwitch]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Switch Error" block:failedBlock];
            return;
        }
        if (![self configDuplicateAlarmFilter]) {
            [self operationFailedBlockWithMsg:@"Config Duplicate Alarm Data Filter Error" block:failedBlock];
            return;
        }
        if (![self configAlarmFilterPeriod]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Data Filter Period Error" block:failedBlock];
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
- (BOOL)readAlarmSwitch {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayAlarmSwitchWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.isOn = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAlarmSwitch {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayAlarmSwitch:self.isOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDuplicateAlarmFilter {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayAlarmDuplicateFilterWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.filter = [returnData[@"result"][@"filter"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDuplicateAlarmFilter {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayAlarmDuplicateFilter:self.filter sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAlarmFilterPeriod {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayAlarmDuplicateCycleWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.period = returnData[@"result"][@"cycle"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAlarmFilterPeriod {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayAlarmDuplicateCycle:[self.period integerValue] sucBlock:^{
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
    if (!ValidStr(self.period) || [self.period integerValue] < 1 || [self.period integerValue] > 5) {
        return NO;
    }
    return YES;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"GatewayAlarmPayloadParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayAlarmPayloadV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
