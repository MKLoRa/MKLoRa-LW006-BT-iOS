//
//  MKSBMotionModeV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)运动模式数据源
//

#import "MKSBMotionModeV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBMotionModeV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBMotionModeV2Model

- (instancetype)init {
    if (self = [super init]) {
        self.posStrategyDataList = @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS"];
        self.posStrategyInTripDataList = @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS",@"BLE&GPS"];
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readMotionModeEvents]) {
            [self operationFailedBlockWithMsg:@"Read Motion Mode Events Error" block:failedBlock];
            return;
        }
        if (![self readNumberOfFixOnStart]) {
            [self operationFailedBlockWithMsg:@"Read Number Of Fix On Start Error" block:failedBlock];
            return;
        }
        if (![self readPosStrategyOnStart]) {
            [self operationFailedBlockWithMsg:@"Read Pos-Strategy On Start Error" block:failedBlock];
            return;
        }
        if (![self readReportIntervalInTrip]) {
            [self operationFailedBlockWithMsg:@"Read Report Interval In Trip Error" block:failedBlock];
            return;
        }
        if (![self readPosStrategyInTrip]) {
            [self operationFailedBlockWithMsg:@"Read Pos-Strategy In Trip Error" block:failedBlock];
            return;
        }
        if (![self readTripEndTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Trip End Timeout Error" block:failedBlock];
            return;
        }
        if (![self readNumberOfFixOnEnd]) {
            [self operationFailedBlockWithMsg:@"Read Number Of Fix On End Error" block:failedBlock];
            return;
        }
        if (![self readReportIntervalOnEnd]) {
            [self operationFailedBlockWithMsg:@"Read Report Interval On End Error" block:failedBlock];
            return;
        }
        if (![self readPosStrategyOnEnd]) {
            [self operationFailedBlockWithMsg:@"Read Pos-Strategy On End Error" block:failedBlock];
            return;
        }
        if (![self readPosStrategyOnStationary]) {
            [self operationFailedBlockWithMsg:@"Read Pos-Strategy On Stationary Error" block:failedBlock];
            return;
        }
        if (![self readReportIntervalOnStationary]) {
            [self operationFailedBlockWithMsg:@"Read Report Interval On Stationary Error" block:failedBlock];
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
        if (![self configMotionModeEvents]) {
            [self operationFailedBlockWithMsg:@"Config Motion Mode Events Error" block:failedBlock];
            return;
        }
        if (![self configNumberOfFixOnStart]) {
            [self operationFailedBlockWithMsg:@"Config Number Of Fix On Start Error" block:failedBlock];
            return;
        }
        if (![self configPosStrategyOnStart]) {
            [self operationFailedBlockWithMsg:@"Config Pos-Strategy On Start Error" block:failedBlock];
            return;
        }
        if (![self configReportIntervalInTrip]) {
            [self operationFailedBlockWithMsg:@"Config Report Interval In Trip Error" block:failedBlock];
            return;
        }
        if (![self configPosStrategyInTrip]) {
            [self operationFailedBlockWithMsg:@"Config Pos-Strategy In Trip Error" block:failedBlock];
            return;
        }
        if (![self configTripEndTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Trip End Timeout Error" block:failedBlock];
            return;
        }
        if (![self configNumberOfFixOnEnd]) {
            [self operationFailedBlockWithMsg:@"Config Number Of Fix On End Error" block:failedBlock];
            return;
        }
        if (![self configReportIntervalOnEnd]) {
            [self operationFailedBlockWithMsg:@"Config Report Interval On End Error" block:failedBlock];
            return;
        }
        if (![self configPosStrategyOnEnd]) {
            [self operationFailedBlockWithMsg:@"Config Pos-Strategy On End Error" block:failedBlock];
            return;
        }
        if (![self configPosStrategyOnStationary]) {
            [self operationFailedBlockWithMsg:@"Config Pos-Strategy On Stationary Error" block:failedBlock];
            return;
        }
        if (![self configReportIntervalOnStationary]) {
            [self operationFailedBlockWithMsg:@"Config Report Interval On Stationary Error" block:failedBlock];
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

- (BOOL)readMotionModeEvents {
    BOOL notifyEventOnStart = NO;
    BOOL fixOnStart = NO;
    BOOL notifyEventInTrip = NO;
    BOOL fixInTrip = NO;
    BOOL notifyEventOnEnd = NO;
    BOOL fixOnEnd = NO;
    BOOL fixOnStationary = NO;
    if (![self readEventWithCmd:@"0340"
                         taskID:mk_sb_v2_taskReadMotionModeStartEventOperation
                         target:&notifyEventOnStart]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0341"
                         taskID:mk_sb_v2_taskReadMotionModeFixOnStartOperation
                         target:&fixOnStart]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0350"
                         taskID:mk_sb_v2_taskReadMotionModeTripEventOperation
                         target:&notifyEventInTrip]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0351"
                         taskID:mk_sb_v2_taskReadMotionModeFixInTripOperation
                         target:&fixInTrip]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0360"
                         taskID:mk_sb_v2_taskReadMotionModeEndEventOperation
                         target:&notifyEventOnEnd]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0361"
                         taskID:mk_sb_v2_taskReadMotionModeFixOnEndOperation
                         target:&fixOnEnd]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0370"
                         taskID:mk_sb_v2_taskReadMotionModeFixOnStationaryOperation
                         target:&fixOnStationary]) {
        return NO;
    }
    self.notifyEventOnStart = notifyEventOnStart;
    self.fixOnStart = fixOnStart;
    self.notifyEventInTrip = notifyEventInTrip;
    self.fixInTrip = fixInTrip;
    self.notifyEventOnEnd = notifyEventOnEnd;
    self.fixOnEnd = fixOnEnd;
    self.fixOnStationaryState = fixOnStationary;
    return YES;
}

