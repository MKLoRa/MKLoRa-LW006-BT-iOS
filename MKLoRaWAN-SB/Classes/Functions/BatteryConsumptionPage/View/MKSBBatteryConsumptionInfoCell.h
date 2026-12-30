//
//  MKSBBatteryConsumptionInfoCell.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKBaseCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBatteryConsumptionInfoCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

/// 电池总消耗，单位0.001mAh
@property (nonatomic, copy)NSString *batteryPower;

/// lorawan发送接收功耗，单位mAS
@property (nonatomic, copy)NSString *loraPowerConsumption;

/// lorawan发送次数
@property (nonatomic, copy)NSString *loraSendCount;

/// 设备工作时间，单位s
@property (nonatomic, copy)NSString *workTimes;

/// 蓝牙广播次数
@property (nonatomic, copy)NSString *advCount;

/// 三轴休眠时长，单位s
@property (nonatomic, copy)NSString *axisSleepTime;

/// 三轴唤醒时长，单位s
@property (nonatomic, copy)NSString *axisWakeupTime;

/// 蜂鸣器Normal工作时长，单位s
@property (nonatomic, copy)NSString *buzzerNormalTime;

/// 蜂鸣器Alarm工作时长，单位s
@property (nonatomic, copy)NSString *buzzerAlarmTime;

/// 马达震动时长，单位s
@property (nonatomic, copy)NSString *motorVibrationTime;

/// BLE定位时长，单位s
@property (nonatomic, copy)NSString *bleFixTime;

/// WIFI定位时长，单位s
@property (nonatomic, copy)NSString *wifiFixTime;

/// GPS_L76K定位时长，单位s
@property (nonatomic, copy)NSString *gpsL76KTime;

/// GPS_LR1110定位时长，单位s
@property (nonatomic, copy)NSString *gpsLr1110Time;

/// 蓝牙网关扫描时长，单位s
@property (nonatomic, copy)NSString *bleGatewayScanTime;

/// 电源灯工作时长，单位s
@property (nonatomic, copy)NSString *powerIndicatorTime;

/// 定位灯工作时长，单位s
@property (nonatomic, copy)NSString *positioningIndicatorTime;

/// 网络灯工作时长，单位s
@property (nonatomic, copy)NSString *networkIndicatorTime;

/// 报警灯工作时长，单位s
@property (nonatomic, copy)NSString *alarmIndicatorTime;

/// 运动模式静止定位上报次数
@property (nonatomic, copy)NSString *motionStaticReportCount;

/// 运动模式运动定位上报次数
@property (nonatomic, copy)NSString *motionMovingReportCount;

@end

@interface MKSBBatteryConsumptionInfoCell : MKBaseCell

@property (nonatomic, strong)MKSBBatteryConsumptionInfoCellModel *dataModel;

+ (MKSBBatteryConsumptionInfoCell *)initCellWithTableView:(UITableView *)tableView;

/// 当前cell高度
+ (CGFloat)cellHeight;

@end

NS_ASSUME_NONNULL_END
