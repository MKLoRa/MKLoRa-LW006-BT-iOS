//
//  MKSBV2Interface.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//

#import <Foundation/Foundation.h>

#import "MKSBOperationID.h"
#import "MKSBSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBV2Interface : NSObject

#pragma mark ****************************************设备信息************************************************

/// 读取产品固件版本
+ (void)sb_v2_readFirmwareWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取产品硬件版本
+ (void)sb_v2_readHardwareWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取产品需求版本
+ (void)sb_v2_readSoftwareWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取产品型号
+ (void)sb_v2_readDeviceModelWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取厂商信息
+ (void)sb_v2_readManufacturerWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取芯片MAC
+ (void)sb_v2_readMacAddressWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取LR1110版本信息
+ (void)sb_v2_readLR1110VersionWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取硬件GPS型号
+ (void)sb_v2_readGPSModelWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取GPS定位方式
+ (void)sb_v2_readGPSPositioningWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取马达异常状态
+ (void)sb_v2_readMotorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取电池电压，单位mV
+ (void)sb_v2_readBatteryVoltageWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取产测状态
+ (void)sb_v2_readFactoryTestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取自检状态
+ (void)sb_v2_readSelftestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************系统参数************************************************

/// 读取系统时间
+ (void)sb_v2_readDeviceTimeWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取时区
+ (void)sb_v2_readTimeZoneWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取设备心跳间隔
+ (void)sb_v2_readHeartbeatIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取指示灯开关状态，cmd 0x0023，2字节按位返回，Bit0~Bit10依次对应11个指示灯开关
+ (void)sb_v2_readIndicatorSettingsWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取按键关机开关
+ (void)sb_v2_readOffByButtonStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取关机信息包开关
+ (void)sb_v2_readShutdownPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取三轴唤醒条件
+ (void)sb_v2_readThreeAxisWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取运动检测判断条件
+ (void)sb_v2_readThreeAxisMotionParametersWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************电池管理************************************************

/// 读取当前周期电池电量消耗
+ (void)sb_v2_readBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取上一周期电池电量消耗
+ (void)sb_v2_readLastCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取所有周期电池电量消耗
+ (void)sb_v2_readAllCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电百分比
+ (void)sb_v2_readLowPowerPromptWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电判断条件1:低电电压值
+ (void)sb_v2_readLowPowerCondition1VoltageThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电判断条件1:最小采样间隔
+ (void)sb_v2_readLowPowerCondition1MinSampleIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电判断条件1:连续采样次数
+ (void)sb_v2_readLowPowerCondition1SampleTimesWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电判断条件2:低电电压值
+ (void)sb_v2_readLowPowerCondition2VoltageThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电判断条件2:最小采样间隔
+ (void)sb_v2_readLowPowerCondition2MinSampleIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电判断条件2:连续采样次数
+ (void)sb_v2_readLowPowerCondition2SampleTimesWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电信息包开关
+ (void)sb_v2_readLowPowerPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取充电自动开机开关
+ (void)sb_v2_readAutoPowerOnStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取低电状态下低电信息包上报间隔
+ (void)sb_v2_readLowPowerReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙广播参数************************************************

/// 读取蓝牙登陆密码开关
+ (void)sb_v2_readNeedPasswordStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取蓝牙连接密码
+ (void)sb_v2_readPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取蓝牙广播超时时间
+ (void)sb_v2_readBroadcastTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取Beacon模式开关
+ (void)sb_v2_readBeaconModeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取广播间隔
+ (void)sb_v2_readAdvIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取蓝牙TX Power
+ (void)sb_v2_readTxPowerWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// 读取广播名称
+ (void)sb_v2_readDeviceNameWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式************************************************

/// 读取工作模式
+ (void)sb_v2_readWorkModeWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式参数************************************************

/// cmd 0x0310
+ (void)sb_v2_readStandbyModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0320
+ (void)sb_v2_readPeriodicModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0321
+ (void)sb_v2_readPeriodicModeReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0330
+ (void)sb_v2_readTimingModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0331
+ (void)sb_v2_readTimingModeTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0342
+ (void)sb_v2_readMotionModePosStrategyOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0343
+ (void)sb_v2_readMotionModeNumberOfFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0352
+ (void)sb_v2_readMotionModePosStrategyInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0353
+ (void)sb_v2_readMotionModeReportIntervalInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0362
+ (void)sb_v2_readMotionModePosStrategyOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0363
+ (void)sb_v2_readMotionModeReportIntervalOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0364
+ (void)sb_v2_readMotionModeNumberOfFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0365
+ (void)sb_v2_readMotionModeTripEndTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0371
+ (void)sb_v2_readMotionModePosStrategyOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0372
+ (void)sb_v2_readMotionModeReportIntervalOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0380
+ (void)sb_v2_readTimeSegmentedModePosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0381
+ (void)sb_v2_readTimeSegmentedModeTimePeriodWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************Bluetooth Fix参数************************************************

/// cmd 0x0400
+ (void)sb_v2_readScanningPHYTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0401
+ (void)sb_v2_readRssiFilterValueWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0402
+ (void)sb_v2_readFilterRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙过滤参数************************************************

