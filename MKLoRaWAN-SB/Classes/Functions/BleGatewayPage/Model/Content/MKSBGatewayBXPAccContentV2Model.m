//
//  MKSBGatewayBXPAccContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-ACC上报内容(0x0754)数据源
//

#import "MKSBGatewayBXPAccContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayBXPAccContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayBXPAccContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readBXPAccContent]) {
            [self operationFailedBlockWithMsg:@"Read BXP-ACC Content Error" block:failedBlock];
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
        if (![self configBXPAccContent]) {
            [self operationFailedBlockWithMsg:@"Config BXP-ACC Content Error" block:failedBlock];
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
- (BOOL)readBXPAccContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayBXPAccContentWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *bitList = returnData[@"result"][@"bitList"];
        if (bitList.count >= 13) {
            self.macAddress = [bitList[0] boolValue];
            self.rssi = [bitList[1] boolValue];
            self.timestamp = [bitList[2] boolValue];
            self.txPower = [bitList[3] boolValue];
            self.rangingData = [bitList[4] boolValue];
            self.advInterval = [bitList[5] boolValue];
            self.battery = [bitList[6] boolValue];
            self.sampleRate = [bitList[7] boolValue];
            self.fullScale = [bitList[8] boolValue];
            self.motionThreshold = [bitList[9] boolValue];
            self.axisData = [bitList[10] boolValue];
            self.advertising = [bitList[11] boolValue];
            self.response = [bitList[12] boolValue];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBXPAccContent {
    __block BOOL success = NO;
    NSArray *bitList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),
                         @(self.txPower),@(self.rangingData),@(self.advInterval),
                         @(self.battery),@(self.sampleRate),@(self.fullScale),
                         @(self.motionThreshold),@(self.axisData),@(self.advertising),
                         @(self.response)];
    [MKSBV2Interface sb_v2_configGatewayBXPAccContent:bitList sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayBXPAccContentParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayBXPAccContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaBXPAccContentPageProtocol optional
- (BOOL)contentPageShowExtendedFields {
    //MAC、RSSI、时间戳、广播包原始数据均为扩展字段，需要显示
    return YES;
}

@end
