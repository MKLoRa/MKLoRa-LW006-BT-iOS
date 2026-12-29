//
//  MKSBSDKDataAdopter.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBSDKDataAdopter : NSObject

+ (NSString *)lorawanRegionString:(mk_sb_loraWanRegion)region;

+ (NSString *)fetchTxPower:(mk_sb_txPower)txPower;

/// 实际值转换为0dBm、4dBm等
/// @param content content
+ (NSString *)fetchTxPowerValueString:(NSString *)content;

+ (NSString *)fetchDataFormatString:(mk_sb_dataFormat)dataType;

+ (NSString *)fetchPHYTypeString:(mk_sb_PHYMode)mode;

/// 过滤的mac列表
/// @param content content
+ (NSArray <NSString *>*)parseFilterMacList:(NSString *)content;

/// 过滤的Adv Name列表
/// @param contentList contentList
+ (NSArray <NSString *>*)parseFilterAdvNameList:(NSArray <NSData *>*)contentList;

/// 过滤的url
/// @param contentList contentList
+ (NSString *)parseFilterUrlContent:(NSArray <NSData *>*)contentList;

/// 将协议中的数值对应到原型中去
/// @param other 协议中的数值
+ (NSString *)parseOtherRelationship:(NSString *)other;

/// 解析Other当前过滤条件列表
/// @param content content
+ (NSArray *)parseOtherFilterConditionList:(NSString *)content;

+ (NSString *)parseOtherRelationshipToCmd:(mk_sb_filterByOther)relationship;

+ (BOOL)isConfirmRawFilterProtocol:(id <mk_sb_BLEFilterRawDataProtocol>)protocol;

+ (NSString *)fetchDeviceModeValue:(mk_sb_deviceMode)deviceMode;

+ (NSArray <NSDictionary *>*)parseTimingModeReportingTimePoint:(NSString *)content;

+ (NSString *)fetchPositioningStrategyCommand:(mk_sb_positioningStrategy)strategy;

+ (NSString *)fetchTimingModeReportingTimePoint:(NSArray <mk_sb_timingModeReportingTimePointProtocol>*)dataList;

+ (NSDictionary *)fetchIndicatorSettings:(NSString *)content;

+ (NSString *)parseIndicatorSettingsCommand:(id <mk_sb_indicatorSettingsProtocol>)protocol;

+ (NSString *)fetchLRPositioningSystemString:(mk_sb_positioningSystem)system;

+ (NSString *)fetchBluetoothFixMechanismString:(mk_sb_bluetoothFixMechanism)priority;

+ (NSString *)fetchBeaconContentString:(id <mk_sb_beaconContentProtocol>)protocol;

+ (NSString *)fetchUIDContentString:(id <mk_sb_uidContentProtocol>)protocol;

+ (NSString *)fetchURLContentString:(id <mk_sb_urlContentProtocol>)protocol;

+ (NSString *)fetchTLMContentString:(id <mk_sb_tlmContentProtocol>)protocol;

+ (NSString *)fetchBXPBeaconContentString:(id <mk_sb_bxpBeaconContentProtocol>)protocol;

+ (NSString *)fetchBXPDeviceInfoContentString:(id <mk_sb_bxpDeviceInfoContentProtocol>)protocol;

+ (NSString *)fetchBXPACCContentString:(id <mk_sb_bxpACCContentProtocol>)protocol;

+ (NSString *)fetchBXPTHContentString:(id <mk_sb_bxpTHContentProtocol>)protocol;

+ (NSString *)fetchBXPButtonContentString:(id <mk_sb_bxpButtonContentProtocol>)protocol;

+ (NSString *)fetchNanoBeaconContentString:(id <mk_sb_nanoBeaconProtocol>)protocol;

+ (NSString *)fetchBXPTagContentString:(id <mk_sb_bxpTagContentProtocol>)protocol;

+ (NSString *)fetchBXPTofContentString:(id <mk_sb_bxpTofContentProtocol>)protocol;

+ (NSString *)fetchBXPPirContentString:(id <mk_sb_bxpPirContentProtocol>)protocol;

+ (BOOL)isConfirmOtherBlockProtocol:(id <mk_sb_otherTypeBlockDataProtocol>)protocol;

+ (NSArray *)parseOtherBlockOptionList:(NSString *)content;

@end

NS_ASSUME_NONNULL_END
