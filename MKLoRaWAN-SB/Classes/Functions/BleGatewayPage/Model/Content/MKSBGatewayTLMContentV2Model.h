//
//  MKSBGatewayTLMContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关EddyStone-TLM上报内容(0x0753)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaTLMContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayTLMContentV2Model : NSObject <MKLoRaTLMContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报TLM Version
@property (nonatomic, assign)BOOL version;

/// Bit4：上报Battery Voltage
@property (nonatomic, assign)BOOL battery;

/// Bit5：上报Temperature
@property (nonatomic, assign)BOOL temperature;

/// Bit6：上报ADV_CNT
@property (nonatomic, assign)BOOL ADV_CNT;

/// Bit7：上报SEC_CNT
@property (nonatomic, assign)BOOL SEC_CNT;

/// Bit8：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit9：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
