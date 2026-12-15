//
//  MKSBGatewayFilterV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关扫描过滤参数数据源
//

#import "MKSBGatewayFilterV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayFilterV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@property (nonatomic, strong)NSMutableArray <NSNumber *>*deviceTypeList;

@end

@implementation MKSBGatewayFilterV2Model

- (instancetype)init {
    if (self = [super init]) {
        self.rssi = @"-127";
        self.relationship = 4;
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readRssiFilter]) {
            [self operationFailedBlockWithMsg:@"Read RSSI Filter Error" block:failedBlock];
            return;
        }
        if (![self readFilterRelationship]) {
            [self operationFailedBlockWithMsg:@"Read ADV Content Filter Logic Error" block:failedBlock];
            return;
        }
        if (![self readDeviceTypeFilter]) {
            [self operationFailedBlockWithMsg:@"Read Device Type Filter Error" block:failedBlock];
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
        if (![self configRssiFilter]) {
            [self operationFailedBlockWithMsg:@"Config RSSI Filter Error" block:failedBlock];
            return;
        }
        if (![self configFilterRelationship]) {
            [self operationFailedBlockWithMsg:@"Config ADV Content Filter Logic Error" block:failedBlock];
            return;
        }
        if (![self configDeviceTypeFilter]) {
            [self operationFailedBlockWithMsg:@"Config Device Type Filter Error" block:failedBlock];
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
- (BOOL)readRssiFilter {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0B01" taskID:mk_sb_v2_taskReadGatewayRssiFilterOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        //设备返回的是有符号数字，页面按字符串显示
        self.rssi = [NSString stringWithFormat:@"%ld",(long)[returnData[@"result"][@"rssi"] integerValue]];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configRssiFilter {
    __block BOOL success = NO;
    //RSSI为有符号数，按单字节补码下发
    NSString *value = [MKBLEBaseSDKAdopter hexStringFromSignedNumber:[self.rssi integerValue]];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0B01" data:value taskID:mk_sb_v2_taskConfigGatewayRssiFilterOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFilterRelationship {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0B02" taskID:mk_sb_v2_taskReadGatewayFilterRelationshipOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.relationship = [returnData[@"result"][@"relationship"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFilterRelationship {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.relationship byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0B02" data:value taskID:mk_sb_v2_taskConfigGatewayFilterRelationshipOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDeviceTypeFilter {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0B03" taskID:mk_sb_v2_taskReadGatewayDeviceTypeFilterOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *statusList = returnData[@"result"][@"statusList"];
        if (statusList.count >= 14) {
            [self.deviceTypeList removeAllObjects];
            [self.deviceTypeList addObjectsFromArray:statusList];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDeviceTypeFilter {
    __block BOOL success = NO;
    NSMutableString *value = [NSMutableString string];
    for (NSNumber *status in self.deviceTypeList) {
        [value appendString:([status boolValue] ? @"01" : @"00")];
    }
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0B03" data:value taskID:mk_sb_v2_taskConfigGatewayDeviceTypeFilterOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayFilterParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.rssi)) {
        return NO;
    }
    if ([self.rssi isEqualToString:@"-"]) {
        return NO;
    }
    NSInteger rssi = [self.rssi integerValue];
    if (rssi < -127 || rssi > 0) {
        return NO;
    }
    if (self.relationship < 0 || self.relationship > 6) {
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
        _v2ReadQueue = dispatch_queue_create("gatewayFilterV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

- (NSMutableArray<NSNumber *> *)deviceTypeList {
    if (!_deviceTypeList) {
        _deviceTypeList = [NSMutableArray array];
        //默认14个设备类型全部开启
        for (NSInteger i = 0; i < 14; i ++) {
            [_deviceTypeList addObject:@(YES)];
        }
    }
    return _deviceTypeList;
}

@end
