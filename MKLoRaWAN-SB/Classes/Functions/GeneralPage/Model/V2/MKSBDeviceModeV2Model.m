//
//  MKSBDeviceModeV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)工作模式数据源
//

#import "MKSBDeviceModeV2Model.h"

#import "MKMacroDefines.h"

#import "MKLoRaStandbyModeController.h"
#import "MKLoRaPeriodicModeController.h"
#import "MKLoRaTimingModeController.h"
#import "MKLoRaMotionModeController.h"
#import "MKLoRaTimeSegmentedController.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

#import "MKSBStandbyModeV2Model.h"
#import "MKSBPeriodicModeV2Model.h"
#import "MKSBTimingModeV2Model.h"
#import "MKSBMotionModeV2Model.h"
#import "MKSBTimeSegmentedV2Model.h"

@implementation MKSBDeviceModeV2Model

#pragma mark - MKLoRaDeviceModePageProtocol
- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBV2Interface sb_v2_readWorkModeWithSucBlock:^(id  _Nonnull returnData) {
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
    [MKSBV2Interface sb_v2_configWorkMode:self.mode sucBlock:^{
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

//V2协议工作模式：0待机、1定期、2定时、3运动、4定时+定期
- (NSArray<NSString *> *)deviceModeDataList {
    return @[@"Standby Mode",@"Periodic Mode",@"Timing Mode",@"Motion Mode",@"Time-Segmented Mode"];
}

- (NSArray<NSString *> *)deviceModeSubPageTitles {
    return @[@"Standby Mode",@"Periodic Mode",@"Timing Mode",@"Motion Mode",@"Time-Segmented Mode"];
}

- (NSArray<UIViewController *> *)deviceModeSubPageViewControllers {
    MKLoRaStandbyModeController *standby = [[MKLoRaStandbyModeController alloc] init];
    standby.protocol = [[MKSBStandbyModeV2Model alloc] init];
    
    MKLoRaPeriodicModeController *periodic = [[MKLoRaPeriodicModeController alloc] init];
    periodic.protocol = [[MKSBPeriodicModeV2Model alloc] init];
    
    MKLoRaTimingModeController *timing = [[MKLoRaTimingModeController alloc] init];
    timing.protocol = [[MKSBTimingModeV2Model alloc] init];
    
    MKLoRaMotionModeController *motion = [[MKLoRaMotionModeController alloc] init];
    motion.protocol = [[MKSBMotionModeV2Model alloc] init];
    
    MKLoRaTimeSegmentedController *timeSegmented = [[MKLoRaTimeSegmentedController alloc] init];
    timeSegmented.protocol = [[MKSBTimeSegmentedV2Model alloc] init];
    
    return @[standby, periodic, timing, motion, timeSegmented];
}

@end
