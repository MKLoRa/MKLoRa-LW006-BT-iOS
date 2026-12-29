//
//  MKSBAlertAlarmSettingsV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Alert报警设置数据源
//

#import "MKSBAlertAlarmSettingsModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBAlertAlarmSettingsV2Model : MKSBAlertAlarmSettingsModel

/// 0x0683 Alert持续报警下的定位上报间隔，单位秒
@property (nonatomic, copy)NSString *interval;

/// 0x0681 Alert按键退出报警时长，单位秒
@property (nonatomic, copy)NSString *exitTime;

/// 0x0686 Alert报警结束方式，0:Continuous 1:By Count 2:By Duration
@property (nonatomic, assign)NSInteger endMethod;

/// 0x0687 Alert按次数结束下的定位次数
@property (nonatomic, copy)NSString *fixCount;

/// 0x0688 Alert按次数结束下的定位间隔，单位秒
@property (nonatomic, copy)NSString *fixIntervalByCount;

/// 0x0689 Alert按时长结束下的超时时长，单位秒
@property (nonatomic, copy)NSString *timeoutByDuration;

/// 0x068A Alert按时长结束下的定位间隔，单位秒
@property (nonatomic, copy)NSString *fixIntervalByDuration;

/// 0x068B Alert报警蜂鸣器声效，0:No 1:Alarm 2:Normal
@property (nonatomic, assign)NSInteger buzzer;

/// 0x068C Alert报警马达震动强度，0~100
@property (nonatomic, copy)NSString *motorIntensity;

@end

NS_ASSUME_NONNULL_END
