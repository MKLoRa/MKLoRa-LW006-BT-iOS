//
//  MKSBV2Interface+MKSBConfig.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//

#import "MKSBV2Interface+MKSBConfig.h"

#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"

#import "MKSBSDKDataAdopter.h"

#import "MKSBCentralManager.h"
#import "MKSBOperationID.h"
#import "MKSBOperation.h"
#import "CBPeripheral+MKSBAdd.h"

#define centralManager [MKSBCentralManager shared]
#define peripheral ([MKSBCentralManager shared].peripheral)

static NSInteger const maxDataLen = 100;

@implementation MKSBV2Interface (MKSBConfig)

#pragma mark ****************************************设备信息************************************************

+ (void)sb_v2_clearMotorStatusWithSucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskClearMotorStatusOperation
                           cmd:@"0017"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************系统参数************************************************

+ (void)sb_v2_configDeviceTime:(long long)timestamp
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:(unsigned long)timestamp byteLen:4];
    [self configDataWithTaskID:mk_sb_v2_taskConfigDeviceTimeOperation
                           cmd:@"0020"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configTimeZone:(NSInteger)timeZone
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    if (timeZone < -24 || timeZone > 28) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigTimeZoneOperation
                           cmd:@"0021"
                          data:[MKBLEBaseSDKAdopter hexStringFromSignedNumber:timeZone]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configHeartbeatInterval:(NSInteger)interval
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 300 || interval > 86400) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigHeartbeatIntervalOperation
                           cmd:@"0022"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:4]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configIndicatorSettings:(NSArray <NSNumber *>*)statusList
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidArray(statusList) || statusList.count != 11) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    //2字节按位下发，Bit0~Bit10依次对应设备状态、低电量、充电中、充满电、蓝牙广播、网络检测、定位中、定位成功、定位失败、Alert报警、SOS报警
    NSString *value = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigIndicatorSettingsOperation
                           cmd:@"0023"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configOffByButtonStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigOffByButtonOperation
                           cmd:@"0025"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configShutdownPayloadStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigShutdownPayloadStatusOperation
                           cmd:@"0026"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configThreeAxisWakeupConditions:(NSInteger)threshold
                                     duration:(NSInteger)duration
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    if (threshold < 1 || threshold > 20 || duration < 1 || duration > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *value = [NSString stringWithFormat:@"%@%@",
                       [MKBLEBaseSDKAdopter fetchHexValue:threshold byteLen:1],
                       [MKBLEBaseSDKAdopter fetchHexValue:duration byteLen:1]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigThreeAxisWakeupConditionsOperation
                           cmd:@"0028"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configThreeAxisMotionParameters:(NSInteger)threshold
                                     duration:(NSInteger)duration
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    if (threshold < 10 || threshold > 250 || duration < 1 || duration > 50) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *value = [NSString stringWithFormat:@"%@%@",
                       [MKBLEBaseSDKAdopter fetchHexValue:threshold byteLen:1],
                       [MKBLEBaseSDKAdopter fetchHexValue:duration byteLen:1]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigThreeAxisMotionParametersOperation
                           cmd:@"0029"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGPSPositioning:(mk_sb_gpsPositioningType)type
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGPSPositioningOperation
                           cmd:@"0802"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************设备控制************************************************

+ (void)sb_v2_powerOffWithSucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskPowerOffOperation
                           cmd:@"0000"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_restartDeviceWithSucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskRestartDeviceOperation
                           cmd:@"0001"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_factoryResetWithSucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskFactoryResetOperation
                           cmd:@"0002"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************电池管理************************************************

+ (void)sb_v2_clearBatteryDataWithSucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskBatteryResetOperation
                           cmd:@"0100"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerCondition1VoltageThreshold:(NSInteger)threshold
                                              sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    if (threshold < 44 || threshold > 64) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerCondition1VoltageOperation
                           cmd:@"010A"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:threshold byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerCondition1MinSampleInterval:(NSInteger)interval
                                               sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 1 || interval > 14400) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerCondition1IntervalOperation
                           cmd:@"010B"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerCondition1SampleTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 100) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerCondition1TimesOperation
                           cmd:@"010C"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerCondition2VoltageThreshold:(NSInteger)threshold
                                              sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    if (threshold < 44 || threshold > 64) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerCondition2VoltageOperation
                           cmd:@"010D"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:threshold byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerCondition2MinSampleInterval:(NSInteger)interval
                                               sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 1 || interval > 14400) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerCondition2IntervalOperation
                           cmd:@"010E"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerCondition2SampleTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 100) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerCondition2TimesOperation
                           cmd:@"010F"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerPrompt:(NSInteger)prompt
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    if (prompt < 0 || prompt > 5) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerPromptOperation
                           cmd:@"0104"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:prompt byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerPayloadStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerPayloadStatusOperation
                           cmd:@"0106"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAutoPowerOnStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAutoPowerOnOperation
                           cmd:@"0108"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerReportInterval:(NSInteger)interval
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 1 || interval > 255) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerReportIntervalOperation
                           cmd:@"0107"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************本地存储参数************************************************

