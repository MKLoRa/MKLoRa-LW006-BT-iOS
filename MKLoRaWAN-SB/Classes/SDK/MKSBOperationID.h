
typedef NS_ENUM(NSInteger, mk_sb_taskOperationID) {
    mk_sb_defaultTaskOperationID,
    
#pragma mark - Read
    mk_sb_taskReadDeviceModelOperation,        //读取产品型号
    mk_sb_taskReadFirmwareOperation,           //读取固件版本
    mk_sb_taskReadHardwareOperation,           //读取硬件类型
    mk_sb_taskReadSoftwareOperation,           //读取软件版本
    mk_sb_taskReadManufacturerOperation,       //读取厂商信息
    mk_sb_taskReadDeviceTypeOperation,         //读取产品类型
    
#pragma mark - 系统参数读取
    mk_sb_taskReadTimeZoneOperation,            //读取时区
    mk_sb_taskReadMacAddressOperation,              //读取mac地址
    mk_sb_taskReadSelftestStatusOperation,          //读取自检故障原因
    mk_sb_taskReadPCBAStatusOperation,              //读取产测状态
    mk_sb_taskReadBatteryVoltageOperation,          //读取电池电量
    mk_sb_taskReadWorkModeOperation,            //读取工作模式
    mk_sb_taskReadShutdownPayloadStatusOperation,   //读取关机信息上报状态
    mk_sb_taskReadOffByButtonOperation,             //读取按键关机功能开关
    mk_sb_taskReadLowPowerPayloadStatusOperation,   //读取低电触发心跳开关状态
    mk_sb_taskReadLowPowerPromptOperation,          //读取低电百分比
    mk_sb_taskReadHeartbeatIntervalOperation,   //读取设备心跳间隔
    mk_sb_taskReadThreeAxisWakeupConditionsOperation,       //读取三轴唤醒条件
    mk_sb_taskReadThreeAxisMotionParametersOperation,       //读取运动检测判断条件
    mk_sb_taskReadBuzzerSoundTypeOperation,         //读取蜂鸣器声效选择
    mk_sb_taskReadVibrationIntensityOperation,      //读取马达震动强度
    mk_sb_taskReadMotorStateOperation,              //读取马达异常状态
    mk_sb_taskReadIndicatorSettingsOperation,   //读取指示灯开关状态
    mk_sb_taskReadBatteryInformationOperation,      //读取电池电量消耗
    mk_sb_taskReadAutoPowerOnOperation,             //读取充电自动开机开关
    mk_sb_taskReadHardwareTypeOperation,            //读取硬件版本

#pragma mark - 蓝牙参数读取
    mk_sb_taskReadConnectationNeedPasswordOperation,    //读取连接是否需要密码
    mk_sb_taskReadPasswordOperation,                    //读取连接密码
    mk_sb_taskReadBroadcastTimeoutOperation,            //读取蓝牙广播超时时间
    mk_sb_taskReadTxPowerOperation,                     //读取蓝牙TX Power
    mk_sb_taskReadDeviceNameOperation,                  //读取广播名称
    mk_sb_taskReadAdvIntervalOperation,                 //读取广播间隔
    
#pragma mark - 模式相关参数读取
    mk_sb_taskReadStandbyModePositioningStrategyOperation,          //读取待机模式定位策略
    mk_sb_taskReadPeriodicModePositioningStrategyOperation,         //读取定期模式定位策略
    mk_sb_taskReadPeriodicModeReportIntervalOperation,              //读取定期模式上报间隔
    mk_sb_taskReadTimingModePositioningStrategyOperation,           //读取定时模式定位策略
    mk_sb_taskReadTimingModeReportingTimePointOperation,            //读取定时模式时间点
    mk_sb_taskReadMotionModeEventsOperation,                        //读取运动模式事件
    mk_sb_taskReadMotionModeNumberOfFixOnStartOperation,            //读取运动开始定位上报次数
    mk_sb_taskReadMotionModePosStrategyOnStartOperation,            //读取运动开始定位策略
    mk_sb_taskReadMotionModeReportIntervalInTripOperation,          //读取运动中定位间隔
    mk_sb_taskReadMotionModePosStrategyInTripOperation,             //读取运动中定位策略
    mk_sb_taskReadMotionModeTripEndTimeoutOperation,                //读取运动结束判断时间
    mk_sb_taskReadMotionModeNumberOfFixOnEndOperation,              //读取运动结束定位次数
    mk_sb_taskReadMotionModeReportIntervalOnEndOperation,           //读取运动结束定位间隔
    mk_sb_taskReadMotionModePosStrategyOnEndOperation,              //读取运动结束定位策略
    mk_sb_taskReadMotionModePosStrategyOnStationaryOperation,       //读取静止状态下的定位策略
    mk_sb_taskReadMotionModeReportIntervalOnStationaryOperation,    //读取静止状态下的定位间隔
    mk_sb_taskReadDownlinkForPositioningStrategyOperation,          //读取下行请求定位策略
    
#pragma mark - 蓝牙扫描过滤参数读取
    mk_sb_taskReadScanningPHYTypeOperation,             //读取蓝牙扫描PHY选择
    mk_sb_taskReadRssiFilterValueOperation,             //读取RSSI过滤规则
    mk_sb_taskReadFilterRelationshipOperation,          //读取广播内容过滤逻辑
    mk_sb_taskReadFilterByMacPreciseMatchOperation, //读取精准过滤MAC开关
    mk_sb_taskReadFilterByMacReverseFilterOperation,    //读取反向过滤MAC开关
    mk_sb_taskReadFilterMACAddressListOperation,        //读取MAC过滤列表
    mk_sb_taskReadFilterByAdvNamePreciseMatchOperation, //读取精准过滤ADV Name开关
    mk_sb_taskReadFilterByAdvNameReverseFilterOperation,    //读取反向过滤ADV Name开关
    mk_sb_taskReadFilterAdvNameListOperation,           //读取ADV Name过滤列表
    mk_sb_taskReadFilterTypeStatusOperation,            //读取过滤设备类型开关
    mk_sb_taskReadFilterByBeaconStatusOperation,        //读取iBeacon类型过滤开关
    mk_sb_taskReadFilterByBeaconMajorRangeOperation,    //读取iBeacon类型Major范围
    mk_sb_taskReadFilterByBeaconMinorRangeOperation,    //读取iBeacon类型Minor范围
    mk_sb_taskReadFilterByBeaconUUIDOperation,          //读取iBeacon类型UUID
    mk_sb_taskReadFilterByUIDStatusOperation,                //读取UID类型过滤开关
    mk_sb_taskReadFilterByUIDNamespaceIDOperation,           //读取UID类型过滤的Namespace ID
    mk_sb_taskReadFilterByUIDInstanceIDOperation,            //读取UID类型过滤的Instance ID
    mk_sb_taskReadFilterByURLStatusOperation,               //读取URL类型过滤开关
    mk_sb_taskReadFilterByURLContentOperation,              //读取URL过滤的内容
    mk_sb_taskReadFilterByTLMStatusOperation,               //读取TLM过滤开关
    mk_sb_taskReadFilterByTLMVersionOperation,              //读取TLM过滤类型
    mk_sb_taskReadFilterByBXPBeaconStatusOperation,      //读取BXP-iBeacon类型过滤开关
    mk_sb_taskReadFilterByBXPBeaconMajorRangeOperation,    //读取BXP-iBeacon类型Major范围
    mk_sb_taskReadFilterByBXPBeaconMinorRangeOperation,    //读取BXP-iBeacon类型Minor范围
    mk_sb_taskReadFilterByBXPBeaconUUIDOperation,          //读取BXP-iBeacon类型UUID
    mk_sb_taskReadBXPButtonFilterStatusOperation,           //读取BXP-Button过滤条件开关
    mk_sb_taskReadBXPButtonAlarmFilterStatusOperation,      //读取BXP-Button报警过滤开关
    mk_sb_taskReadFilterByBXPTagIDStatusOperation,         //读取BXP-TagID类型开关
    mk_sb_taskReadPreciseMatchTagIDStatusOperation,        //读取BXP-TagID类型精准过滤tagID开关
    mk_sb_taskReadReverseFilterTagIDStatusOperation,    //读取读取BXP-TagID类型反向过滤tagID开关
    mk_sb_taskReadFilterBXPTagIDListOperation,             //读取BXP-TagID过滤规则
    mk_sb_taskReadFilterByPirStatusOperation,           //读取PIR过滤开关
    mk_sb_taskReadFilterByPirDetectionStatusOperation,  //读取PIR设备过滤sensor_detection_status
    mk_sb_taskReadFilterByPirSensorSensitivityOperation,    //读取PIR设备过滤sensor_sensitivity
    mk_sb_taskReadFilterByPirDoorStatusOperation,           //读取PIR设备过滤door_status
    mk_sb_taskReadFilterByPirDelayResponseStatusOperation,  //读取PIR设备过滤delay_response_status
    mk_sb_taskReadFilterByPirMajorRangeOperation,           //读取PIR设备Major过滤范围
    mk_sb_taskReadFilterByPirMinorRangeOperation,           //读取PIR设备Minor过滤范围
    mk_sb_taskReadFilterByOtherStatusOperation,         //读取Other过滤条件开关
    mk_sb_taskReadFilterByOtherRelationshipOperation,   //读取Other过滤条件的逻辑关系
    mk_sb_taskReadFilterByOtherConditionsOperation,     //读取Other的过滤条件列表
    
#pragma mark - 定位参数读取
    mk_sb_taskReadWifiDataTypeOperation,        //读取WIFI定位数据格式
    mk_sb_taskReadWifiFixMechanismOperation,    //读取WIFI定位机制
    mk_sb_taskReadWifiPositioningTimeoutOperation,  //读取WIFI扫描超时时间
    mk_sb_taskReadWifiNumberOfBSSIDOperation,       //读取WIFI定位成功BSSID数量
    mk_sb_taskReadBluetoothFixMechanismOperation,           //读取蓝牙定位机制选择
    mk_sb_taskReadBlePositioningTimeoutOperation,   //读取蓝牙定位超时时间
    mk_sb_taskReadBlePositioningNumberOfMacOperation,   //读取蓝牙定位成功MAC数量
    mk_sb_taskReadGPSPositioningOperation,          //读取GPS选择
    mk_sb_taskReadLCGpsExtrmeModeStatusOperation,       //读取GPS极限上传模式
    mk_sb_taskReadLCPositioningTimeoutOperation,        //读取GPS定位超时时间(L76C)
    mk_sb_taskReadLCPDOPOperation,                      //读取GPSPDOP配置(L76C)
    mk_sb_taskReadLRGPSDataTypeOperation,               //读取GPS定位数据格式(LR1110)
    mk_sb_taskReadLRPositioningTimeoutOperation,        //读取GPS定位超时时间(LR1110)
    mk_sb_taskReadLRStatelliteThresholdOperation,       //读取GPS搜星数量(LR1110)
    mk_sb_taskReadLRPositioningSystemOperation,         //读取定位系统(LR1110)
    mk_sb_taskReadLRAutonomousAidingOperation,          //读取定位方式选择(LR1110)
    mk_sb_taskReadLRLatitudeLongitudeOperation,         //读取辅助定位经纬度(LR1110)
    mk_sb_taskReadLRNotifyOnEphemerisStatusOperation,  //读取星历开始更新事件开关(LR1110)
    mk_sb_taskReadOfflineFixStatusOperation,    //读取离线定位功能开关状态
    
#pragma mark - 设备控制参数配置
    mk_sb_taskPowerOffOperation,                        //关机
    mk_sb_taskRestartDeviceOperation,                   //配置设备重新入网
    mk_sb_taskFactoryResetOperation,                    //设备恢复出厂设置
    mk_sb_taskConfigDeviceTimeOperation,                //配置时间戳
    mk_sb_taskConfigTimeZoneOperation,                  //配置时区
    mk_sb_taskConfigWorkModeOperation,                  //配置工作模式
    mk_sb_taskConfigShutdownPayloadStatusOperation,     //配置关机信息上报状态
    mk_sb_taskConfigOFFByButtonOperation,               //配置按键关机开关状态
    mk_sb_taskConfigLowPowerPayloadStatusOperation,     //配置低电触发心跳开关状态
    mk_sb_taskConfigLowPowerPromptOperation,            //配置低电百分比
    mk_sb_taskConfigHeartbeatIntervalOperation,         //配置设备心跳间隔
    mk_sb_taskConfigThreeAxisWakeupConditionsOperation,         //配置三轴唤醒条件
    mk_sb_taskConfigThreeAxisMotionParametersOperation,         //配置运动检测判断
    mk_sb_taskConfigBuzzerSoundTypeOperation,           //配置蜂鸣器声效选择
    mk_sb_taskConfigVibrationIntensityOperation,        //配置马达震动强度
    mk_sb_taskResetMotorStateOperation,                 //清除马达异常状态
    mk_sb_taskConfigIndicatorSettingsOperation,         //配置指示灯开关状态
    mk_sb_taskBatteryResetOperation,                    //清除电池电量数据
    mk_sb_taskConfigAutoPowerOnOperation,               //配置充电自动开机开关
    
    
    
    
    
    
    
    
    
    
    
#pragma mark - 蓝牙参数配置
    mk_sb_taskConfigNeedPasswordOperation,              //配置是否需要连接密码
    mk_sb_taskConfigPasswordOperation,                  //配置连接密码
    mk_sb_taskConfigBroadcastTimeoutOperation,          //配置蓝牙广播超时时间
    mk_sb_taskConfigTxPowerOperation,                   //配置蓝牙TX Power
    mk_sb_taskConfigDeviceNameOperation,                //配置蓝牙广播名称
    mk_sb_taskConfigAdvIntervalOperation,               //配置蓝牙广播间隔
    
#pragma mark - 配置模式相关参数
    mk_sb_taskConfigStandbyModePositioningStrategyOperation,        //配置待机模式定位策略
    mk_sb_taskConfigPeriodicModePositioningStrategyOperation,       //配置定期模式定位策略
    mk_sb_taskConfigPeriodicModeReportIntervalOperation,            //配置定期模式上报间隔
    mk_sb_taskConfigTimingModePositioningStrategyOperation,         //配置定时模式定位策略
    mk_sb_taskConfigTimingModeReportingTimePointOperation,          //配置定时模式时间点
    mk_sb_taskConfigMotionModeEventsOperation,                      //配置运动模式事件
    mk_sb_taskConfigMotionModeNumberOfFixOnStartOperation,          //配置运动开始定位上报次数
    mk_sb_taskConfigMotionModePosStrategyOnStartOperation,          //配置运动开始定位策略
    mk_sb_taskConfigMotionModeReportIntervalInTripOperation,        //配置运动中定位间隔
    mk_sb_taskConfigMotionModePosStrategyInTripOperation,           //配置运动中定位策略
    mk_sb_taskConfigMotionModeTripEndTimeoutOperation,              //配置运动结束判断时间
    mk_sb_taskConfigMotionModeNumberOfFixOnEndOperation,            //配置运动结束定位次数
    mk_sb_taskConfigMotionModeReportIntervalOnEndOperation,         //配置运动结束定位间隔
    mk_sb_taskConfigMotionModePosStrategyOnEndOperation,            //配置运动结束定位策略
    mk_sb_taskConfigMotionModePosStrategyOnStationaryOperation,     //配置静止状态下的定位策略
    mk_sb_taskConfigMotionModeReportIntervalOnStationaryOperation,  //配置静止状态下的定位间隔
    mk_sb_taskConfigDownlinkForPositioningStrategyOperation,        //配置下行请求定位策略
    
    
#pragma mark - 蓝牙扫描过滤参数配置
    mk_sb_taskConfigScanningPHYTypeOperation,           //配置蓝牙扫描PHY选择
    mk_sb_taskConfigRssiFilterValueOperation,           //配置rssi过滤规则
    mk_sb_taskConfigFilterRelationshipOperation,        //配置广播内容过滤逻辑
    mk_sb_taskConfigFilterByMacPreciseMatchOperation,   //配置精准过滤MAC开关
    mk_sb_taskConfigFilterByMacReverseFilterOperation,  //配置反向过滤MAC开关
    mk_sb_taskConfigFilterMACAddressListOperation,      //配置MAC过滤规则
    mk_sb_taskConfigFilterByAdvNamePreciseMatchOperation,   //配置精准过滤Adv Name开关
    mk_sb_taskConfigFilterByAdvNameReverseFilterOperation,  //配置反向过滤Adv Name开关
    mk_sb_taskConfigFilterAdvNameListOperation,             //配置Adv Name过滤规则
    mk_sb_taskConfigFilterByBeaconStatusOperation,          //配置iBeacon类型过滤开关
    mk_sb_taskConfigFilterByBeaconMajorOperation,           //配置iBeacon类型过滤的Major范围
    mk_sb_taskConfigFilterByBeaconMinorOperation,           //配置iBeacon类型过滤的Minor范围
    mk_sb_taskConfigFilterByBeaconUUIDOperation,            //配置iBeacon类型过滤的UUID
    mk_sb_taskConfigFilterByUIDStatusOperation,                 //配置UID类型过滤的开关状态
    mk_sb_taskConfigFilterByUIDNamespaceIDOperation,            //配置UID类型过滤的Namespace ID
    mk_sb_taskConfigFilterByUIDInstanceIDOperation,             //配置UID类型过滤的Instance ID
    mk_sb_taskConfigFilterByURLStatusOperation,                 //配置URL类型过滤的开关状态
    mk_sb_taskConfigFilterByURLContentOperation,                //配置URL类型过滤的内容
    mk_sb_taskConfigFilterByTLMStatusOperation,                 //配置TLM过滤开关
    mk_sb_taskConfigFilterByTLMVersionOperation,                //配置TLM过滤数据类型
    mk_sb_taskConfigFilterByBXPBeaconStatusOperation,          //配置BXP-iBeacon类型过滤开关
    mk_sb_taskConfigFilterByBXPBeaconMajorOperation,           //配置BXP-iBeacon类型过滤的Major范围
    mk_sb_taskConfigFilterByBXPBeaconMinorOperation,           //配置BXP-iBeacon类型过滤的Minor范围
    mk_sb_taskConfigFilterByBXPBeaconUUIDOperation,            //配置BXP-iBeacon类型过滤的UUID
    mk_sb_taskConfigFilterByBXPDeviceInfoStatusOperation,       //配置BXP-DeviceInfo过滤开关
    mk_sb_taskConfigBXPAccFilterStatusOperation,            //配置BeaconX Pro-ACC设备过滤开关
    mk_sb_taskConfigBXPTHFilterStatusOperation,             //配置BeaconX Pro-TH设备过滤开关
    mk_sb_taskConfigFilterByBXPButtonStatusOperation,           //配置BXP-Button过滤开关
    mk_sb_taskConfigFilterByBXPButtonAlarmStatusOperation,      //配置BXP-Button类型过滤内容
    mk_sb_taskConfigFilterByBXPTagIDStatusOperation,            //配置BXP-TagID类型过滤开关
    mk_sb_taskConfigPreciseMatchTagIDStatusOperation,           //配置BXP-TagID类型精准过滤Tag-ID开关
    mk_sb_taskConfigReverseFilterTagIDStatusOperation,          //配置BXP-TagID类型反向过滤Tag-ID开关
    mk_sb_taskConfigFilterBXPTagIDListOperation,                //配置BXP-TagID过滤规则
    mk_sb_taskConfigFilterByPirStatusOperation,             //配置PIR设备过滤开关
    mk_sb_taskConfigFilterByPirDetectionStatusOperation,    //配置PIR设备过滤sensor_detection_status
    mk_sb_taskConfigFilterByPirSensorSensitivityOperation,  //配置PIR设备过滤sensor_sensitivity
    mk_sb_taskConfigFilterByPirDoorStatusOperation,         //配置PIR设备过滤door_status
    mk_sb_taskConfigFilterByPirDelayResponseStatusOperation,    //配置PIR设备过滤delay_response_status
    mk_sb_taskConfigFilterByPirMajorOperation,                  //配置PIR设备Major过滤范围
    mk_sb_taskConfigFilterByPirMinorOperation,                  //配置PIR设备Minor过滤范围
    mk_sb_taskConfigFilterByOtherStatusOperation,           //配置Other过滤关系开关
    mk_sb_taskConfigFilterByOtherRelationshipOperation,     //配置Other过滤条件逻辑关系
    mk_sb_taskConfigFilterByOtherConditionsOperation,       //配置Other过滤条件列表
    


#pragma mark - 定位参数配置
    mk_sb_taskConfigLCGpsExtrmeModeStatusOperation,         //配置GPS极限上传模式(L76C)
    mk_sb_taskConfigLCPositioningTimeoutOperation,          //配置GPS定位超时时间(L76C)
    mk_sb_taskConfigLCPDOPOperation,                        //配置PDOP(L76C)
    mk_sb_taskConfigLRGPSDataTypeOperation,                 //配置GPS定位数据格式(LR1110)
    mk_sb_taskConfigLRPositioningTimeoutOperation,          //配置GPS定位超时时间(LR1110)
    mk_sb_taskConfigLRStatelliteThresholdOperation,         //配置GPS搜星数量(LR1110)
    mk_sb_taskConfigLRPositioningSystemOperation,           //配置GPS定位星座(LR1110)
    mk_sb_taskConfigLRAutonomousAidingOperation,            //配置定位方式选择(LR1110)
    mk_sb_taskConfigLRLatitudeLongitudeOperation,           //配置辅助定位经纬度(LR1110)
    mk_sb_taskConfigLRNotifyOnEphemerisStatusOperation,     //配置星历开始更新事件开关(LR1110)
    
    
    
    mk_sb_taskConfigWifiDataTypeOperation,              //配置WIFI定位数据格式
    mk_sb_taskConfigWifiFixMechanismOperation,          //配置wifi定位机制
    mk_sb_taskConfigWifiPositioningTimeoutOperation,    //配置WIFI扫描超时时间
    mk_sb_taskConfigWifiNumberOfBSSIDOperation,         //配置WIFI定位成功BSSID数量
    mk_sb_taskConfigBluetoothFixMechanismOperation,             //配置蓝牙定位机制
    mk_sb_taskConfigBlePositioningTimeoutOperation,     //配置蓝牙定位超时时间
    mk_sb_taskConfigBlePositioningNumberOfMacOperation,     //配置蓝牙定位mac数量
    mk_sb_taskConfigGPSPositioningOperation,            //配置GPS选择
    mk_sb_taskConfigOfflineFixOperation,                //配置离线定位功能开关状态
    
#pragma mark - 密码特征
    mk_sb_connectPasswordOperation,             //连接设备时候发送密码
    
#pragma mark - 设备LoRa参数读取
    mk_sb_taskReadLorawanNetworkStatusOperation,    //读取LoRaWAN网络状态
    mk_sb_taskReadLorawanRegionOperation,           //读取LoRaWAN频段
    mk_sb_taskReadLorawanModemOperation,            //读取LoRaWAN入网类型
    mk_sb_taskReadLorawanDEVEUIOperation,           //读取LoRaWAN DEVEUI
    mk_sb_taskReadLorawanAPPEUIOperation,           //读取LoRaWAN APPEUI
    mk_sb_taskReadLorawanAPPKEYOperation,           //读取LoRaWAN APPKEY
    mk_sb_taskReadLorawanDEVADDROperation,          //读取LoRaWAN DEVADDR
    mk_sb_taskReadLorawanAPPSKEYOperation,          //读取LoRaWAN APPSKEY
    mk_sb_taskReadLorawanNWKSKEYOperation,          //读取LoRaWAN NWKSKEY
    mk_sb_taskReadLorawanCHOperation,               //读取LoRaWAN CH
    mk_sb_taskReadLorawanDROperation,               //读取LoRaWAN DR
    mk_sb_taskReadLorawanUplinkStrategyOperation,   //读取LoRaWAN数据发送策略
    mk_sb_taskReadLorawanDutyCycleStatusOperation,  //读取dutycyle
    mk_sb_taskReadLorawanADRACKLimitOperation,              //读取ADR_ACK_LIMIT
    mk_sb_taskReadLorawanADRACKDelayOperation,              //读取ADR_ACK_DELAY
    mk_sb_taskReadLorawanDevTimeSyncIntervalOperation,  //读取同步时间同步间隔
    mk_sb_taskReadLorawanNetworkCheckIntervalOperation, //读取网络确认间隔
    mk_sb_taskReadDeviceInfoPayloadDataOperation,       //读取设备信息包上行配置
    mk_sb_taskReadHeartbeatPayloadDataOperation,        //读取心跳数据包上行配置
    mk_sb_taskReadLowPowerPayloadDataOperation,         //读取低电状态数据包上行配置
    mk_sb_taskReadEventPayloadDataOperation,            //读取事件信息包上行配置
    mk_sb_taskReadGPSLimitPayloadDataOperation,         //读取GPS极限定位数据包上行配置
    mk_sb_taskReadPositioningPayloadDataOperation,      //读取定位数据包上行配置
    
#pragma mark - 辅助功能读取
    mk_sb_taskReadDownlinkPositioningStrategyOperation,     //读取下行请求定位策略
    mk_sb_taskReadManDownDetectionOperation,                //读取闲置功能使能
    mk_sb_taskReadManDownPositioningStrategyOperation,      //读取ManDown定位策略
    mk_sb_taskReadManDownDetectionTimeoutOperation,         //读取ManDown检测超时时间
    mk_sb_taskReadManDownReportIntervalOperation,           //读取ManDown定位数据上报间隔
    mk_sb_taskReadAlarmTypeOperation,                       //读取报警类型选择
    mk_sb_taskReadExitAlarmTypeTimeOperation,               //读取退出报警按键时长
    mk_sb_taskReadAlertAlarmTriggerModeOperation,           //读取Alert报警触发按键模式
    mk_sb_taskReadAlertAlarmPositioningStrategyOperation,   //读取Alert报警定位策略
    mk_sb_taskReadAlertAlarmNotifyStatusOperation,          //读取Alert报警事件通知
    mk_sb_taskReadSosAlarmTriggerModeOperation,             //读取SOS报警触发按键模式
    mk_sb_taskReadSosAlarmPositioningStrategyOperation,     //读取SOS报警定位策略
    mk_sb_taskReadSosAlarmReportIntervalOperation,          //读取SOS报警数据上报间隔
    mk_sb_taskReadSosAlarmNotifyStatusOperation,            //读取SOS报警事件通知
    
#pragma mark - 室外定位参数
    mk_sb_taskReadOutdoorBLEReportIntervalOperation,    //读取室外蓝牙定位上报间隔
    mk_sb_taskReadOutdoorGPSReportIntervalOperation,    //读取室外GPS定位上报间隔
    
#pragma mark - 设备LoRa参数配置
    mk_sb_taskConfigRegionOperation,                    //配置LoRaWAN的region
    mk_sb_taskConfigModemOperation,                     //配置LoRaWAN的入网类型
    mk_sb_taskConfigDEVEUIOperation,                    //配置LoRaWAN的devEUI
    mk_sb_taskConfigAPPEUIOperation,                    //配置LoRaWAN的appEUI
    mk_sb_taskConfigAPPKEYOperation,                    //配置LoRaWAN的appKey
    mk_sb_taskConfigDEVADDROperation,                   //配置LoRaWAN的DevAddr
    mk_sb_taskConfigAPPSKEYOperation,                   //配置LoRaWAN的APPSKEY
    mk_sb_taskConfigNWKSKEYOperation,                   //配置LoRaWAN的NwkSKey
    mk_sb_taskConfigCHValueOperation,                   //配置LoRaWAN的CH值
    mk_sb_taskConfigDRValueOperation,                   //配置LoRaWAN的DR值
    mk_sb_taskConfigUplinkStrategyOperation,            //配置LoRaWAN数据发送策略
    mk_sb_taskConfigDutyCycleStatusOperation,           //配置LoRaWAN的duty cycle
    mk_sb_taskConfigLorawanADRACKLimitOperation,        //配置ADR_ACK_LIMIT
    mk_sb_taskConfigLorawanADRACKDelayOperation,        //配置ADR_ACK_DELAY
    mk_sb_taskConfigTimeSyncIntervalOperation,          //配置LoRaWAN的同步指令间隔
    mk_sb_taskConfigNetworkCheckIntervalOperation,      //配置LoRaWAN的LinkCheckReq间隔
    mk_sb_taskConfigDeviceInfoPayloadOperation,         //配置设备信息包上行参数
    mk_sb_taskConfigHeartbeatPayloadOperation,          //配置心跳数据包上行参数
    mk_sb_taskConfigLowPowerPayloadOperation,           //配置低电状态数据包上行参数
    mk_sb_taskConfigEventPayloadOperation,              //配置事件信息包上行参数
    mk_sb_taskConfigGPSLimitPayloadOperation,           //配置GPS极限定位数据包上行参数
    mk_sb_taskConfigPositioningPayloadOperation,        //配置定位数据包上行参数
    
    
#pragma mark - 辅助功能配置
    mk_sb_taskConfigDownlinkPositioningStrategyOperation,  //配置下行请求定位策略
    mk_sb_taskConfigManDownDetectionStatusOperation,            //配置闲置功能使能
    mk_sb_taskConfigManDownPositioningStrategyOperation,        //配置ManDown定位策略
    mk_sb_taskConfigManDownDetectionTimeoutOperation,           //配置ManDown检测超时时间
    mk_sb_taskConfigManDownReportIntervalOperation,             //配置ManDown定位数据上报间隔
    mk_sb_taskConfigAlarmTypeOperation,                         //配置报警类型选择
    mk_sb_taskConfigExitAlarmTypeTimeOperation,                 //配置退出报警按键
    mk_sb_taskConfigAlertAlarmTriggerModeOperation,             //配置Alert报警触发按键模式
    mk_sb_taskConfigAlertAlarmPositioningStrategyOperation,     //配置Alert报警定位策略
    mk_sb_taskConfigAlertAlarmNotifyEventOperation,             //配置Alert报警事件通知
    mk_sb_taskConfigSosAlarmTriggerModeOperation,               //配置SOS报警触发按键模式
    mk_sb_taskConfigSosAlarmPositioningStrategyOperation,       //配置SOS报警定位策略
    mk_sb_taskConfigSosAlarmReportIntervalOperation,            //配置SOS报警定位数据上报间隔
    mk_sb_taskConfigSosAlarmNotifyEventOperation,               //配置SOS报警事件通知
    
#pragma mark - 存储数据协议
    mk_sb_taskReadNumberOfDaysStoredDataOperation,      //读取多少天本地存储的数据
    mk_sb_taskClearAllDatasOperation,                   //清除存储的所有数据
    mk_sb_taskPauseSendLocalDataOperation,              //暂停/恢复数据传输
    
    mk_sb_taskConfigOutdoorBLEReportIntervalOperation,      //配置室外蓝牙定位上报间隔
    mk_sb_taskConfigOutdoorGPSReportIntervalOperation,      //配置室外GPS定位上报间隔
    
#pragma mark - V2协议(CMD占2字节) 连接密码
    mk_sb_v2_connectPasswordOperation,                      //V2连接密码验证
    
#pragma mark - V2协议 设备信息
    mk_sb_v2_taskReadFirmwareOperation,                     //读取产品固件版本
    mk_sb_v2_taskReadHardwareOperation,                     //读取产品硬件版本
    mk_sb_v2_taskReadSoftwareOperation,                     //读取产品需求版本
    mk_sb_v2_taskReadDeviceModelOperation,                  //读取产品型号
    mk_sb_v2_taskReadManufacturerOperation,                 //读取厂商信息
    mk_sb_v2_taskReadMacAddressOperation,                   //读取芯片MAC
    mk_sb_v2_taskReadLR1110VersionOperation,                //读取LR1110版本信息
    mk_sb_v2_taskReadGPSModelOperation,                     //读取硬件GPS型号
    mk_sb_v2_taskReadGPSPositioningOperation,               //读取GPS定位方式
    mk_sb_v2_taskConfigGPSPositioningOperation,             //配置GPS定位方式
    mk_sb_v2_taskReadMotorStatusOperation,                  //读取马达异常状态
    mk_sb_v2_taskClearMotorStatusOperation,                 //清除马达异常状态
    mk_sb_v2_taskReadBatteryVoltageOperation,               //读取电池电压
    mk_sb_v2_taskReadFactoryTestStatusOperation,            //读取产测状态
    mk_sb_v2_taskReadSelftestStatusOperation,               //读取自检状态
    
#pragma mark - V2协议 系统参数
    mk_sb_v2_taskReadDeviceTimeOperation,                   //读取系统时间
    mk_sb_v2_taskConfigDeviceTimeOperation,                 //配置系统时间
    mk_sb_v2_taskReadTimeZoneOperation,                     //读取时区
    mk_sb_v2_taskConfigTimeZoneOperation,                   //配置时区
    mk_sb_v2_taskReadHeartbeatIntervalOperation,            //读取设备心跳间隔
    mk_sb_v2_taskConfigHeartbeatIntervalOperation,          //配置设备心跳间隔
    mk_sb_v2_taskReadIndicatorSettingsOperation,            //读取指示灯开关
    mk_sb_v2_taskConfigIndicatorSettingsOperation,          //配置指示灯开关
    mk_sb_v2_taskReadOffByButtonOperation,                  //读取按键关机开关
    mk_sb_v2_taskConfigOffByButtonOperation,                //配置按键关机开关
    mk_sb_v2_taskReadShutdownPayloadStatusOperation,        //读取关机信息包开关
    mk_sb_v2_taskConfigShutdownPayloadStatusOperation,      //配置关机信息包开关
    mk_sb_v2_taskReadThreeAxisWakeupConditionsOperation,    //读取三轴唤醒条件
    mk_sb_v2_taskConfigThreeAxisWakeupConditionsOperation,  //配置三轴唤醒条件
    mk_sb_v2_taskReadThreeAxisMotionParametersOperation,    //读取运动检测判断
    mk_sb_v2_taskConfigThreeAxisMotionParametersOperation,  //配置运动检测判断
    
#pragma mark - V2协议 设备控制
    mk_sb_v2_taskPowerOffOperation,                         //设备关机
    mk_sb_v2_taskRestartDeviceOperation,                    //重启设备
    mk_sb_v2_taskFactoryResetOperation,                     //恢复默认参数
    
#pragma mark - V2协议 电池管理
    mk_sb_v2_taskBatteryResetOperation,                     //清除电池电量数据
    mk_sb_v2_taskReadBatteryInformationOperation,           //读取当前周期电池电量消耗
    mk_sb_v2_taskReadLastCycleBatteryInformationOperation,  //读取上一周期电池电量消耗
    mk_sb_v2_taskReadAllCycleBatteryInformationOperation,   //读取所有周期电池电量消耗
    mk_sb_v2_taskReadLowPowerCondition1VoltageOperation,    //读取低电判断条件1:低电电压值
    mk_sb_v2_taskReadLowPowerCondition1IntervalOperation,   //读取低电判断条件1:最小采样间隔
    mk_sb_v2_taskReadLowPowerCondition1TimesOperation,      //读取低电判断条件1:连续采样次数
    mk_sb_v2_taskReadLowPowerCondition2VoltageOperation,    //读取低电判断条件2:低电电压值
    mk_sb_v2_taskReadLowPowerCondition2IntervalOperation,   //读取低电判断条件2:最小采样间隔
    mk_sb_v2_taskReadLowPowerCondition2TimesOperation,      //读取低电判断条件2:连续采样次数
    mk_sb_v2_taskConfigLowPowerCondition1VoltageOperation,  //配置低电判断条件1:低电电压值
    mk_sb_v2_taskConfigLowPowerCondition1IntervalOperation, //配置低电判断条件1:最小采样间隔
    mk_sb_v2_taskConfigLowPowerCondition1TimesOperation,    //配置低电判断条件1:连续采样次数
    mk_sb_v2_taskConfigLowPowerCondition2VoltageOperation,  //配置低电判断条件2:低电电压值
    mk_sb_v2_taskConfigLowPowerCondition2IntervalOperation, //配置低电判断条件2:最小采样间隔
    mk_sb_v2_taskConfigLowPowerCondition2TimesOperation,    //配置低电判断条件2:连续采样次数
    mk_sb_v2_taskReadLowPowerPromptOperation,               //读取低电百分比
    mk_sb_v2_taskConfigLowPowerPromptOperation,             //配置低电百分比
    mk_sb_v2_taskReadLowPowerPayloadStatusOperation,        //读取低电信息包开关
    mk_sb_v2_taskConfigLowPowerPayloadStatusOperation,      //配置低电信息包开关
    mk_sb_v2_taskReadAutoPowerOnOperation,                  //读取充电自动开机开关
    mk_sb_v2_taskConfigAutoPowerOnOperation,                //配置充电自动开机开关
    
#pragma mark - V2协议 蓝牙广播参数
    mk_sb_v2_taskReadConnectationNeedPasswordOperation,     //读取蓝牙登陆密码开关
    mk_sb_v2_taskConfigNeedPasswordOperation,               //配置蓝牙登陆密码开关
    mk_sb_v2_taskReadPasswordOperation,                     //读取蓝牙连接密码
    mk_sb_v2_taskConfigPasswordOperation,                   //配置蓝牙连接密码
    mk_sb_v2_taskReadBroadcastTimeoutOperation,             //读取蓝牙广播超时时间
    mk_sb_v2_taskConfigBroadcastTimeoutOperation,           //配置蓝牙广播超时时间
    mk_sb_v2_taskReadBeaconModeOperation,                   //读取Beacon模式开关
    mk_sb_v2_taskConfigBeaconModeOperation,                 //配置Beacon模式开关
    mk_sb_v2_taskReadAdvIntervalOperation,                  //读取广播间隔
    mk_sb_v2_taskConfigAdvIntervalOperation,                //配置广播间隔
    mk_sb_v2_taskReadTxPowerOperation,                      //读取蓝牙TX Power
    mk_sb_v2_taskConfigTxPowerOperation,                    //配置蓝牙TX Power
    mk_sb_v2_taskReadDeviceNameOperation,                   //读取广播名称
    mk_sb_v2_taskConfigDeviceNameOperation,                 //配置广播名称
    
#pragma mark - V2协议 工作模式
    mk_sb_v2_taskReadWorkModeOperation,                     //读取工作模式
    mk_sb_v2_taskConfigWorkModeOperation,                   //配置工作模式
    mk_sb_v2_taskReadStandbyModePosStrategyOperation,       //读取待机模式定位策略
    mk_sb_v2_taskConfigStandbyModePosStrategyOperation,     //配置待机模式定位策略
    mk_sb_v2_taskReadPeriodicModePosStrategyOperation,      //读取定期模式定位策略
    mk_sb_v2_taskConfigPeriodicModePosStrategyOperation,    //配置定期模式定位策略
    mk_sb_v2_taskReadPeriodicModeReportIntervalOperation,   //读取定期模式上报间隔
    mk_sb_v2_taskConfigPeriodicModeReportIntervalOperation, //配置定期模式上报间隔
    mk_sb_v2_taskReadTimingModePosStrategyOperation,        //读取定时模式定位策略
    mk_sb_v2_taskConfigTimingModePosStrategyOperation,      //配置定时模式定位策略
    mk_sb_v2_taskReadTimingModeTimePointOperation,          //读取定时模式时间点
    mk_sb_v2_taskConfigTimingModeTimePointOperation,        //配置定时模式时间点
    mk_sb_v2_taskReadMotionModeStartEventOperation,         //读取运动开始事件信息开关
    mk_sb_v2_taskConfigMotionModeStartEventOperation,       //配置运动开始事件信息开关
    mk_sb_v2_taskReadMotionModeFixOnStartOperation,         //读取运动开始定位开关
    mk_sb_v2_taskConfigMotionModeFixOnStartOperation,       //配置运动开始定位开关
    mk_sb_v2_taskReadMotionModePosStrategyOnStartOperation, //读取运动开始定位策略
    mk_sb_v2_taskConfigMotionModePosStrategyOnStartOperation,//配置运动开始定位策略
    mk_sb_v2_taskReadMotionModeNumberOfFixOnStartOperation, //读取运动开始定位次数
    mk_sb_v2_taskConfigMotionModeNumberOfFixOnStartOperation,//配置运动开始定位次数
    mk_sb_v2_taskReadMotionModeTripEventOperation,          //读取运动中事件信息开关
    mk_sb_v2_taskConfigMotionModeTripEventOperation,        //配置运动中事件信息开关
    mk_sb_v2_taskReadMotionModeFixInTripOperation,          //读取运动中定位开关
    mk_sb_v2_taskConfigMotionModeFixInTripOperation,        //配置运动中定位开关
    mk_sb_v2_taskReadMotionModePosStrategyInTripOperation,  //读取运动中定位策略
    mk_sb_v2_taskConfigMotionModePosStrategyInTripOperation,//配置运动中定位策略
    mk_sb_v2_taskReadMotionModeReportIntervalInTripOperation,//读取运动中定位间隔
    mk_sb_v2_taskConfigMotionModeReportIntervalInTripOperation,//配置运动中定位间隔
    mk_sb_v2_taskReadMotionModeEndEventOperation,           //读取运动结束事件信息开关
    mk_sb_v2_taskConfigMotionModeEndEventOperation,         //配置运动结束事件信息开关
    mk_sb_v2_taskReadMotionModeFixOnEndOperation,           //读取运动结束定位开关
    mk_sb_v2_taskConfigMotionModeFixOnEndOperation,         //配置运动结束定位开关
    mk_sb_v2_taskReadMotionModePosStrategyOnEndOperation,   //读取运动结束定位策略
    mk_sb_v2_taskConfigMotionModePosStrategyOnEndOperation, //配置运动结束定位策略
    mk_sb_v2_taskReadMotionModeReportIntervalOnEndOperation,//读取运动结束定位间隔
    mk_sb_v2_taskConfigMotionModeReportIntervalOnEndOperation,//配置运动结束定位间隔
    mk_sb_v2_taskReadMotionModeNumberOfFixOnEndOperation,   //读取运动结束定位次数
    mk_sb_v2_taskConfigMotionModeNumberOfFixOnEndOperation, //配置运动结束定位次数
    mk_sb_v2_taskReadMotionModeTripEndTimeoutOperation,     //读取运动结束判断时间
    mk_sb_v2_taskConfigMotionModeTripEndTimeoutOperation,   //配置运动结束判断时间
    mk_sb_v2_taskReadMotionModeFixOnStationaryOperation,    //读取静止定位开关
    mk_sb_v2_taskConfigMotionModeFixOnStationaryOperation,  //配置静止定位开关
    mk_sb_v2_taskReadMotionModePosStrategyOnStationaryOperation,//读取静止状态定位策略
    mk_sb_v2_taskConfigMotionModePosStrategyOnStationaryOperation,//配置静止状态定位策略
    mk_sb_v2_taskReadMotionModeReportIntervalOnStationaryOperation,//读取静止状态上报间隔
    mk_sb_v2_taskConfigMotionModeReportIntervalOnStationaryOperation,//配置静止状态上报间隔
    //辅助功能参数
    mk_sb_v2_taskReadDownlinkPosStrategyOperation,          //读取下行请求定位策略
    mk_sb_v2_taskConfigDownlinkPosStrategyOperation,        //配置下行请求定位策略
    mk_sb_v2_taskReadAlarmTypeOperation,                    //读取报警类型选择
    mk_sb_v2_taskConfigAlarmTypeOperation,                  //配置报警类型选择
    mk_sb_v2_taskReadManDownStatusOperation,                //读取ManDown功能开关
    mk_sb_v2_taskConfigManDownStatusOperation,              //配置ManDown功能开关
    mk_sb_v2_taskReadManDownTimeoutOperation,               //读取ManDown检测超时时间
    mk_sb_v2_taskConfigManDownTimeoutOperation,             //配置ManDown检测超时时间
    mk_sb_v2_taskReadManDownPosStrategyOperation,           //读取ManDown定位策略
    mk_sb_v2_taskConfigManDownPosStrategyOperation,         //配置ManDown定位策略
    mk_sb_v2_taskReadManDownReportIntervalOperation,        //读取ManDown定位上报间隔
    mk_sb_v2_taskConfigManDownReportIntervalOperation,      //配置ManDown定位上报间隔
    mk_sb_v2_taskReadManDownStartEventOperation,            //读取ManDown开始事件开关
    mk_sb_v2_taskConfigManDownStartEventOperation,          //配置ManDown开始事件开关
    mk_sb_v2_taskReadManDownEndEventOperation,              //读取ManDown结束事件开关
    mk_sb_v2_taskConfigManDownEndEventOperation,            //配置ManDown结束事件开关
    mk_sb_v2_taskReadAlertTriggerModeOperation,             //读取Alert报警触发按键
    mk_sb_v2_taskConfigAlertTriggerModeOperation,           //配置Alert报警触发按键
    mk_sb_v2_taskReadAlertExitTimeOperation,                //读取Alert退出报警按键时长
    mk_sb_v2_taskConfigAlertExitTimeOperation,              //配置Alert退出报警按键时长
    mk_sb_v2_taskReadAlertPosStrategyOperation,             //读取Alert报警定位策略
    mk_sb_v2_taskConfigAlertPosStrategyOperation,           //配置Alert报警定位策略
    mk_sb_v2_taskReadAlertStartEventOperation,              //读取Alert报警开始事件通知
    mk_sb_v2_taskConfigAlertStartEventOperation,            //配置Alert报警开始事件通知
    mk_sb_v2_taskReadAlertEndEventOperation,                //读取Alert报警结束事件通知
    mk_sb_v2_taskConfigAlertEndEventOperation,              //配置Alert报警结束事件通知
    mk_sb_v2_taskReadSosTriggerModeOperation,               //读取SOS报警触发按键
    mk_sb_v2_taskConfigSosTriggerModeOperation,             //配置SOS报警触发按键
    mk_sb_v2_taskReadSosExitTimeOperation,                  //读取SOS按键退出时长
    mk_sb_v2_taskConfigSosExitTimeOperation,                //配置SOS按键退出时长
    mk_sb_v2_taskReadSosPosStrategyOperation,               //读取SOS报警定位策略
    mk_sb_v2_taskConfigSosPosStrategyOperation,             //配置SOS报警定位策略
    mk_sb_v2_taskReadSosReportIntervalOperation,            //读取SOS持续定位上报间隔
    mk_sb_v2_taskConfigSosReportIntervalOperation,          //配置SOS持续定位上报间隔
    mk_sb_v2_taskReadSosStartEventOperation,                //读取SOS报警开始事件通知
    mk_sb_v2_taskConfigSosStartEventOperation,              //配置SOS报警开始事件通知
    mk_sb_v2_taskReadSosEndEventOperation,                  //读取SOS报警结束事件通知
    mk_sb_v2_taskConfigSosEndEventOperation,                //配置SOS报警结束事件通知
    mk_sb_v2_taskReadAlarmPriorityOperation,                //读取报警优先级
    mk_sb_v2_taskConfigAlarmPriorityOperation,              //配置报警优先级
    mk_sb_v2_taskReadAlertReportIntervalOperation,          //读取Alert持续报警下的定位上报间隔
    mk_sb_v2_taskConfigAlertReportIntervalOperation,        //配置Alert持续报警下的定位上报间隔
    mk_sb_v2_taskReadAlertEndMethodOperation,               //读取Alert报警结束方式
    mk_sb_v2_taskConfigAlertEndMethodOperation,             //配置Alert报警结束方式
    mk_sb_v2_taskReadAlertFixCountOperation,                //读取Alert按次数结束下的定位次数
    mk_sb_v2_taskConfigAlertFixCountOperation,              //配置Alert按次数结束下的定位次数
    mk_sb_v2_taskReadAlertFixIntervalByCountOperation,      //读取Alert按次数结束下的定位间隔
    mk_sb_v2_taskConfigAlertFixIntervalByCountOperation,    //配置Alert按次数结束下的定位间隔
    mk_sb_v2_taskReadAlertTimeoutByDurationOperation,       //读取Alert按时长结束下的超时时长
    mk_sb_v2_taskConfigAlertTimeoutByDurationOperation,     //配置Alert按时长结束下的超时时长
    mk_sb_v2_taskReadAlertFixIntervalByDurationOperation,   //读取Alert按时长结束下的定位间隔
    mk_sb_v2_taskConfigAlertFixIntervalByDurationOperation, //配置Alert按时长结束下的定位间隔
    mk_sb_v2_taskReadAlertBuzzerOperation,                  //读取Alert报警蜂鸣器声效
    mk_sb_v2_taskConfigAlertBuzzerOperation,                //配置Alert报警蜂鸣器声效
    mk_sb_v2_taskReadAlertMotorIntensityOperation,          //读取Alert报警马达震动强度
    mk_sb_v2_taskConfigAlertMotorIntensityOperation,        //配置Alert报警马达震动强度
    mk_sb_v2_taskReadSosEndMethodOperation,                 //读取SOS报警结束方式
    mk_sb_v2_taskConfigSosEndMethodOperation,               //配置SOS报警结束方式
    mk_sb_v2_taskReadSosFixCountOperation,                  //读取SOS定位结束次数
    mk_sb_v2_taskConfigSosFixCountOperation,                //配置SOS定位结束次数
    mk_sb_v2_taskReadSosFixIntervalByCountOperation,        //读取SOS按次数结束下的定位间隔
    mk_sb_v2_taskConfigSosFixIntervalByCountOperation,      //配置SOS按次数结束下的定位间隔
    mk_sb_v2_taskReadSosTimeoutByDurationOperation,         //读取SOS按时长结束下的结束超时时长
    mk_sb_v2_taskConfigSosTimeoutByDurationOperation,       //配置SOS按时长结束下的结束超时时长
    mk_sb_v2_taskReadSosFixIntervalByDurationOperation,     //读取SOS按时长结束下的定位间隔
    mk_sb_v2_taskConfigSosFixIntervalByDurationOperation,   //配置SOS按时长结束下的定位间隔
    mk_sb_v2_taskReadSosBuzzerOperation,                    //读取SOS报警蜂鸣器声效
    mk_sb_v2_taskConfigSosBuzzerOperation,                  //配置SOS报警蜂鸣器声效
    mk_sb_v2_taskReadSosMotorIntensityOperation,            //读取SOS报警马达震动强度
    mk_sb_v2_taskConfigSosMotorIntensityOperation,          //配置SOS报警马达震动强度
    
#pragma mark - V2协议 定位参数
    mk_sb_v2_taskReadOfflineFixStatusOperation,             //读取离线定位开关
    mk_sb_v2_taskConfigOfflineFixStatusOperation,           //配置离线定位开关
    mk_sb_v2_taskReadLCGpsExtrmeModeStatusOperation,        //读取GPS极限上传开关(L76K)
    mk_sb_v2_taskConfigLCGpsExtrmeModeStatusOperation,      //配置GPS极限上传开关(L76K)
    mk_sb_v2_taskReadBeaconVoltageReportStatusOperation,    //读取蓝牙Beacon电压上报开关
    mk_sb_v2_taskConfigBeaconVoltageReportStatusOperation,  //配置蓝牙Beacon电压上报开关
    mk_sb_v2_taskReadOutdoorBLEReportIntervalOperation,     //读取室外蓝牙定位上报间隔
    mk_sb_v2_taskConfigOutdoorBLEReportIntervalOperation,   //配置室外蓝牙定位上报间隔
    mk_sb_v2_taskReadOutdoorGPSReportIntervalOperation,     //读取室外GPS定位上报间隔
    mk_sb_v2_taskConfigOutdoorGPSReportIntervalOperation,   //配置室外GPS定位上报间隔
    mk_sb_v2_taskReadWifiFixMechanismOperation,             //读取WIFI定位机制
    mk_sb_v2_taskConfigWifiFixMechanismOperation,           //配置WIFI定位机制
    mk_sb_v2_taskReadWifiPositioningTimeoutOperation,       //读取WIFI扫描超时时间
    mk_sb_v2_taskConfigWifiPositioningTimeoutOperation,     //配置WIFI扫描超时时间
    mk_sb_v2_taskReadWifiNumberOfBSSIDOperation,            //读取WIFI定位成功BSSID数量
    mk_sb_v2_taskConfigWifiNumberOfBSSIDOperation,          //配置WIFI定位成功BSSID数量
    mk_sb_v2_taskReadWifiDataTypeOperation,                 //读取WIFI定位数据格式
    mk_sb_v2_taskConfigWifiDataTypeOperation,               //配置WIFI定位数据格式
    mk_sb_v2_taskReadScanningPHYTypeOperation,              //读取蓝牙扫描PHY过滤规则
    mk_sb_v2_taskConfigScanningPHYTypeOperation,            //配置蓝牙扫描PHY过滤规则
    mk_sb_v2_taskReadRssiFilterValueOperation,              //读取RSSI过滤规则
    mk_sb_v2_taskConfigRssiFilterValueOperation,            //配置RSSI过滤规则
    mk_sb_v2_taskReadFilterRelationshipOperation,           //读取广播内容过滤逻辑
    mk_sb_v2_taskConfigFilterRelationshipOperation,         //配置广播内容过滤逻辑
    mk_sb_v2_taskReadBluetoothFixMechanismOperation,        //读取蓝牙定位机制
    mk_sb_v2_taskConfigBluetoothFixMechanismOperation,      //配置蓝牙定位机制
    mk_sb_v2_taskReadBlePositioningTimeoutOperation,        //读取蓝牙定位超时时间
    mk_sb_v2_taskConfigBlePositioningTimeoutOperation,      //配置蓝牙定位超时时间
    mk_sb_v2_taskReadBlePositioningNumberOfMacOperation,    //读取蓝牙定位成功MAC数量
    mk_sb_v2_taskConfigBlePositioningNumberOfMacOperation,  //配置蓝牙定位成功MAC数量
    mk_sb_v2_taskReadLCPDOPOperation,                       //读取GPS_L76K定位PDOP
    mk_sb_v2_taskConfigLCPDOPOperation,                     //配置GPS_L76K定位PDOP
    mk_sb_v2_taskReadLCGNSSStatelliteDataReportStatusOperation,   //读取GPS_L76K定位成功时上报卫星信号强度开关
    mk_sb_v2_taskConfigLCGNSSStatelliteDataReportStatusOperation, //配置GPS_L76K定位成功时上报卫星信号强度开关
    mk_sb_v2_taskReadLCAltitudeReportStatusOperation,       //读取GPS_L76K上报海拔高度数据开关
    mk_sb_v2_taskConfigLCAltitudeReportStatusOperation,     //配置GPS_L76K上报海拔高度数据开关
    mk_sb_v2_taskReadLCPositioningTimeoutOperation,         //读取GPS_L76K粗定位超时时长
    mk_sb_v2_taskConfigLCPositioningTimeoutOperation,       //配置GPS_L76K粗定位超时时长
    mk_sb_v2_taskReadLCFineFixTimeoutOperation,             //读取GPS_L76K精定位超时时长
    mk_sb_v2_taskConfigLCFineFixTimeoutOperation,           //配置GPS_L76K精定位超时时长
    mk_sb_v2_taskReadLRGPSDataTypeOperation,                //读取GPS_LR1110定位数据格式
    mk_sb_v2_taskConfigLRGPSDataTypeOperation,              //配置GPS_LR1110定位数据格式
    mk_sb_v2_taskReadLRPositioningTimeoutOperation,         //读取GPS_LR1110定位超时时间
    mk_sb_v2_taskConfigLRPositioningTimeoutOperation,       //配置GPS_LR1110定位超时时间
    mk_sb_v2_taskReadLRStatelliteThresholdOperation,        //读取GPS_LR1110定位搜星数量
    mk_sb_v2_taskConfigLRStatelliteThresholdOperation,      //配置GPS_LR1110定位搜星数量
    mk_sb_v2_taskReadLRPositioningSystemOperation,          //读取GPS_LR1110定位星座
    mk_sb_v2_taskConfigLRPositioningSystemOperation,        //配置GPS_LR1110定位星座
    mk_sb_v2_taskReadLRAutonomousAidingOperation,           //读取GPS_LR1110定位方式选择
    mk_sb_v2_taskConfigLRAutonomousAidingOperation,         //配置GPS_LR1110定位方式选择
    mk_sb_v2_taskReadLRLatitudeLongitudeOperation,          //读取GPS_LR1110辅助定位经纬度
    mk_sb_v2_taskConfigLRLatitudeLongitudeOperation,        //配置GPS_LR1110辅助定位经纬度
    mk_sb_v2_taskReadLRNotifyOnEphemerisStatusOperation,    //读取星历更新事件开关
    mk_sb_v2_taskConfigLRNotifyOnEphemerisStatusOperation,  //配置星历更新事件开关
    
#pragma mark - V2协议 电池管理
    mk_sb_v2_taskReadLowPowerReportIntervalOperation,       //读取低电状态下低电信息包上报间隔
    mk_sb_v2_taskConfigLowPowerReportIntervalOperation,     //配置低电状态下低电信息包上报间隔
    
#pragma mark - V2协议 本地存储参数
    mk_sb_v2_taskReadNumberOfDaysStoredDataOperation,       //读取最近N天存储的数据
    mk_sb_v2_taskClearAllDatasOperation,                    //清除本地存储所有数据
    mk_sb_v2_taskPauseSendLocalDataOperation,               //暂停/恢复传输
    
#pragma mark - V2协议 定时+定期模式
    mk_sb_v2_taskReadTimeSegmentedModePosStrategyOperation,     //读取定时+定期模式定位策略
    mk_sb_v2_taskConfigTimeSegmentedModePosStrategyOperation,   //配置定时+定期模式定位策略
    mk_sb_v2_taskReadTimeSegmentedModeTimePeriodOperation,      //读取定时+定期模式时间段
    mk_sb_v2_taskConfigTimeSegmentedModeTimePeriodOperation,    //配置定时+定期模式时间段
    
#pragma mark - V2协议 LoRa网络参数
    mk_sb_v2_taskReadLorawanNetworkStatusOperation,             //读取LoRaWAN网络状态
    mk_sb_v2_taskReadLorawanRegionOperation,                    //读取LoRaWAN频段
    mk_sb_v2_taskConfigLorawanRegionOperation,                  //配置LoRaWAN频段
    mk_sb_v2_taskReadLorawanModemOperation,                     //读取LoRaWAN入网类型
    mk_sb_v2_taskConfigLorawanModemOperation,                   //配置LoRaWAN入网类型
    mk_sb_v2_taskReadLorawanDEVEUIOperation,                    //读取DEVEUI
    mk_sb_v2_taskConfigLorawanDEVEUIOperation,                  //配置DEVEUI
    mk_sb_v2_taskReadLorawanAPPEUIOperation,                    //读取APPEUI
    mk_sb_v2_taskConfigLorawanAPPEUIOperation,                  //配置APPEUI
    mk_sb_v2_taskReadLorawanAPPKEYOperation,                    //读取APPKEY
    mk_sb_v2_taskConfigLorawanAPPKEYOperation,                  //配置APPKEY
    mk_sb_v2_taskReadLorawanDEVADDROperation,                   //读取DEVADDR
    mk_sb_v2_taskConfigLorawanDEVADDROperation,                 //配置DEVADDR
    mk_sb_v2_taskReadLorawanAPPSKEYOperation,                   //读取APPSKEY
    mk_sb_v2_taskConfigLorawanAPPSKEYOperation,                 //配置APPSKEY
    mk_sb_v2_taskReadLorawanNWKSKEYOperation,                   //读取NWKSKEY
    mk_sb_v2_taskConfigLorawanNWKSKEYOperation,                 //配置NWKSKEY
    mk_sb_v2_taskReadLorawanADRACKLimitOperation,               //读取ADR_ACK_LIMIT
    mk_sb_v2_taskConfigLorawanADRACKLimitOperation,             //配置ADR_ACK_LIMIT
    mk_sb_v2_taskReadLorawanADRACKDelayOperation,               //读取ADR_ACK_DELAY
    mk_sb_v2_taskConfigLorawanADRACKDelayOperation,             //配置ADR_ACK_DELAY
    mk_sb_v2_taskReadLorawanDevNonceOperation,                  //读取DevNonce
    mk_sb_v2_taskConfigLorawanDevNonceOperation,                //配置DevNonce
    mk_sb_v2_taskReadLorawanCHOperation,                        //读取CH
    mk_sb_v2_taskConfigLorawanCHOperation,                      //配置CH
    mk_sb_v2_taskReadLorawanJoinDROperation,                    //读取入网DR
    mk_sb_v2_taskConfigLorawanJoinDROperation,                  //配置入网DR
    mk_sb_v2_taskReadLorawanUplinkStrategyOperation,            //读取数据发送策略
    mk_sb_v2_taskConfigLorawanUplinkStrategyOperation,          //配置数据发送策略
    mk_sb_v2_taskReadLorawanDutyCycleOperation,                 //读取dutycycle
    mk_sb_v2_taskConfigLorawanDutyCycleOperation,               //配置dutycycle
    mk_sb_v2_taskReadLorawanTimeSyncIntervalOperation,          //读取devtime间隔
    mk_sb_v2_taskConfigLorawanTimeSyncIntervalOperation,        //配置devtime间隔
    mk_sb_v2_taskReadLorawanNetworkCheckIntervalOperation,      //读取linkcheck间隔
    mk_sb_v2_taskConfigLorawanNetworkCheckIntervalOperation,    //配置linkcheck间隔
    
#pragma mark - V2协议 LoRa上行配置
    mk_sb_v2_taskReadDeviceInfoPayloadConfigOperation,          //读取设备信息包上行配置
    mk_sb_v2_taskConfigDeviceInfoPayloadConfigOperation,        //配置设备信息包上行配置
    mk_sb_v2_taskReadHeartbeatPayloadConfigOperation,           //读取心跳包上行配置
    mk_sb_v2_taskConfigHeartbeatPayloadConfigOperation,         //配置心跳包上行配置
    mk_sb_v2_taskReadLowPowerPayloadConfigOperation,            //读取低电包上行配置
    mk_sb_v2_taskConfigLowPowerPayloadConfigOperation,          //配置低电包上行配置
    mk_sb_v2_taskReadShutdownPayloadConfigOperation,            //读取关机信息包上行配置
    mk_sb_v2_taskConfigShutdownPayloadConfigOperation,          //配置关机信息包上行配置
    mk_sb_v2_taskReadEventPayloadConfigOperation,               //读取事件信息包上行配置
    mk_sb_v2_taskConfigEventPayloadConfigOperation,             //配置事件信息包上行配置
    mk_sb_v2_taskReadPositioningPayloadConfigOperation,         //读取定位信息包上行配置
    mk_sb_v2_taskConfigPositioningPayloadConfigOperation,       //配置定位信息包上行配置
    mk_sb_v2_taskReadBatteryPayloadConfigOperation,             //读取电池消耗包上行配置
    mk_sb_v2_taskConfigBatteryPayloadConfigOperation,           //配置电池消耗包上行配置
    mk_sb_v2_taskReadLocalStoragePayloadConfigOperation,        //读取本地存储包上行配置
    mk_sb_v2_taskConfigLocalStoragePayloadConfigOperation,      //配置本地存储包上行配置
    mk_sb_v2_taskReadGPSLimitPayloadConfigOperation,            //读取极限GPS定位包上行配置
    mk_sb_v2_taskConfigGPSLimitPayloadConfigOperation,          //配置极限GPS定位包上行配置
    mk_sb_v2_taskReadGatewayPayloadConfigOperation,             //读取蓝牙网关包上行配置
    mk_sb_v2_taskConfigGatewayPayloadConfigOperation,           //配置蓝牙网关包上行配置
    mk_sb_v2_taskReadProductConfigPayloadConfigOperation,       //读取产品配置包上行配置
    mk_sb_v2_taskConfigProductConfigPayloadConfigOperation,     //配置产品配置包上行配置
    
#pragma mark - V2协议 蓝牙网关参数
    mk_sb_v2_taskReadGatewayStrategyOperation,                  //读取网关策略选择
    mk_sb_v2_taskConfigGatewayStrategyOperation,                //配置网关策略选择
    mk_sb_v2_taskReadGatewayDuplicateFilterOperation,           //读取网关重复数据过滤规则
    mk_sb_v2_taskConfigGatewayDuplicateFilterOperation,         //配置网关重复数据过滤规则
    mk_sb_v2_taskReadGatewayRetainStrategyOperation,            //读取扫描数据保留策略
    mk_sb_v2_taskConfigGatewayRetainStrategyOperation,          //配置扫描数据保留策略
    mk_sb_v2_taskReadGatewayMaxReportLengthOperation,           //读取扫描数据最大上报长度
    mk_sb_v2_taskConfigGatewayMaxReportLengthOperation,         //配置扫描数据最大上报长度
    mk_sb_v2_taskReadGatewayBXPSeparateReportOperation,         //读取BXP设备单独上报开关
    mk_sb_v2_taskConfigGatewayBXPSeparateReportOperation,       //配置BXP设备单独上报开关
    mk_sb_v2_taskReadGatewayOtherTypeContentOperation,          //读取Other Type上报内容
    mk_sb_v2_taskConfigGatewayOtherTypeContentOperation,        //配置Other Type上报内容
    mk_sb_v2_taskReadGatewayOtherBlockOptionsOperation,         //读取Other Type数据块选项
    mk_sb_v2_taskConfigGatewayOtherBlockOptionsOperation,       //配置Other Type数据块选项
    mk_sb_v2_taskReadGatewayTimingScanDurationOperation,        //读取定时扫描扫描时长
    mk_sb_v2_taskConfigGatewayTimingScanDurationOperation,      //配置定时扫描扫描时长
    mk_sb_v2_taskReadGatewayTimingScanTimePointOperation,       //读取定时扫描时间点
    mk_sb_v2_taskConfigGatewayTimingScanTimePointOperation,     //配置定时扫描时间点
    mk_sb_v2_taskReadGatewayPeriodicScanParamsOperation,        //读取定期扫描扫描参数
    mk_sb_v2_taskConfigGatewayPeriodicScanParamsOperation,      //配置定期扫描扫描参数
    mk_sb_v2_taskReadGatewayScanAlwaysReportIntervalOperation,  //读取扫描常开定期上报间隔
    mk_sb_v2_taskConfigGatewayScanAlwaysReportIntervalOperation,//配置扫描常开定期上报间隔
    mk_sb_v2_taskReadGatewayPeriodicScanReportParamsOperation,  //读取定期扫描定期上报扫描参数
    mk_sb_v2_taskConfigGatewayPeriodicScanReportParamsOperation,//配置定期扫描定期上报扫描参数
    mk_sb_v2_taskReadGatewayScanAlwaysReportTimePointOperation, //读取扫描常开定时上报时间点
    mk_sb_v2_taskConfigGatewayScanAlwaysReportTimePointOperation,//配置扫描常开定时上报时间点
    mk_sb_v2_taskReadGatewayTimingScanReportDurationOperation,  //读取定时扫描定时上报扫描时长
    mk_sb_v2_taskConfigGatewayTimingScanReportDurationOperation,//配置定时扫描定时上报扫描时长
    mk_sb_v2_taskReadGatewayTimingScanReportScanPointOperation, //读取定时扫描定时上报扫描时间点
    mk_sb_v2_taskConfigGatewayTimingScanReportScanPointOperation,//配置定时扫描定时上报扫描时间点
    mk_sb_v2_taskReadGatewayTimingScanReportReportPointOperation,//读取定时扫描定时上报上报时间点
    mk_sb_v2_taskConfigGatewayTimingScanReportReportPointOperation,//配置定时扫描定时上报上报时间点
    mk_sb_v2_taskReadGatewayPeriodicScanReportScanParamsOperation,//读取定期扫描定时上报扫描参数
    mk_sb_v2_taskConfigGatewayPeriodicScanReportScanParamsOperation,//配置定期扫描定时上报扫描参数
    mk_sb_v2_taskReadGatewayPeriodicScanReportReportPointOperation,//读取定期扫描定时上报上报时间点
    mk_sb_v2_taskConfigGatewayPeriodicScanReportReportPointOperation,//配置定期扫描定时上报上报时间点
    mk_sb_v2_taskReadGatewayRssiFilterOperation,                //读取网关RSSI过滤规则
    mk_sb_v2_taskConfigGatewayRssiFilterOperation,              //配置网关RSSI过滤规则
    mk_sb_v2_taskReadGatewayFilterRelationshipOperation,        //读取网关广播内容过滤逻辑
    mk_sb_v2_taskConfigGatewayFilterRelationshipOperation,      //配置网关广播内容过滤逻辑
    mk_sb_v2_taskReadGatewayDeviceTypeFilterOperation,          //读取网关设备类型过滤开关
    mk_sb_v2_taskConfigGatewayDeviceTypeFilterOperation,        //配置网关设备类型过滤开关
    
#pragma mark - V2协议 网关上报内容
    mk_sb_v2_taskReadGatewayBeaconContentOperation,             //读取iBeacon上报内容
    mk_sb_v2_taskConfigGatewayBeaconContentOperation,           //配置iBeacon上报内容
    mk_sb_v2_taskReadGatewayUIDContentOperation,                //读取EddyStone-UID上报内容
    mk_sb_v2_taskConfigGatewayUIDContentOperation,              //配置EddyStone-UID上报内容
    mk_sb_v2_taskReadGatewayURLContentOperation,                //读取EddyStone-URL上报内容
    mk_sb_v2_taskConfigGatewayURLContentOperation,              //配置EddyStone-URL上报内容
    mk_sb_v2_taskReadGatewayTLMContentOperation,                //读取EddyStone-TLM上报内容
    mk_sb_v2_taskConfigGatewayTLMContentOperation,              //配置EddyStone-TLM上报内容
    mk_sb_v2_taskReadGatewayBXPAccContentOperation,             //读取BXP-ACC上报内容
    mk_sb_v2_taskConfigGatewayBXPAccContentOperation,           //配置BXP-ACC上报内容
    mk_sb_v2_taskReadGatewayBXPTHContentOperation,              //读取BXP-T&H上报内容
    mk_sb_v2_taskConfigGatewayBXPTHContentOperation,            //配置BXP-T&H上报内容
    mk_sb_v2_taskReadGatewayBXPInfoContentOperation,            //读取BXP-DeviceInfo上报内容
    mk_sb_v2_taskConfigGatewayBXPInfoContentOperation,          //配置BXP-DeviceInfo上报内容
    mk_sb_v2_taskReadGatewayBXPTagContentOperation,             //读取BXP-T&S上报内容
    mk_sb_v2_taskConfigGatewayBXPTagContentOperation,           //配置BXP-T&S上报内容
    mk_sb_v2_taskReadGatewayBXPTofContentOperation,             //读取BXP-TOF上报内容
    mk_sb_v2_taskConfigGatewayBXPTofContentOperation,           //配置BXP-TOF上报内容
    mk_sb_v2_taskReadGatewayBXPPirContentOperation,             //读取BXP-PIR上报内容
    mk_sb_v2_taskConfigGatewayBXPPirContentOperation,           //配置BXP-PIR上报内容
    mk_sb_v2_taskReadGatewayBXPBeaconContentOperation,          //读取BXP-iBeacon上报内容
    mk_sb_v2_taskConfigGatewayBXPBeaconContentOperation,        //配置BXP-iBeacon上报内容
    mk_sb_v2_taskReadGatewayBXPButtonContentOperation,          //读取BXP-Button上报内容
    mk_sb_v2_taskConfigGatewayBXPButtonContentOperation,        //配置BXP-Button上报内容
    mk_sb_v2_taskReadGatewayNanoBeaconContentOperation,         //读取NanoBeacon Info上报内容
    mk_sb_v2_taskConfigGatewayNanoBeaconContentOperation,       //配置NanoBeacon Info上报内容
    mk_sb_v2_taskConfigBXPACCContentOperation,             //配置BXP-ACC
    mk_sb_v2_taskConfigBXPAccFilterStatusOperation,            //配置BeaconX Pro-ACC设备过滤开关
    mk_sb_v2_taskConfigBXPBeaconContentOperation,          //配置BXP-iBeacon
    mk_sb_v2_taskConfigBXPButtonContentOperation,          //配置BXP-Button
    mk_sb_v2_taskConfigBXPDeviceInfoContentOperation,      //配置BXP-Device Info
    mk_sb_v2_taskConfigBXPPirContentOperation,             //配置BXP-Pir
    mk_sb_v2_taskConfigBXPTHContentOperation,              //配置BXP-TH
    mk_sb_v2_taskConfigBXPTHFilterStatusOperation,             //配置BeaconX Pro-TH设备过滤开关
    mk_sb_v2_taskConfigBXPTagContentOperation,             //配置BXP-Tag
    mk_sb_v2_taskConfigBXPTofContentOperation,             //配置BXP-Tof
    mk_sb_v2_taskConfigBeaconContentOperation,             //配置iBeacon上报内容
    mk_sb_v2_taskConfigFilterAdvNameListOperation,             //配置Adv Name过滤规则
    mk_sb_v2_taskConfigFilterBXPTagIDListOperation,                //配置BXP-T&S TagID过滤规则
    mk_sb_v2_taskConfigFilterBXPTofListOperation,                  //配置BXP-TOF设备过滤开关
    mk_sb_v2_taskConfigFilterByAdvNamePreciseMatchOperation,   //配置精准过滤Adv Name开关
    mk_sb_v2_taskConfigFilterByAdvNameReverseFilterOperation,  //配置反向过滤Adv Name开关
    mk_sb_v2_taskConfigFilterByBXPBeaconMajorOperation,           //配置BXP-iBeacon类型过滤的Major范围
    mk_sb_v2_taskConfigFilterByBXPBeaconMinorOperation,           //配置BXP-iBeacon类型过滤的Minor范围
    mk_sb_v2_taskConfigFilterByBXPBeaconStatusOperation,          //配置BXP-iBeacon类型过滤开关
    mk_sb_v2_taskConfigFilterByBXPBeaconUUIDOperation,            //配置BXP-iBeacon类型过滤的UUID
    mk_sb_v2_taskConfigFilterByBXPButtonAlarmStatusOperation,      //配置BXP-Button类型过滤内容
    mk_sb_v2_taskConfigFilterByBXPButtonStatusOperation,           //配置BXP-Button过滤开关
    mk_sb_v2_taskConfigFilterByBXPDeviceInfoStatusOperation,       //配置BXP-DeviceInfo过滤开关
    mk_sb_v2_taskConfigFilterByBXPTagIDStatusOperation,            //配置BXP-T&S TagID类型过滤开关
    mk_sb_v2_taskConfigFilterByBeaconMajorOperation,           //配置iBeacon类型过滤的Major范围
    mk_sb_v2_taskConfigFilterByBeaconMinorOperation,           //配置iBeacon类型过滤的Minor范围
    mk_sb_v2_taskConfigFilterByBeaconStatusOperation,          //配置iBeacon类型过滤开关
    mk_sb_v2_taskConfigFilterByBeaconUUIDOperation,            //配置iBeacon类型过滤的UUID
    mk_sb_v2_taskConfigFilterByMacPreciseMatchOperation,   //配置精准过滤MAC开关
    mk_sb_v2_taskConfigFilterByMacReverseFilterOperation,  //配置反向过滤MAC开关
    mk_sb_v2_taskConfigFilterByNanoBeaconAdvTypeOperation,         //配置NanoBeaconInfo类型过滤ADV TYPE
    mk_sb_v2_taskConfigFilterByNanoBeaconStatusOperation,          //配置NanoBeaconInfo类型过滤开关
    mk_sb_v2_taskConfigFilterByNanoBeaconTriggerStatusOperation,   //配置NanoBeaconInfo类型过滤Trigger Status
    mk_sb_v2_taskConfigFilterByOtherConditionsOperation,       //配置Other过滤条件列表
    mk_sb_v2_taskConfigFilterByOtherRelationshipOperation,     //配置Other过滤条件逻辑关系
    mk_sb_v2_taskConfigFilterByOtherStatusOperation,           //配置Other过滤关系开关
    mk_sb_v2_taskConfigFilterByPirDelayResponseStatusOperation,    //配置PIR设备过滤delay_response_status
    mk_sb_v2_taskConfigFilterByPirDetectionStatusOperation,    //配置PIR设备过滤sensor_detection_status
    mk_sb_v2_taskConfigFilterByPirDoorStatusOperation,         //配置PIR设备过滤door_status
    mk_sb_v2_taskConfigFilterByPirMajorOperation,                  //配置PIR设备Major过滤范围
    mk_sb_v2_taskConfigFilterByPirMinorOperation,                  //配置PIR设备Minor过滤范围
    mk_sb_v2_taskConfigFilterByPirSensorSensitivityOperation,  //配置PIR设备过滤sensor_sensitivity
    mk_sb_v2_taskConfigFilterByPirStatusOperation,             //配置PIR设备过滤开关
    mk_sb_v2_taskConfigFilterByTLMStatusOperation,                 //配置TLM过滤开关
    mk_sb_v2_taskConfigFilterByTLMVersionOperation,                //配置TLM过滤数据类型
    mk_sb_v2_taskConfigFilterByTofStatusOperation,                 //配置BXP-TOF设备过滤开关
    mk_sb_v2_taskConfigFilterByUIDInstanceIDOperation,             //配置UID类型过滤的Instance ID
    mk_sb_v2_taskConfigFilterByUIDNamespaceIDOperation,            //配置UID类型过滤的Namespace ID
    mk_sb_v2_taskConfigFilterByUIDStatusOperation,                 //配置UID类型过滤的开关状态
    mk_sb_v2_taskConfigFilterByURLContentOperation,                //配置URL类型过滤的内容
    mk_sb_v2_taskConfigFilterByURLStatusOperation,                 //配置URL类型过滤的开关状态
    mk_sb_v2_taskConfigFilterMACAddressListOperation,      //配置MAC过滤规则
    mk_sb_v2_taskConfigNanoBeaconContentOperation,         //配置NanoBeacon
    mk_sb_v2_taskConfigOtherBlockOptionsOperation,         //配置Other Block Data
    mk_sb_v2_taskConfigPreciseMatchTagIDStatusOperation,           //配置BXP-T&S TagID类型精准过滤Tag-ID开关
    mk_sb_v2_taskConfigReverseFilterTagIDStatusOperation,          //配置BXP-T&S TagID类型反向过滤Tag-ID开关
    mk_sb_v2_taskConfigTLMContentOperation,                //配置TLM上报内容
    mk_sb_v2_taskConfigUIDContentOperation,                //配置UID上报内容
    mk_sb_v2_taskConfigURLContentOperation,                //配置URL上报内容
    mk_sb_v2_taskReadBXPACCContentOperation,               //读取BXP-ACC上报内容
    mk_sb_v2_taskReadBXPAccFilterStatusOperation,          //读取BeaconX Pro-ACC设备过滤开关
    mk_sb_v2_taskReadBXPBeaconContentOperation,            //读取BXP-iBeacon上报内容
    mk_sb_v2_taskReadBXPButtonAlarmFilterStatusOperation,      //读取BXP-Button报警过滤开关
    mk_sb_v2_taskReadBXPButtonContentOperation,            //读取BXP-Button上报内容
    mk_sb_v2_taskReadBXPButtonFilterStatusOperation,           //读取BXP-Button过滤条件开关
    mk_sb_v2_taskReadBXPDeviceInfoContentOperation,        //读取BXP-DeviceInfo上报内容
    mk_sb_v2_taskReadBXPDeviceInfoFilterStatusOperation,       //读取BXP-DeviceInfo过滤条件开关
    mk_sb_v2_taskReadBXPPirContentOperation,               //读取BXP-Pir上报内容
    mk_sb_v2_taskReadBXPTHContentOperation,                //读取BXP-T&H上报内容
    mk_sb_v2_taskReadBXPTHFilterStatusOperation,           //读取BeaconX Pro-T&H设备过滤开关
    mk_sb_v2_taskReadBXPTagContentOperation,               //读取BXP-Tag上报内容
    mk_sb_v2_taskReadBXPTofContentOperation,               //读取BXP-Tof上报内容
    mk_sb_v2_taskReadBeaconContentOperation,               //读取iBeacon上报内容
    mk_sb_v2_taskReadFilterAdvNameListOperation,           //读取ADV Name过滤列表
    mk_sb_v2_taskReadFilterBXPTagIDListOperation,             //读取BXP-T&S TagID过滤规则
    mk_sb_v2_taskReadFilterBXPTofMfgCodeListOperation,         //读取BXP-TOF设备过滤MFG code
    mk_sb_v2_taskReadFilterBXPTofStatusOperation,              //读取BXP-TOF设备过滤开关
    mk_sb_v2_taskReadFilterByAdvNamePreciseMatchOperation, //读取精准过滤ADV Name开关
    mk_sb_v2_taskReadFilterByAdvNameReverseFilterOperation,    //读取反向过滤ADV Name开关
    mk_sb_v2_taskReadFilterByBXPBeaconMajorRangeOperation,    //读取BXP-iBeacon类型Major范围
    mk_sb_v2_taskReadFilterByBXPBeaconMinorRangeOperation,    //读取BXP-iBeacon类型Minor范围
    mk_sb_v2_taskReadFilterByBXPBeaconStatusOperation,      //读取BXP-iBeacon类型过滤开关
    mk_sb_v2_taskReadFilterByBXPBeaconUUIDOperation,          //读取BXP-iBeacon类型UUID
    mk_sb_v2_taskReadFilterByBXPTagIDStatusOperation,         //读取BXP-T&S TagID类型开关
    mk_sb_v2_taskReadFilterByBeaconMajorRangeOperation,    //读取iBeacon类型Major范围
    mk_sb_v2_taskReadFilterByBeaconMinorRangeOperation,    //读取iBeacon类型Minor范围
    mk_sb_v2_taskReadFilterByBeaconStatusOperation,        //读取iBeacon类型过滤开关
    mk_sb_v2_taskReadFilterByBeaconUUIDOperation,          //读取iBeacon类型UUID
    mk_sb_v2_taskReadFilterByMacPreciseMatchOperation, //读取精准过滤MAC开关
    mk_sb_v2_taskReadFilterByMacReverseFilterOperation,    //读取反向过滤MAC开关
    mk_sb_v2_taskReadFilterByNanoBeaconAdvTypeOperation,       //读取NanoBeaconInfo类型过滤ADV TYPE
    mk_sb_v2_taskReadFilterByNanoBeaconStatusOperation,        //读取NanoBeaconInfo类型过滤开关
    mk_sb_v2_taskReadFilterByNanoBeaconTriggerStatusOperation, //读取NanoBeaconInfo类型过滤Trigger Status
    mk_sb_v2_taskReadFilterByOtherConditionsOperation,     //读取Other的过滤条件列表
    mk_sb_v2_taskReadFilterByOtherRelationshipOperation,   //读取Other过滤条件的逻辑关系
    mk_sb_v2_taskReadFilterByOtherStatusOperation,         //读取Other过滤条件开关
    mk_sb_v2_taskReadFilterByPirDelayResponseStatusOperation,  //读取PIR设备过滤delay_response_status
    mk_sb_v2_taskReadFilterByPirDetectionStatusOperation,  //读取PIR设备过滤sensor_detection_status
    mk_sb_v2_taskReadFilterByPirDoorStatusOperation,           //读取PIR设备过滤door_status
    mk_sb_v2_taskReadFilterByPirMajorRangeOperation,           //读取PIR设备Major过滤范围
    mk_sb_v2_taskReadFilterByPirMinorRangeOperation,           //读取PIR设备Minor过滤范围
    mk_sb_v2_taskReadFilterByPirSensorSensitivityOperation,    //读取PIR设备过滤sensor_sensitivity
    mk_sb_v2_taskReadFilterByPirStatusOperation,           //读取PIR过滤开关
    mk_sb_v2_taskReadFilterByTLMStatusOperation,               //读取TLM过滤开关
    mk_sb_v2_taskReadFilterByTLMVersionOperation,              //读取TLM过滤类型
    mk_sb_v2_taskReadFilterByUIDInstanceIDOperation,            //读取UID类型过滤的Instance ID
    mk_sb_v2_taskReadFilterByUIDNamespaceIDOperation,           //读取UID类型过滤的Namespace ID
    mk_sb_v2_taskReadFilterByUIDStatusOperation,                //读取UID类型过滤开关
    mk_sb_v2_taskReadFilterByURLContentOperation,              //读取URL过滤的内容
    mk_sb_v2_taskReadFilterByURLStatusOperation,               //读取URL类型过滤开关
    mk_sb_v2_taskReadFilterMACAddressListOperation,        //读取MAC过滤列表
    mk_sb_v2_taskReadFilterTypeStatusOperation,            //读取过滤设备类型开关
    mk_sb_v2_taskReadNanoBeaconContentOperation,            //读取NanoBeacon上报内容
    mk_sb_v2_taskReadOtherBlockOptionsOperation,           //读取Ohter Type Block Options
    mk_sb_v2_taskReadPreciseMatchTagIDStatusOperation,        //读取BXP-T&S TagID类型精准过滤tagID开关
    mk_sb_v2_taskReadReverseFilterTagIDStatusOperation,    //读取读取BXP-T&S TagID类型反向过滤tagID开关
    mk_sb_v2_taskReadTLMContentOperation,                  //读取TLM上报内容
    mk_sb_v2_taskReadUIDContentOperation,                  //读取UID上报内容
    mk_sb_v2_taskReadURLContentOperation,                  //读取URL上报内容
};
