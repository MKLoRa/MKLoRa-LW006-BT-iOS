//
//  MKSBDeviceSettingV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Device Settings数据源
//

#import "MKSBDeviceSettingModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBDeviceSettingV2Model : MKSBDeviceSettingModel

/// 低电状态下低电信息包上报间隔，单位30mins
@property (nonatomic, copy)NSString *lowPowerReportInterval;

@end

NS_ASSUME_NONNULL_END
