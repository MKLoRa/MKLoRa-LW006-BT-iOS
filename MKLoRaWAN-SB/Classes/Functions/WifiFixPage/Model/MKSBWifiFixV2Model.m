//
//  MKSBWifiFixV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)WIFI Fix数据源
//

#import "MKSBWifiFixV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBWifiFixV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBWifiFixV2Model

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readMechanism]) {
            [self operationFailedBlockWithMsg:@"Read Mechanism error" block:failedBlock];
            return;
        }
        if (![self readPositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Read positioning timeout error" block:failedBlock];
            return;
        }
        if (![self readNumberOfBSSID]) {
            [self operationFailedBlockWithMsg:@"Read number of BSSID error" block:failedBlock];
            return;
        }
        if (![self readDataType]) {
            [self operationFailedBlockWithMsg:@"Read Data Type error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configMechanism]) {
            [self operationFailedBlockWithMsg:@"Config Mechanism error" block:failedBlock];
            return;
        }
        if (![self configPositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Config positioning timeout error" block:failedBlock];
            return;
        }
        if (![self configNumberOfBSSID]) {
            [self operationFailedBlockWithMsg:@"Config number of BSSID error" block:failedBlock];
            return;
        }
        if (![self configDataType]) {
            [self operationFailedBlockWithMsg:@"Config Data Type error" block:failedBlock];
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
- (BOOL)readMechanism {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0810" taskID:mk_sb_v2_taskReadWifiFixMechanismOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.mechanism = [returnData[@"result"][@"mechanism"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configMechanism {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.mechanism byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0810" data:value taskID:mk_sb_v2_taskConfigWifiFixMechanismOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPositioningTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0811" taskID:mk_sb_v2_taskReadWifiPositioningTimeoutOperation sucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0811" data:value taskID:mk_sb_v2_taskConfigWifiPositioningTimeoutOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNumberOfBSSID {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0812" taskID:mk_sb_v2_taskReadWifiNumberOfBSSIDOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.number = returnData[@"result"][@"number"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNumberOfBSSID {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.number integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0812" data:value taskID:mk_sb_v2_taskConfigWifiNumberOfBSSIDOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDataType {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0813" taskID:mk_sb_v2_taskReadWifiDataTypeOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.dataType = [returnData[@"result"][@"dataType"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDataType {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.dataType byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0813" data:value taskID:mk_sb_v2_taskConfigWifiDataTypeOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"wifiPositionParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 1 || [self.timeout integerValue] > 10) {
        return NO;
    }
    if (!ValidStr(self.number) || [self.number integerValue] < 1 || [self.number integerValue] > 5) {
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
        _v2ReadQueue = dispatch_queue_create("wifiPositionV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
