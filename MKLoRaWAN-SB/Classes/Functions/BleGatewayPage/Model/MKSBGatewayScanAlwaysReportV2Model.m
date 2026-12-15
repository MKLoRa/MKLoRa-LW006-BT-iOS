//
//  MKSBGatewayScanAlwaysReportV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)扫描常开&定时上报数据源
//
//  0x0730:定时上报时间点，0~24个，取值范围1~144，单位10分钟，144表示当天24:00
//

#import "MKSBGatewayScanAlwaysReportV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBGatewayScanAlwaysReportV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBGatewayScanAlwaysReportV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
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
- (BOOL)readReportTimePoint {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0730" taskID:mk_sb_v2_taskReadGatewayScanAlwaysReportTimePointOperation sucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0730" data:value taskID:mk_sb_v2_taskConfigGatewayScanAlwaysReportTimePointOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"gatewayScanAlwaysReportParams"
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
        _v2ReadQueue = dispatch_queue_create("gatewayScanAlwaysReportV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaScanTimingPageProtocol optional
- (NSArray <NSString *> *)timePointMinuteGearList {
    return @[@"00",@"10",@"20",@"30",@"40",@"50"];
}

@end
