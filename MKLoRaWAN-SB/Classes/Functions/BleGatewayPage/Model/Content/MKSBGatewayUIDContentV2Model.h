//
//  MKSBGatewayUIDContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关EddyStone-UID上报内容(0x0751)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaUIDContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayUIDContentV2Model : NSObject <MKLoRaUIDContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报RSSI@0M
@property (nonatomic, assign)BOOL measured;

/// Bit4：上报NameSpace
@property (nonatomic, assign)BOOL namespaceID;

/// Bit5：上报Instance
@property (nonatomic, assign)BOOL instanceID;

/// Bit6：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

/// Bit7：上报回应包原始数据
@property (nonatomic, assign)BOOL response;

@end

NS_ASSUME_NONNULL_END
