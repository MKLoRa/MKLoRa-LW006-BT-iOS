//
//  MKSBAlarmFunctionV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)报警功能数据源
//

#import "MKSBAlarmFunctionV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

#import "MKSBAlertAlarmSettingsV2Model.h"
#import "MKSBSosAlarmSettingsV2Model.h"

@interface MKSBAlarmFunctionV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBAlarmFunctionV2Model

#pragma mark - MKLoRaAlarmFunctionPageProtocol
- (id<MKLoRaAlertAlarmSettingsPageProtocol>)alertAlarmSettingsProtocol {
    return [[MKSBAlertAlarmSettingsV2Model alloc] init];
}

- (id<MKLoRaSosAlarmSettingsPageProtocol>)sosAlarmSettingsProtocol {
    return [[MKSBSosAlarmSettingsV2Model alloc] init];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readAlarmType]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Type Error" block:failedBlock];
            return;
        }
        if (![self readExitTime]) {
            [self operationFailedBlockWithMsg:@"Read Exit Alarm Type Error" block:failedBlock];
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
        if (![self checkParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configAlarmType]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Type Error" block:failedBlock];
            return;
        }
        if (![self configExitTime]) {
            [self operationFailedBlockWithMsg:@"Config Exit Alarm Type Error" block:failedBlock];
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
- (BOOL)readAlarmType {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0660" taskID:mk_sb_v2_taskReadAlarmTypeOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.alarmType = [returnData[@"result"][@"type"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAlarmType {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.alarmType byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0660" data:value taskID:mk_sb_v2_taskConfigAlarmTypeOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitTime {
    //SOS报警读取0x0691，其余情况读取Alert报警的0x0681
    BOOL isSos = (self.alarmType == 2);
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:(isSos ? @"0691" : @"0681")
                                    taskID:(isSos ? mk_sb_v2_taskReadSosExitTimeOperation : mk_sb_v2_taskReadAlertExitTimeOperation)
                                  sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitTime = returnData[@"result"][@"exitTime"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitTime {
    //SOS报警配置0x0691，其余情况配置Alert报警的0x0681
    BOOL isSos = (self.alarmType == 2);
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.exitTime integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:(isSos ? @"0691" : @"0681")
                                        data:value
                                      taskID:(isSos ? mk_sb_v2_taskConfigSosExitTimeOperation : mk_sb_v2_taskConfigAlertExitTimeOperation)
                                    sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"AlarmFunctionParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)checkParams {
    if (!ValidStr(self.exitTime) || [self.exitTime integerValue] < 5 || [self.exitTime integerValue] > 15) {
        return NO;
    }
    return YES;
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
        _v2ReadQueue = dispatch_queue_create("AlarmFunctionV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
