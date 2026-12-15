//
//  MKSBGatewayPayloadContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关上报内容(Payload Contents)选择数据源
//

#import <UIKit/UIKit.h>

#import "MKLoRaPayloadContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayPayloadContentV2Model : NSObject <MKLoRaPayloadContentPageProtocol>

@end

NS_ASSUME_NONNULL_END
