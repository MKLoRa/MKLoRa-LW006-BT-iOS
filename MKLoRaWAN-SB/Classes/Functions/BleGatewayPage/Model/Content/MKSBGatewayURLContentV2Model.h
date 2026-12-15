//
//  MKSBGatewayURLContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关EddyStone-URL上报内容(0x0752)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaURLContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayURLContentV2Model : NSObject <MKLoRaURLContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报RSSI@0M
@property (nonatomic, assign)BOOL measured;

/// Bit4：上报URL
@property (nonatomic, assign)BOOL url;

/// Bit5：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit6：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
