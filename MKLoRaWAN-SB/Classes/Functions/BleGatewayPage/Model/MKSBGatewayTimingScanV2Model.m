//
//  MKSBGatewayTimingScanV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定时扫描&立即上报数据源
//
//  0x0710:扫描时长，范围3~65535，单位s
//  0x0711:定时扫描时间点，0~48个，取值范围1~144，单位10分钟，144表示当天24:00
//

#import "MKSBGatewayTimingScanV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayTimingScanV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayTimingScanV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readDuration]) {
            [self operationFailedBlockWithMsg:@"Read Scan Duration Error" block:failedBlock];
            return;
        }
        if (![self readScanTimePoint]) {
            [self operationFailedBlockWithMsg:@"Read Scan Time Point Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configData:(NSArray <MKLoRaScanTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self validParams:pointList]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configDuration]) {
            [self operationFailedBlockWithMsg:@"Config Scan Duration Error" block:failedBlock];
            return;
        }
        if (![self configScanTimePoint:pointList]) {
            [self operationFailedBlockWithMsg:@"Config Scan Time Point Error" block:failedBlock];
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
- (BOOL)readDuration {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0710" taskID:mk_sb_v2_taskReadGatewayTimingScanDurationOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.duration = returnData[@"result"][@"duration"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDuration {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:[self.duration integerValue] byteLen:2];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0710" data:value taskID:mk_sb_v2_taskConfigGatewayTimingScanDurationOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readScanTimePoint {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0711" taskID:mk_sb_v2_taskReadGatewayTimingScanTimePointOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.pointList = [self timePointListWithPointList:returnData[@"result"][@"pointList"]];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configScanTimePoint:(NSArray <MKLoRaScanTimePointModel *>*)pointList {
    __block BOOL success = NO;
    NSString *value = [self timePointHexStringWithPointList:pointList];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0711" data:value taskID:mk_sb_v2_taskConfigGatewayTimingScanTimePointOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - 设备时间同步
- (void)configDeviceTimeWithRecordTime:(long long)recordTime
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKSBV2Interface sb_v2_configDeviceTime:recordTime sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:^(NSError * _Nonnull error) {
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

#pragma mark - private method
- (BOOL)validParams:(NSArray <MKLoRaScanTimePointModel *>*)pointList {
    if (!ValidStr(self.duration) || [self.duration integerValue] < 3 || [self.duration integerValue] > 65535) {
        return NO;
    }
    //最多支持48个时间点
    if (pointList.count > 48) {
        return NO;
    }
    return YES;
}

/// 设备返回的1~144转换成页面展示的hour/minuteGear
- (NSArray <MKLoRaScanTimePointModel *>*)timePointListWithPointList:(NSArray *)pointList {
    NSMutableArray *tempList = [NSMutableArray array];
    for (NSInteger i = 0; i < pointList.count; i ++) {
        NSInteger value = [pointList[i] integerValue];
        MKLoRaScanTimePointModel *pointModel = [[MKLoRaScanTimePointModel alloc] init];
        pointModel.hour = (value * 10) / 60;
        pointModel.minuteGear = ((value * 10) % 60) / 10;
        [tempList addObject:pointModel];
    }
    return [NSArray arrayWithArray:tempList];
}

/// 页面上的时间点转换成设备需要的hex字符串，无时间点时下发空数据
- (NSString *)timePointHexStringWithPointList:(NSArray <MKLoRaScanTimePointModel *>*)pointList {
    if (!pointList.count) {
        return @"";
    }
    NSMutableString *dataString = [NSMutableString string];
    for (NSInteger i = 0; i < pointList.count; i ++) {
        MKLoRaScanTimePointModel *pointModel = pointList[i];
        NSInteger value = ((pointModel.hour % 24) * 60 + pointModel.minuteGear * 10) / 10;
        if (pointModel.hour == 24 || value == 0) {
            //0点0分按照协议用144表示当天24:00
            value = 144;
        }
        [dataString appendString:[MKBLEBaseSDKAdopter fetchHexValue:value byteLen:1]];
    }
    return dataString;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayTimingScanParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayTimingScanV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaTimingImmediatelyPageProtocol optional
- (NSArray <NSString *> *)timePointMinuteGearList {
    return @[@"00",@"10",@"20",@"30",@"40",@"50"];
}

@end
