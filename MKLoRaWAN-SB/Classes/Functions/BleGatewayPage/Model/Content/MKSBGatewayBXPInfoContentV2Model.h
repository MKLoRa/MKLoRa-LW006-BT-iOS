//
//  MKSBGatewayBXPInfoContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-DeviceInfo上报内容(0x0756)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaBXPInfoContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayBXPInfoContentV2Model : NSObject <MKLoRaBXPInfoContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报TX Power
@property (nonatomic, assign)BOOL txPower;

/// Bit4：上报Ranging Data
@property (nonatomic, assign)BOOL rangingData;

/// Bit5：上报ADV Interval
@property (nonatomic, assign)BOOL advInterval;

/// Bit6：上报Battery Voltage
@property (nonatomic, assign)BOOL battery;

/// Bit7：上报Device Property
@property (nonatomic, assign)BOOL deviceProperty;

/// Bit8：上报Switch Status
@property (nonatomic, assign)BOOL switchStatus;

/// Bit9：上报Firmware Version
@property (nonatomic, assign)BOOL firmwareVersion;

/// Bit10：上报Device Name
@property (nonatomic, assign)BOOL deviceName;

/// Bit11：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit12：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
