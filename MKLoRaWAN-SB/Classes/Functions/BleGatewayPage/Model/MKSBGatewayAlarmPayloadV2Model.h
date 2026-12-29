//
//  MKSBGatewayAlarmPayloadV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关告警负载设置数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaAlarmPayloadSettingsPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayAlarmPayloadV2Model : NSObject <MKLoRaAlarmPayloadSettingsPageProtocol>

@end

NS_ASSUME_NONNULL_END
