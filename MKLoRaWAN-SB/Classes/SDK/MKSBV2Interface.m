//
//  MKSBV2Interface.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//

#import "MKSBV2Interface.h"

#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"

#import "MKSBSDKDataAdopter.h"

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
                         cmdFlag:@"0015"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLR1110VersionWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLR1110VersionOperation
                         cmdFlag:@"0018"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGPSModelWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGPSModelOperation
                         cmdFlag:@"0019"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGPSPositioningWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGPSPositioningOperation
                         cmdFlag:@"0802"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotorStatusOperation
                         cmdFlag:@"0016"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBatteryVoltageWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBatteryVoltageOperation
                         cmdFlag:@"0040"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readFactoryTestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFactoryTestStatusOperation
                         cmdFlag:@"0041"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSelftestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSelftestStatusOperation
                         cmdFlag:@"0042"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************系统参数************************************************

+ (void)sb_v2_readDeviceTimeWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadDeviceTimeOperation
                         cmdFlag:@"0020"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readTimeZoneWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTimeZoneOperation
                         cmdFlag:@"0021"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readHeartbeatIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadHeartbeatIntervalOperation
                         cmdFlag:@"0022"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readIndicatorSettingsWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadIndicatorSettingsOperation
                         cmdFlag:@"0023"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readOffByButtonStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadOffByButtonOperation
                         cmdFlag:@"0025"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readShutdownPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadShutdownPayloadStatusOperation
                         cmdFlag:@"0026"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readThreeAxisWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadThreeAxisWakeupConditionsOperation
                         cmdFlag:@"0028"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readThreeAxisMotionParametersWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadThreeAxisMotionParametersOperation
                         cmdFlag:@"0029"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************电池管理************************************************

+ (void)sb_v2_readBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBatteryInformationOperation
                         cmdFlag:@"0101"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLastCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLastCycleBatteryInformationOperation
                         cmdFlag:@"0102"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAllCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAllCycleBatteryInformationOperation
                         cmdFlag:@"0103"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerPromptWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerPromptOperation
                         cmdFlag:@"0104"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerCondition1VoltageThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerCondition1VoltageOperation
                         cmdFlag:@"010A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerCondition1MinSampleIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerCondition1IntervalOperation
                         cmdFlag:@"010B"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerCondition1SampleTimesWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerCondition1TimesOperation
                         cmdFlag:@"010C"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerCondition2VoltageThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerCondition2VoltageOperation
                         cmdFlag:@"010D"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerCondition2MinSampleIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerCondition2IntervalOperation
                         cmdFlag:@"010E"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerCondition2SampleTimesWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerCondition2TimesOperation
                         cmdFlag:@"010F"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerPayloadStatusOperation
                         cmdFlag:@"0106"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAutoPowerOnStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAutoPowerOnOperation
                         cmdFlag:@"0108"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerReportIntervalOperation
                         cmdFlag:@"0107"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙广播参数************************************************

+ (void)sb_v2_readNeedPasswordStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadConnectationNeedPasswordOperation
                         cmdFlag:@"0200"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadPasswordOperation
                         cmdFlag:@"0201"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBroadcastTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBroadcastTimeoutOperation
                         cmdFlag:@"0202"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBeaconModeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBeaconModeOperation
                         cmdFlag:@"0203"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAdvIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAdvIntervalOperation
                         cmdFlag:@"0204"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readTxPowerWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTxPowerOperation
                         cmdFlag:@"0205"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readDeviceNameWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadDeviceNameOperation
                         cmdFlag:@"0206"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************工作模式************************************************

+ (void)sb_v2_readWorkModeWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadWorkModeOperation
                         cmdFlag:@"0300"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************工作模式参数************************************************

