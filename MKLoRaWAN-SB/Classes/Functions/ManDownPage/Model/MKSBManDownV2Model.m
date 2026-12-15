//
//  MKSBManDownV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)ManDown检测数据源
//

#import "MKSBManDownV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBManDownV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBManDownV2Model

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readManDownStatus]) {
            [self operationFailedBlockWithMsg:@"Read Man Down Detection Error" block:failedBlock];
            return;
        }
        if (![self readStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Man Down Strategy Error" block:failedBlock];
            return;
        }
        if (![self readTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Detection Timeout Error" block:failedBlock];
            return;
        }
        if (![self readReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Detection Interval Error" block:failedBlock];
            return;
        }
        if (![self readStartEvent]) {
            [self operationFailedBlockWithMsg:@"Read Start Event Error" block:failedBlock];
            return;
        }
        if (![self readEndEvent]) {
            [self operationFailedBlockWithMsg:@"Read End Event Error" block:failedBlock];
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
        if (![self configManDownStatus]) {
            [self operationFailedBlockWithMsg:@"Config Man Down Detection Error" block:failedBlock];
            return;
        }
        if (![self configStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Man Down Strategy Error" block:failedBlock];
            return;
        }
        if (![self configTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Detection Timeout Error" block:failedBlock];
            return;
        }
        if (![self configReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Detection Interval Error" block:failedBlock];
            return;
        }
        if (![self configStartEvent]) {
            [self operationFailedBlockWithMsg:@"Config Start Event Error" block:failedBlock];
            return;
        }
        if (![self configEndEvent]) {
            [self operationFailedBlockWithMsg:@"Config End Event Error" block:failedBlock];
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
- (BOOL)readManDownStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0670" taskID:mk_sb_v2_taskReadManDownStatusOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.detection = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configManDownStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0670" data:(self.detection ? @"01" : @"00") taskID:mk_sb_v2_taskConfigManDownStatusOperation sucBlock:^{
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
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0672" taskID:mk_sb_v2_taskReadManDownPosStrategyOperation sucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0672" data:value taskID:mk_sb_v2_taskConfigManDownPosStrategyOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0671" taskID:mk_sb_v2_taskReadManDownTimeoutOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTimeout {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.timeout integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0671" data:value taskID:mk_sb_v2_taskConfigManDownTimeoutOperation sucBlock:^{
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
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0673" taskID:mk_sb_v2_taskReadManDownReportIntervalOperation sucBlock:^(id  _Nonnull returnData) {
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
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.interval integerValue] byteLen:2];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0673" data:value taskID:mk_sb_v2_taskConfigManDownReportIntervalOperation sucBlock:^{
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
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0674" taskID:mk_sb_v2_taskReadManDownStartEventOperation sucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0674" data:(self.start ? @"01" : @"00") taskID:mk_sb_v2_taskConfigManDownStartEventOperation sucBlock:^{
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
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0675" taskID:mk_sb_v2_taskReadManDownEndEventOperation sucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0675" data:(self.end ? @"01" : @"00") taskID:mk_sb_v2_taskConfigManDownEndEventOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"manDownParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 1 || [self.timeout integerValue] > 120) {
        return NO;
    }
    if (!ValidStr(self.interval) || [self.interval integerValue] < 10 || [self.interval integerValue] > 600) {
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
        _v2ReadQueue = dispatch_queue_create("manDownV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
