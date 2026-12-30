//
//  MKSBV2Interface+MKSBConfig.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//

#import "MKSBV2Interface.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBV2Interface (MKSBConfig)

#pragma mark ****************************************设备信息************************************************

/// 清除马达异常状态
+ (void)sb_v2_clearMotorStatusWithSucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************系统参数************************************************

/// 配置系统时间
+ (void)sb_v2_configDeviceTime:(long long)timestamp
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置时区，半小时为一挡，范围-24~28
+ (void)sb_v2_configTimeZone:(NSInteger)timeZone
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置设备心跳间隔
+ (void)sb_v2_configHeartbeatInterval:(NSInteger)interval
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置指示灯开关状态，cmd 0x0023，2字节按位下发，Bit0~Bit10依次对应11个指示灯开关
+ (void)sb_v2_configIndicatorSettings:(NSArray <NSNumber *>*)statusList
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置按键关机开关
+ (void)sb_v2_configOffByButtonStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置关机信息包开关
+ (void)sb_v2_configShutdownPayloadStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置三轴唤醒条件
+ (void)sb_v2_configThreeAxisWakeupConditions:(NSInteger)threshold
                                     duration:(NSInteger)duration
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置运动检测判断条件
+ (void)sb_v2_configThreeAxisMotionParameters:(NSInteger)threshold
                                     duration:(NSInteger)duration
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置GPS定位方式
+ (void)sb_v2_configGPSPositioning:(mk_sb_gpsPositioningType)type
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************设备控制************************************************

/// 设备关机
+ (void)sb_v2_powerOffWithSucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;
/// 重启设备
+ (void)sb_v2_restartDeviceWithSucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// 恢复默认参数
+ (void)sb_v2_factoryResetWithSucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************电池管理************************************************

/// 清除电池电量数据
+ (void)sb_v2_clearBatteryDataWithSucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电百分比
+ (void)sb_v2_configLowPowerPrompt:(NSInteger)prompt
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电信息包开关
+ (void)sb_v2_configLowPowerPayloadStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置充电自动开机开关
+ (void)sb_v2_configAutoPowerOnStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电状态下低电信息包上报间隔
+ (void)sb_v2_configLowPowerReportInterval:(NSInteger)interval
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电判断条件1:低电电压值，单位0.05V，44~64对应2.2V~3.2V
+ (void)sb_v2_configLowPowerCondition1VoltageThreshold:(NSInteger)threshold
                                              sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电判断条件1:最小采样间隔，单位mins，1~14400
+ (void)sb_v2_configLowPowerCondition1MinSampleInterval:(NSInteger)interval
                                               sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电判断条件1:连续采样次数，1~100
+ (void)sb_v2_configLowPowerCondition1SampleTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电判断条件2:低电电压值，单位0.05V，44~64对应2.2V~3.2V
+ (void)sb_v2_configLowPowerCondition2VoltageThreshold:(NSInteger)threshold
                                              sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电判断条件2:最小采样间隔，单位mins，1~14400
+ (void)sb_v2_configLowPowerCondition2MinSampleInterval:(NSInteger)interval
                                               sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置低电判断条件2:连续采样次数，1~100
+ (void)sb_v2_configLowPowerCondition2SampleTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************本地存储参数************************************************

/// 读取最近N天存储的数据
+ (void)sb_v2_readNumberOfDaysStoredData:(NSInteger)days
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

/// 清除本地存储所有数据
+ (void)sb_v2_clearAllDatasWithSucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;

/// 暂停/恢复传输
+ (void)sb_v2_pauseSendLocalData:(BOOL)pause
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙广播参数************************************************

/// 配置蓝牙登陆密码开关
+ (void)sb_v2_configNeedPasswordStatus:(BOOL)need
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置蓝牙连接密码
+ (void)sb_v2_configPassword:(NSString *)password
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置蓝牙广播超时时间
+ (void)sb_v2_configBroadcastTimeout:(NSInteger)timeout
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置Beacon模式开关
+ (void)sb_v2_configBeaconModeStatus:(BOOL)isOn
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置广播间隔
+ (void)sb_v2_configAdvInterval:(NSInteger)interval
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置蓝牙TX Power
+ (void)sb_v2_configTxPower:(NSInteger)txPower
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;
/// 配置广播名称
+ (void)sb_v2_configDeviceName:(NSString *)deviceName
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式************************************************