+ (void)sb_v2_readStandbyModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadStandbyModePosStrategyOperation
                         cmdFlag:@"0310"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readPeriodicModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadPeriodicModePosStrategyOperation
                         cmdFlag:@"0320"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readPeriodicModeReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadPeriodicModeReportIntervalOperation
                         cmdFlag:@"0321"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readTimingModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTimingModePosStrategyOperation
                         cmdFlag:@"0330"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readTimingModeTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTimingModeTimePointOperation
                         cmdFlag:@"0331"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModePosStrategyOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModePosStrategyOnStartOperation
                         cmdFlag:@"0342"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeNumberOfFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeNumberOfFixOnStartOperation
                         cmdFlag:@"0343"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModePosStrategyInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModePosStrategyInTripOperation
                         cmdFlag:@"0352"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeReportIntervalInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeReportIntervalInTripOperation
                         cmdFlag:@"0353"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModePosStrategyOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModePosStrategyOnEndOperation
                         cmdFlag:@"0362"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeReportIntervalOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeReportIntervalOnEndOperation
                         cmdFlag:@"0363"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeNumberOfFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeNumberOfFixOnEndOperation
                         cmdFlag:@"0364"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeTripEndTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeTripEndTimeoutOperation
                         cmdFlag:@"0365"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModePosStrategyOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModePosStrategyOnStationaryOperation
                         cmdFlag:@"0371"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeReportIntervalOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeReportIntervalOnStationaryOperation
                         cmdFlag:@"0372"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readTimeSegmentedModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTimeSegmentedModePosStrategyOperation
                         cmdFlag:@"0380"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readTimeSegmentedModeTimePeriodWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTimeSegmentedModeTimePeriodOperation
                         cmdFlag:@"0381"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************Bluetooth Fix参数************************************************

+ (void)sb_v2_readScanningPHYTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadScanningPHYTypeOperation
                         cmdFlag:@"0400"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readRssiFilterValueWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadRssiFilterValueOperation
                         cmdFlag:@"0401"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readFilterRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterRelationshipOperation
                         cmdFlag:@"0402"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙过滤参数************************************************

