//
//  MKSBGatewayBXPBeaconContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-iBeacon上报内容(0x075B)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaBXPBeaconContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayBXPBeaconContentV2Model : NSObject <MKLoRaBXPBeaconContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报UUID
@property (nonatomic, assign)BOOL uuid;

/// Bit4：上报Major
@property (nonatomic, assign)BOOL major;

/// Bit5：上报Minor
@property (nonatomic, assign)BOOL minor;

/// Bit6：上报RSSI@1M
@property (nonatomic, assign)BOOL measured;

/// Bit7：上报TX Power
@property (nonatomic, assign)BOOL txPower;

/// Bit8：上报ADV Interval
@property (nonatomic, assign)BOOL advInterval;

/// Bit9：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit10：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