+ (void)sb_v2_readFilterTypeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByMacPreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByMacReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterMACAddressListWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByAdvNamePreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByAdvNameReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByUIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByUIDNamespaceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByUIDInstanceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByURLStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByTLMStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByTLMVersionWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBXPBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBXPBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBXPBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBXPBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readBXPAccFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readBXPTHFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBXPDeviceInfoStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readBXPButtonFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readBXPButtonAlarmFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByBXPTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readPreciseMatchTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readReverseFilterTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterBXPTagIDListWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterBXPTofStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterBXPTofMfgCodeListWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirDetectionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirSensorSensitivityWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirDoorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirDelayResponseStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByPirMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByNanoBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByNanoBeaconAdvTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByNanoBeaconTriggerStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readUIDContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readTLMContentWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPACCContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPTHContentWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPDeviceInfoContentWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPTagContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPTofContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPPirContentWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readBXPButtonContentWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readNanoBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError * error))failedBlock;

+ (void)sb_v2_readOtherBlockOptionsWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByOtherStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByOtherRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_readFilterByOtherConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取过滤的Adv Name列表
+ (void)sb_v2_readFilterAdvNameListWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************上报内容选择************************************************


#pragma mark ****************************************LoRa参数************************************************

/// cmd 0x0500
+ (void)sb_v2_readLorawanNetworkStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0501
+ (void)sb_v2_readLorawanRegionWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0502
+ (void)sb_v2_readLorawanModemWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0503
+ (void)sb_v2_readLorawanDEVEUIWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0504
+ (void)sb_v2_readLorawanAPPEUIWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0505
+ (void)sb_v2_readLorawanAPPKEYWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0506
+ (void)sb_v2_readLorawanDEVADDRWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0507
+ (void)sb_v2_readLorawanAPPSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0508
+ (void)sb_v2_readLorawanNWKSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x050A
+ (void)sb_v2_readLorawanADRACKLimitWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x050B
+ (void)sb_v2_readLorawanADRACKDelayWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0520
+ (void)sb_v2_readLorawanCHWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0521
+ (void)sb_v2_readLorawanJoinDRWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0522
+ (void)sb_v2_readLorawanUplinkStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0523
+ (void)sb_v2_readLorawanDutyCycleWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0540
+ (void)sb_v2_readLorawanTimeSyncIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0541
+ (void)sb_v2_readLorawanNetworkCheckIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************报警与辅助功能************************************************

/// cmd 0x0600
+ (void)sb_v2_readDownlinkPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0660
+ (void)sb_v2_readAlarmTypeWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0670
+ (void)sb_v2_readManDownStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0671
+ (void)sb_v2_readManDownTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0672
+ (void)sb_v2_readManDownPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0673
+ (void)sb_v2_readManDownReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0674
+ (void)sb_v2_readManDownStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0675
+ (void)sb_v2_readManDownEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0680
+ (void)sb_v2_readAlertTriggerModeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0682
+ (void)sb_v2_readAlertPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0684
+ (void)sb_v2_readAlertStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0685
+ (void)sb_v2_readAlertEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0690
+ (void)sb_v2_readSosTriggerModeWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0692
+ (void)sb_v2_readSosPosStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0693
+ (void)sb_v2_readSosReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0694
+ (void)sb_v2_readSosStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0695
+ (void)sb_v2_readSosEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x067F
+ (void)sb_v2_readAlarmPriorityWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0683
+ (void)sb_v2_readAlertReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0686
+ (void)sb_v2_readAlertEndMethodWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0687
+ (void)sb_v2_readAlertFixCountWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0688
+ (void)sb_v2_readAlertFixIntervalByCountWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0689
+ (void)sb_v2_readAlertTimeoutByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x068A
+ (void)sb_v2_readAlertFixIntervalByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x068B
+ (void)sb_v2_readAlertBuzzerWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x068C
+ (void)sb_v2_readAlertMotorIntensityWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0696
+ (void)sb_v2_readSosEndMethodWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0697
+ (void)sb_v2_readSosFixCountWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0698
+ (void)sb_v2_readSosFixIntervalByCountWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0699
+ (void)sb_v2_readSosTimeoutByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x069A
+ (void)sb_v2_readSosFixIntervalByDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x069B
+ (void)sb_v2_readSosBuzzerWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x069C
+ (void)sb_v2_readSosMotorIntensityWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙网关************************************************

/// cmd 0x0701
+ (void)sb_v2_readGatewayStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0702
+ (void)sb_v2_readGatewayDuplicateFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0703
+ (void)sb_v2_readGatewayRetainStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0704
+ (void)sb_v2_readGatewayMaxReportLengthWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0705
+ (void)sb_v2_readGatewayBXPSeparateReportWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0710
+ (void)sb_v2_readGatewayTimingScanDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0711
+ (void)sb_v2_readGatewayTimingScanTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0718
+ (void)sb_v2_readGatewayPeriodicScanParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0720
+ (void)sb_v2_readGatewayScanAlwaysReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0728
+ (void)sb_v2_readGatewayPeriodicScanReportParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0730
+ (void)sb_v2_readGatewayScanAlwaysReportTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0738
+ (void)sb_v2_readGatewayTimingScanReportDurationWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0739
+ (void)sb_v2_readGatewayTimingScanReportScanPointWithSucBlock:(void (^)(id returnData))sucBlock
                                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x073A