+ (void)sb_v2_readFilterTypeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterTypeStatusOperation
                     cmdFlag:@"0403"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByMacPreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByMacPreciseMatchOperation
                     cmdFlag:@"0410"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByMacReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByMacReverseFilterOperation
                     cmdFlag:@"0411"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterMACAddressListWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterMACAddressListOperation
                     cmdFlag:@"0412"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByAdvNamePreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByAdvNamePreciseMatchOperation
                     cmdFlag:@"0418"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByAdvNameReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByAdvNameReverseFilterOperation
                     cmdFlag:@"0419"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBeaconStatusOperation
                     cmdFlag:@"0420"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBeaconMajorRangeOperation
                     cmdFlag:@"0421"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBeaconMinorRangeOperation
                     cmdFlag:@"0422"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBeaconUUIDOperation
                     cmdFlag:@"0423"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByUIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByUIDStatusOperation
                     cmdFlag:@"0428"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByUIDNamespaceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByUIDNamespaceIDOperation
                     cmdFlag:@"0429"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByUIDInstanceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByUIDInstanceIDOperation
                     cmdFlag:@"042a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByURLStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByURLStatusOperation
                     cmdFlag:@"0430"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByURLContentOperation
                     cmdFlag:@"0431"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByTLMStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByTLMStatusOperation
                     cmdFlag:@"0438"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByTLMVersionWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByTLMVersionOperation
                     cmdFlag:@"0439"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBXPBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBXPBeaconStatusOperation
                     cmdFlag:@"0440"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBXPBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBXPBeaconMajorRangeOperation
                     cmdFlag:@"0441"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBXPBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBXPBeaconMinorRangeOperation
                     cmdFlag:@"0442"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBXPBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBXPBeaconUUIDOperation
                     cmdFlag:@"0443"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPAccFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPAccFilterStatusOperation
                     cmdFlag:@"0450"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPTHFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPTHFilterStatusOperation
                     cmdFlag:@"0458"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBXPDeviceInfoStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPDeviceInfoFilterStatusOperation
                     cmdFlag:@"0460"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPButtonFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPButtonFilterStatusOperation
                     cmdFlag:@"0468"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPButtonAlarmFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPButtonAlarmFilterStatusOperation
                     cmdFlag:@"0469"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByBXPTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByBXPTagIDStatusOperation
                     cmdFlag:@"0470"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readPreciseMatchTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadPreciseMatchTagIDStatusOperation
                     cmdFlag:@"0471"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readReverseFilterTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadReverseFilterTagIDStatusOperation
                     cmdFlag:@"0472"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterBXPTagIDListWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterBXPTagIDListOperation
                     cmdFlag:@"0473"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterBXPTofStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterBXPTofStatusOperation
                     cmdFlag:@"0478"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterBXPTofMfgCodeListWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterBXPTofMfgCodeListOperation
                     cmdFlag:@"0479"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirStatusOperation
                     cmdFlag:@"0480"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirDetectionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirDetectionStatusOperation
                     cmdFlag:@"0481"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirSensorSensitivityWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirSensorSensitivityOperation
                     cmdFlag:@"0482"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirDoorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirDoorStatusOperation
                     cmdFlag:@"0483"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirDelayResponseStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirDelayResponseStatusOperation
                     cmdFlag:@"0484"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirMajorRangeOperation
                     cmdFlag:@"0485"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByPirMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByPirMinorRangeOperation
                     cmdFlag:@"0486"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByNanoBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByNanoBeaconStatusOperation
                     cmdFlag:@"0490"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByNanoBeaconAdvTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByNanoBeaconAdvTypeOperation
                     cmdFlag:@"0491"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByNanoBeaconTriggerStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByNanoBeaconTriggerStatusOperation
                     cmdFlag:@"0492"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBeaconContentOperation
                     cmdFlag:@"04d0"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readUIDContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadUIDContentOperation
                     cmdFlag:@"04d1"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadURLContentOperation
                     cmdFlag:@"04d2"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readTLMContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadTLMContentOperation
                     cmdFlag:@"04d3"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPACCContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPACCContentOperation
                     cmdFlag:@"04d4"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPTHContentWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPTHContentOperation
                     cmdFlag:@"04d5"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPDeviceInfoContentWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPDeviceInfoContentOperation
                     cmdFlag:@"04d6"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPTagContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPTagContentOperation
                     cmdFlag:@"04d7"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPTofContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPTofContentOperation
                     cmdFlag:@"04d9"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPPirContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPPirContentOperation
                     cmdFlag:@"04da"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPBeaconContentOperation
                     cmdFlag:@"04db"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readBXPButtonContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBXPButtonContentOperation
                     cmdFlag:@"04dc"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readNanoBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadNanoBeaconContentOperation
                     cmdFlag:@"04dd"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readOtherBlockOptionsWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadOtherBlockOptionsOperation
                     cmdFlag:@"04ef"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByOtherStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByOtherStatusOperation
                     cmdFlag:@"04f8"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByOtherRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByOtherRelationshipOperation
                     cmdFlag:@"04f9"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)sb_v2_readFilterByOtherConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadFilterByOtherConditionsOperation
                     cmdFlag:@"04fa"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark **************************************** LoRaWAN ************************************************

+ (void)sb_v2_readFilterAdvNameListWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = @"ee00041a00";
    [centralManager addV2TaskWithTaskID:mk_sb_v2_taskReadFilterAdvNameListOperation
                        characteristic:peripheral.sb_custom
                           commandData:commandString
                         successBlock:^(id  _Nonnull returnData) {
        NSArray *advList = [MKSBSDKDataAdopter parseFilterAdvNameList:returnData[@"result"]];
        NSDictionary *resultDic = @{@"msg":@"success",
                                    @"code":@"1",
                                    @"result":@{
                                        @"nameList":advList,
                                    },
                                    };
        MKBLEBase_main_safe(^{
            if (sucBlock) {
                sucBlock(resultDic);
            }
        });
        
    } failureBlock:failedBlock];
}

#pragma mark ****************************************上报内容选择************************************************


#pragma mark ****************************************LoRa参数************************************************

