//
//  MKSBMotionModeV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)运动模式数据源
//

#import "MKSBMotionModeV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBMotionModeV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBMotionModeV2Model

#pragma mark - MKLoRaMotionModePageProtocol optional
/// cmd 0x0342/0x0362/0x0371：0 WiFi, 1 BLE, 2 GPS, 3 WiFi+BLE, 4 WiFi+GPS, 5 BLE+GPS, 6 WiFi+BLE+GPS, 7 BLE*GPS
- (NSArray<NSString *> *)posStrategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS"];
}

/// cmd 0x0352：0 WiFi, 1 BLE, 2 GPS, 3 WiFi+BLE, 4 WiFi+GPS, 5 BLE+GPS, 6 WiFi+BLE+GPS, 7 BLE*GPS, 8 BLE&GPS
- (NSArray<NSString *> *)posStrategyInTripDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS",@"BLE&GPS"];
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
                         target:&notifyEventOnStart]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0341"
                         target:&fixOnStart]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0350"
                         target:&notifyEventInTrip]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0351"
                         target:&fixInTrip]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0360"
                         target:&notifyEventOnEnd]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0361"
                         target:&fixOnEnd]) {
        return NO;
    }
    if (![self readEventWithCmd:@"0370"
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
                           value:self.notifyEventOnStart]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0341"
                           value:self.fixOnStart]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0350"
                           value:self.notifyEventInTrip]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0351"
                           value:self.fixInTrip]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0360"
                           value:self.notifyEventOnEnd]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0361"
                           value:self.fixOnEnd]) {
        return NO;
    }
    if (![self configEventWithCmd:@"0370"
                           value:self.fixOnStationaryState]) {
        return NO;
    }
    success = YES;
    return success;
}

- (BOOL)readNumberOfFixOnStart {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readMotionModeNumberOfFixOnStartWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModeNumberOfFixOnStart:[self.numberOfFixOnStart integerValue] sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModePosStrategyOnStartWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModePosStrategyOnStart:self.posStrategyOnStart sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModeReportIntervalInTripWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModeReportIntervalInTrip:[self.reportIntervalInTrip integerValue] sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModePosStrategyInTripWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModePosStrategyInTrip:self.posStrategyInTrip sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModeTripEndTimeoutWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModeTripEndTimeout:[self.tripEndTimeout integerValue] sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModeNumberOfFixOnEndWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModeNumberOfFixOnEnd:[self.numberOfFixOnEnd integerValue] sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModeReportIntervalOnEndWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModeReportIntervalOnEnd:[self.reportIntervalOnEnd integerValue] sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModePosStrategyOnEndWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModePosStrategyOnEnd:self.posStrategyOnEnd sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModePosStrategyOnStationaryWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModePosStrategyOnStationary:self.posStrategyOnStationary sucBlock:^{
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
    [MKSBV2Interface sb_v2_readMotionModeReportIntervalOnStationaryWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configMotionModeReportIntervalOnStationary:[self.reportIntervalOnStationary integerValue] sucBlock:^{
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
                  target:(BOOL *)target {
    __block BOOL success = NO;
    void (^sucHandler)(id) = ^(id _Nonnull returnData) {
        success = YES;
        *target = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    void (^failedHandler)(NSError *) = ^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    if ([cmd isEqualToString:@"0340"]) {
        [MKSBV2Interface sb_v2_readMotionModeStartEventWithSucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0341"]) {
        [MKSBV2Interface sb_v2_readMotionModeFixOnStartWithSucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0350"]) {
        [MKSBV2Interface sb_v2_readMotionModeTripEventWithSucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0351"]) {
        [MKSBV2Interface sb_v2_readMotionModeFixInTripWithSucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0360"]) {
        [MKSBV2Interface sb_v2_readMotionModeEndEventWithSucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0361"]) {
        [MKSBV2Interface sb_v2_readMotionModeFixOnEndWithSucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0370"]) {
        [MKSBV2Interface sb_v2_readMotionModeFixOnStationaryWithSucBlock:sucHandler failedBlock:failedHandler];
    }
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEventWithCmd:(NSString *)cmd
                     value:(BOOL)value {
    __block BOOL success = NO;
    void (^sucHandler)(void) = ^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    void (^failedHandler)(NSError *) = ^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    };
    if ([cmd isEqualToString:@"0340"]) {
        [MKSBV2Interface sb_v2_configMotionModeStartEvent:value sucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0341"]) {
        [MKSBV2Interface sb_v2_configMotionModeFixOnStart:value sucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0350"]) {
        [MKSBV2Interface sb_v2_configMotionModeTripEvent:value sucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0351"]) {
        [MKSBV2Interface sb_v2_configMotionModeFixInTrip:value sucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0360"]) {
        [MKSBV2Interface sb_v2_configMotionModeEndEvent:value sucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0361"]) {
        [MKSBV2Interface sb_v2_configMotionModeFixOnEnd:value sucBlock:sucHandler failedBlock:failedHandler];
    }else if ([cmd isEqualToString:@"0370"]) {
        [MKSBV2Interface sb_v2_configMotionModeFixOnStationary:value sucBlock:sucHandler failedBlock:failedHandler];
    }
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
