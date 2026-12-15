//
//  MKSBGatewayFilterV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关扫描过滤参数数据源
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayFilterV2Model : NSObject

/// RSSI过滤规则(0x0B01)，范围-127~0，默认为-127
@property (nonatomic, copy)NSString *rssi;

/// 广播内容过滤逻辑(0x0B02)，0:不过滤，1:MAC，2:ADV Name，3:RAW DATA，
/// 4:ADV name&Raw data，5:MAC&ADV name&Raw data，6:ADV name | Raw data，默认为4
@property (nonatomic, assign)NSInteger relationship;

/// 设备类型过滤开关(0x0B03)，共14个开关，顺序为:
/// Other、iBeacon、EddyStone-UID、EddyStone-URL、EddyStone-TLM、BXP-ACC、BXP-T&H、
/// BXP-T&S、BXP-DeviceInfo、BXP-Button、BXP-PIR、BXP-TOF、BXP-iBeacon、NanoBeacon，默认全部开启
@property (nonatomic, strong, readonly)NSMutableArray <NSNumber *>*deviceTypeList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
