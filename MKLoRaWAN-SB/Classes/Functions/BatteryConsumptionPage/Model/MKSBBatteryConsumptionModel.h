//
//  MKSBBatteryConsumptionModel.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBatteryConsumptionModel : NSObject

/// 当前周期电池电量消耗
@property (nonatomic, strong)NSDictionary *currentInfo;

/// 所有周期电池电量消耗
@property (nonatomic, strong)NSDictionary *allInfo;

/// 上一周期电池电量消耗
@property (nonatomic, strong)NSDictionary *lastInfo;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
