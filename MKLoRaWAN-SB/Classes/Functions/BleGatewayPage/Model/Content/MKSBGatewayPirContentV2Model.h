//
//  MKSBGatewayPirContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-PIR上报内容(0x075A)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaPirContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayPirContentV2Model : NSObject <MKLoRaPirContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报PIR delay response status
@property (nonatomic, assign)BOOL pirDelayResponse;

/// Bit4：上报door open/close status
@property (nonatomic, assign)BOOL doorStatus;

/// Bit5：上报sensor sensitivity
@property (nonatomic, assign)BOOL sensorSensitivity;

/// Bit6：上报sensor detection status
@property (nonatomic, assign)BOOL sensorDetection;

/// Bit7：上报Battery Voltage
@property (nonatomic, assign)BOOL battery;

/// Bit8：上报Major
@property (nonatomic, assign)BOOL major;

/// Bit9：上报Minor
@property (nonatomic, assign)BOOL minor;

/// Bit10：上报RSSI@1m
@property (nonatomic, assign)BOOL rssi1m;

/// Bit11：上报Device Name
@property (nonatomic, assign)BOOL deviceName;

/// Bit12：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit13：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
