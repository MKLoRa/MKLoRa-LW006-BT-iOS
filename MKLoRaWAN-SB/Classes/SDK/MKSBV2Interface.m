//
//  MKSBV2Interface.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//

#import "MKSBV2Interface.h"

#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"

#import "MKSBCentralManager.h"
#import "MKSBOperationID.h"
#import "MKSBOperation.h"
#import "CBPeripheral+MKSBAdd.h"

#define centralManager [MKSBCentralManager shared]
#define peripheral ([MKSBCentralManager shared].peripheral)

@implementation MKSBV2Interface

#pragma mark ****************************************设备信息************************************************

+ (void)sb_v2_readFirmwareWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addV2ReadTaskWithTaskID:mk_sb_v2_taskReadFirmwareOperation
                             characteristic:peripheral.sb_firmware
                               successBlock:sucBlock
                               failureBlock:failedBlock];
}

+ (void)sb_v2_readHardwareWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addV2ReadTaskWithTaskID:mk_sb_v2_taskReadHardwareOperation
                             characteristic:peripheral.sb_hardware
                               successBlock:sucBlock
                               failureBlock:failedBlock];
}

+ (void)sb_v2_readSoftwareWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addV2ReadTaskWithTaskID:mk_sb_v2_taskReadSoftwareOperation
                             characteristic:peripheral.sb_software
                               successBlock:sucBlock
                               failureBlock:failedBlock];
}

+ (void)sb_v2_readDeviceModelWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addV2ReadTaskWithTaskID:mk_sb_v2_taskReadDeviceModelOperation
                             characteristic:peripheral.sb_deviceModel
                               successBlock:sucBlock
                               failureBlock:failedBlock];
}

+ (void)sb_v2_readManufacturerWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addV2ReadTaskWithTaskID:mk_sb_v2_taskReadManufacturerOperation
                             characteristic:peripheral.sb_manufacturer
                               successBlock:sucBlock
                               failureBlock:failedBlock];
}

+ (void)sb_v2_readMacAddressWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {    [self readDataWithTaskID:mk_sb_v2_taskReadMacAddressOperation
                         cmd:@"0015"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readLR1110VersionWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLR1110VersionOperation
                         cmd:@"0018"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readGPSModelWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGPSModelOperation
                         cmd:@"0019"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readMotorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotorStatusOperation
                         cmd:@"0016"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_clearMotorStatusWithSucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskClearMotorStatusOperation
                           cmd:@"0017"
                          data:@""
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_readBatteryVoltageWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBatteryVoltageOperation
                         cmd:@"0040"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFactoryTestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFactoryTestStatusOperation
                         cmd:@"0041"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readSelftestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSelftestStatusOperation
                         cmd:@"0042"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************系统参数************************************************

+ (void)sb_v2_readDeviceTimeWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadDeviceTimeOperation
                         cmd:@"0020"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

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

+ (void)sb_v2_readTimeZoneWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTimeZoneOperation
                         cmd:@"0021"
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

+ (void)sb_v2_readHeartbeatIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadHeartbeatIntervalOperation
                         cmd:@"0022"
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

+ (void)sb_v2_readIndicatorSettingsWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadIndicatorSettingsOperation
                         cmd:@"0023"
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
    NSMutableString *value = [NSMutableString string];
    for (NSNumber *status in statusList) {
        [value appendString:([status boolValue] ? @"01" : @"00")];
    }
    [self configDataWithTaskID:mk_sb_v2_taskConfigIndicatorSettingsOperation
                           cmd:@"0023"
                          data:value
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_readOffByButtonStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadOffByButtonOperation
                         cmd:@"0025"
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

+ (void)sb_v2_readShutdownPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadShutdownPayloadStatusOperation
                         cmd:@"0026"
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

+ (void)sb_v2_readThreeAxisWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadThreeAxisWakeupConditionsOperation
                         cmd:@"0028"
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

+ (void)sb_v2_readThreeAxisMotionParametersWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadThreeAxisMotionParametersOperation
                         cmd:@"0029"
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

+ (void)sb_v2_readLowPowerPromptWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerPromptOperation
                         cmd:@"0104"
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

+ (void)sb_v2_readLowPowerPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerPayloadStatusOperation
                         cmd:@"0106"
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

+ (void)sb_v2_readAutoPowerOnStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAutoPowerOnOperation
                         cmd:@"0108"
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

#pragma mark ****************************************蓝牙广播参数************************************************

+ (void)sb_v2_readNeedPasswordStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadConnectationNeedPasswordOperation
                         cmd:@"0200"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_configNeedPasswordStatus:(BOOL)need
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self configDataWithTaskID:mk_sb_v2_taskConfigNeedPasswordOperation
                           cmd:@"0200"
                          data:(need ? @"01" : @"00")
                      sucBlock:sucBlock
                   failedBlock:failedBlock];
}

+ (void)sb_v2_readPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadPasswordOperation
                         cmd:@"0201"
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

+ (void)sb_v2_readBroadcastTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBroadcastTimeoutOperation
                         cmd:@"0202"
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

+ (void)sb_v2_readBeaconModeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBeaconModeOperation
                         cmd:@"0203"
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

+ (void)sb_v2_readAdvIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAdvIntervalOperation
                         cmd:@"0204"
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

+ (void)sb_v2_readTxPowerWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTxPowerOperation
                         cmd:@"0205"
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

+ (void)sb_v2_readDeviceNameWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadDeviceNameOperation
                         cmd:@"0206"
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

+ (void)sb_v2_readWorkModeWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadWorkModeOperation
                         cmd:@"0300"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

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

#pragma mark ****************************************通用指令************************************************

+ (void)sb_v2_readDataWithCmd:(NSString *)cmd
                       taskID:(mk_sb_taskOperationID)taskID
                     sucBlock:(void (^)(id returnData))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = [NSString stringWithFormat:@"ed00%@00",cmd];
    [centralManager addV2TaskWithTaskID:taskID
                         characteristic:peripheral.sb_custom
                            commandData:commandString
                           successBlock:sucBlock
                           failureBlock:failedBlock];
}

+ (void)sb_v2_configDataWithCmd:(NSString *)cmd
                           data:(NSString *)data
                         taskID:(mk_sb_taskOperationID)taskID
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

#pragma mark - private method

+ (void)readDataWithTaskID:(mk_sb_taskOperationID)taskID
                       cmd:(NSString *)cmd
                  sucBlock:(void (^)(id returnData))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    [self sb_v2_readDataWithCmd:cmd taskID:taskID sucBlock:sucBlock failedBlock:failedBlock];
}

+ (void)configDataWithTaskID:(mk_sb_taskOperationID)taskID
                         cmd:(NSString *)cmd
                        data:(NSString *)data
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self sb_v2_configDataWithCmd:cmd data:data taskID:taskID sucBlock:sucBlock failedBlock:failedBlock];
}

@end