+ (void)sb_v2_readLorawanNetworkStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanNetworkStatusOperation
                         cmdFlag:@"0500"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanRegionWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanRegionOperation
                         cmdFlag:@"0501"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanModemWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanModemOperation
                         cmdFlag:@"0502"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanDEVEUIWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanDEVEUIOperation
                         cmdFlag:@"0503"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanAPPEUIWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanAPPEUIOperation
                         cmdFlag:@"0504"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanAPPKEYWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanAPPKEYOperation
                         cmdFlag:@"0505"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanDEVADDRWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanDEVADDROperation
                         cmdFlag:@"0506"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanAPPSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanAPPSKEYOperation
                         cmdFlag:@"0507"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanNWKSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanNWKSKEYOperation
                         cmdFlag:@"0508"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanADRACKLimitWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanADRACKLimitOperation
                         cmdFlag:@"050A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanADRACKDelayWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanADRACKDelayOperation
                         cmdFlag:@"050B"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanCHWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanCHOperation
                         cmdFlag:@"0520"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanJoinDRWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanJoinDROperation
                         cmdFlag:@"0521"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanUplinkStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanUplinkStrategyOperation
                         cmdFlag:@"0522"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanDutyCycleWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanDutyCycleOperation
                         cmdFlag:@"0523"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanTimeSyncIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanTimeSyncIntervalOperation
                         cmdFlag:@"0540"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLorawanNetworkCheckIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLorawanNetworkCheckIntervalOperation
                         cmdFlag:@"0541"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************报警与辅助功能************************************************

+ (void)sb_v2_readDownlinkPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadDownlinkPosStrategyOperation
                         cmdFlag:@"0600"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlarmTypeWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlarmTypeOperation
                         cmdFlag:@"0660"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readManDownStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadManDownStatusOperation
                         cmdFlag:@"0670"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readManDownTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadManDownTimeoutOperation
                         cmdFlag:@"0671"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readManDownPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadManDownPosStrategyOperation
                         cmdFlag:@"0672"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readManDownReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadManDownReportIntervalOperation
                         cmdFlag:@"0673"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readManDownStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadManDownStartEventOperation
                         cmdFlag:@"0674"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readManDownEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadManDownEndEventOperation
                         cmdFlag:@"0675"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertTriggerModeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertTriggerModeOperation
                         cmdFlag:@"0680"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertPosStrategyOperation
                         cmdFlag:@"0682"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertStartEventOperation
                         cmdFlag:@"0684"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertEndEventOperation
                         cmdFlag:@"0685"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosTriggerModeWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosTriggerModeOperation
                         cmdFlag:@"0690"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosPosStrategyOperation
                         cmdFlag:@"0692"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosReportIntervalOperation
                         cmdFlag:@"0693"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosStartEventOperation
                         cmdFlag:@"0694"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosEndEventOperation
                         cmdFlag:@"0695"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlarmPriorityWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlarmPriorityOperation
                         cmdFlag:@"067F"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertReportIntervalOperation
                         cmdFlag:@"0683"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertEndMethodWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertEndMethodOperation
                         cmdFlag:@"0686"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertFixCountWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertFixCountOperation
                         cmdFlag:@"0687"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertFixIntervalByCountWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertFixIntervalByCountOperation
                         cmdFlag:@"0688"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertTimeoutByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertTimeoutByDurationOperation
                         cmdFlag:@"0689"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertFixIntervalByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertFixIntervalByDurationOperation
                         cmdFlag:@"068A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertBuzzerWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertBuzzerOperation
                         cmdFlag:@"068B"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readAlertMotorIntensityWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertMotorIntensityOperation
                         cmdFlag:@"068C"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosEndMethodWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosEndMethodOperation
                         cmdFlag:@"0696"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosFixCountWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosFixCountOperation
                         cmdFlag:@"0697"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosFixIntervalByCountWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosFixIntervalByCountOperation
                         cmdFlag:@"0698"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosTimeoutByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosTimeoutByDurationOperation
                         cmdFlag:@"0699"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosFixIntervalByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosFixIntervalByDurationOperation
                         cmdFlag:@"069A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosBuzzerWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosBuzzerOperation
                         cmdFlag:@"069B"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosMotorIntensityWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosMotorIntensityOperation
                         cmdFlag:@"069C"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙网关************************************************

