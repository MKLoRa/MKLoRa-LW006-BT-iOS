//
//  MKSBGatewayTofContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关BXP-TOF上报内容(0x0759)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaTofContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayTofContentV2Model : NSObject <MKLoRaTofContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报MFG Code
@property (nonatomic, assign)BOOL mfg;

/// Bit4：上报Beacon Code
@property (nonatomic, assign)BOOL beacon;

/// Bit5：上报Battery Voltage
@property (nonatomic, assign)BOOL battery;

/// Bit6：上报Ranging Distance
@property (nonatomic, assign)BOOL ranging;

/// Bit7：上报User data
@property (nonatomic, assign)BOOL user;

/// Bit8：上报Sub type
@property (nonatomic, assign)BOOL subType;

/// Bit9：上报Device Name
@property (nonatomic, assign)BOOL deviceName;

/// Bit10：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit11：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