/// 配置工作模式
+ (void)sb_v2_configWorkMode:(NSInteger)workMode
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式参数************************************************

/// cmd 0x0310
+ (void)sb_v2_configStandbyModePosStrategy:(NSInteger)strategy
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0320
+ (void)sb_v2_configPeriodicModePosStrategy:(NSInteger)strategy
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0321
+ (void)sb_v2_configPeriodicModeReportInterval:(NSInteger)value
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0330
+ (void)sb_v2_configTimingModePosStrategy:(NSInteger)strategy
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0331，pointList:hour(0~23)+minuteGear(0~3，依次对应00/15/30/45分)，每点下发2字节当天分钟数，0点按协议下发1440
+ (void)sb_v2_configTimingModeTimePoint:(NSArray <mk_sb_timingModeReportingTimePointProtocol> *)pointList
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0342
+ (void)sb_v2_configMotionModePosStrategyOnStart:(NSInteger)posStrategyOnStart
                                         sucBlock:(void (^)(void))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0343
+ (void)sb_v2_configMotionModeNumberOfFixOnStart:(NSInteger)numberOfFixOnStart
                                         sucBlock:(void (^)(void))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0352
+ (void)sb_v2_configMotionModePosStrategyInTrip:(NSInteger)posStrategyInTrip
                                        sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0353
+ (void)sb_v2_configMotionModeReportIntervalInTrip:(NSInteger)reportIntervalInTrip
                                           sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0362
+ (void)sb_v2_configMotionModePosStrategyOnEnd:(NSInteger)posStrategyOnEnd
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0363
+ (void)sb_v2_configMotionModeReportIntervalOnEnd:(NSInteger)reportIntervalOnEnd
                                          sucBlock:(void (^)(void))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0364
+ (void)sb_v2_configMotionModeNumberOfFixOnEnd:(NSInteger)numberOfFixOnEnd
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0365
+ (void)sb_v2_configMotionModeTripEndTimeout:(NSInteger)tripEndTimeout
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0371
+ (void)sb_v2_configMotionModePosStrategyOnStationary:(NSInteger)posStrategyOnStationary
                                              sucBlock:(void (^)(void))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0372
+ (void)sb_v2_configMotionModeReportIntervalOnStationary:(NSInteger)reportIntervalOnStationary
                                                 sucBlock:(void (^)(void))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0380
+ (void)sb_v2_configTimeSegmentedModePosStrategy:(NSInteger)strategy
                                         sucBlock:(void (^)(void))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0381，periodList:每个时间段下发8字节，起始时间2字节+结束时间2字节(单位分钟)+上报间隔4字节(单位s)
+ (void)sb_v2_configTimeSegmentedModeTimePeriod:(NSArray <mk_sb_timeSegmentedModeTimePeriodProtocol> *)periodList
                                        sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************Bluetooth Fix参数************************************************

/// cmd 0x0400
+ (void)sb_v2_configScanningPHYType:(NSInteger)phy
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0401
+ (void)sb_v2_configRssiFilterValue:(NSInteger)value
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0402
+ (void)sb_v2_configFilterRelationship:(NSInteger)relationship
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙过滤参数************************************************

