//
//  MKSBGatewayBeaconContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关iBeacon上报内容(0x0750)数据源
//

#import "MKSBGatewayBeaconContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayBeaconContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayBeaconContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readBeaconContent]) {
            [self operationFailedBlockWithMsg:@"Read iBeacon Content Error" block:failedBlock];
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
        if (![self configBeaconContent]) {
            [self operationFailedBlockWithMsg:@"Config iBeacon Content Error" block:failedBlock];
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
- (BOOL)readBeaconContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0750" taskID:mk_sb_v2_taskReadGatewayBeaconContentOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *bitList = returnData[@"result"][@"bitList"];
        if (bitList.count >= 9) {
            self.macAddress = [bitList[0] boolValue];
            self.rssi = [bitList[1] boolValue];
            self.timestamp = [bitList[2] boolValue];
            self.uuid = [bitList[3] boolValue];
            self.major = [bitList[4] boolValue];
            self.minor = [bitList[5] boolValue];
            self.measured = [bitList[6] boolValue];
            self.advertising = [bitList[7] boolValue];
            self.response = [bitList[8] boolValue];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBeaconContent {
    __block BOOL success = NO;
    NSArray *bitList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),
                         @(self.uuid),@(self.major),@(self.minor),
                         @(self.measured),@(self.advertising),@(self.response)];
    NSString *value = [self hexStringWithBitList:bitList byteLen:2];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0750" data:value taskID:mk_sb_v2_taskConfigGatewayBeaconContentOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayBeaconContentParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

/// 按Bit0开始拼接下发数据，每个字节的最低位为Bit0
- (NSString *)hexStringWithBitList:(NSArray <NSNumber *>*)bitList byteLen:(NSInteger)byteLen {
    NSMutableString *value = [NSMutableString string];
    for (NSInteger i = 0; i < byteLen; i ++) {
        NSInteger byteValue = 0;
        for (NSInteger bit = 0; bit < 8; bit ++) {
            NSInteger index = i * 8 + bit;
            if (index < bitList.count && [bitList[index] boolValue]) {
                byteValue |= (1 << bit);
            }
        }
        [value appendString:[NSString stringWithFormat:@"%02x",(int)byteValue]];
    }
    return value;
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
        _v2ReadQueue = dispatch_queue_create("gatewayBeaconContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaBeaconContentPageProtocol optional
- (BOOL)contentPageShowExtendedFields {
    //MAC、RSSI、时间戳、广播包原始数据均为扩展字段，需要显示
    return YES;
}

@end
