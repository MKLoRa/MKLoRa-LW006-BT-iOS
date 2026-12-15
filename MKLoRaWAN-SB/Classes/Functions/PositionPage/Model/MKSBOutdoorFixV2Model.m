//
//  MKSBOutdoorFixV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)BLE&GPS数据源
//

#import "MKSBOutdoorFixV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBOutdoorFixV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBOutdoorFixV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readBleInterval]) {
            [self operationFailedBlockWithMsg:@"Read Outdoor BLE Report Interval Error" block:failedBlock];
            return;
        }
        if (![self readGpsInterval]) {
            [self operationFailedBlockWithMsg:@"Read Outdoor GPS Report Interval Error" block:failedBlock];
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
        if (![self configBleInterval]) {
            [self operationFailedBlockWithMsg:@"Config Outdoor BLE Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configGpsInterval]) {
            [self operationFailedBlockWithMsg:@"Config Outdoor GPS Report Interval Error" block:failedBlock];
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
- (BOOL)readBleInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0808" taskID:mk_sb_v2_taskReadOutdoorBLEReportIntervalOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.bleInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBleInterval {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.bleInterval integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0808" data:value taskID:mk_sb_v2_taskConfigOutdoorBLEReportIntervalOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGpsInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0809" taskID:mk_sb_v2_taskReadOutdoorGPSReportIntervalOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.gpsInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGpsInterval {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.gpsInterval integerValue] byteLen:2];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0809" data:value taskID:mk_sb_v2_taskConfigOutdoorGPSReportIntervalOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"OutdoorFixParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.bleInterval) || [self.bleInterval integerValue] < 1 || [self.bleInterval integerValue] > 100) {
        return NO;
    }
    if (!ValidStr(self.gpsInterval) || [self.gpsInterval integerValue] < 1 || [self.gpsInterval integerValue] > 14400) {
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
        _v2ReadQueue = dispatch_queue_create("OutdoorFixV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
