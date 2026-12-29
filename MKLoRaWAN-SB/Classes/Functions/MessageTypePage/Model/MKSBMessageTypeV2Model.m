//
//  MKSBMessageTypeV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Message Type Settings页面数据源
//

#import "MKSBMessageTypeV2Model.h"

#import "MKMacroDefines.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBMessageTypeV2Model ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKSBMessageTypeV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readDevicePayload]) {
            [self operationFailedBlockWithMsg:@"Read Device Information Payload Error" block:failedBlock];
            return;
        }
        if (![self readHeartbeatPayload]) {
            [self operationFailedBlockWithMsg:@"Read Heartbeat Payload Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerPayload]) {
            [self operationFailedBlockWithMsg:@"Read Low-Power Payload Error" block:failedBlock];
            return;
        }
        if (![self readEventPayload]) {
            [self operationFailedBlockWithMsg:@"Read Event Payload Error" block:failedBlock];
            return;
        }
        if (![self readPositioningPayload]) {
            [self operationFailedBlockWithMsg:@"Read Positioning Payload Error" block:failedBlock];
            return;
        }
        if (![self readGpsLimitPayload]) {
            [self operationFailedBlockWithMsg:@"Read GPS Limit Payload Error" block:failedBlock];
            return;
        }
        if (![self readBeaconPayload]) {
            [self operationFailedBlockWithMsg:@"Read Beacon Payload Error" block:failedBlock];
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
    dispatch_async(self.readQueue, ^{
        if (![self configDevicePayload]) {
            [self operationFailedBlockWithMsg:@"Config Device Information Payload Error" block:failedBlock];
            return;
        }
        if (![self configHeartbeatPayload]) {
            [self operationFailedBlockWithMsg:@"Config Heartbeat Payload Error" block:failedBlock];
            return;
        }
        if (![self configLowPowerPayload]) {
            [self operationFailedBlockWithMsg:@"Config Low-Power Payload Error" block:failedBlock];
            return;
        }
        if (![self configEventPayload]) {
            [self operationFailedBlockWithMsg:@"Config Event Payload Error" block:failedBlock];
            return;
        }
        if (![self configPositioningPayload]) {
            [self operationFailedBlockWithMsg:@"Config Positioning Payload Error" block:failedBlock];
            return;
        }
        if (![self configGpsLimitPayload]) {
            [self operationFailedBlockWithMsg:@"Config GPS Limit Payload Error" block:failedBlock];
            return;
        }
        if (![self configBeaconPayload]) {
            [self operationFailedBlockWithMsg:@"Config Beacon Payload Error" block:failedBlock];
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
- (BOOL)readDevicePayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDeviceInfoPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.deviceType = [returnData[@"result"][@"type"] integerValue];
        self.deviceMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDevicePayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configDeviceInfoPayloadWithMessageType:self.deviceType retransmissionTimes:(self.deviceMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readHeartbeatPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readHeartbeatPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.heartbeatType = [returnData[@"result"][@"type"] integerValue];
        self.heartbeatMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configHeartbeatPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configHeartbeatPayloadWithMessageType:self.heartbeatType retransmissionTimes:(self.heartbeatMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.lowPowerType = [returnData[@"result"][@"type"] integerValue];
        self.lowPowerMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerPayloadWithMessageType:self.lowPowerType retransmissionTimes:(self.lowPowerMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readEventPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readEventPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.eventType = [returnData[@"result"][@"type"] integerValue];
        self.eventMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEventPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configEventPayloadWithMessageType:self.eventType retransmissionTimes:(self.eventMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPositioningPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readPositioningPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.positioningType = [returnData[@"result"][@"type"] integerValue];
        self.positioningMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPositioningPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configPositioningPayloadWithMessageType:self.positioningType retransmissionTimes:(self.positioningMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGpsLimitPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGPSLimitPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.gpsLimitType = [returnData[@"result"][@"type"] integerValue];
        self.gpsLimitMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGpsLimitPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGPSLimitPayloadWithMessageType:self.gpsLimitType retransmissionTimes:(self.gpsLimitMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBeaconPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayPayloadDataWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.beaconType = [returnData[@"result"][@"type"] integerValue];
        self.beaconMaxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBeaconPayload {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayPayloadWithMessageType:self.beaconType retransmissionTimes:(self.beaconMaxTimes + 1) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"MessageTypeParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("MessageTypeV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
