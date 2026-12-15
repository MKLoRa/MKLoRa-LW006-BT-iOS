//
//  MKSBV2TaskAdopter.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class CBCharacteristic;

@interface MKSBV2TaskAdopter : NSObject

/// 解析读取到的数据
/// @param characteristic characteristic
+ (NSDictionary *)parseReadDataWithCharacteristic:(CBCharacteristic *)characteristic;

/// 解析写入数据的结果
/// @param characteristic characteristic
+ (NSDictionary *)parseWriteDataWithCharacteristic:(CBCharacteristic *)characteristic;

@end

NS_ASSUME_NONNULL_END
