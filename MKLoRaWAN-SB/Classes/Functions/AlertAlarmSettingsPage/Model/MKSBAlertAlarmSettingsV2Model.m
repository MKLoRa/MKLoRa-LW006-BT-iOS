//
//  MKSBAlertAlarmSettingsV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Alert报警设置数据源
//

#import "MKSBAlertAlarmSettingsV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBAlertAlarmSettingsV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBAlertAlarmSettingsV2Model

/// 父类同样实现了MKLoRaAlertAlarmSettingsPageProtocol，显式声明合成，避免子类属性不再自动合成
@synthesize interval = _interval;
@synthesize exitTime = _exitTime;
@synthesize endMethod = _endMethod;
@synthesize fixCount = _fixCount;
@synthesize fixIntervalByCount = _fixIntervalByCount;
@synthesize timeoutByDuration = _timeoutByDuration;
@synthesize fixIntervalByDuration = _fixIntervalByDuration;
@synthesize buzzer = _buzzer;
@synthesize motorIntensity = _motorIntensity;

- (instancetype)init {
    self = [super init];
    if (self) {
        //0x0682默认0x02(GPS定位)
        self.strategy = 2;
    }
    return self;
}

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
        if (![self readExitTime]) {
            [self operationFailedBlockWithMsg:@"Read Exit Alert Alarm Error" block:failedBlock];
            return;
        }
        if (![self readReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Report Interval Error" block:failedBlock];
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
        if (![self readEndMethod]) {
            [self operationFailedBlockWithMsg:@"Read End Method Error" block:failedBlock];
            return;
        }
        if (![self readFixCount]) {
            [self operationFailedBlockWithMsg:@"Read Number of Fix Error" block:failedBlock];
            return;
        }
        if (![self readFixIntervalByCount]) {
            [self operationFailedBlockWithMsg:@"Read Fix Interval Error" block:failedBlock];
            return;
        }
        if (![self readTimeoutByDuration]) {
            [self operationFailedBlockWithMsg:@"Read Fix Timeout Error" block:failedBlock];
            return;
        }
        if (![self readFixIntervalByDuration]) {
            [self operationFailedBlockWithMsg:@"Read Fix Interval Error" block:failedBlock];
            return;
        }
        if (![self readBuzzer]) {
            [self operationFailedBlockWithMsg:@"Read Buzzer Error" block:failedBlock];
            return;
        }
        if (![self readMotorIntensity]) {
            [self operationFailedBlockWithMsg:@"Read Motor Intensity Error" block:failedBlock];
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
        if (![self configTriggerMode]) {
            [self operationFailedBlockWithMsg:@"Config Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self configStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Positioning Strategy Error" block:failedBlock];
            return;
        }
        if (![self configExitTime]) {
            [self operationFailedBlockWithMsg:@"Config Exit Alert Alarm Error" block:failedBlock];
            return;
        }
        if (![self configReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configEndMethod]) {
            [self operationFailedBlockWithMsg:@"Config End Method Error" block:failedBlock];
            return;
        }
        if (![self configFixCount]) {
            [self operationFailedBlockWithMsg:@"Config Number of Fix Error" block:failedBlock];
            return;
        }
        if (![self configFixIntervalByCount]) {
            [self operationFailedBlockWithMsg:@"Config Fix Interval Error" block:failedBlock];
            return;
        }
        if (![self configTimeoutByDuration]) {
            [self operationFailedBlockWithMsg:@"Config Fix Timeout Error" block:failedBlock];
            return;
        }
        if (![self configFixIntervalByDuration]) {
            [self operationFailedBlockWithMsg:@"Config Fix Interval Error" block:failedBlock];
            return;
        }
        if (![self configBuzzer]) {
            [self operationFailedBlockWithMsg:@"Config Buzzer Error" block:failedBlock];
            return;
        }
        if (![self configMotorIntensity]) {
            [self operationFailedBlockWithMsg:@"Config Motor Intensity Error" block:failedBlock];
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
    [MKSBV2Interface sb_v2_readAlertTriggerModeWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configAlertTriggerMode:self.mode sucBlock:^{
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
    [MKSBV2Interface sb_v2_readAlertPosStrategyWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configAlertPosStrategy:self.strategy sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitTime {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertExitTimeWithSucBlock:^(id  _Nonnull returnData) {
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
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertExitTime:[self.exitTime integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertReportIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.interval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertReportInterval:[self.interval integerValue] sucBlock:^{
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
    [MKSBV2Interface sb_v2_readAlertStartEventWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configAlertStartEvent:self.start sucBlock:^{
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
    [MKSBV2Interface sb_v2_readAlertEndEventWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configAlertEndEvent:self.end sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readEndMethod {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertEndMethodWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.endMethod = [returnData[@"result"][@"method"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEndMethod {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertEndMethod:self.endMethod sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFixCount {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertFixCountWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.fixCount = returnData[@"result"][@"count"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFixCount {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertFixCount:[self.fixCount integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFixIntervalByCount {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertFixIntervalByCountWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.fixIntervalByCount = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFixIntervalByCount {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertFixIntervalByCount:[self.fixIntervalByCount integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTimeoutByDuration {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertTimeoutByDurationWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeoutByDuration = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTimeoutByDuration {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertTimeoutByDuration:[self.timeoutByDuration integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFixIntervalByDuration {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertFixIntervalByDurationWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.fixIntervalByDuration = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFixIntervalByDuration {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertFixIntervalByDuration:[self.fixIntervalByDuration integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBuzzer {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertBuzzerWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.buzzer = [returnData[@"result"][@"buzzer"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBuzzer {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertBuzzer:self.buzzer sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMotorIntensity {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readAlertMotorIntensityWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.motorIntensity = returnData[@"result"][@"intensity"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configMotorIntensity {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configAlertMotorIntensity:[self.motorIntensity integerValue] sucBlock:^{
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

- (BOOL)checkParams {
    if (!ValidStr(self.exitTime) || [self.exitTime integerValue] < 5 || [self.exitTime integerValue] > 15) {
        return NO;
    }
    if (self.endMethod == 1) {
        //按次数结束
        if (!ValidStr(self.fixCount) || [self.fixCount integerValue] < 1 || [self.fixCount integerValue] > 255) {
            return NO;
        }
        if (!ValidStr(self.fixIntervalByCount) || [self.fixIntervalByCount integerValue] < 10 || [self.fixIntervalByCount integerValue] > 600) {
            return NO;
        }
    }else if (self.endMethod == 2) {
        //按时长结束
        if (!ValidStr(self.timeoutByDuration) || [self.timeoutByDuration integerValue] < 10 || [self.timeoutByDuration integerValue] > 65535) {
            return NO;
        }
        if (!ValidStr(self.fixIntervalByDuration) || [self.fixIntervalByDuration integerValue] < 10 || [self.fixIntervalByDuration integerValue] > 600) {
            return NO;
        }
    }else {
        //持续报警
        if (!ValidStr(self.interval) || [self.interval integerValue] < 10 || [self.interval integerValue] > 600) {
            return NO;
        }
    }
    if (!ValidStr(self.motorIntensity) || [self.motorIntensity integerValue] < 0 || [self.motorIntensity integerValue] > 100) {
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

- (NSArray<NSString *> *)endMethodDataList {
    return @[@"Continuous alarm",@"Exit by report count",@"Exit By alarm duration"];
}

- (NSArray<NSString *> *)buzzerDataList {
    return @[@"No",@"Alarm",@"Normal"];
}

@end
