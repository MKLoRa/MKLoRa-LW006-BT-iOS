//
//  MKSBBleFixV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Bluetooth Fix数据源
//

#import "MKSBBleFixDataModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBleFixV2Model : MKSBBleFixDataModel

/// Scanning Type/PHY
@property (nonatomic, assign)NSInteger phy;

@end

NS_ASSUME_NONNULL_END
