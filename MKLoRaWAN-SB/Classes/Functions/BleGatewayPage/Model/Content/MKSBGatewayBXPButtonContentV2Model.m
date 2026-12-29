//
//  MKSBGatewayBXPButtonContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-Button上报内容(0x075C)数据源
//

#import "MKSBGatewayBXPButtonContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayBXPButtonContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayBXPButtonContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readBXPButtonContent]) {
            [self operationFailedBlockWithMsg:@"Read BXP-Button Content Error" block:failedBlock];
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
        if (![self configBXPButtonContent]) {
            [self operationFailedBlockWithMsg:@"Config BXP-Button Content Error" block:failedBlock];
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
- (BOOL)readBXPButtonContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayBXPButtonContentWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *bitList = returnData[@"result"][@"bitList"];
        if (bitList.count >= 18) {
            self.macAddress = [bitList[0] boolValue];
            self.rssi = [bitList[1] boolValue];
            self.timestamp = [bitList[2] boolValue];
            self.frameType = [bitList[3] boolValue];
            self.statusFlag = [bitList[4] boolValue];
            self.triggerCount = [bitList[5] boolValue];
            self.deviceID = [bitList[6] boolValue];
            self.firmwareType = [bitList[7] boolValue];
            self.deviceName = [bitList[8] boolValue];
            self.fullScale = [bitList[9] boolValue];
            self.motionThreshold = [bitList[10] boolValue];
            self.axisData = [bitList[11] boolValue];
            self.temperature = [bitList[12] boolValue];
            self.rangingData = [bitList[13] boolValue];
            self.battery = [bitList[14] boolValue];
            self.txPower = [bitList[15] boolValue];
            self.advertising = [bitList[16] boolValue];
            self.response = [bitList[17] boolValue];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBXPButtonContent {
    __block BOOL success = NO;
    NSArray *bitList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),
                         @(self.frameType),@(self.statusFlag),@(self.triggerCount),
                         @(self.deviceID),@(self.firmwareType),@(self.deviceName),
                         @(self.fullScale),@(self.motionThreshold),@(self.axisData),
                         @(self.temperature),@(self.rangingData),@(self.battery),
                         @(self.txPower),@(self.advertising),@(self.response)];
    [MKSBV2Interface sb_v2_configGatewayBXPButtonContent:bitList sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayBXPButtonContentParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayBXPButtonContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaBXPButtonContentPageProtocol optional
- (BOOL)contentPageShowExtendedFields {
    //MAC、RSSI、时间戳、广播包原始数据均为扩展字段，需要显示
    return YES;
}

@end
