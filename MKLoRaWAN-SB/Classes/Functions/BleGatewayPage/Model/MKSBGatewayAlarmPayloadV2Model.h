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

/// 告警功能开关(0x0708)
@property (nonatomic, assign)BOOL isOn;

/// Duplicate Alarm Data Filter(0x0706)，0:No 1:MAC 2:MAC+Data Type 3:MAC+Raw Data
@property (nonatomic, assign)NSInteger filter;

/// Alarm Data Filter Period(0x0707)，1~5
@property (nonatomic, copy)NSString *period;

@end

NS_ASSUME_NONNULL_END