+ (void)sb_v2_readGatewayStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayStrategyOperation
                         cmdFlag:@"0701"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayDuplicateFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayDuplicateFilterOperation
                         cmdFlag:@"0702"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayRetainStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayRetainStrategyOperation
                         cmdFlag:@"0703"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayMaxReportLengthWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayMaxReportLengthOperation
                         cmdFlag:@"0704"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPSeparateReportWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPSeparateReportOperation
                         cmdFlag:@"0705"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayTimingScanDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayTimingScanDurationOperation
                         cmdFlag:@"0710"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayTimingScanTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayTimingScanTimePointOperation
                         cmdFlag:@"0711"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayPeriodicScanParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayPeriodicScanParamsOperation
                         cmdFlag:@"0718"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayScanAlwaysReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayScanAlwaysReportIntervalOperation
                         cmdFlag:@"0720"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayPeriodicScanReportParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayPeriodicScanReportParamsOperation
                         cmdFlag:@"0728"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayScanAlwaysReportTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayScanAlwaysReportTimePointOperation
                         cmdFlag:@"0730"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayTimingScanReportDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayTimingScanReportDurationOperation
                         cmdFlag:@"0738"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayTimingScanReportScanPointWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayTimingScanReportScanPointOperation
                         cmdFlag:@"0739"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayTimingScanReportReportPointWithSucBlock:(void (^)(id returnData))sucBlock
                                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayTimingScanReportReportPointOperation
                         cmdFlag:@"073A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayPeriodicScanReportScanParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayPeriodicScanReportScanParamsOperation
                         cmdFlag:@"0740"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayPeriodicScanReportReportPointWithSucBlock:(void (^)(id returnData))sucBlock
                                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayPeriodicScanReportReportPointOperation
                         cmdFlag:@"0741"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBeaconContentOperation
                         cmdFlag:@"0750"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayUIDContentWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayUIDContentOperation
                         cmdFlag:@"0751"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayURLContentOperation
                         cmdFlag:@"0752"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayTLMContentWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayTLMContentOperation
                         cmdFlag:@"0753"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPAccContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPAccContentOperation
                         cmdFlag:@"0754"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPTHContentWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPTHContentOperation
                         cmdFlag:@"0755"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPInfoContentWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPInfoContentOperation
                         cmdFlag:@"0756"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPTagContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPTagContentOperation
                         cmdFlag:@"0757"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPTofContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPTofContentOperation
                         cmdFlag:@"0759"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPPirContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPPirContentOperation
                         cmdFlag:@"075A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPBeaconContentOperation
                         cmdFlag:@"075B"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayBXPButtonContentWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayBXPButtonContentOperation
                         cmdFlag:@"075C"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayNanoBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayNanoBeaconContentOperation
                         cmdFlag:@"075D"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayOtherTypeContentWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayOtherTypeContentOperation
                         cmdFlag:@"0770"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayOtherBlockOptionsWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayOtherBlockOptionsOperation
                         cmdFlag:@"0771"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************定位参数************************************************

