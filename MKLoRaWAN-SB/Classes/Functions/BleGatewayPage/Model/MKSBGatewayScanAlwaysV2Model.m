//
//  MKSBGatewayScanAlwaysV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)扫描常开&定期上报数据源
//
//  0x0720:上报间隔，范围3~65535，单位s
//

#import "MKSBGatewayScanAlwaysV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayScanAlwaysV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

/// 设备在定时模式下长时间无通信会断开，定时读设备信息保持连接
@property (nonatomic, strong)dispatch_source_t keepAliveTimer;

/// 上一次保活读取是否还在进行中，避免任务堆积
@property (nonatomic, assign)BOOL keepAliveReading;


@end

@implementation MKSBGatewayScanAlwaysV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    moko_dispatch_main_safe(^{
        [self startKeepAliveTimer];
    });
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Report Interval Error" block:failedBlock];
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
        if (![self configReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Report Interval Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)startKeepAliveTimer {
    moko_dispatch_main_safe(^{
        [self stopKeepAliveTimer];
        __weak typeof(self) weakSelf = self;
        self.keepAliveTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
        dispatch_source_set_timer(self.keepAliveTimer,
                                  dispatch_time(DISPATCH_TIME_NOW, (int64_t)(10 * NSEC_PER_SEC)),
                                  (uint64_t)(10 * NSEC_PER_SEC),
                                  (uint64_t)(1 * NSEC_PER_SEC));
        dispatch_source_set_event_handler(self.keepAliveTimer, ^{
            __strong typeof(weakSelf) self = weakSelf;
            if (!self) {
                return;
            }
            [self keepAliveTimerMethod];
        });
        dispatch_resume(self.keepAliveTimer);
    });
}

- (void)stopKeepAliveTimer {
    if (!self.keepAliveTimer) {
        return;
    }
    dispatch_source_cancel(self.keepAliveTimer);
    self.keepAliveTimer = nil;
    self.keepAliveReading = NO;
}

- (void)keepAliveTimerMethod {
    if (self.keepAliveReading) {
        return;
    }
    self.keepAliveReading = YES;
    __weak typeof(self) weakSelf = self;
    [MKSBV2Interface sb_v2_readMacAddressWithSucBlock:^(id  _Nonnull returnData) {
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) {
            return;
        }
        self.keepAliveReading = NO;
    } failedBlock:^(NSError * _Nonnull error) {
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) {
            return;
        }
        self.keepAliveReading = NO;
    }];
}

- (void)dealloc {
    [self stopKeepAliveTimer];
}

#pragma mark - interface
- (BOOL)readReportInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayScanAlwaysReportIntervalWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configGatewayScanAlwaysReportInterval:[self.interval integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (BOOL)validParams {
    if (!ValidStr(self.interval) || [self.interval integerValue] < 3 || [self.interval integerValue] > 65535) {
        return NO;
    }
    return YES;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayScanAlwaysParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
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
        _v2ReadQueue = dispatch_queue_create("gatewayScanAlwaysV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
