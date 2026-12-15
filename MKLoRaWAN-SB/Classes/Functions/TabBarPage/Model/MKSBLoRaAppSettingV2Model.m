//
//  MKSBLoRaAppSettingV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)LoRa Application页面数据源
//

#import "MKSBLoRaAppSettingV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

#import "MKSBMessageTypeV2Controller.h"

@interface MKSBLoRaAppSettingV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBLoRaAppSettingV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readTimeSyncInterval]) {
            [self operationFailedBlockWithMsg:@"Read Time Sync Interval Error" block:failedBlock];
            return;
        }
        if (![self readNetworkCheckInterval]) {
            [self operationFailedBlockWithMsg:@"Read Network Check Interval Error" block:failedBlock];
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
        if (![self configTimeSyncInterval]) {
            [self operationFailedBlockWithMsg:@"Config Time Sync Interval Error" block:failedBlock];
            return;
        }
        if (![self configNetworkCheckInterval]) {
            [self operationFailedBlockWithMsg:@"Config Network Check Interval Error" block:failedBlock];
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
- (BOOL)readTimeSyncInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0540" taskID:mk_sb_v2_taskReadLorawanTimeSyncIntervalOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        //单位：小时，0为不启用
        self.timeSyncInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTimeSyncInterval {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.timeSyncInterval integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0540" data:value taskID:mk_sb_v2_taskConfigLorawanTimeSyncIntervalOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNetworkCheckInterval {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0541" taskID:mk_sb_v2_taskReadLorawanNetworkCheckIntervalOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        //单位：小时，0为不启用
        self.checkInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNetworkCheckInterval {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.checkInterval integerValue] byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0541" data:value taskID:mk_sb_v2_taskConfigLorawanNetworkCheckIntervalOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"LoRaAppSettingParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeSyncInterval) || [self.timeSyncInterval integerValue] < 0 || [self.timeSyncInterval integerValue] > 255) {
        return NO;
    }
    if (!ValidStr(self.checkInterval) || [self.checkInterval integerValue] < 0 || [self.checkInterval integerValue] > 255) {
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
        _v2ReadQueue = dispatch_queue_create("LoRaAppSettingV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

- (void)pushToMessageTypePageFromController:(UIViewController *)controller {
    MKSBMessageTypeV2Controller *vc = [[MKSBMessageTypeV2Controller alloc] init];
    [controller.navigationController pushViewController:vc animated:YES];
}

@end
