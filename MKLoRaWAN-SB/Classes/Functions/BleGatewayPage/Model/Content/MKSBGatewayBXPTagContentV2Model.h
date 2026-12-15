//
//  MKSBGatewayBXPTagContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-T&S上报内容(0x0757)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaBXPTagContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayBXPTagContentV2Model : NSObject <MKLoRaBXPTagContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报SensorData
@property (nonatomic, assign)BOOL sensorStatus;

/// Bit4：上报HallTriggerEventCount
@property (nonatomic, assign)BOOL hallCount;

/// Bit5：上报MotionTriggerEventCount
@property (nonatomic, assign)BOOL motionCount;

/// Bit6：上报三轴数据
@property (nonatomic, assign)BOOL axisData;

/// Bit7：上报Temperature
@property (nonatomic, assign)BOOL temperature;

/// Bit8：上报Humidity
@property (nonatomic, assign)BOOL humidity;

/// Bit9：上报Battery Voltage
@property (nonatomic, assign)BOOL battery;

/// Bit10：上报TagID
@property (nonatomic, assign)BOOL tagID;

/// Bit11：上报Device Name
@property (nonatomic, assign)BOOL deviceName;

/// Bit12：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit13：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
