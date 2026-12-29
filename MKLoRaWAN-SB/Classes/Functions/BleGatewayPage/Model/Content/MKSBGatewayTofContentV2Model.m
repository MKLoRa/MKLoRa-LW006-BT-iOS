//
//  MKSBGatewayTofContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-TOF上报内容(0x0759)数据源
//

#import "MKSBGatewayTofContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayTofContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayTofContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readTofContent]) {
            [self operationFailedBlockWithMsg:@"Read BXP-TOF Content Error" block:failedBlock];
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
        if (![self configTofContent]) {
            [self operationFailedBlockWithMsg:@"Config BXP-TOF Content Error" block:failedBlock];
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
- (BOOL)readTofContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayBXPTofContentWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *bitList = returnData[@"result"][@"bitList"];
        if (bitList.count >= 12) {
            self.macAddress = [bitList[0] boolValue];
            self.rssi = [bitList[1] boolValue];
            self.timestamp = [bitList[2] boolValue];
            self.mfg = [bitList[3] boolValue];
            self.beacon = [bitList[4] boolValue];
            self.battery = [bitList[5] boolValue];
            self.ranging = [bitList[6] boolValue];
            self.user = [bitList[7] boolValue];
            self.subType = [bitList[8] boolValue];
            self.deviceName = [bitList[9] boolValue];
            self.advertising = [bitList[10] boolValue];
            self.response = [bitList[11] boolValue];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTofContent {
    __block BOOL success = NO;
    NSArray *bitList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),
                         @(self.mfg),@(self.beacon),@(self.battery),
                         @(self.ranging),@(self.user),@(self.subType),
                         @(self.deviceName),@(self.advertising),@(self.response)];
    [MKSBV2Interface sb_v2_configGatewayBXPTofContent:bitList sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayTofContentParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayTofContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaTofContentPageProtocol optional
- (BOOL)contentPageShowExtendedFields {
    //MAC、RSSI、时间戳、广播包原始数据均为扩展字段，需要显示
    return YES;
}

@end
