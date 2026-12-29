//
//  MKSBGatewayTLMContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关EddyStone-TLM上报内容(0x0753)数据源
//

#import "MKSBGatewayTLMContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayTLMContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayTLMContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readTLMContent]) {
            [self operationFailedBlockWithMsg:@"Read EddyStone-TLM Content Error" block:failedBlock];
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
        if (![self configTLMContent]) {
            [self operationFailedBlockWithMsg:@"Config EddyStone-TLM Content Error" block:failedBlock];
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
- (BOOL)readTLMContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayTLMContentWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *bitList = returnData[@"result"][@"bitList"];
        if (bitList.count >= 10) {
            self.macAddress = [bitList[0] boolValue];
            self.rssi = [bitList[1] boolValue];
            self.timestamp = [bitList[2] boolValue];
            self.version = [bitList[3] boolValue];
            self.battery = [bitList[4] boolValue];
            self.temperature = [bitList[5] boolValue];
            self.ADV_CNT = [bitList[6] boolValue];
            self.SEC_CNT = [bitList[7] boolValue];
            self.advertising = [bitList[8] boolValue];
            self.response = [bitList[9] boolValue];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTLMContent {
    __block BOOL success = NO;
    NSArray *bitList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),
                         @(self.version),@(self.battery),@(self.temperature),
                         @(self.ADV_CNT),@(self.SEC_CNT),@(self.advertising),
                         @(self.response)];
    [MKSBV2Interface sb_v2_configGatewayTLMContent:bitList sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayTLMContentParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayTLMContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaTLMContentPageProtocol optional
- (BOOL)contentPageShowExtendedFields {
    //MAC、RSSI、时间戳、广播包原始数据均为扩展字段，需要显示
    return YES;
}

@end
