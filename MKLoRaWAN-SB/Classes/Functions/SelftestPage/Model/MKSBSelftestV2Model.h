//
//  MKSBSelftestV2Model.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKSBSelftestV2Model : NSObject

/// 0:正常 1:故障
@property (nonatomic, copy)NSString *gpsFault;

/// 0:正常 1:故障
@property (nonatomic, copy)NSString *axisFault;

/// 0:正常 1:故障
@property (nonatomic, copy)NSString *flashFault;

/// PCBA状态
@property (nonatomic, copy)NSString *pcbaStatus;

/// 0:Traditional GPS module 1:LoRa Cloud
@property (nonatomic, assign)NSInteger gpsPositioning;

/// 0:Normal  1:Fault
@property (nonatomic, assign)NSInteger motorState;

/// 0:No 1:Traditional GPS module Supported
@property (nonatomic, assign)NSInteger hwVersion;

/// 低电判断条件1:电压值index，0对应2.2V
@property (nonatomic, assign)NSInteger voltageThreshold1;

/// 低电判断条件1:最小采样间隔，单位mins
@property (nonatomic, copy)NSString *sampleInterval1;

/// 低电判断条件1:连续采样次数
@property (nonatomic, copy)NSString *sampleTimes1;

/// 低电判断条件2:电压值index，0对应2.2V
@property (nonatomic, assign)NSInteger voltageThreshold2;

/// 低电判断条件2:最小采样间隔，单位mins
@property (nonatomic, copy)NSString *sampleInterval2;

/// 低电判断条件2:连续采样次数
@property (nonatomic, copy)NSString *sampleTimes2;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
