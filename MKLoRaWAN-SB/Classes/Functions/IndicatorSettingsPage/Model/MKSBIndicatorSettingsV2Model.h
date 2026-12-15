//
//  MKSBIndicatorSettingsV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)指示灯设置数据源
//

#import "MKSBIndicatorSettingsModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBIndicatorSettingsV2Model : MKSBIndicatorSettingsModel

@property (nonatomic, assign)BOOL alertAlarm;

@property (nonatomic, assign)BOOL sosAlarm;

@end

NS_ASSUME_NONNULL_END