+ (void)sb_v2_readGatewayTimingScanReportReportPointWithSucBlock:(void (^)(id returnData))sucBlock
                                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0740
+ (void)sb_v2_readGatewayPeriodicScanReportScanParamsWithSucBlock:(void (^)(id returnData))sucBlock
                                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0741
+ (void)sb_v2_readGatewayPeriodicScanReportReportPointWithSucBlock:(void (^)(id returnData))sucBlock
                                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0750
+ (void)sb_v2_readGatewayBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0751
+ (void)sb_v2_readGatewayUIDContentWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0752
+ (void)sb_v2_readGatewayURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0753
+ (void)sb_v2_readGatewayTLMContentWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0754
+ (void)sb_v2_readGatewayBXPAccContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0755
+ (void)sb_v2_readGatewayBXPTHContentWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0756
+ (void)sb_v2_readGatewayBXPInfoContentWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0757
+ (void)sb_v2_readGatewayBXPTagContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0759
+ (void)sb_v2_readGatewayBXPTofContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075A
+ (void)sb_v2_readGatewayBXPPirContentWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075B
+ (void)sb_v2_readGatewayBXPBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075C
+ (void)sb_v2_readGatewayBXPButtonContentWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075D
+ (void)sb_v2_readGatewayNanoBeaconContentWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0770
+ (void)sb_v2_readGatewayOtherTypeContentWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0771
+ (void)sb_v2_readGatewayOtherBlockOptionsWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************定位参数************************************************

/// cmd 0x0800
+ (void)sb_v2_readOfflineFixStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0801
+ (void)sb_v2_readLCGpsExtrmeModeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0808
+ (void)sb_v2_readOutdoorBLEReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0809
+ (void)sb_v2_readOutdoorGPSReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0810
+ (void)sb_v2_readWifiFixMechanismWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0811
+ (void)sb_v2_readWifiPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0812
+ (void)sb_v2_readWifiNumberOfBSSIDWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0813
+ (void)sb_v2_readWifiDataTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0820
+ (void)sb_v2_readBluetoothFixMechanismWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0821
+ (void)sb_v2_readBlePositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0822
+ (void)sb_v2_readBlePositioningNumberOfMacWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0823
+ (void)sb_v2_readBeaconVoltageReportStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0831
+ (void)sb_v2_readLCPDOPWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0833
+ (void)sb_v2_readLCGNSSStatelliteDataReportStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0834
+ (void)sb_v2_readLCAltitudeReportStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0843
+ (void)sb_v2_readLCPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0844
+ (void)sb_v2_readLCFineFixTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0860
+ (void)sb_v2_readLRGPSDataTypeWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0861
+ (void)sb_v2_readLRPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0862
+ (void)sb_v2_readLRStatelliteThresholdWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0863
+ (void)sb_v2_readLRPositioningSystemWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0864
+ (void)sb_v2_readLRAutonomousAidingWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0865
+ (void)sb_v2_readLRLatitudeLongitudeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0866
+ (void)sb_v2_readLRNotifyOnEphemerisStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙网关过滤************************************************

/// cmd 0x0B01
+ (void)sb_v2_readGatewayRssiFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0B02
+ (void)sb_v2_readGatewayFilterRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0B03
+ (void)sb_v2_readGatewayDeviceTypeFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式事件开关************************************************

/// cmd 0x0340
+ (void)sb_v2_readMotionModeStartEventWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0341
+ (void)sb_v2_readMotionModeFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0350
+ (void)sb_v2_readMotionModeTripEventWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0351
+ (void)sb_v2_readMotionModeFixInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0360
+ (void)sb_v2_readMotionModeEndEventWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0361
+ (void)sb_v2_readMotionModeFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0370
+ (void)sb_v2_readMotionModeFixOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************报警退出时长************************************************

/// cmd 0x0681
+ (void)sb_v2_readAlertExitTimeWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0691
+ (void)sb_v2_readSosExitTimeWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************消息类型上行配置************************************************

/// cmd 0x0550
+ (void)sb_v2_readDeviceInfoPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0551
+ (void)sb_v2_readHeartbeatPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0552
+ (void)sb_v2_readLowPowerPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0553
+ (void)sb_v2_readShutdownPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0554
+ (void)sb_v2_readEventPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0555
+ (void)sb_v2_readPositioningPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0556
+ (void)sb_v2_readBatteryPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055A
+ (void)sb_v2_readLocalStoragePayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055B
+ (void)sb_v2_readGPSLimitPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055C
+ (void)sb_v2_readGatewayPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055D
+ (void)sb_v2_readProductConfigPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
