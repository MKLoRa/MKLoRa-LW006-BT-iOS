//
//  MKSBAlarmFunctionV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)报警功能数据源
//

#import "MKSBAlarmFunctionModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBAlarmFunctionV2Model : MKSBAlarmFunctionModel

/// 0:SOS Alarm First  1:Subsequent Alarm First  2:Current Alarm First
@property (nonatomic, assign)NSInteger priority;

@end

NS_ASSUME_NONNULL_END