+ (void)sb_v2_configFilterByMacPreciseMatch:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByMacReverseFilter:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterMACAddressList:(NSArray <NSString *>*)macList
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByAdvNamePreciseMatch:(BOOL)isOn
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByAdvNameReverseFilter:(BOOL)isOn
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBeaconStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBeaconMajorWithMinValue:(NSInteger)minValue
                                        maxValue:(NSInteger)maxValue
                                        sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBeaconMinorWithMinValue:(NSInteger)minValue
                                        maxValue:(NSInteger)maxValue
                                        sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBeaconUUID:(NSString *)uuid
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByUIDStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByUIDNamespaceID:(NSString *)namespaceID
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByUIDInstanceID:(NSString *)instanceID
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByURLStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByURLContent:(NSString *)content
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByTLMStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByTLMVersion:(mk_sb_filterByTLMVersion)version
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPBeaconStatus:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPBeaconMajorWithMinValue:(NSInteger)minValue
                                           maxValue:(NSInteger)maxValue
                                           sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPBeaconMinorWithMinValue:(NSInteger)minValue
                                           maxValue:(NSInteger)maxValue
                                           sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPBeaconUUID:(NSString *)uuid
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPAccFilterStatus:(BOOL)isOn
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPTHFilterStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPDeviceInfoStatus:(BOOL)isOn
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPButtonStatus:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPButtonAlarmStatus:(BOOL)singlePress
                                  doublePress:(BOOL)doublePress
                                    longPress:(BOOL)longPress
                           abnormalInactivity:(BOOL)abnormalInactivity
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByBXPTagIDStatus:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configPreciseMatchTagIDStatus:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configReverseFilterTagIDStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterBXPTagIDList:(NSArray <NSString *>*)tagIDList
                           sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByTofStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterBXPTofList:(NSArray <NSString *>*)codeList
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirDetectionStatus:(mk_sb_detectionStatus)status
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirSensorSensitivity:(mk_sb_sensorSensitivity)sensitivity
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirDoorStatus:(mk_sb_doorStatus)status
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirDelayResponseStatus:(mk_sb_delayResponseStatus)status
                                       sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirMajorMinValue:(NSInteger)minValue
                                 maxValue:(NSInteger)maxValue
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByPirMinorMinValue:(NSInteger)minValue
                                 maxValue:(NSInteger)maxValue
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByNanoBeaconStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByNanoBeaconAdvType:(mk_sb_nanoBeaconAdvType)type
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByNanoBeaconTriggerStatus:(mk_sb_nanoBeaconTriggerStatus)status
                                        sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBeaconContent:(id <mk_sb_beaconContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configUIDContent:(id <mk_sb_uidContentProtocol>)protocol
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configURLContent:(id <mk_sb_urlContentProtocol>)protocol
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configTLMContent:(id <mk_sb_tlmContentProtocol>)protocol
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPACCContent:(id <mk_sb_bxpACCContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPTHContent:(id <mk_sb_bxpTHContentProtocol>)protocol
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPDeviceInfoContent:(id <mk_sb_bxpDeviceInfoContentProtocol>)protocol
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPTagContent:(id <mk_sb_bxpTagContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPTofContent:(id <mk_sb_bxpTofContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPPirContent:(id <mk_sb_bxpPirContentProtocol>)protocol
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPBeaconContent:(id <mk_sb_bxpBeaconContentProtocol>)protocol
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configBXPButtonContent:(id <mk_sb_bxpButtonContentProtocol>)protocol
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configNanoBeaconContent:(id <mk_sb_nanoBeaconProtocol>)protocol
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configOtherBlockOptions:(NSArray <mk_sb_otherTypeBlockDataProtocol>*)options
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByOtherStatus:(BOOL)isOn
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByOtherRelationship:(mk_sb_filterByOther)relationship
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;

+ (void)sb_v2_configFilterByOtherConditions:(NSArray <mk_sb_BLEFilterRawDataProtocol>*)conditions
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置过滤的Adv Name列表
+ (void)sb_v2_configFilterAdvNameList:(NSArray <NSString *>*)nameList
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************上报内容选择************************************************


#pragma mark ****************************************LoRa参数************************************************

/// cmd 0x0501，currentRegion：0:AS923 1:AU915 5:EU868 6:KR920 7:IN865 8:US915 9:RU864 10~13:AS923-1~4，CN470(02)、CN779(03)、EU433(04)不支持
+ (void)sb_v2_configLorawanRegion:(NSInteger)currentRegion
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0502
+ (void)sb_v2_configLorawanModem:(NSInteger)modem
                         sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0503，devEUI:16位hex字符串，长度或字符不合法时走operationParamsErrorBlock
+ (void)sb_v2_configLorawanDEVEUI:(NSString *)devEUI
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0504，appEUI:16位hex字符串，长度或字符不合法时走operationParamsErrorBlock
+ (void)sb_v2_configLorawanAPPEUI:(NSString *)appEUI
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0505，appKey:32位hex字符串，长度或字符不合法时走operationParamsErrorBlock
+ (void)sb_v2_configLorawanAPPKEY:(NSString *)appKey
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0506，devAddr:8位hex字符串，长度或字符不合法时走operationParamsErrorBlock
+ (void)sb_v2_configLorawanDEVADDR:(NSString *)devAddr
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0507，appSKey:32位hex字符串，长度或字符不合法时走operationParamsErrorBlock
+ (void)sb_v2_configLorawanAPPSKEY:(NSString *)appSKey
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0508，nwkSKey:32位hex字符串，长度或字符不合法时走operationParamsErrorBlock
+ (void)sb_v2_configLorawanNWKSKEY:(NSString *)nwkSKey
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x050A
+ (void)sb_v2_configLorawanADRACKLimit:(NSInteger)ackLimit
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x050B
+ (void)sb_v2_configLorawanADRACKDelay:(NSInteger)ackDelay
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0520，chl:信道范围低值(1字节)，chh:信道范围高值(1字节)
+ (void)sb_v2_configLorawanCH:(NSInteger)chl
                          chh:(NSInteger)chh
                     sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0521
+ (void)sb_v2_configLorawanJoinDR:(NSInteger)join
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0522，adrIsOn:ADR开关，transmissions:发送次数索引(0~1)，下发时+1，DRL/DRH:DR范围低值/高值
+ (void)sb_v2_configLorawanUplinkStrategy:(BOOL)adrIsOn
                            transmissions:(NSInteger)transmissions
                                      DRL:(NSInteger)DRL
                                      DRH:(NSInteger)DRH
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0523
+ (void)sb_v2_configLorawanDutyCycle:(BOOL)dutyIsOn
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0540
+ (void)sb_v2_configLorawanTimeSyncInterval:(NSInteger)timeSyncInterval
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0541
+ (void)sb_v2_configLorawanNetworkCheckInterval:(NSInteger)checkInterval
                                        sucBlock:(void (^)(void))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************报警与辅助功能************************************************

/// cmd 0x0600
+ (void)sb_v2_configDownlinkPosStrategy:(NSInteger)positioningStrategy
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0660
+ (void)sb_v2_configAlarmType:(NSInteger)alarmType
                      sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0670
+ (void)sb_v2_configManDownStatus:(BOOL)detection
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0671
+ (void)sb_v2_configManDownTimeout:(NSInteger)timeout
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0672
+ (void)sb_v2_configManDownPosStrategy:(NSInteger)strategy
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0673
+ (void)sb_v2_configManDownReportInterval:(NSInteger)interval
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0674
+ (void)sb_v2_configManDownStartEvent:(BOOL)start
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0675
+ (void)sb_v2_configManDownEndEvent:(BOOL)end
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0680
+ (void)sb_v2_configAlertTriggerMode:(NSInteger)mode
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0682
+ (void)sb_v2_configAlertPosStrategy:(NSInteger)strategy
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0684
+ (void)sb_v2_configAlertStartEvent:(BOOL)start
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0685
+ (void)sb_v2_configAlertEndEvent:(BOOL)end
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0690
+ (void)sb_v2_configSosTriggerMode:(NSInteger)mode
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0692
+ (void)sb_v2_configSosPosStrategy:(NSInteger)strategy
                           sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0693
+ (void)sb_v2_configSosReportInterval:(NSInteger)interval
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0694
+ (void)sb_v2_configSosStartEvent:(BOOL)start
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0695
+ (void)sb_v2_configSosEndEvent:(BOOL)end
                        sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x067F
+ (void)sb_v2_configAlarmPriority:(NSInteger)priority
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0683
+ (void)sb_v2_configAlertReportInterval:(NSInteger)interval
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0686
+ (void)sb_v2_configAlertEndMethod:(NSInteger)method
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0687
+ (void)sb_v2_configAlertFixCount:(NSInteger)count
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0688
+ (void)sb_v2_configAlertFixIntervalByCount:(NSInteger)interval
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0689
+ (void)sb_v2_configAlertTimeoutByDuration:(NSInteger)timeout
                                  sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x068A
+ (void)sb_v2_configAlertFixIntervalByDuration:(NSInteger)interval
                                      sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x068B
+ (void)sb_v2_configAlertBuzzer:(NSInteger)buzzer
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x068C
+ (void)sb_v2_configAlertMotorIntensity:(NSInteger)intensity
                               sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0696
+ (void)sb_v2_configSosEndMethod:(NSInteger)method
                        sucBlock:(void (^)(void))sucBlock
                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0697
+ (void)sb_v2_configSosFixCount:(NSInteger)count
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0698
+ (void)sb_v2_configSosFixIntervalByCount:(NSInteger)interval
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0699
+ (void)sb_v2_configSosTimeoutByDuration:(NSInteger)timeout
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x069A
+ (void)sb_v2_configSosFixIntervalByDuration:(NSInteger)interval
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x069B
+ (void)sb_v2_configSosBuzzer:(NSInteger)buzzer
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x069C
+ (void)sb_v2_configSosMotorIntensity:(NSInteger)intensity
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙网关************************************************

/// cmd 0x0701
+ (void)sb_v2_configGatewayStrategy:(NSInteger)strategy
                            sucBlock:(void (^)(void))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0702
+ (void)sb_v2_configGatewayDuplicateFilter:(NSInteger)filter
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0703
+ (void)sb_v2_configGatewayRetainStrategy:(NSInteger)retainStrategy
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0704
+ (void)sb_v2_configGatewayMaxReportLength:(NSInteger)maxLength
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0705
+ (void)sb_v2_configGatewayBXPSeparateReport:(NSInteger)value
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0710
+ (void)sb_v2_configGatewayTimingScanDuration:(NSInteger)duration
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0711，pointList:hour(0~24)+minuteGear(0~5，依次对应00/10/20/30/40/50分)，每点下发1字节(单位10分钟)，0点按协议下发144
+ (void)sb_v2_configGatewayTimingScanTimePoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                       sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0718，duration:扫描时长(2字节，单位s)，interval:扫描间隔(2字节，单位s)
+ (void)sb_v2_configGatewayPeriodicScanParams:(NSInteger)duration
                                     interval:(NSInteger)interval
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0720
+ (void)sb_v2_configGatewayScanAlwaysReportInterval:(NSInteger)interval
                                            sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0728，scanDuration:扫描时长，scanInterval:扫描间隔，reportInterval:上报间隔(均为2字节，单位s)
+ (void)sb_v2_configGatewayPeriodicScanReportParams:(NSInteger)scanDuration
                                       scanInterval:(NSInteger)scanInterval
                                     reportInterval:(NSInteger)reportInterval
                                           sucBlock:(void (^)(void))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0730，pointList:hour(0~24)+minuteGear(0~5，依次对应00/10/20/30/40/50分)，每点下发1字节(单位10分钟)，0点按协议下发144
+ (void)sb_v2_configGatewayScanAlwaysReportTimePoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                             sucBlock:(void (^)(void))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0738
+ (void)sb_v2_configGatewayTimingScanReportDuration:(NSInteger)duration
                                            sucBlock:(void (^)(void))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0739，pointList:hour(0~24)+minuteGear(0~5，依次对应00/10/20/30/40/50分)，每点下发1字节(单位10分钟)，0点按协议下发144
+ (void)sb_v2_configGatewayTimingScanReportScanPoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                             sucBlock:(void (^)(void))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x073A，pointList:hour(0~24)+minuteGear(0~5，依次对应00/10/20/30/40/50分)，每点下发1字节(单位10分钟)，0点按协议下发144
+ (void)sb_v2_configGatewayTimingScanReportReportPoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                               sucBlock:(void (^)(void))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0740，duration:扫描时长(2字节，单位s)，interval:扫描间隔(2字节，单位s)
+ (void)sb_v2_configGatewayPeriodicScanReportScanParams:(NSInteger)duration
                                               interval:(NSInteger)interval
                                               sucBlock:(void (^)(void))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0741，pointList:hour(0~24)+minuteGear(0~5，依次对应00/10/20/30/40/50分)，每点下发1字节(单位10分钟)，0点按协议下发144
+ (void)sb_v2_configGatewayPeriodicScanReportReportPoint:(NSArray <mk_sb_gatewayTimePointProtocol> *)pointList
                                                 sucBlock:(void (^)(void))sucBlock
                                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0750，statusList:依次为MAC、RSSI、时间戳、UUID、Major、Minor、Measured RSSI、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBeaconContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0751，statusList:依次为MAC、RSSI、时间戳、Measured RSSI、Namespace ID、Instance ID、广播包、扫描响应开关，按Bit0开始拼包，共1字节
+ (void)sb_v2_configGatewayUIDContent:(NSArray <NSNumber *> *)statusList
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0752，statusList:依次为MAC、RSSI、时间戳、Measured RSSI、URL、广播包、扫描响应开关，按Bit0开始拼包，共1字节
+ (void)sb_v2_configGatewayURLContent:(NSArray <NSNumber *> *)statusList
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0753，statusList:依次为MAC、RSSI、时间戳、Version、Battery、Temperature、ADV_CNT、SEC_CNT、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayTLMContent:(NSArray <NSNumber *> *)statusList
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0754，statusList:依次为MAC、RSSI、时间戳、Tx Power、Ranging Data、广播间隔、Battery、采样率、满量程、运动阈值、三轴数据、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPAccContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0755，statusList:依次为MAC、RSSI、时间戳、Tx Power、Ranging Data、广播间隔、Battery、Temperature、Humidity、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPTHContent:(NSArray <NSNumber *> *)statusList
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0756，statusList:依次为MAC、RSSI、时间戳、Tx Power、Ranging Data、广播间隔、Battery、设备属性、开关状态、固件版本、设备名称、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPInfoContent:(NSArray <NSNumber *> *)statusList
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0757，statusList:依次为MAC、RSSI、时间戳、传感器状态、门磁计数、运动计数、三轴数据、Temperature、Humidity、Battery、Tag ID、设备名称、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPTagContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0759，statusList:依次为MAC、RSSI、时间戳、Mfg、Beacon、Battery、Ranging、User、Sub Type、设备名称、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPTofContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075A，statusList:依次为MAC、RSSI、时间戳、延时响应、门磁状态、传感器灵敏度、传感器检测、Battery、Major、Minor、RSSI@1M、设备名称、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPPirContent:(NSArray <NSNumber *> *)statusList
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075B，statusList:依次为MAC、RSSI、时间戳、UUID、Major、Minor、Measured RSSI、Tx Power、广播间隔、广播包、扫描响应开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayBXPBeaconContent:(NSArray <NSNumber *> *)statusList
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075C，statusList:依次为MAC、RSSI、时间戳、帧类型、状态标志、触发次数、Device ID、固件类型、设备名称、满量程、运动阈值、三轴数据、Temperature、Ranging Data、Battery、Tx Power、广播包、扫描响应开关，按Bit0开始拼包，共3字节
+ (void)sb_v2_configGatewayBXPButtonContent:(NSArray <NSNumber *> *)statusList
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x075D，statusList:依次为MAC、RSSI、时间戳、Mfg ID、Adv Type、Voltage、Temperature、Sec Cnt、触发状态、广播包开关，按Bit0开始拼包，共2字节
+ (void)sb_v2_configGatewayNanoBeaconContent:(NSArray <NSNumber *> *)statusList
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0770，statusList:依次为MAC、RSSI、时间戳、广播包原始数据、回应包原始数据，按Bit0开始拼包，共1字节
+ (void)sb_v2_configGatewayOtherTypeContent:(NSArray <NSNumber *> *)statusList
                                   sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0771，最多10组，每组格式：TYPE(1字节) + 最小位置(1字节) + 最大位置(1字节)
+ (void)sb_v2_configGatewayOtherBlockOptions:(NSArray <mk_sb_otherTypeBlockDataProtocol>*)options
                                    sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************定位参数************************************************

/// cmd 0x0800
+ (void)sb_v2_configOfflineFixStatus:(BOOL)offline
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0801
+ (void)sb_v2_configLCGpsExtrmeModeStatus:(BOOL)extrmeMode
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0808
+ (void)sb_v2_configOutdoorBLEReportInterval:(NSInteger)bleInterval
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0809
+ (void)sb_v2_configOutdoorGPSReportInterval:(NSInteger)gpsInterval
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0810
+ (void)sb_v2_configWifiFixMechanism:(NSInteger)mechanism
                             sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0811
+ (void)sb_v2_configWifiPositioningTimeout:(NSInteger)timeout
                                   sucBlock:(void (^)(void))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0812
+ (void)sb_v2_configWifiNumberOfBSSID:(NSInteger)number
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0813
+ (void)sb_v2_configWifiDataType:(NSInteger)dataType
                         sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0820
+ (void)sb_v2_configBluetoothFixMechanism:(NSInteger)priority
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0821
+ (void)sb_v2_configBlePositioningTimeout:(NSInteger)timeout
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0822
+ (void)sb_v2_configBlePositioningNumberOfMac:(NSInteger)number
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0823
+ (void)sb_v2_configBeaconVoltageReportStatus:(BOOL)isOn
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0831
+ (void)sb_v2_configLCPDOP:(NSInteger)pdop
                   sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0833
+ (void)sb_v2_configLCGNSSStatelliteDataReportStatus:(BOOL)isOn
                                          sucBlock:(void (^)(void))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0834
+ (void)sb_v2_configLCAltitudeReportStatus:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0843
+ (void)sb_v2_configLCPositioningTimeout:(NSInteger)timeout
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0844
+ (void)sb_v2_configLCFineFixTimeout:(NSInteger)timeout
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0860
+ (void)sb_v2_configLRGPSDataType:(NSInteger)dataType
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0861
+ (void)sb_v2_configLRPositioningTimeout:(NSInteger)timeout
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0862
+ (void)sb_v2_configLRStatelliteThreshold:(NSInteger)threshold
                                  sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0863
+ (void)sb_v2_configLRPositioningSystem:(NSInteger)postionSystem
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0864，aiding:YES下发00(辅助定位)，NO下发01(自动扫描定位)
+ (void)sb_v2_configLRAutonomousAiding:(BOOL)aiding
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0865，latitude/longitude:纬度、经度(按设备原始整数值)，各自下发4字节
+ (void)sb_v2_configLRLatitudeLongitude:(NSInteger)latitude
                              longitude:(NSInteger)longitude
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0866，start/end:星历开始、结束状态通知开关，依次下发1字节01/00
+ (void)sb_v2_configLRNotifyOnEphemerisStatus:(BOOL)start
                                          end:(BOOL)end
                                     sucBlock:(void (^)(void))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙网关过滤************************************************

/// cmd 0x0B01
+ (void)sb_v2_configGatewayRssiFilter:(NSInteger)rssi
                              sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0B02
+ (void)sb_v2_configGatewayFilterRelationship:(NSInteger)relationship
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0B03，statusList:14种设备类型的过滤开关，每项依次下发1字节01/00
+ (void)sb_v2_configGatewayDeviceTypeFilter:(NSArray <NSNumber *> *)statusList
                                    sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式事件开关************************************************

/// cmd 0x0340
+ (void)sb_v2_configMotionModeStartEvent:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0341
+ (void)sb_v2_configMotionModeFixOnStart:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0350
+ (void)sb_v2_configMotionModeTripEvent:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0351
+ (void)sb_v2_configMotionModeFixInTrip:(BOOL)isOn
                                sucBlock:(void (^)(void))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0360
+ (void)sb_v2_configMotionModeEndEvent:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0361
+ (void)sb_v2_configMotionModeFixOnEnd:(BOOL)isOn
                               sucBlock:(void (^)(void))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0370
+ (void)sb_v2_configMotionModeFixOnStationary:(BOOL)isOn
                                      sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************报警退出时长************************************************

/// cmd 0x0681
+ (void)sb_v2_configAlertExitTime:(NSInteger)exitTime
                          sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0691
+ (void)sb_v2_configSosExitTime:(NSInteger)exitTime
                        sucBlock:(void (^)(void))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************消息类型上行配置************************************************

/// cmd 0x0550，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configDeviceInfoPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0551，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configHeartbeatPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0552，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configLowPowerPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0553，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configShutdownPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0554，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configEventPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0555，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configPositioningPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x0556，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configBatteryPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055A，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configLocalStoragePayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055B，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configGPSLimitPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055C，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configGatewayPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;
/// cmd 0x055D，type:确认帧开关(0/1)，maxTimes:传输次数索引(0~3)，下发时+1
+ (void)sb_v2_configProductConfigPayloadWithMessageType:(mk_sb_loraWanMessageType)type
                              retransmissionTimes:(NSInteger)times
                                         sucBlock:(void (^)(void))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
