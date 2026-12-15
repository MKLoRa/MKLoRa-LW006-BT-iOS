//
//  MKSBGatewayBXPButtonContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-Button上报内容(0x075C)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaBXPButtonContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayBXPButtonContentV2Model : NSObject <MKLoRaBXPButtonContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报FrameType
@property (nonatomic, assign)BOOL frameType;

/// Bit4：上报StatusFlag
@property (nonatomic, assign)BOOL statusFlag;

/// Bit5：上报TriggerCount
@property (nonatomic, assign)BOOL triggerCount;

/// Bit6：上报DeviceID
@property (nonatomic, assign)BOOL deviceID;

/// Bit7：上报FirmwareType
@property (nonatomic, assign)BOOL firmwareType;

/// Bit8：上报Device Name
@property (nonatomic, assign)BOOL deviceName;

/// Bit9：上报Full Scale
@property (nonatomic, assign)BOOL fullScale;

/// Bit10：上报Motion Threshold
@property (nonatomic, assign)BOOL motionThreshold;

/// Bit11：上报三轴数据
@property (nonatomic, assign)BOOL axisData;

/// Bit12：上报Temperature
@property (nonatomic, assign)BOOL temperature;

/// Bit13：上报Ranging Data
@property (nonatomic, assign)BOOL rangingData;

/// Bit14：上报Battery Voltage
@property (nonatomic, assign)BOOL battery;

/// Bit15：上报TX Power
@property (nonatomic, assign)BOOL txPower;

/// Bit16：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit17：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
