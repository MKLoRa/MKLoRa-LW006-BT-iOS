//
//  MKSBLRGpsFixV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)GPS Fix(LR1110)数据源
//

#import "MKSBLRGpsFixV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBLRGpsFixV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBLRGpsFixV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readPositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Positioning Timeout Error" block:failedBlock];
            return;
        }
        if (![self readStatelliteThreshold]) {
            [self operationFailedBlockWithMsg:@"Read Statellite Threshold Error" block:failedBlock];
            return;
        }
        if (![self readGPSDataType]) {
            [self operationFailedBlockWithMsg:@"Read GPS Data Type Error" block:failedBlock];
            return;
        }
        if (![self readPositioningSystem]) {
            [self operationFailedBlockWithMsg:@"Read Positioning System Error" block:failedBlock];
            return;
        }
        if (![self readAiding]) {
            [self operationFailedBlockWithMsg:@"Read Autonomous Aiding Error" block:failedBlock];
            return;
        }
        if (![self readLatitudeLongitude]) {
            [self operationFailedBlockWithMsg:@"Read Latitude Longitude Error" block:failedBlock];
            return;
        }
        if (![self readEphemeris]) {
            [self operationFailedBlockWithMsg:@"Read Notify On Ephemeris Error" block:failedBlock];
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
        if (![self configPositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Positioning Timeout Error" block:failedBlock];
            return;
        }
        if (![self configStatelliteThreshold]) {
            [self operationFailedBlockWithMsg:@"Config Statellite Threshold Error" block:failedBlock];
            return;
        }
        if (![self configGPSDataType]) {
            [self operationFailedBlockWithMsg:@"Config GPS Data Type Error" block:failedBlock];
            return;
        }
        if (![self configPositioningSystem]) {
            [self operationFailedBlockWithMsg:@"Config Positioning System Error" block:failedBlock];
            return;
        }
        if (![self configAiding]) {
            [self operationFailedBlockWithMsg:@"Config Autonomous Aiding Error" block:failedBlock];
            return;
        }
        if (self.aiding) {
            if (![self configLatitudeLongitude]) {
                [self operationFailedBlockWithMsg:@"Config Latitude Longitude Error" block:failedBlock];
                return;
            }
            if (![self configEphemeris]) {
                [self operationFailedBlockWithMsg:@"Config Notify On Ephemeris Error" block:failedBlock];
                return;
            }
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readPositioningTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0861" taskID:mk_sb_v2_taskReadLRPositioningTimeoutOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPositioningTimeout {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.timeout integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0861" data:value taskID:mk_sb_v2_taskConfigLRPositioningTimeoutOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readStatelliteThreshold {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0862" taskID:mk_sb_v2_taskReadLRStatelliteThresholdOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.threshold = returnData[@"result"][@"number"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configStatelliteThreshold {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.threshold integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0862" data:value taskID:mk_sb_v2_taskConfigLRStatelliteThresholdOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGPSDataType {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0860" taskID:mk_sb_v2_taskReadLRGPSDataTypeOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.dataType = [returnData[@"result"][@"dataType"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGPSDataType {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.dataType byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0860" data:value taskID:mk_sb_v2_taskConfigLRGPSDataTypeOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPositioningSystem {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0863" taskID:mk_sb_v2_taskReadLRPositioningSystemOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.postionSystem = [returnData[@"result"][@"type"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPositioningSystem {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.postionSystem byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0863" data:value taskID:mk_sb_v2_taskConfigLRPositioningSystemOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAiding {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0864" taskID:mk_sb_v2_taskReadLRAutonomousAidingOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.aiding = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAiding {
    __block BOOL success = NO;
    //0:辅助定位 1:自动扫描定位
    NSString *value = (self.aiding ? @"00" : @"01");
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0864" data:value taskID:mk_sb_v2_taskConfigLRAutonomousAidingOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLatitudeLongitude {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0865" taskID:mk_sb_v2_taskReadLRLatitudeLongitudeOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.longitude = returnData[@"result"][@"longitude"];
        self.latitude = returnData[@"result"][@"latitude"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLatitudeLongitude {
    __block BOOL success = NO;
    NSString *latitudeString = [NSString stringWithFormat:@"%08x", (unsigned int)[self.latitude integerValue]];
    NSString *longitudeString = [NSString stringWithFormat:@"%08x", (unsigned int)[self.longitude integerValue]];
    NSString *value = [NSString stringWithFormat:@"%@%@",latitudeString,longitudeString];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0865" data:value taskID:mk_sb_v2_taskConfigLRLatitudeLongitudeOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readEphemeris {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0866" taskID:mk_sb_v2_taskReadLRNotifyOnEphemerisStatusOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.start = [returnData[@"result"][@"start"] boolValue];
        self.end = [returnData[@"result"][@"end"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEphemeris {
    __block BOOL success = NO;
    NSString *value = [NSString stringWithFormat:@"%@%@",(self.start ? @"01" : @"00"),(self.end ? @"01" : @"00")];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0866" data:value taskID:mk_sb_v2_taskConfigLRNotifyOnEphemerisStatusOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"LRGpsFixParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 5 || [self.timeout integerValue] > 50) {
        return NO;
    }
    if (!ValidStr(self.threshold) || [self.threshold integerValue] < 4 || [self.threshold integerValue] > 10) {
        return NO;
    }
    if (self.aiding) {
        if (!ValidStr(self.latitude) || [self.latitude integerValue] < -9000000 || [self.latitude integerValue] > 9000000) {
            return NO;
        }
        if (!ValidStr(self.longitude) || [self.longitude integerValue] < -18000000 || [self.longitude integerValue] > 18000000) {
            return NO;
        }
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
        _v2ReadQueue = dispatch_queue_create("LRGpsFixV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
