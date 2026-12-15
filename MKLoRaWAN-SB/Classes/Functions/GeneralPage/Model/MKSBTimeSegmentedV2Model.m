//
//  MKSBTimeSegmentedV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定时+定期模式数据源
//

#import "MKSBTimeSegmentedV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@interface MKSBTimeSegmentedV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBTimeSegmentedV2Model

- (instancetype)init {
    if (self = [super init]) {
        self.maxPointList = 3;
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readPosStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Positioning Strategy Error" block:failedBlock];
            return;
        }
        if (![self readTimePeriod]) {
            [self operationFailedBlockWithMsg:@"Read Time Period Error" block:failedBlock];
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
    [self configData:self.pointList sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)configData:(NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self validParams:pointList]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configPosStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Positioning Strategy Error" block:failedBlock];
            return;
        }
        if (![self configTimePeriod:pointList]) {
            [self operationFailedBlockWithMsg:@"Config Time Period Error" block:failedBlock];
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
- (BOOL)readPosStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0380" taskID:mk_sb_v2_taskReadTimeSegmentedModePosStrategyOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.strategy = [returnData[@"result"][@"strategy"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPosStrategy {
    __block BOOL success = NO;
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.strategy byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0380" data:value taskID:mk_sb_v2_taskConfigTimeSegmentedModePosStrategyOperation sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTimePeriod {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0381" taskID:mk_sb_v2_taskReadTimeSegmentedModeTimePeriodOperation sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *periodList = returnData[@"result"][@"periodList"];
        NSMutableArray *tempList = [NSMutableArray array];
        for (NSInteger i = 0; i < periodList.count; i ++) {
            NSDictionary *periodDic = periodList[i];
            //设备返回单位为分钟，页面按小时+分钟档位显示
            NSInteger startMinuteOfDay = [periodDic[@"start"] integerValue];
            NSInteger endMinuteOfDay = [periodDic[@"end"] integerValue];
            MKLoRaTimeSegmentedTimePeriodModel *periodModel = [[MKLoRaTimeSegmentedTimePeriodModel alloc] init];
            periodModel.startHour = startMinuteOfDay / 60;
            periodModel.startMinuteGear = startMinuteOfDay % 60;
            periodModel.endHour = endMinuteOfDay / 60;
            periodModel.endMinuteGear = endMinuteOfDay % 60;
            periodModel.interval = [periodDic[@"interval"] integerValue];
            [tempList addObject:periodModel];
        }
        self.pointList = [NSArray arrayWithArray:tempList];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTimePeriod:(NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*)pointList {
    __block BOOL success = NO;
    //每组8字节：起始时间(2字节)+结束时间(2字节)+上报间隔(4字节)，无时间段时下发空数据
    NSString *dataString = @"";
    if (pointList.count) {
        NSMutableString *tempString = [NSMutableString string];
        for (NSInteger i = 0; i < pointList.count; i ++) {
            MKLoRaTimeSegmentedTimePeriodModel *periodModel = pointList[i];
            NSInteger startMinuteOfDay = periodModel.startHour * 60 + periodModel.startMinuteGear;
            NSInteger endMinuteOfDay = periodModel.endHour * 60 + periodModel.endMinuteGear;
            [tempString appendString:[MKBLEBaseSDKAdopter fetchHexValue:startMinuteOfDay byteLen:2]];
            [tempString appendString:[MKBLEBaseSDKAdopter fetchHexValue:endMinuteOfDay byteLen:2]];
            [tempString appendString:[MKBLEBaseSDKAdopter fetchHexValue:periodModel.interval byteLen:4]];
        }
        dataString = [NSString stringWithString:tempString];
    }
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0381" data:dataString taskID:mk_sb_v2_taskConfigTimeSegmentedModeTimePeriodOperation sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"timeSegmentedModeParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams:(NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*)pointList {
    //协议最多支持3个时间段
    if (pointList.count > 3) {
        return NO;
    }
    for (NSInteger i = 0; i < pointList.count; i ++) {
        MKLoRaTimeSegmentedTimePeriodModel *periodModel = pointList[i];
        NSInteger startMinuteOfDay = periodModel.startHour * 60 + periodModel.startMinuteGear;
        NSInteger endMinuteOfDay = periodModel.endHour * 60 + periodModel.endMinuteGear;
        //起始、结束时间范围0~1440分钟
        if (startMinuteOfDay < 0 || startMinuteOfDay > 1440) {
            return NO;
        }
        if (endMinuteOfDay < 0 || endMinuteOfDay > 1440) {
            return NO;
        }
        //结束时间必须大于起始时间
        if (endMinuteOfDay <= startMinuteOfDay) {
            return NO;
        }
        //上报间隔范围30~86400秒
        if (periodModel.interval < 30 || periodModel.interval > 86400) {
            return NO;
        }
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
        _v2ReadQueue = dispatch_queue_create("timeSegmentedModeV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaTimeSegmentedPageProtocol optional
- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS",@"BLE&GPS"];
}

- (NSString *)pageTitle {
    return @"Time-Segmented Mode";
}

@end
