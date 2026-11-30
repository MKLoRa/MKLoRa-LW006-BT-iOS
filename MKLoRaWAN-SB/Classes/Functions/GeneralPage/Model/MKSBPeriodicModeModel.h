//
//  MKSBPeriodicModeModel.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/30.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaPeriodicModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBPeriodicModeModel : NSObject<MKLoRaPeriodicModePageProtocol>

@property (nonatomic, copy)NSArray<NSString *> *strategyDataList;
@property (nonatomic, copy)NSString *intervalPlaceholder;
@property (nonatomic, copy)NSString *intervalUnit;

/*
 0:WIFI
 1:BLE
 2:GPS
 3:WIFI+GPS
 4:BLE+GPS
 5:WIFI+BLE
 6:WIFI+BLE+GPS
 7:BLE&GPS
 */
@property (nonatomic, assign)NSInteger strategy;
@property (nonatomic, copy)NSString *interval;

@end

NS_ASSUME_NONNULL_END
