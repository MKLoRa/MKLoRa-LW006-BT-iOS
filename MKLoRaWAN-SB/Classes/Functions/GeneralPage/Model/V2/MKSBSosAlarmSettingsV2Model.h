//
//  MKSBSosAlarmSettingsV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)SOS报警设置数据源
//

#import "MKSBSosAlarmSettingsModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBSosAlarmSettingsV2Model : MKSBSosAlarmSettingsModel

/// 0x0691 SOS按键退出报警时长，单位秒
@property (nonatomic, copy)NSString *exitTime;

/// 0x0696 SOS报警结束方式，0:Continuous 1:By Count 2:By Duration
@property (nonatomic, assign)NSInteger endMethod;

/// 0x0697 SOS定位结束次数
@property (nonatomic, copy)NSString *fixCount;

/// 0x0698 SOS按次数结束下的定位间隔，单位秒
@property (nonatomic, copy)NSString *fixIntervalByCount;

/// 0x0699 SOS按时长结束下的结束超时时长，单位秒
@property (nonatomic, copy)NSString *timeoutByDuration;

/// 0x069A SOS按时长结束下的定位间隔，单位秒
@property (nonatomic, copy)NSString *fixIntervalByDuration;

/// 0x069B SOS报警蜂鸣器声效，0:No 1:Alarm 2:Normal
@property (nonatomic, assign)NSInteger buzzer;

/// 0x069C SOS报警马达震动强度，0~100
@property (nonatomic, copy)NSString *motorIntensity;

@end

NS_ASSUME_NONNULL_END
