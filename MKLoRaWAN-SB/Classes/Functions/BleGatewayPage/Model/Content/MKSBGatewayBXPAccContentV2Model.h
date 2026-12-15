//
//  MKSBGatewayBXPAccContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-ACC上报内容(0x0754)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaBXPAccContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayBXPAccContentV2Model : NSObject <MKLoRaBXPAccContentPageProtocol>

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

/// Bit7：上报Sample Rate
@property (nonatomic, assign)BOOL sampleRate;

/// Bit8：上报Full Scale
@property (nonatomic, assign)BOOL fullScale;

/// Bit9：上报Motion Threshold
@property (nonatomic, assign)BOOL motionThreshold;

/// Bit10：上报三轴数据
@property (nonatomic, assign)BOOL axisData;

/// Bit11：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit12：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