- (BOOL)configMotionModeEvents {
    __block BOOL success = NO;
    if (![self configEventWithCmd:@"0340"
                          taskID:mk_sb_v2_taskConfigMotionModeStartEventOperation
                           value:self.notifyEventOnStart]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0341"
                          taskID:mk_sb_v2_taskConfigMotionModeFixOnStartOperation
                           value:self.fixOnStart]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0350"
                          taskID:mk_sb_v2_taskConfigMotionModeTripEventOperation
                           value:self.notifyEventInTrip]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0351"
                          taskID:mk_sb_v2_taskConfigMotionModeFixInTripOperation
                           value:self.fixInTrip]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0360"
                          taskID:mk_sb_v2_taskConfigMotionModeEndEventOperation
                           value:self.notifyEventOnEnd]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0361"
                          taskID:mk_sb_v2_taskConfigMotionModeFixOnEndOperation
                           value:self.fixOnEnd]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0370"
                          taskID:mk_sb_v2_taskConfigMotionModeFixOnStationaryOperation
                           value:self.fixOnStationaryState]) {
        return NO;
    }
    success = YES;
    return success;
}

- (BOOL)readNumberOfFixOnStart {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0343" taskID:mk_sb_v2_taskReadMotionModeNumberOfFixOnStartOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.numberOfFixOnStart = returnData[@"result"][@"number"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNumberOfFixOnStart {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.numberOfFixOnStart integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0343" data:value taskID:mk_sb_v2_taskConfigMotionModeNumberOfFixOnStartOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPosStrategyOnStart {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0342" taskID:mk_sb_v2_taskReadMotionModePosStrategyOnStartOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.posStrategyOnStart = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPosStrategyOnStart {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.posStrategyOnStart byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0342" data:value taskID:mk_sb_v2_taskConfigMotionModePosStrategyOnStartOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportIntervalInTrip {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0353" taskID:mk_sb_v2_taskReadMotionModeReportIntervalInTripOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.reportIntervalInTrip = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportIntervalInTrip {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.reportIntervalInTrip integerValue] byteLen:4];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0353" data:value taskID:mk_sb_v2_taskConfigMotionModeReportIntervalInTripOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPosStrategyInTrip {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0352" taskID:mk_sb_v2_taskReadMotionModePosStrategyInTripOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.posStrategyInTrip = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPosStrategyInTrip {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.posStrategyInTrip byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0352" data:value taskID:mk_sb_v2_taskConfigMotionModePosStrategyInTripOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTripEndTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0365" taskID:mk_sb_v2_taskReadMotionModeTripEndTimeoutOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.tripEndTimeout = returnData[@"result"][@"time"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTripEndTimeout {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.tripEndTimeout integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0365" data:value taskID:mk_sb_v2_taskConfigMotionModeTripEndTimeoutOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNumberOfFixOnEnd {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0364" taskID:mk_sb_v2_taskReadMotionModeNumberOfFixOnEndOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.numberOfFixOnEnd = returnData[@"result"][@"number"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNumberOfFixOnEnd {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.numberOfFixOnEnd integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0364" data:value taskID:mk_sb_v2_taskConfigMotionModeNumberOfFixOnEndOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportIntervalOnEnd {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0363" taskID:mk_sb_v2_taskReadMotionModeReportIntervalOnEndOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.reportIntervalOnEnd = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportIntervalOnEnd {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.reportIntervalOnEnd integerValue] byteLen:2];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0363" data:value taskID:mk_sb_v2_taskConfigMotionModeReportIntervalOnEndOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPosStrategyOnEnd {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0362" taskID:mk_sb_v2_taskReadMotionModePosStrategyOnEndOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.posStrategyOnEnd = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPosStrategyOnEnd {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.posStrategyOnEnd byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0362" data:value taskID:mk_sb_v2_taskConfigMotionModePosStrategyOnEndOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPosStrategyOnStationary {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0371" taskID:mk_sb_v2_taskReadMotionModePosStrategyOnStationaryOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.posStrategyOnStationary = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPosStrategyOnStationary {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.posStrategyOnStationary byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0371" data:value taskID:mk_sb_v2_taskConfigMotionModePosStrategyOnStationaryOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportIntervalOnStationary {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0372" taskID:mk_sb_v2_taskReadMotionModeReportIntervalOnStationaryOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.reportIntervalOnStationary = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportIntervalOnStationary {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.reportIntervalOnStationary integerValue] byteLen:2];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0372" data:value taskID:mk_sb_v2_taskConfigMotionModeReportIntervalOnStationaryOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (BOOL)readEventWithCmd:(NSString *)cmd
                  taskID:(mk_sb_taskOperationID)taskID
                  target:(BOOL *)target {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:cmd taskID:taskID sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        *target = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEventWithCmd:(NSString *)cmd
                    taskID:(mk_sb_taskOperationID)taskID
                     value:(BOOL)value {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configDataWithCmd:cmd data:(value ? @"01" : @"00") taskID:taskID sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"motionModeParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.numberOfFixOnStart) || [self.numberOfFixOnStart integerValue] < 1 || [self.numberOfFixOnStart integerValue] > 10) {
        return NO;
    }
    if (!ValidStr(self.reportIntervalInTrip) || [self.reportIntervalInTrip integerValue] < 10 || [self.reportIntervalInTrip integerValue] > 86400) {
        return NO;
    }
    if (!ValidStr(self.tripEndTimeout) || [self.tripEndTimeout integerValue] < 1 || [self.tripEndTimeout integerValue] > 180) {
        return NO;
    }
    if (!ValidStr(self.numberOfFixOnEnd) || [self.numberOfFixOnEnd integerValue] < 1 || [self.numberOfFixOnEnd integerValue] > 10) {
        return NO;
    }
    if (!ValidStr(self.reportIntervalOnEnd) || [self.reportIntervalOnEnd integerValue] < 10 || [self.reportIntervalOnEnd integerValue] > 300) {
        return NO;
    }
    if (!ValidStr(self.reportIntervalOnStationary) || [self.reportIntervalOnStationary integerValue] < 1 || [self.reportIntervalOnStationary integerValue] > 14400) {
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
        _v2ReadQueue = dispatch_queue_create("motionModeV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
