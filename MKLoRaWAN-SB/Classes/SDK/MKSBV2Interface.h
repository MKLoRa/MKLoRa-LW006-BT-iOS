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

/// 读取马达异常状态
+ (void)sb_v2_readMotorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

/// 清除马达异常状态
+ (void)sb_v2_clearMotorStatusWithSucBlock:(void (^)(void))sucBlock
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

/// 配置系统时间
+ (void)sb_v2_configDeviceTime:(long long)timestamp
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取时区
+ (void)sb_v2_readTimeZoneWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置时区，半小时为一挡，范围-24~28
+ (void)sb_v2_configTimeZone:(NSInteger)timeZone
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取设备心跳间隔
+ (void)sb_v2_readHeartbeatIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置设备心跳间隔
+ (void)sb_v2_configHeartbeatInterval:(NSInteger)interval
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取指示灯开关状态，返回11个开关
+ (void)sb_v2_readIndicatorSettingsWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置指示灯开关状态
+ (void)sb_v2_configIndicatorSettings:(NSArray <NSNumber *>*)statusList
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取按键关机开关
+ (void)sb_v2_readOffByButtonStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置按键关机开关
+ (void)sb_v2_configOffByButtonStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取关机信息包开关
+ (void)sb_v2_readShutdownPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置关机信息包开关
+ (void)sb_v2_configShutdownPayloadStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取三轴唤醒条件
+ (void)sb_v2_readThreeAxisWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置三轴唤醒条件
+ (void)sb_v2_configThreeAxisWakeupConditions:(NSInteger)threshold
                                     duration:(NSInteger)duration
                                     sucBlock:(void (^)(void))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取运动检测判断条件
+ (void)sb_v2_readThreeAxisMotionParametersWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置运动检测判断条件
+ (void)sb_v2_configThreeAxisMotionParameters:(NSInteger)threshold
                                     duration:(NSInteger)duration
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

/// 读取低电百分比
+ (void)sb_v2_readLowPowerPromptWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置低电百分比
+ (void)sb_v2_configLowPowerPrompt:(NSInteger)prompt
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取低电信息包开关
+ (void)sb_v2_readLowPowerPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置低电信息包开关
+ (void)sb_v2_configLowPowerPayloadStatus:(BOOL)isOn
                                 sucBlock:(void (^)(void))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取充电自动开机开关
+ (void)sb_v2_readAutoPowerOnStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置充电自动开机开关
+ (void)sb_v2_configAutoPowerOnStatus:(BOOL)isOn
                             sucBlock:(void (^)(void))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************蓝牙广播参数************************************************

/// 读取蓝牙登陆密码开关
+ (void)sb_v2_readNeedPasswordStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置蓝牙登陆密码开关
+ (void)sb_v2_configNeedPasswordStatus:(BOOL)need
                              sucBlock:(void (^)(void))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取蓝牙连接密码
+ (void)sb_v2_readPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置蓝牙连接密码
+ (void)sb_v2_configPassword:(NSString *)password
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取蓝牙广播超时时间
+ (void)sb_v2_readBroadcastTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置蓝牙广播超时时间
+ (void)sb_v2_configBroadcastTimeout:(NSInteger)timeout
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取Beacon模式开关
+ (void)sb_v2_readBeaconModeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置Beacon模式开关
+ (void)sb_v2_configBeaconModeStatus:(BOOL)isOn
                            sucBlock:(void (^)(void))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取广播间隔
+ (void)sb_v2_readAdvIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置广播间隔
+ (void)sb_v2_configAdvInterval:(NSInteger)interval
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取蓝牙TX Power
+ (void)sb_v2_readTxPowerWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置蓝牙TX Power
+ (void)sb_v2_configTxPower:(NSInteger)txPower
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取广播名称
+ (void)sb_v2_readDeviceNameWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置广播名称
+ (void)sb_v2_configDeviceName:(NSString *)deviceName
                      sucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************工作模式************************************************

/// 读取工作模式
+ (void)sb_v2_readWorkModeWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置工作模式
+ (void)sb_v2_configWorkMode:(NSInteger)workMode
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark ****************************************通用指令************************************************

/// 通用读取指令
/// @param cmd 两字节命令码，例如@"0310"
/// @param taskID 本次通信的操作ID，需要和解析层保持一致
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)sb_v2_readDataWithCmd:(NSString *)cmd
                       taskID:(mk_sb_taskOperationID)taskID
                     sucBlock:(void (^)(id returnData))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock;

/// 通用配置指令
/// @param cmd 两字节命令码，例如@"0310"
/// @param data 需要下发的数据，空字符串表示后续没有数据
/// @param taskID 本次通信的操作ID，需要和解析层保持一致
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)sb_v2_configDataWithCmd:(NSString *)cmd
                           data:(NSString *)data
                         taskID:(mk_sb_taskOperationID)taskID
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
