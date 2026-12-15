//
//  MKSBGatewayPeriodicTimingV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定期扫描&定时上报数据源
//
//  0x0740:4字节，Byte0~1扫描时长(3~65535s)，Byte2~3扫描间隔(3~65535s)，扫描时长≤扫描间隔
//  0x0741:定时上报时间点，0~24个，取值范围1~144，单位10分钟，144表示当天24:00
//

#import "MKSBGatewayPeriodicTimingV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayPeriodicTimingV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayPeriodicTimingV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readScanParams]) {
            [self operationFailedBlockWithMsg:@"Read Scan Parameters Error" block:failedBlock];
            return;
        }
        if (![self readReportTimePoint]) {
            [self operationFailedBlockWithMsg:@"Read Report Time Point Error" block:failedBlock];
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
        if (![self configScanParams]) {
            [self operationFailedBlockWithMsg:@"Config Scan Parameters Error" block:failedBlock];
            return;
        }
        if (![self configReportTimePoint:pointList]) {
            [self operationFailedBlockWithMsg:@"Config Report Time Point Error" block:failedBlock];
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
- (BOOL)readScanParams {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0740" taskID:mk_sb_v2_taskReadGatewayPeriodicScanReportScanParamsOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.duration = returnData[@"result"][@"duration"];
        self.interval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configScanParams {
    __block BOOL success = NO;
    NSString *value = [NSString stringWithFormat:@"%@%@",
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.duration integerValue] byteLen:2],
                       [MKBLEBaseSDKAdopter fetchHexValue:[self.interval integerValue] byteLen:2]];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0740" data:value taskID:mk_sb_v2_taskConfigGatewayPeriodicScanReportScanParamsOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportTimePoint {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0741" taskID:mk_sb_v2_taskReadGatewayPeriodicScanReportReportPointOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.pointList = [self timePointListWithPointList:returnData[@"result"][@"pointList"]];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportTimePoint:(NSArray <MKLoRaScanTimePointModel *>*)pointList {
    __block BOOL success = NO;
    NSString *value = [self timePointHexStringWithPointList:pointList];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0741" data:value taskID:mk_sb_v2_taskConfigGatewayPeriodicScanReportReportPointOperation sucBlock:^{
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
    if (!ValidStr(self.interval) || [self.interval integerValue] < 3 || [self.interval integerValue] > 65535) {
        return NO;
    }
    //扫描时长不能大于扫描间隔
    if ([self.duration integerValue] > [self.interval integerValue]) {
        return NO;
    }
    //最多支持24个时间点
    if (pointList.count > 24) {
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayPeriodicTimingParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayPeriodicTimingV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaPeriodicTimingPageProtocol optional
- (NSArray <NSString *> *)timePointMinuteGearList {
    return @[@"00",@"10",@"20",@"30",@"40",@"50"];
}

@end
