//
//  MKSBAlarmFunctionV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)报警功能数据源
//

#import "MKSBAlarmFunctionV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

#import "MKSBAlertAlarmSettingsV2Model.h"
#import "MKSBSosAlarmSettingsV2Model.h"

#import "MKSBAlertAlarmSettingsV2Controller.h"
#import "MKSBSosAlarmSettingsV2Controller.h"

@interface MKSBAlarmFunctionV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBAlarmFunctionV2Model

/// 父类同样实现了MKLoRaAlarmFunctionPageProtocol，显式声明合成，避免priority不再自动合成
@synthesize priority = _priority;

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
        if (![self readPriority]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Priority Error" block:failedBlock];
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
        if (![self configPriority]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Priority Error" block:failedBlock];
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
    [MKSBV2Interface sb_v2_readAlarmTypeWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configAlarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPriority {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlarmPriorityWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.priority = [returnData[@"result"][@"priority"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPriority {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlarmPriority:self.priority sucBlock:^{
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
    void (^sucHandler)(id) = ^(id _Nonnull returnData) {
        success = YES;
        self.exitTime = returnData[@"result"][@"exitTime"];
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    void (^failedHandler)(NSError *) = ^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    if (isSos) {
        [MKSBV2Interface sb_v2_readSosExitTimeWithSucBlock:sucHandler failedBlock:failedHandler];
    }else {
        [MKSBV2Interface sb_v2_readAlertExitTimeWithSucBlock:sucHandler failedBlock:failedHandler];
    }
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitTime {
    //SOS报警配置0x0691，其余情况配置Alert报警的0x0681
    BOOL isSos = (self.alarmType == 2);
    __block BOOL success = NO;
    void (^sucHandler)(void) = ^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    void (^failedHandler)(NSError *) = ^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    if (isSos) {
        [MKSBV2Interface sb_v2_configSosExitTime:[self.exitTime integerValue] sucBlock:sucHandler failedBlock:failedHandler];
    }else {
        [MKSBV2Interface sb_v2_configAlertExitTime:[self.exitTime integerValue] sucBlock:sucHandler failedBlock:failedHandler];
    }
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

#pragma mark - MKLoRaAlarmFunctionPageProtocol optional
- (NSArray<NSString *> *)alarmTypeDataList {
    return @[@"NO",@"Alert",@"SOS",@"Alert & SOS"];
}

- (NSArray<NSString *> *)priorityDataList {
    return @[@"SOS Priority",@"Current Alarm Priority",@"New Alarm Priority"];
}

/// V2页面不展示Exit Alarm Type
- (BOOL)alarmFunctionPageHideExitTime {
    return YES;
}

/// V2使用SB自己的Alert Alarm Settings页面
- (UIViewController *)alertAlarmSettingsPageController {
    return [[MKSBAlertAlarmSettingsV2Controller alloc] init];
}

/// V2使用SB自己的SOS Alarm Settings页面
- (UIViewController *)sosAlarmSettingsPageController {
    return [[MKSBSosAlarmSettingsV2Controller alloc] init];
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
