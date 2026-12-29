//
//  MKSBGatewayBXPTagContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-T&S上报内容(0x0757)数据源
//

#import "MKSBGatewayBXPTagContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBGatewayBXPTagContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayBXPTagContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readBXPTagContent]) {
            [self operationFailedBlockWithMsg:@"Read BXP-T&S Content Error" block:failedBlock];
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
        if (![self configBXPTagContent]) {
            [self operationFailedBlockWithMsg:@"Config BXP-T&S Content Error" block:failedBlock];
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
- (BOOL)readBXPTagContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayBXPTagContentWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *bitList = returnData[@"result"][@"bitList"];
        if (bitList.count >= 14) {
            self.macAddress = [bitList[0] boolValue];
            self.rssi = [bitList[1] boolValue];
            self.timestamp = [bitList[2] boolValue];
            self.sensorStatus = [bitList[3] boolValue];
            self.hallCount = [bitList[4] boolValue];
            self.motionCount = [bitList[5] boolValue];
            self.axisData = [bitList[6] boolValue];
            self.temperature = [bitList[7] boolValue];
            self.humidity = [bitList[8] boolValue];
            self.battery = [bitList[9] boolValue];
            self.tagID = [bitList[10] boolValue];
            self.deviceName = [bitList[11] boolValue];
            self.advertising = [bitList[12] boolValue];
            self.response = [bitList[13] boolValue];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBXPTagContent {
    __block BOOL success = NO;
    NSArray *bitList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),
                         @(self.sensorStatus),@(self.hallCount),@(self.motionCount),
                         @(self.axisData),@(self.temperature),@(self.humidity),
                         @(self.battery),@(self.tagID),@(self.deviceName),
                         @(self.advertising),@(self.response)];
    [MKSBV2Interface sb_v2_configGatewayBXPTagContent:bitList sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayBXPTagContentParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayBXPTagContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaBXPTagContentPageProtocol optional
- (BOOL)contentPageShowExtendedFields {
    //MAC、RSSI、时间戳、广播包原始数据均为扩展字段，需要显示
    return YES;
}

@end
