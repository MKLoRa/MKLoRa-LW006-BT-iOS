//
//  MKSBDeviceModeModel.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/11/26.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKSBDeviceModeModel.h"

#import "MKMacroDefines.h"

#import "MKLoRaStandbyModeController.h"
#import "MKLoRaTimingModeController.h"
#import "MKLoRaPeriodicModeController.h"
#import "MKLoRaMotionModeController.h"

#import "MKSBInterface.h"
#import "MKSBInterface+MKSBConfig.h"

#import "MKSBStandbyModeModel.h"
#import "MKSBTimingModeModel.h"
#import "MKSBPeriodicModeModel.h"
#import "MKSBMotionModeModel.h"

@implementation MKSBDeviceModeModel

#pragma mark - MKLoRaDeviceModePageProtocol
- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_readWorkModeWithSucBlock:^(id  _Nonnull returnData) {
        self.mode = [returnData[@"result"][@"mode"] integerValue];
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    } failedBlock:^(NSError * _Nonnull error) {
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

- (void)configModeWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_configWorkMode:self.mode sucBlock:^{
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    } failedBlock:^(NSError * _Nonnull error) {
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

- (NSArray<NSString *> *)deviceModeDataList {
    return @[@"Standby Mode",@"Timing Mode",@"Periodic Mode",@"Motion Mode"];
}

- (NSArray<NSString *> *)deviceModeSubPageTitles {
    return @[@"Standby Mode",@"Timing Mode",@"Periodic Mode",@"Motion Mode"];
}

- (NSArray<UIViewController *> *)deviceModeSubPageViewControllers {
    MKLoRaStandbyModeController *standby = [[MKLoRaStandbyModeController alloc] init];
    standby.protocol = [[MKSBStandbyModeModel alloc] init];
    
    MKLoRaTimingModeController *timing = [[MKLoRaTimingModeController alloc] init];
    timing.protocol = [[MKSBTimingModeModel alloc] init];
    
    MKLoRaPeriodicModeController *periodic = [[MKLoRaPeriodicModeController alloc] init];
    periodic.protocol = [[MKSBPeriodicModeModel alloc] init];
    
    MKLoRaMotionModeController *motion = [[MKLoRaMotionModeController alloc] init];
    motion.protocol = [[MKSBMotionModeModel alloc] init];
    
    return @[standby, timing, periodic, motion];
}

@end
