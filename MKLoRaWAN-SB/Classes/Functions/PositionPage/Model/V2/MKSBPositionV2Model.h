//
//  MKSBPositionV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定位策略数据源
//

#import "MKSBPositionPageModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBPositionV2Model : MKSBPositionPageModel

/// GPS极限上传模式开关
@property (nonatomic, assign)BOOL gpsExtremeMode;

/// 蓝牙Beacon电压上报开关
@property (nonatomic, assign)BOOL beaconVoltage;

- (void)configGpsExtremeMode:(BOOL)isOn
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configBeaconVoltage:(BOOL)isOn
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
