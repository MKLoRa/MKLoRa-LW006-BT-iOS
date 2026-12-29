//
//  MKSBGatewaySettingV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关主参数数据源
//

#import "MKSBGatewaySettingV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewaySettingV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewaySettingV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Gateway Strategy Error" block:failedBlock];
            return;
        }
        if (![self readFilter]) {
            [self operationFailedBlockWithMsg:@"Read Duplicate Data Filter Error" block:failedBlock];
            return;
        }
        if (![self readRetainStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Data Retention Strategy Error" block:failedBlock];
            return;
        }
        if (![self readMaxReportLength]) {
            [self operationFailedBlockWithMsg:@"Read Report Data Max Length Error" block:failedBlock];
            return;
        }
        if (![self readBXPSeparateReport]) {
            [self operationFailedBlockWithMsg:@"Read BXP Separate Report Status Error" block:failedBlock];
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
    //网关策略只在Scan&Report Strategies页面配置，本页面不重复配置0x0701
    dispatch_async(self.v2ReadQueue, ^{
        if (![self configFilter]) {
            [self operationFailedBlockWithMsg:@"Config Duplicate Data Filter Error" block:failedBlock];
            return;
        }
        if (![self configRetainStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Data Retention Strategy Error" block:failedBlock];
            return;
        }
        if (![self configMaxReportLength]) {
            [self operationFailedBlockWithMsg:@"Config Report Data Max Length Error" block:failedBlock];
            return;
        }
        if (![self configBXPSeparateReport]) {
            [self operationFailedBlockWithMsg:@"Config BXP Separate Report Status Error" block:failedBlock];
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
- (BOOL)readStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayStrategyWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.strategy = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFilter {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayDuplicateFilterWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.filter = [returnData[@"result"][@"filter"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFilter {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayDuplicateFilter:self.filter sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readRetainStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayRetainStrategyWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.retainStrategy = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configRetainStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayRetainStrategy:self.retainStrategy sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMaxReportLength {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayMaxReportLengthWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.maxLength = [returnData[@"result"][@"length"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configMaxReportLength {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayMaxReportLength:self.maxLength sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBXPSeparateReport {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayBXPSeparateReportWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.bxpSeparateReport = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBXPSeparateReport {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayBXPSeparateReport:(self.bxpSeparateReport ? 1 : 0) sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewaySettingParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewaySettingV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
