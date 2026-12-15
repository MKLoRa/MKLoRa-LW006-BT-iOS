//
//  MKSBAlertAlarmSettingsV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Alert报警设置数据源
//

#import "MKSBAlertAlarmSettingsV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBAlertAlarmSettingsV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBAlertAlarmSettingsV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readTriggerMode]) {
            [self operationFailedBlockWithMsg:@"Read Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self readStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Positioning Strategy Error" block:failedBlock];
            return;
        }
        if (![self readStartEvent]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event Error" block:failedBlock];
            return;
        }
        if (![self readEndEvent]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event Error" block:failedBlock];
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
        if (![self configTriggerMode]) {
            [self operationFailedBlockWithMsg:@"Config Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self configStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Positioning Strategy Error" block:failedBlock];
            return;
        }
        if (![self configStartEvent]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event Error" block:failedBlock];
            return;
        }
        if (![self configEndEvent]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event Error" block:failedBlock];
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
- (BOOL)readTriggerMode {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0680" taskID:mk_sb_v2_taskReadAlertTriggerModeOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.mode = [returnData[@"result"][@"mode"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTriggerMode {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.mode byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0680" data:value taskID:mk_sb_v2_taskConfigAlertTriggerModeOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0682" taskID:mk_sb_v2_taskReadAlertPosStrategyOperation sucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0682" data:value taskID:mk_sb_v2_taskConfigAlertPosStrategyOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readStartEvent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0684" taskID:mk_sb_v2_taskReadAlertStartEventOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.start = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configStartEvent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0684" data:(self.start ? @"01" : @"00") taskID:mk_sb_v2_taskConfigAlertStartEventOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readEndEvent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0685" taskID:mk_sb_v2_taskReadAlertEndEventOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.end = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEndEvent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0685" data:(self.end ? @"01" : @"00") taskID:mk_sb_v2_taskConfigAlertEndEventOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"AlertAlarmSettingsParams"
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
        _v2ReadQueue = dispatch_queue_create("AlertAlarmSettingsV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaAlertAlarmSettingsPageProtocol optional
- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS"];
}

- (NSArray<NSString *> *)triggerModeDataList {
    return @[@"Single Click",@"Double Click",@"Triple Click",@"4 Clicks",@"5 Clicks",@"6 Clicks",
             @"7 Clicks",@"8 Clicks",@"9 Clicks",@"10 Clicks",
             @"Long Press 1s",@"Long Press 2s",@"Long Press 3s",@"Long Press 4s",@"Long Press 5s",
             @"Long Press 6s",@"Long Press 7s",@"Long Press 8s",@"Long Press 9s",@"Long Press 10s"];
}

@end
