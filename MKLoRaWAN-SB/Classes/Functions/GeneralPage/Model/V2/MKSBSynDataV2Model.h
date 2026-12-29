//
//  MKSBSynDataV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Local Data Sync数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaSynDataPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBSynDataV2Model : NSObject <MKLoRaSynDataPageProtocol>

@end

NS_ASSUME_NONNULL_END
