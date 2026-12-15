//
//  MKSBGatewayNanoBeaconContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关NanoBeacon Info上报内容(0x075D)数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaNanoBeaconContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayNanoBeaconContentV2Model : NSObject <MKLoRaNanoBeaconContentPageProtocol>

/// Bit0：上报MAC
@property (nonatomic, assign)BOOL macAddress;

/// Bit1：上报RSSI
@property (nonatomic, assign)BOOL rssi;

/// Bit2：上报时间戳
@property (nonatomic, assign)BOOL timestamp;

/// Bit3：上报MFG ID
@property (nonatomic, assign)BOOL mfgID;

/// Bit4：上报ADV Type
@property (nonatomic, assign)BOOL advType;

/// Bit5：上报Battery voltage
@property (nonatomic, assign)BOOL voltage;

/// Bit6：上报Beacon Temperature
@property (nonatomic, assign)BOOL temperature;

/// Bit7：上报SEC_CNT
@property (nonatomic, assign)BOOL secCnt;

/// Bit8：上报Trigger Status
@property (nonatomic, assign)BOOL triggerStatus;

/// Bit9：上报广播包原始数据
@property (nonatomic, assign)BOOL advertising;

@end

NS_ASSUME_NONNULL_END