+ (void)sb_v2_readOfflineFixStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadOfflineFixStatusOperation
                         cmdFlag:@"0800"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLCGpsExtrmeModeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLCGpsExtrmeModeStatusOperation
                         cmdFlag:@"0801"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readOutdoorBLEReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadOutdoorBLEReportIntervalOperation
                         cmdFlag:@"0808"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readOutdoorGPSReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadOutdoorGPSReportIntervalOperation
                         cmdFlag:@"0809"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readWifiFixMechanismWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadWifiFixMechanismOperation
                         cmdFlag:@"0810"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readWifiPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadWifiPositioningTimeoutOperation
                         cmdFlag:@"0811"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readWifiNumberOfBSSIDWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadWifiNumberOfBSSIDOperation
                         cmdFlag:@"0812"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readWifiDataTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadWifiDataTypeOperation
                         cmdFlag:@"0813"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBluetoothFixMechanismWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBluetoothFixMechanismOperation
                         cmdFlag:@"0820"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBlePositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBlePositioningTimeoutOperation
                         cmdFlag:@"0821"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBlePositioningNumberOfMacWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBlePositioningNumberOfMacOperation
                         cmdFlag:@"0822"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBeaconVoltageReportStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBeaconVoltageReportStatusOperation
                     cmdFlag:@"0823"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLCPDOPWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLCPDOPOperation
                         cmdFlag:@"0831"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLCGNSSStatelliteDataReportStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLCGNSSStatelliteDataReportStatusOperation
                         cmdFlag:@"0833"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLCAltitudeReportStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLCAltitudeReportStatusOperation
                         cmdFlag:@"0834"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLCPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLCPositioningTimeoutOperation
                         cmdFlag:@"0843"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLCFineFixTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLCFineFixTimeoutOperation
                         cmdFlag:@"0844"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRGPSDataTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRGPSDataTypeOperation
                         cmdFlag:@"0860"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRPositioningTimeoutOperation
                         cmdFlag:@"0861"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRStatelliteThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRStatelliteThresholdOperation
                         cmdFlag:@"0862"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRPositioningSystemWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRPositioningSystemOperation
                         cmdFlag:@"0863"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRAutonomousAidingWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRAutonomousAidingOperation
                         cmdFlag:@"0864"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRLatitudeLongitudeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRLatitudeLongitudeOperation
                         cmdFlag:@"0865"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLRNotifyOnEphemerisStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLRNotifyOnEphemerisStatusOperation
                         cmdFlag:@"0866"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙网关过滤************************************************

+ (void)sb_v2_readGatewayRssiFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayRssiFilterOperation
                         cmdFlag:@"0B01"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayFilterRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayFilterRelationshipOperation
                         cmdFlag:@"0B02"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayDeviceTypeFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayDeviceTypeFilterOperation
                         cmdFlag:@"0B03"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************工作模式事件开关************************************************

+ (void)sb_v2_readMotionModeStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeStartEventOperation
                         cmdFlag:@"0340"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeFixOnStartOperation
                         cmdFlag:@"0341"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeTripEventWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeTripEventOperation
                         cmdFlag:@"0350"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeFixInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeFixInTripOperation
                         cmdFlag:@"0351"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeEndEventOperation
                         cmdFlag:@"0360"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeFixOnEndOperation
                         cmdFlag:@"0361"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readMotionModeFixOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadMotionModeFixOnStationaryOperation
                         cmdFlag:@"0370"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************报警退出时长************************************************

+ (void)sb_v2_readAlertExitTimeWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadAlertExitTimeOperation
                         cmdFlag:@"0681"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readSosExitTimeWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadSosExitTimeOperation
                         cmdFlag:@"0691"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************消息类型上行配置************************************************

+ (void)sb_v2_readDeviceInfoPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadDeviceInfoPayloadConfigOperation
                         cmdFlag:@"0550"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readHeartbeatPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadHeartbeatPayloadConfigOperation
                         cmdFlag:@"0551"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLowPowerPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLowPowerPayloadConfigOperation
                         cmdFlag:@"0552"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readShutdownPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadShutdownPayloadConfigOperation
                         cmdFlag:@"0553"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readEventPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadEventPayloadConfigOperation
                         cmdFlag:@"0554"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readPositioningPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadPositioningPayloadConfigOperation
                         cmdFlag:@"0555"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readBatteryPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadBatteryPayloadConfigOperation
                         cmdFlag:@"0556"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readLocalStoragePayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadLocalStoragePayloadConfigOperation
                         cmdFlag:@"055A"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGPSLimitPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGPSLimitPayloadConfigOperation
                         cmdFlag:@"055B"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readGatewayPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadGatewayPayloadConfigOperation
                         cmdFlag:@"055C"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}
+ (void)sb_v2_readProductConfigPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_sb_v2_taskReadProductConfigPayloadConfigOperation
                         cmdFlag:@"055D"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark - private method

+ (void)readDataWithTaskID:(mk_sb_taskOperationID)taskID
                   cmdFlag:(NSString *)flag
                  sucBlock:(void (^)(id returnData))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed00",flag,@"00"];
    [centralManager addV2TaskWithTaskID:taskID
                         characteristic:peripheral.sb_custom
                            commandData:commandString
                           successBlock:sucBlock
                           failureBlock:failedBlock];
}

@end