+ (void)sb_v2_readNumberOfDaysStoredData:(NSInteger)days
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    if (days < 1 || days > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskReadNumberOfDaysStoredDataOperation
                           cmd:@"0900"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:days byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_clearAllDatasWithSucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskClearAllDatasOperation
                           cmd:@"0901"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_pauseSendLocalData:(BOOL)pause
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskPauseSendLocalDataOperation
                           cmd:@"0902"
                          data:(pause ? @"00" : @"01")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙广播参数************************************************

+ (void)sb_v2_configNeedPasswordStatus:(BOOL)need
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigNeedPasswordOperation
                           cmd:@"0200"
                          data:(need ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configPassword:(NSString *)password
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(password) || password.length != 8) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSMutableString *value = [NSMutableString string];
    for (NSInteger i = 0; i < password.length; i ++) {
        int asciiCode = [password characterAtIndex:i];
        NSString *tempString = [NSString stringWithFormat:@"%1lx",(unsigned long)asciiCode];
        if (tempString.length == 1) {
            tempString = [@"0" stringByAppendingString:tempString];
        }
        [value appendString:tempString];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigPasswordOperation
                           cmd:@"0201"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBroadcastTimeout:(NSInteger)timeout
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    if (timeout < 1 || timeout > 60) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigBroadcastTimeoutOperation
                           cmd:@"0202"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBeaconModeStatus:(BOOL)isOn
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigBeaconModeOperation
                           cmd:@"0203"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAdvInterval:(NSInteger)interval
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 1 || interval > 100) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAdvIntervalOperation
                           cmd:@"0204"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configTxPower:(NSInteger)txPower
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock {
    NSArray *supportList = @[@(-40),@(-20),@(-16),@(-12),@(-8),@(-4),@0,@2,@3,@4,@5,@6,@7,@8];
    if (![supportList containsObject:@(txPower)]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigTxPowerOperation
                           cmd:@"0205"
                          data:[MKBLEBaseSDKAdopter hexStringFromSignedNumber:txPower]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configDeviceName:(NSString *)deviceName
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    if (![deviceName isKindOfClass:NSString.class] || deviceName.length > 20) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSMutableString *value = [NSMutableString string];
    for (NSInteger i = 0; i < deviceName.length; i ++) {
        int asciiCode = [deviceName characterAtIndex:i];
        NSString *tempString = [NSString stringWithFormat:@"%1lx",(unsigned long)asciiCode];
        if (tempString.length == 1) {
            tempString = [@"0" stringByAppendingString:tempString];
        }
        [value appendString:tempString];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigDeviceNameOperation
                           cmd:@"0206"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************工作模式************************************************

+ (void)sb_v2_configWorkMode:(NSInteger)workMode
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    if (workMode < 0 || workMode > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigWorkModeOperation
                           cmd:@"0300"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:workMode byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************工作模式参数************************************************

+ (void)sb_v2_configStandbyModePosStrategy:(NSInteger)strategy
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigStandbyModePosStrategyOperation
                           cmd:@"0310"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configPeriodicModePosStrategy:(NSInteger)strategy
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigPeriodicModePosStrategyOperation
                           cmd:@"0320"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configPeriodicModeReportInterval:(NSInteger)value
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigPeriodicModeReportIntervalOperation
                           cmd:@"0321"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:value byteLen:4]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configTimingModePosStrategy:(NSInteger)strategy
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigTimingModePosStrategyOperation
                           cmd:@"0330"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configTimingModeTimePoint:(NSArray <mk_sb_timingModeReportingTimePointProtocol> *)pointList
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    NSMutableString *dataString = [NSMutableString string];
    for (NSInteger i = 0; i < pointList.count; i ++) {
        id <mk_sb_timingModeReportingTimePointProtocol> pointModel = pointList[i];
        NSInteger minuteOfDay = pointModel.hour * 60 + pointModel.minuteGear;
        if (minuteOfDay <= 0) {
            //0点0分按照协议用1440表示当天24:00:00
            minuteOfDay = 1440;
        }
        [dataString appendString:[MKBLEBaseSDKAdopter fetchHexValue:minuteOfDay byteLen:2]];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigTimingModeTimePointOperation
                           cmd:@"0331"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModePosStrategyOnStart:(NSInteger)posStrategyOnStart
                                         sucBlock:(void (^)(void))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModePosStrategyOnStartOperation
                           cmd:@"0342"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:posStrategyOnStart byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeNumberOfFixOnStart:(NSInteger)numberOfFixOnStart
                                         sucBlock:(void (^)(void))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeNumberOfFixOnStartOperation
                           cmd:@"0343"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:numberOfFixOnStart byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModePosStrategyInTrip:(NSInteger)posStrategyInTrip
                                        sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModePosStrategyInTripOperation
                           cmd:@"0352"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:posStrategyInTrip byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeReportIntervalInTrip:(NSInteger)reportIntervalInTrip
                                           sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeReportIntervalInTripOperation
                           cmd:@"0353"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:reportIntervalInTrip byteLen:4]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModePosStrategyOnEnd:(NSInteger)posStrategyOnEnd
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModePosStrategyOnEndOperation
                           cmd:@"0362"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:posStrategyOnEnd byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeReportIntervalOnEnd:(NSInteger)reportIntervalOnEnd
                                          sucBlock:(void (^)(void))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeReportIntervalOnEndOperation
                           cmd:@"0363"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:reportIntervalOnEnd byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeNumberOfFixOnEnd:(NSInteger)numberOfFixOnEnd
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeNumberOfFixOnEndOperation
                           cmd:@"0364"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:numberOfFixOnEnd byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeTripEndTimeout:(NSInteger)tripEndTimeout
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeTripEndTimeoutOperation
                           cmd:@"0365"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:tripEndTimeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModePosStrategyOnStationary:(NSInteger)posStrategyOnStationary
                                              sucBlock:(void (^)(void))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModePosStrategyOnStationaryOperation
                           cmd:@"0371"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:posStrategyOnStationary byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeReportIntervalOnStationary:(NSInteger)reportIntervalOnStationary
                                                 sucBlock:(void (^)(void))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeReportIntervalOnStationaryOperation
                           cmd:@"0372"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:reportIntervalOnStationary byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configTimeSegmentedModePosStrategy:(NSInteger)strategy
                                         sucBlock:(void (^)(void))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigTimeSegmentedModePosStrategyOperation
                           cmd:@"0380"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configTimeSegmentedModeTimePeriod:(NSArray <mk_sb_timeSegmentedModeTimePeriodProtocol> *)periodList
                                        sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    //每组8字节：起始时间(2字节)+结束时间(2字节)+上报间隔(4字节)
    NSMutableString *dataString = [NSMutableString string];
    for (NSInteger i = 0; i < periodList.count; i ++) {
        id <mk_sb_timeSegmentedModeTimePeriodProtocol> periodModel = periodList[i];
        NSInteger startMinuteOfDay = periodModel.startHour * 60 + periodModel.startMinuteGear;
        NSInteger endMinuteOfDay = periodModel.endHour * 60 + periodModel.endMinuteGear;
        [dataString appendString:[MKBLEBaseSDKAdopter fetchHexValue:startMinuteOfDay byteLen:2]];
        [dataString appendString:[MKBLEBaseSDKAdopter fetchHexValue:endMinuteOfDay byteLen:2]];
        [dataString appendString:[MKBLEBaseSDKAdopter fetchHexValue:periodModel.interval byteLen:4]];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigTimeSegmentedModeTimePeriodOperation
                           cmd:@"0381"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************Bluetooth Fix参数************************************************

+ (void)sb_v2_configScanningPHYType:(NSInteger)phy
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigScanningPHYTypeOperation
                           cmd:@"0400"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:phy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configRssiFilterValue:(NSInteger)value
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigRssiFilterValueOperation
                           cmd:@"0401"
                          data:[MKBLEBaseSDKAdopter hexStringFromSignedNumber:value]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configFilterRelationship:(NSInteger)relationship
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterRelationshipOperation
                           cmd:@"0402"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:relationship byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙过滤参数************************************************

+ (void)sb_v2_configFilterByMacPreciseMatch:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104100101" : @"ed0104100100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByMacPreciseMatchOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByMacReverseFilter:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104110101" : @"ed0104110100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByMacReverseFilterOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterMACAddressList:(NSArray <NSString *>*)macList
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (macList.count > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *macString = @"";
    if (MKValidArray(macList)) {
        for (NSString *mac in macList) {
            if ((mac.length % 2 != 0) || !MKValidStr(mac) || mac.length > 12 || ![MKBLEBaseSDKAdopter checkHexCharacter:mac]) {
                [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
                return;
            }
            NSString *tempLen = [MKBLEBaseSDKAdopter fetchHexValue:(mac.length / 2) byteLen:1];
            NSString *string = [tempLen stringByAppendingString:mac];
            macString = [macString stringByAppendingString:string];
        }
    }
    NSString *dataLen = [MKBLEBaseSDKAdopter fetchHexValue:(macString.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"ed010412%@%@",dataLen,macString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterMACAddressListOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByAdvNamePreciseMatch:(BOOL)isOn
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104180101" : @"ed0104180100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByAdvNamePreciseMatchOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByAdvNameReverseFilter:(BOOL)isOn
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104190101" : @"ed0104190100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByAdvNameReverseFilterOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBeaconStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104200101" : @"ed0104200100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBeaconStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBeaconMajorWithMinValue:(NSInteger)minValue
                                        maxValue:(NSInteger)maxValue
                                        sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    if (minValue < 0 || minValue > 65535 || maxValue < minValue || maxValue > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:minValue byteLen:2];
    NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:maxValue byteLen:2];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01042104",minString,maxString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBeaconMajorOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBeaconMinorWithMinValue:(NSInteger)minValue
                                        maxValue:(NSInteger)maxValue
                                        sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    if (minValue < 0 || minValue > 65535 || maxValue < minValue || maxValue > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:minValue byteLen:2];
    NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:maxValue byteLen:2];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01042204",minString,maxString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBeaconMinorOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBeaconUUID:(NSString *)uuid
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    if (uuid.length > 32) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    if (!uuid) {
        uuid = @"";
    }
    if (MKValidStr(uuid)) {
        if (![MKBLEBaseSDKAdopter checkHexCharacter:uuid] || uuid.length % 2 != 0) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
    }
    NSString *lenString = [MKBLEBaseSDKAdopter fetchHexValue:(uuid.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed010423",lenString,uuid];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBeaconUUIDOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByUIDStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104280101" : @"ed0104280100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByUIDStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByUIDNamespaceID:(NSString *)namespaceID
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    if (namespaceID.length > 20) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    if (!namespaceID) {
        namespaceID = @"";
    }
    if (MKValidStr(namespaceID)) {
        if (![MKBLEBaseSDKAdopter checkHexCharacter:namespaceID] || namespaceID.length % 2 != 0) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
    }
    NSString *lenString = [MKBLEBaseSDKAdopter fetchHexValue:(namespaceID.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed010429",lenString,namespaceID];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByUIDNamespaceIDOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByUIDInstanceID:(NSString *)instanceID
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    if (instanceID.length > 12) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    if (!instanceID) {
        instanceID = @"";
    }
    if (MKValidStr(instanceID)) {
        if (![MKBLEBaseSDKAdopter checkHexCharacter:instanceID] || instanceID.length % 2 != 0) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
    }
    NSString *lenString = [MKBLEBaseSDKAdopter fetchHexValue:(instanceID.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01042a",lenString,instanceID];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByUIDInstanceIDOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByURLStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104300101" : @"ed0104300100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByURLStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByURLContent:(NSString *)content
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    if (content.length > 100 || ![MKBLEBaseSDKAdopter asciiString:content]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    if (content.length == 0) {
        NSString *commandString = @"ed01043100";
        [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByURLContentOperation
                              commandString:commandString
                          sucBlock:sucBlock
                       failedBlock:failedBlock];
        return;
    }
    NSString *tempString = @"";
    for (NSInteger i = 0; i < content.length; i ++) {
        int asciiCode = [content characterAtIndex:i];
        tempString = [tempString stringByAppendingString:[NSString stringWithFormat:@"%1lx",(unsigned long)asciiCode]];
    }
    
    NSString *lenString = [MKBLEBaseSDKAdopter fetchHexValue:content.length byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed010431",lenString,tempString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByURLContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByTLMStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104380101" : @"ed0104380100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByTLMStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByTLMVersion:(mk_sb_filterByTLMVersion)version
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *versionString = @"00";
    if (version == mk_sb_filterByTLMVersion_0) {
        versionString = @"01";
    }else if (version == mk_sb_filterByTLMVersion_1) {
        versionString = @"02";
    }
    NSString *commandString = [NSString stringWithFormat:@"%@%@",@"ed01043901",versionString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByTLMVersionOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPBeaconStatus:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104400101" : @"ed0104400100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPBeaconStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPBeaconMajorWithMinValue:(NSInteger)minValue
                                           maxValue:(NSInteger)maxValue
                                           sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    if (minValue < 0 || minValue > 65535 || maxValue < minValue || maxValue > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:minValue byteLen:2];
    NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:maxValue byteLen:2];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01044104",minString,maxString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPBeaconMajorOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPBeaconMinorWithMinValue:(NSInteger)minValue
                                           maxValue:(NSInteger)maxValue
                                           sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    if (minValue < 0 || minValue > 65535 || maxValue < minValue || maxValue > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:minValue byteLen:2];
    NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:maxValue byteLen:2];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01044204",minString,maxString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPBeaconMinorOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPBeaconUUID:(NSString *)uuid
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (uuid.length > 32) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    if (!uuid) {
        uuid = @"";
    }
    if (MKValidStr(uuid)) {
        if (![MKBLEBaseSDKAdopter checkHexCharacter:uuid] || uuid.length % 2 != 0) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
    }
    NSString *lenString = [MKBLEBaseSDKAdopter fetchHexValue:(uuid.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed010443",lenString,uuid];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPBeaconUUIDOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPAccFilterStatus:(BOOL)isOn
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104500101" : @"ed0104500100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPAccFilterStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPTHFilterStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104580101" : @"ed0104580100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPTHFilterStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPDeviceInfoStatus:(BOOL)isOn
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104600101" : @"ed0104600100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPDeviceInfoStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPButtonStatus:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104680101" : @"ed0104680100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPButtonStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPButtonAlarmStatus:(BOOL)singlePress
                                  doublePress:(BOOL)doublePress
                                    longPress:(BOOL)longPress
                           abnormalInactivity:(BOOL)abnormalInactivity
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@%@%@",@"ed01046904",(singlePress ? @"01" : @"00"),(doublePress ? @"01" : @"00"),(longPress ? @"01" : @"00"),(abnormalInactivity ? @"01" : @"00")];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPButtonAlarmStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByBXPTagIDStatus:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104700101" : @"ed0104700100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByBXPTagIDStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configPreciseMatchTagIDStatus:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104710101" : @"ed0104710100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigPreciseMatchTagIDStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configReverseFilterTagIDStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104720101" : @"ed0104720100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigReverseFilterTagIDStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterBXPTagIDList:(NSArray <NSString *>*)tagIDList
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    if (tagIDList.count > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *tagIDString = @"";
    if (MKValidArray(tagIDList)) {
        for (NSString *tagID in tagIDList) {
            if ((tagID.length % 2 != 0) || !MKValidStr(tagID) || tagID.length > 12 || ![MKBLEBaseSDKAdopter checkHexCharacter:tagID]) {
                [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
                return;
            }
            NSString *tempLen = [MKBLEBaseSDKAdopter fetchHexValue:(tagID.length / 2) byteLen:1];
            NSString *string = [tempLen stringByAppendingString:tagID];
            tagIDString = [tagIDString stringByAppendingString:string];
        }
    }
    NSString *dataLen = [MKBLEBaseSDKAdopter fetchHexValue:(tagIDString.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"ed010473%@%@",dataLen,tagIDString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterBXPTagIDListOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByTofStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104780101" : @"ed0104780100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByTofStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterBXPTofList:(NSArray <NSString *>*)codeList
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (codeList.count > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *codeString = @"";
    if (MKValidArray(codeList)) {
        for (NSString *code in codeList) {
            if ((code.length % 2 != 0) || !MKValidStr(code) || code.length > 4 || ![MKBLEBaseSDKAdopter checkHexCharacter:code]) {
                [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
                return;
            }
            NSString *tempLen = [MKBLEBaseSDKAdopter fetchHexValue:(code.length / 2) byteLen:1];
            NSString *string = [tempLen stringByAppendingString:code];
            codeString = [codeString stringByAppendingString:string];
        }
    }
    NSString *dataLen = [MKBLEBaseSDKAdopter fetchHexValue:(codeString.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"ed010479%@%@",dataLen,codeString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterBXPTofListOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104800101" : @"ed0104800100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirDetectionStatus:(mk_sb_detectionStatus)status
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *valueString = [MKBLEBaseSDKAdopter fetchHexValue:status byteLen:1];
    NSString *commandString = [@"ed01048101" stringByAppendingString:valueString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirDetectionStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirSensorSensitivity:(mk_sb_sensorSensitivity)sensitivity
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *valueString = [MKBLEBaseSDKAdopter fetchHexValue:sensitivity byteLen:1];
    NSString *commandString = [@"ed01048201" stringByAppendingString:valueString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirSensorSensitivityOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirDoorStatus:(mk_sb_doorStatus)status
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *valueString = [MKBLEBaseSDKAdopter fetchHexValue:status byteLen:1];
    NSString *commandString = [@"ed01048301" stringByAppendingString:valueString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirDoorStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirDelayResponseStatus:(mk_sb_delayResponseStatus)status
                                       sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *valueString = [MKBLEBaseSDKAdopter fetchHexValue:status byteLen:1];
    NSString *commandString = [@"ed01048401" stringByAppendingString:valueString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirDelayResponseStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirMajorMinValue:(NSInteger)minValue
                                 maxValue:(NSInteger)maxValue
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    if (minValue < 0 || minValue > 65535 || maxValue < minValue || maxValue > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:minValue byteLen:2];
    NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:maxValue byteLen:2];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01048504",minString,maxString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirMajorOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByPirMinorMinValue:(NSInteger)minValue
                                 maxValue:(NSInteger)maxValue
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    if (minValue < 0 || minValue > 65535 || maxValue < minValue || maxValue > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:minValue byteLen:2];
    NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:maxValue byteLen:2];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed01048604",minString,maxString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByPirMinorOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByNanoBeaconStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104900101" : @"ed0104900100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByNanoBeaconStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByNanoBeaconAdvType:(mk_sb_nanoBeaconAdvType)type
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *valueString = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *commandString = [@"ed01049101" stringByAppendingString:valueString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByNanoBeaconAdvTypeOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByNanoBeaconTriggerStatus:(mk_sb_nanoBeaconTriggerStatus)status
                                        sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *valueString = [MKBLEBaseSDKAdopter fetchHexValue:status byteLen:1];
    NSString *commandString = [@"ed01049201" stringByAppendingString:valueString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByNanoBeaconTriggerStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBeaconContent:(id <mk_sb_beaconContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBeaconContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d001" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBeaconContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configUIDContent:(id <mk_sb_uidContentProtocol>)protocol
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchUIDContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d101" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigUIDContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configURLContent:(id <mk_sb_urlContentProtocol>)protocol
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchURLContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d201" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigURLContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configTLMContent:(id <mk_sb_tlmContentProtocol>)protocol
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchTLMContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d301" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigTLMContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPACCContent:(id <mk_sb_bxpACCContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPACCContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d401" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPACCContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPTHContent:(id <mk_sb_bxpTHContentProtocol>)protocol
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPTHContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d501" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPTHContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPDeviceInfoContent:(id <mk_sb_bxpDeviceInfoContentProtocol>)protocol
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPDeviceInfoContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d601" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPDeviceInfoContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPTagContent:(id <mk_sb_bxpTagContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPTagContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d702" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPTagContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPTofContent:(id <mk_sb_bxpTofContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPTofContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104d901" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPTofContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPPirContent:(id <mk_sb_bxpPirContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPPirContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104da02" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPPirContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPBeaconContent:(id <mk_sb_bxpBeaconContentProtocol>)protocol
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPBeaconContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104db01" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPBeaconContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configBXPButtonContent:(id <mk_sb_bxpButtonContentProtocol>)protocol
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchBXPButtonContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104dc02" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBXPButtonContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configNanoBeaconContent:(id <mk_sb_nanoBeaconProtocol>)protocol
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKSBSDKDataAdopter fetchNanoBeaconContentString:protocol];
    if (!MKValidStr(value)) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *commandString = [@"ed0104dd01" stringByAppendingString:value];
    [self configDataWithTaskID:mk_sb_v2_taskConfigNanoBeaconContentOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configOtherBlockOptions:(NSArray <mk_sb_otherTypeBlockDataProtocol>*)options
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    if (!options || ![options isKindOfClass:NSArray.class] || options.count > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *string = @"";
    for (NSInteger i = 0; i < options.count; i ++) {
        id <mk_sb_otherTypeBlockDataProtocol>protocol = options[i];
        if (![MKSBSDKDataAdopter isConfirmOtherBlockProtocol:protocol]) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
        NSString *dataType = protocol.dataType;
        NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:protocol.minIndex byteLen:1];
        NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:protocol.maxIndex byteLen:1];
        string = [NSString stringWithFormat:@"%@%@%@%@",string,dataType,minString,maxString];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigOtherBlockOptionsOperation
                           cmd:@"04ef"
                          data:string
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByOtherStatus:(BOOL)isOn
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = (isOn ? @"ed0104f80101" : @"ed0104f80100");
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByOtherStatusOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByOtherRelationship:(mk_sb_filterByOther)relationship
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *type = [MKSBSDKDataAdopter parseOtherRelationshipToCmd:relationship];
    NSString *commandString = [@"ed0104f901" stringByAppendingString:type];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByOtherRelationshipOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_configFilterByOtherConditions:(NSArray <mk_sb_BLEFilterRawDataProtocol>*)conditions
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    if (!conditions || ![conditions isKindOfClass:NSArray.class] || conditions.count > 3) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *dataContent = @"";
    for (id <mk_sb_BLEFilterRawDataProtocol>protocol in conditions) {
        if (![MKSBSDKDataAdopter isConfirmRawFilterProtocol:protocol]) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
        NSString *start = [MKBLEBaseSDKAdopter fetchHexValue:protocol.minIndex byteLen:1];
        NSString *end = [MKBLEBaseSDKAdopter fetchHexValue:protocol.maxIndex byteLen:1];
        NSString *content = [NSString stringWithFormat:@"%@%@%@%@",protocol.dataType,start,end,protocol.rawData];
        NSString *tempLenString = [MKBLEBaseSDKAdopter fetchHexValue:(content.length / 2) byteLen:1];
        dataContent = [dataContent stringByAppendingString:[tempLenString stringByAppendingString:content]];
    }
    NSString *lenString = [MKBLEBaseSDKAdopter fetchHexValue:(dataContent.length / 2) byteLen:1];
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed0104fa",lenString,dataContent];
    [self configDataWithTaskID:mk_sb_v2_taskConfigFilterByOtherConditionsOperation
                          commandString:commandString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************设备lorawan信息设置************************************************

+ (void)sb_v2_configFilterAdvNameList:(NSArray <NSString *>*)nameList
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    if (nameList.count > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    if (!MKValidArray(nameList)) {
        //无列表
        NSString *commandString = @"ee01041a010000";
        [self configDataWithTaskID:mk_sb_v2_taskConfigFilterAdvNameListOperation
                      commandString:commandString
                          sucBlock:sucBlock
                       failedBlock:failedBlock];
        return;
    }
    NSString *nameString = @"";
    if (MKValidArray(nameList)) {
        for (NSString *name in nameList) {
            if (!MKValidStr(name) || name.length > 20 || ![MKBLEBaseSDKAdopter asciiString:name]) {
                [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
                return;
            }
            NSString *nameAscii = @"";
            for (NSInteger i = 0; i < name.length; i ++) {
                int asciiCode = [name characterAtIndex:i];
                nameAscii = [nameAscii stringByAppendingString:[NSString stringWithFormat:@"%1lx",(unsigned long)asciiCode]];
            }
            NSString *tempLen = [MKBLEBaseSDKAdopter fetchHexValue:(nameAscii.length / 2) byteLen:1];
            NSString *string = [tempLen stringByAppendingString:nameAscii];
            nameString = [nameString stringByAppendingString:string];
        }
    }
    NSInteger totalLen = nameString.length / 2;
    NSInteger totalNum = (totalLen / maxDataLen);
    if (totalLen % maxDataLen != 0) {
        totalNum ++;
    }
    NSMutableArray *commandList = [NSMutableArray array];
    for (NSInteger i = 0; i < totalNum; i ++) {
        NSString *tempString = @"";
        if (i == totalNum - 1) {
            //最后一帧
            tempString = [nameString substringFromIndex:(i * 2 * maxDataLen)];
        }else {
            tempString = [nameString substringWithRange:NSMakeRange(i * 2 * maxDataLen, 2 * maxDataLen)];
        }
        [commandList addObject:tempString];
    }
    NSString *totalNumberHex = [MKBLEBaseSDKAdopter fetchHexValue:totalNum byteLen:1];
    
    __block NSInteger commandIndex = 0;
    dispatch_queue_t dataQueue = dispatch_queue_create("filterNameListQueue", DISPATCH_QUEUE_SERIAL);
    dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dataQueue);
    //当2s内没有接收到新的数据的时候，也认为是接受超时
    dispatch_source_set_timer(timer, dispatch_walltime(NULL, 0), 0.05 * NSEC_PER_SEC, 0);
    dispatch_source_set_event_handler(timer, ^{
        if (commandIndex >= commandList.count) {
            //停止
            dispatch_cancel(timer);
            MKSBOperation *operation = [[MKSBOperation alloc] initOperationWithID:mk_sb_v2_taskConfigFilterAdvNameListOperation commandBlock:^{
                
            } completeBlock:^(NSError * _Nullable error, id  _Nullable returnData) {
                BOOL success = [returnData[@"success"] boolValue];
                if (!success) {
                    [MKBLEBaseSDKAdopter operationSetParamsErrorBlock:failedBlock];
                    return ;
                }
                if (sucBlock) {
                    sucBlock();
                }
            }];
            operation.protocolVersion = mk_sb_protocolVersion_v2;
            [[MKSBCentralManager shared] addOperation:operation];
            return;
        }
        NSString *tempCommandString = commandList[commandIndex];
        NSString *indexHex = [MKBLEBaseSDKAdopter fetchHexValue:commandIndex byteLen:1];
        NSString *totalLenHex = [MKBLEBaseSDKAdopter fetchHexValue:(tempCommandString.length / 2) byteLen:1];
        NSString *commandString = [NSString stringWithFormat:@"%@%@%@%@%@",@"ee01041a",totalNumberHex,indexHex,totalLenHex,tempCommandString];
        [[MKBLEBaseCentralManager shared] sendDataToPeripheral:commandString characteristic:peripheral.sb_custom type:CBCharacteristicWriteWithResponse];
        commandIndex ++;
    });
    dispatch_resume(timer);
}

#pragma mark ****************************************上报内容选择************************************************


#pragma mark ****************************************LoRa参数************************************************

+ (void)sb_v2_configLorawanRegion:(NSInteger)currentRegion
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanRegionOperation
                           cmd:@"0501"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:currentRegion byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanModem:(NSInteger)modem
                         sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanModemOperation
                           cmd:@"0502"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:modem byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanDEVEUI:(NSString *)devEUI
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(devEUI) || devEUI.length != 16 || ![MKBLEBaseSDKAdopter checkHexCharacter:devEUI]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanDEVEUIOperation
                           cmd:@"0503"
                          data:devEUI
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanAPPEUI:(NSString *)appEUI
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(appEUI) || appEUI.length != 16 || ![MKBLEBaseSDKAdopter checkHexCharacter:appEUI]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanAPPEUIOperation
                           cmd:@"0504"
                          data:appEUI
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanAPPKEY:(NSString *)appKey
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(appKey) || appKey.length != 32 || ![MKBLEBaseSDKAdopter checkHexCharacter:appKey]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanAPPKEYOperation
                           cmd:@"0505"
                          data:appKey
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanDEVADDR:(NSString *)devAddr
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(devAddr) || devAddr.length != 8 || ![MKBLEBaseSDKAdopter checkHexCharacter:devAddr]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanDEVADDROperation
                           cmd:@"0506"
                          data:devAddr
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanAPPSKEY:(NSString *)appSKey
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(appSKey) || appSKey.length != 32 || ![MKBLEBaseSDKAdopter checkHexCharacter:appSKey]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanAPPSKEYOperation
                           cmd:@"0507"
                          data:appSKey
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanNWKSKEY:(NSString *)nwkSKey
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    if (!MKValidStr(nwkSKey) || nwkSKey.length != 32 || ![MKBLEBaseSDKAdopter checkHexCharacter:nwkSKey]) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanNWKSKEYOperation
                           cmd:@"0508"
                          data:nwkSKey
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanADRACKLimit:(NSInteger)ackLimit
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanADRACKLimitOperation
                           cmd:@"050A"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:ackLimit byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanADRACKDelay:(NSInteger)ackDelay
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanADRACKDelayOperation
                           cmd:@"050B"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:ackDelay byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanCH:(NSInteger)chl
                          chh:(NSInteger)chh
                     sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    //第一字节为范围低值，第二字节为范围高值
    NSString *dataString = [NSString stringWithFormat:@"%@%@",
                            [MKBLEBaseSDKAdopter fetchHexValue:chl byteLen:1],
                            [MKBLEBaseSDKAdopter fetchHexValue:chh byteLen:1]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanCHOperation
                           cmd:@"0520"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanJoinDR:(NSInteger)join
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanJoinDROperation
                           cmd:@"0521"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:join byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanUplinkStrategy:(BOOL)adrIsOn
                            transmissions:(NSInteger)transmissions
                                      DRL:(NSInteger)DRL
                                      DRH:(NSInteger)DRH
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    //BYTE1:ADR开关，BYTE2:发送次数(1/2)，BYTE3~BYTE4:DR范围(BYTE3为小值)
    NSString *dataString = [NSString stringWithFormat:@"%@%@%@%@",
                            [MKBLEBaseSDKAdopter fetchHexValue:(adrIsOn ? 1 : 0) byteLen:1],
                            [MKBLEBaseSDKAdopter fetchHexValue:(transmissions + 1) byteLen:1],
                            [MKBLEBaseSDKAdopter fetchHexValue:DRL byteLen:1],
                            [MKBLEBaseSDKAdopter fetchHexValue:DRH byteLen:1]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanUplinkStrategyOperation
                           cmd:@"0522"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanDutyCycle:(BOOL)dutyIsOn
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanDutyCycleOperation
                           cmd:@"0523"
                          data:(dutyIsOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanTimeSyncInterval:(NSInteger)timeSyncInterval
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanTimeSyncIntervalOperation
                           cmd:@"0540"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeSyncInterval byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLorawanNetworkCheckInterval:(NSInteger)checkInterval
                                        sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLorawanNetworkCheckIntervalOperation
                           cmd:@"0541"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:checkInterval byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************报警与辅助功能************************************************

+ (void)sb_v2_configDownlinkPosStrategy:(NSInteger)positioningStrategy
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigDownlinkPosStrategyOperation
                           cmd:@"0600"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:positioningStrategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlarmType:(NSInteger)alarmType
                      sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlarmTypeOperation
                           cmd:@"0660"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:alarmType byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configManDownStatus:(BOOL)detection
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigManDownStatusOperation
                           cmd:@"0670"
                          data:(detection ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configManDownTimeout:(NSInteger)timeout
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigManDownTimeoutOperation
                           cmd:@"0671"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configManDownPosStrategy:(NSInteger)strategy
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigManDownPosStrategyOperation
                           cmd:@"0672"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configManDownReportInterval:(NSInteger)interval
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigManDownReportIntervalOperation
                           cmd:@"0673"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configManDownStartEvent:(BOOL)start
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigManDownStartEventOperation
                           cmd:@"0674"
                          data:(start ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configManDownEndEvent:(BOOL)end
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigManDownEndEventOperation
                           cmd:@"0675"
                          data:(end ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertTriggerMode:(NSInteger)mode
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertTriggerModeOperation
                           cmd:@"0680"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:mode byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertPosStrategy:(NSInteger)strategy
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertPosStrategyOperation
                           cmd:@"0682"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertStartEvent:(BOOL)start
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertStartEventOperation
                           cmd:@"0684"
                          data:(start ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertEndEvent:(BOOL)end
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertEndEventOperation
                           cmd:@"0685"
                          data:(end ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosTriggerMode:(NSInteger)mode
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosTriggerModeOperation
                           cmd:@"0690"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:mode byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosPosStrategy:(NSInteger)strategy
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosPosStrategyOperation
                           cmd:@"0692"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosReportInterval:(NSInteger)interval
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosReportIntervalOperation
                           cmd:@"0693"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosStartEvent:(BOOL)start
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosStartEventOperation
                           cmd:@"0694"
                          data:(start ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosEndEvent:(BOOL)end
                        sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosEndEventOperation
                           cmd:@"0695"
                          data:(end ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlarmPriority:(NSInteger)priority
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (priority < 0 || priority > 2) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlarmPriorityOperation
                           cmd:@"067F"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:priority byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertReportInterval:(NSInteger)interval
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 10 || interval > 600) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertReportIntervalOperation
                           cmd:@"0683"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertEndMethod:(NSInteger)method
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    if (method < 0 || method > 2) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertEndMethodOperation
                           cmd:@"0686"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:method byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertFixCount:(NSInteger)count
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (count < 1 || count > 255) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertFixCountOperation
                           cmd:@"0687"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:count byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertFixIntervalByCount:(NSInteger)interval
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 10 || interval > 600) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertFixIntervalByCountOperation
                           cmd:@"0688"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertTimeoutByDuration:(NSInteger)timeout
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    if (timeout < 10 || timeout > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertTimeoutByDurationOperation
                           cmd:@"0689"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertFixIntervalByDuration:(NSInteger)interval
                                      sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 10 || interval > 600) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertFixIntervalByDurationOperation
                           cmd:@"068A"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertBuzzer:(NSInteger)buzzer
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    if (buzzer < 0 || buzzer > 2) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertBuzzerOperation
                           cmd:@"068B"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:buzzer byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configAlertMotorIntensity:(NSInteger)intensity
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    if (intensity < 0 || intensity > 100) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertMotorIntensityOperation
                           cmd:@"068C"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:intensity byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosEndMethod:(NSInteger)method
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock {
    if (method < 0 || method > 2) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosEndMethodOperation
                           cmd:@"0696"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:method byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosFixCount:(NSInteger)count
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    if (count < 1 || count > 255) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosFixCountOperation
                           cmd:@"0697"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:count byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosFixIntervalByCount:(NSInteger)interval
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 10 || interval > 600) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosFixIntervalByCountOperation
                           cmd:@"0698"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosTimeoutByDuration:(NSInteger)timeout
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    if (timeout < 10 || timeout > 65535) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosTimeoutByDurationOperation
                           cmd:@"0699"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosFixIntervalByDuration:(NSInteger)interval
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    if (interval < 10 || interval > 600) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosFixIntervalByDurationOperation
                           cmd:@"069A"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosBuzzer:(NSInteger)buzzer
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock {
    if (buzzer < 0 || buzzer > 2) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosBuzzerOperation
                           cmd:@"069B"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:buzzer byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosMotorIntensity:(NSInteger)intensity
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    if (intensity < 0 || intensity > 100) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosMotorIntensityOperation
                           cmd:@"069C"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:intensity byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙网关************************************************

+ (void)sb_v2_configGatewayStrategy:(NSInteger)strategy
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayStrategyOperation
                           cmd:@"0701"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:strategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayDuplicateFilter:(NSInteger)filter
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayDuplicateFilterOperation
                           cmd:@"0702"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:filter byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayRetainStrategy:(NSInteger)retainStrategy
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayRetainStrategyOperation
                           cmd:@"0703"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:retainStrategy byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayMaxReportLength:(NSInteger)maxLength
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayMaxReportLengthOperation
                           cmd:@"0704"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:maxLength byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPSeparateReport:(NSInteger)value
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPSeparateReportOperation
                           cmd:@"0705"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:value byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayTimingScanDuration:(NSInteger)duration
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayTimingScanDurationOperation
                           cmd:@"0710"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:duration byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayTimingScanTimePoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self gatewayTimePointHexStringWithPointList:pointList];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayTimingScanTimePointOperation
                           cmd:@"0711"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayPeriodicScanParams:(NSInteger)duration
                                     interval:(NSInteger)interval
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [NSString stringWithFormat:@"%@%@",
                            [MKBLEBaseSDKAdopter fetchHexValue:duration byteLen:2],
                            [MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayPeriodicScanParamsOperation
                           cmd:@"0718"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayScanAlwaysReportInterval:(NSInteger)interval
                                            sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayScanAlwaysReportIntervalOperation
                           cmd:@"0720"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayPeriodicScanReportParams:(NSInteger)scanDuration
                                       scanInterval:(NSInteger)scanInterval
                                     reportInterval:(NSInteger)reportInterval
                                           sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [NSString stringWithFormat:@"%@%@%@",
                            [MKBLEBaseSDKAdopter fetchHexValue:scanDuration byteLen:2],
                            [MKBLEBaseSDKAdopter fetchHexValue:scanInterval byteLen:2],
                            [MKBLEBaseSDKAdopter fetchHexValue:reportInterval byteLen:2]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayPeriodicScanReportParamsOperation
                           cmd:@"0728"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayScanAlwaysReportTimePoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                             sucBlock:(void (^)(void))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self gatewayTimePointHexStringWithPointList:pointList];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayScanAlwaysReportTimePointOperation
                           cmd:@"0730"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayTimingScanReportDuration:(NSInteger)duration
                                            sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayTimingScanReportDurationOperation
                           cmd:@"0738"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:duration byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayTimingScanReportScanPoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                             sucBlock:(void (^)(void))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self gatewayTimePointHexStringWithPointList:pointList];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayTimingScanReportScanPointOperation
                           cmd:@"0739"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayTimingScanReportReportPoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                               sucBlock:(void (^)(void))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self gatewayTimePointHexStringWithPointList:pointList];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayTimingScanReportReportPointOperation
                           cmd:@"073A"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayPeriodicScanReportScanParams:(NSInteger)duration
                                               interval:(NSInteger)interval
                                               sucBlock:(void (^)(void))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [NSString stringWithFormat:@"%@%@",
                            [MKBLEBaseSDKAdopter fetchHexValue:duration byteLen:2],
                            [MKBLEBaseSDKAdopter fetchHexValue:interval byteLen:2]];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayPeriodicScanReportScanParamsOperation
                           cmd:@"0740"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayPeriodicScanReportReportPoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                                 sucBlock:(void (^)(void))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self gatewayTimePointHexStringWithPointList:pointList];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayPeriodicScanReportReportPointOperation
                           cmd:@"0741"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBeaconContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBeaconContentOperation
                           cmd:@"0750"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayUIDContent:(NSArray <NSNumber *> *)statusList
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:1];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayUIDContentOperation
                           cmd:@"0751"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayURLContent:(NSArray <NSNumber *> *)statusList
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:1];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayURLContentOperation
                           cmd:@"0752"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayTLMContent:(NSArray <NSNumber *> *)statusList
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayTLMContentOperation
                           cmd:@"0753"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPAccContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPAccContentOperation
                           cmd:@"0754"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPTHContent:(NSArray <NSNumber *> *)statusList
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPTHContentOperation
                           cmd:@"0755"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPInfoContent:(NSArray <NSNumber *> *)statusList
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPInfoContentOperation
                           cmd:@"0756"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPTagContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPTagContentOperation
                           cmd:@"0757"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPTofContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPTofContentOperation
                           cmd:@"0759"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPPirContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPPirContentOperation
                           cmd:@"075A"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPBeaconContent:(NSArray <NSNumber *> *)statusList
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPBeaconContentOperation
                           cmd:@"075B"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayBXPButtonContent:(NSArray <NSNumber *> *)statusList
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:3];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayBXPButtonContentOperation
                           cmd:@"075C"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayNanoBeaconContent:(NSArray <NSNumber *> *)statusList
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:2];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayNanoBeaconContentOperation
                           cmd:@"075D"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayOtherTypeContent:(NSArray <NSNumber *> *)statusList
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [self bitListHexStringWithStatusList:statusList byteLen:1];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayOtherTypeContentOperation
                           cmd:@"0770"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayOtherBlockOptions:(NSArray <mk_sb_otherTypeBlockDataProtocol>*)options
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    if (!options || ![options isKindOfClass:NSArray.class] || options.count > 10) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *string = @"";
    for (NSInteger i = 0; i < options.count; i ++) {
        id <mk_sb_otherTypeBlockDataProtocol>protocol = options[i];
        if (![MKSBSDKDataAdopter isConfirmOtherBlockProtocol:protocol]) {
            [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
            return;
        }
        NSString *dataType = protocol.dataType;
        NSString *minString = [MKBLEBaseSDKAdopter fetchHexValue:protocol.minIndex byteLen:1];
        NSString *maxString = [MKBLEBaseSDKAdopter fetchHexValue:protocol.maxIndex byteLen:1];
        string = [NSString stringWithFormat:@"%@%@%@%@",string,dataType,minString,maxString];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayOtherBlockOptionsOperation
                           cmd:@"0771"
                          data:string
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************定位参数************************************************

+ (void)sb_v2_configOfflineFixStatus:(BOOL)offline
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigOfflineFixStatusOperation
                           cmd:@"0800"
                          data:(offline ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLCGpsExtrmeModeStatus:(BOOL)extrmeMode
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLCGpsExtrmeModeStatusOperation
                           cmd:@"0801"
                          data:(extrmeMode ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configOutdoorBLEReportInterval:(NSInteger)bleInterval
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigOutdoorBLEReportIntervalOperation
                           cmd:@"0808"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:bleInterval byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configOutdoorGPSReportInterval:(NSInteger)gpsInterval
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigOutdoorGPSReportIntervalOperation
                           cmd:@"0809"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:gpsInterval byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configWifiFixMechanism:(NSInteger)mechanism
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigWifiFixMechanismOperation
                           cmd:@"0810"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:mechanism byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configWifiPositioningTimeout:(NSInteger)timeout
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigWifiPositioningTimeoutOperation
                           cmd:@"0811"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configWifiNumberOfBSSID:(NSInteger)number
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigWifiNumberOfBSSIDOperation
                           cmd:@"0812"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:number byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configWifiDataType:(NSInteger)dataType
                         sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigWifiDataTypeOperation
                           cmd:@"0813"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:dataType byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBluetoothFixMechanism:(NSInteger)priority
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigBluetoothFixMechanismOperation
                           cmd:@"0820"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:priority byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBlePositioningTimeout:(NSInteger)timeout
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigBlePositioningTimeoutOperation
                           cmd:@"0821"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBlePositioningNumberOfMac:(NSInteger)number
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigBlePositioningNumberOfMacOperation
                           cmd:@"0822"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:number byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBeaconVoltageReportStatus:(BOOL)isOn
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigBeaconVoltageReportStatusOperation
                           cmd:@"0823"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLCPDOP:(NSInteger)pdop
                   sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLCPDOPOperation
                           cmd:@"0831"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:pdop byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLCGNSSStatelliteDataReportStatus:(BOOL)isOn
                                          sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLCGNSSStatelliteDataReportStatusOperation
                           cmd:@"0833"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLCAltitudeReportStatus:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLCAltitudeReportStatusOperation
                           cmd:@"0834"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLCPositioningTimeout:(NSInteger)timeout
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLCPositioningTimeoutOperation
                           cmd:@"0843"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:2]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLCFineFixTimeout:(NSInteger)timeout
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLCFineFixTimeoutOperation
                           cmd:@"0844"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRGPSDataType:(NSInteger)dataType
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRGPSDataTypeOperation
                           cmd:@"0860"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:dataType byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRPositioningTimeout:(NSInteger)timeout
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRPositioningTimeoutOperation
                           cmd:@"0861"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:timeout byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRStatelliteThreshold:(NSInteger)threshold
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRStatelliteThresholdOperation
                           cmd:@"0862"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:threshold byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRPositioningSystem:(NSInteger)postionSystem
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRPositioningSystemOperation
                           cmd:@"0863"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:postionSystem byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRAutonomousAiding:(BOOL)aiding
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    //0:辅助定位 1:自动扫描定位
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRAutonomousAidingOperation
                           cmd:@"0864"
                          data:(aiding ? @"00" : @"01")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRLatitudeLongitude:(NSInteger)latitude
                              longitude:(NSInteger)longitude
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *latitudeString = [NSString stringWithFormat:@"%08x", (unsigned int)latitude];
    NSString *longitudeString = [NSString stringWithFormat:@"%08x", (unsigned int)longitude];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",latitudeString,longitudeString];
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRLatitudeLongitudeOperation
                           cmd:@"0865"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLRNotifyOnEphemerisStatus:(BOOL)start
                                          end:(BOOL)end
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = [NSString stringWithFormat:@"%@%@",(start ? @"01" : @"00"),(end ? @"01" : @"00")];
    [self configDataWithTaskID:mk_sb_v2_taskConfigLRNotifyOnEphemerisStatusOperation
                           cmd:@"0866"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙网关过滤************************************************

+ (void)sb_v2_configGatewayRssiFilter:(NSInteger)rssi
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayRssiFilterOperation
                           cmd:@"0B01"
                          data:[MKBLEBaseSDKAdopter hexStringFromSignedNumber:rssi]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayFilterRelationship:(NSInteger)relationship
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayFilterRelationshipOperation
                           cmd:@"0B02"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:relationship byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayDeviceTypeFilter:(NSArray <NSNumber *> *)statusList
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    //14种设备类型，每项下发1字节
    NSMutableString *dataString = [NSMutableString string];
    for (NSNumber *status in statusList) {
        [dataString appendString:([status boolValue] ? @"01" : @"00")];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayDeviceTypeFilterOperation
                           cmd:@"0B03"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************工作模式事件开关************************************************

+ (void)sb_v2_configMotionModeStartEvent:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeStartEventOperation
                           cmd:@"0340"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeFixOnStart:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeFixOnStartOperation
                           cmd:@"0341"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeTripEvent:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeTripEventOperation
                           cmd:@"0350"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeFixInTrip:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeFixInTripOperation
                           cmd:@"0351"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeEndEvent:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeEndEventOperation
                           cmd:@"0360"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeFixOnEnd:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeFixOnEndOperation
                           cmd:@"0361"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configMotionModeFixOnStationary:(BOOL)isOn
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigMotionModeFixOnStationaryOperation
                           cmd:@"0370"
                          data:(isOn ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************报警退出时长************************************************

+ (void)sb_v2_configAlertExitTime:(NSInteger)exitTime
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigAlertExitTimeOperation
                           cmd:@"0681"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:exitTime byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configSosExitTime:(NSInteger)exitTime
                        sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigSosExitTimeOperation
                           cmd:@"0691"
                          data:[MKBLEBaseSDKAdopter fetchHexValue:exitTime byteLen:1]
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark ****************************************消息类型上行配置************************************************

+ (void)sb_v2_configDeviceInfoPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigDeviceInfoPayloadConfigOperation
                           cmd:@"0550"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configHeartbeatPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigHeartbeatPayloadConfigOperation
                           cmd:@"0551"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLowPowerPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigLowPowerPayloadConfigOperation
                           cmd:@"0552"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configShutdownPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigShutdownPayloadConfigOperation
                           cmd:@"0553"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configEventPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigEventPayloadConfigOperation
                           cmd:@"0554"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configPositioningPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigPositioningPayloadConfigOperation
                           cmd:@"0555"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configBatteryPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigBatteryPayloadConfigOperation
                           cmd:@"0556"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configLocalStoragePayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigLocalStoragePayloadConfigOperation
                           cmd:@"055A"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGPSLimitPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGPSLimitPayloadConfigOperation
                           cmd:@"055B"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configGatewayPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigGatewayPayloadConfigOperation
                           cmd:@"055C"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}
+ (void)sb_v2_configProductConfigPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (times < 1 || times > 4) {
        [MKBLEBaseSDKAdopter operationParamsErrorBlock:failedBlock];
        return;
    }
    NSString *typeValue = [MKBLEBaseSDKAdopter fetchHexValue:type byteLen:1];
    NSString *timeValue = [MKBLEBaseSDKAdopter fetchHexValue:times byteLen:1];
    NSString *dataString = [NSString stringWithFormat:@"%@%@",typeValue,timeValue];
    [self configDataWithTaskID:mk_sb_v2_taskConfigProductConfigPayloadConfigOperation
                           cmd:@"055D"
                          data:dataString
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

#pragma mark - private method

+ (void)configDataWithTaskID:(mk_sb_taskOperationID)taskID
                         cmd:(NSString *)cmd
                        data:(NSString *)data
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *dataString = (MKValidStr(data) ? data : @"");
    NSString *lenString = [NSString stringWithFormat:@"%02lx",(unsigned long)(dataString.length / 2)];
    NSString *commandString = [NSString stringWithFormat:@"ed01%@%@%@",cmd,lenString,dataString];
    [centralManager addV2TaskWithTaskID:taskID
                         characteristic:peripheral.sb_custom
                            commandData:commandString
                           successBlock:^(id returnData) {
        if (sucBlock) {
            sucBlock();
        }
    } failureBlock:failedBlock];
}
+ (void)configDataWithTaskID:(mk_sb_taskOperationID)taskID
                 commandString:(NSString *)commandString
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addV2TaskWithTaskID:taskID
                         characteristic:peripheral.sb_custom
                            commandData:commandString
                           successBlock:^(id returnData) {
        if (sucBlock) {
            sucBlock();
        }
    } failureBlock:failedBlock];
}

+ (NSString *)bitListHexStringWithStatusList:(NSArray <NSNumber *> *)statusList byteLen:(NSInteger)byteLen {
    NSMutableString *value = [NSMutableString string];
    for (NSInteger i = 0; i < byteLen; i ++) {
        NSInteger byteValue = 0;
        for (NSInteger bit = 0; bit < 8; bit ++) {
            NSInteger index = i * 8 + bit;
            if (index < statusList.count && [statusList[index] boolValue]) {
                byteValue |= (1 << bit);
            }
        }
        [value appendString:[NSString stringWithFormat:@"%02x",(int)byteValue]];
    }
    return value;
}
+ (NSString *)gatewayTimePointHexStringWithPointList:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList {
    NSMutableString *dataString = [NSMutableString string];
    for (NSInteger i = 0; i < pointList.count; i ++) {
        id <mk_sb_gatewayTimePointProtocol> pointModel = pointList[i];
        NSInteger value = ((pointModel.hour % 24) * 60 + pointModel.minuteGear * 10) / 10;
        if (pointModel.hour == 24 || value == 0) {
            //0点0分按照协议用144表示当天24:00
            value = 144;
        }
        [dataString appendString:[MKBLEBaseSDKAdopter fetchHexValue:value byteLen:1]];
    }
    return dataString;
}

@end
