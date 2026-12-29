//
//  MKSBAxisSettingV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)三轴设置数据源
//

#import "MKSBAxisSettingV2Model.h"

#import "MKMacroDefines.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBAxisSettingV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBAxisSettingV2Model

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readWakeupConditions]) {
            [self operationFailedBlockWithMsg:@"Read Wakeup Conditions Error" block:failedBlock];
            return;
        }
        if (![self readMotionConditions]) {
            [self operationFailedBlockWithMsg:@"Read Motion Conditions Error" block:failedBlock];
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
        if (![self checkParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configWakeupConditions]) {
            [self operationFailedBlockWithMsg:@"Config Wakeup Conditions Error" block:failedBlock];
            return;
        }
        if (![self configMotionConditions]) {
            [self operationFailedBlockWithMsg:@"Config Motion Conditions Error" block:failedBlock];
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
- (BOOL)readWakeupConditions {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readThreeAxisWakeupConditionsWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.wakeupThreshold = returnData[@"result"][@"threshold"];
        self.wakeupDuration = returnData[@"result"][@"duration"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configWakeupConditions {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configThreeAxisWakeupConditions:[self.wakeupThreshold integerValue] duration:[self.wakeupDuration integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMotionConditions {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readThreeAxisMotionParametersWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.motionThreshold = returnData[@"result"][@"threshold"];
        self.motionDuration = returnData[@"result"][@"duration"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configMotionConditions {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configThreeAxisMotionParameters:[self.motionThreshold integerValue] duration:[self.motionDuration integerValue] sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"axisSettingParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)checkParams {
    if (!ValidStr(self.wakeupThreshold) || [self.wakeupThreshold integerValue] < 1 || [self.wakeupThreshold integerValue] > 20) {
        return NO;
    }
    if (!ValidStr(self.wakeupDuration) || [self.wakeupDuration integerValue] < 1 || [self.wakeupDuration integerValue] > 10) {
        return NO;
    }
    if (!ValidStr(self.motionThreshold) || [self.motionThreshold integerValue] < 10 || [self.motionThreshold integerValue] > 250) {
        return NO;
    }
    if (!ValidStr(self.motionDuration) || [self.motionDuration integerValue] < 1 || [self.motionDuration integerValue] > 50) {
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
        _v2ReadQueue = dispatch_queue_create("axisSettingV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
