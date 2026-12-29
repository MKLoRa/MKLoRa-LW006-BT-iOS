//
//  MKSBFilterByRawDataV2Model.m
//  MKLoRaWAN-sb_v2_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKSBFilterByRawDataV2Model.h"

#import <UIKit/UIKit.h>

#import "MKMacroDefines.h"

#import "MKFilterByBeaconController.h"
#import "MKFilterByUIDController.h"
#import "MKFilterByURLController.h"
#import "MKFilterByTLMController.h"
#import "MKFilterByBXPButtonController.h"
#import "MKFilterByBXPTagController.h"
#import "MKFilterByPirController.h"
#import "MKFilterByTofController.h"
#import "MKFilterByNanoController.h"
#import "MKFilterByOtherController.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

#import "MKSBFilterByBeaconV2Model.h"
#import "MKSBFilterByUIDV2Model.h"
#import "MKSBFilterByURLV2Model.h"
#import "MKSBFilterByTLMV2Model.h"
#import "MKSBFilterByBXPButtonV2Model.h"
#import "MKSBFilterByBXPTagV2Model.h"
#import "MKSBFilterByPirV2Model.h"
#import "MKSBFilterByTofV2Model.h"
#import "MKSBFilterByNanoBeaconV2Model.h"
#import "MKSBFilterByOtherV2Model.h"

@interface MKSBFilterByRawDataV2Model ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKSBFilterByRawDataV2Model

#pragma mark - MKFilterByRawDataProtocol

- (NSString *)pageTitle {
    return @"Filter by Raw Data";
}

- (NSArray<NSNumber *> *)supportedRawDataTypesForSection2 {
    return @[@(mk_filterByRawDataType_PIR),
             @(mk_filterByRawDataType_TOF),
             @(mk_filterByRawDataType_NanoBeacon),
             @(mk_filterByRawDataType_Other)];
}

- (void)pushFilterControllerForRawType:(mk_filterByRawDataType)rawType
                          navController:(UINavigationController *)nav {
    switch (rawType) {
        case mk_filterByRawDataType_iBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKSBFilterByBeaconV2Model *model = [[MKSBFilterByBeaconV2Model alloc] init];
            model.pageType = mk_filterByBeaconPageType_beacon;
            model.pageTitle = @"iBeacon Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_EddystoneUID: {
            MKFilterByUIDController *vc = [[MKFilterByUIDController alloc] init];
            MKSBFilterByUIDV2Model *model = [[MKSBFilterByUIDV2Model alloc] init];
            model.pageTitle = @"Eddystone-UID Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_EddystoneURL: {
            MKFilterByURLController *vc = [[MKFilterByURLController alloc] init];
            MKSBFilterByURLV2Model *model = [[MKSBFilterByURLV2Model alloc] init];
            model.pageTitle = @"Eddystone-URL Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_EddystoneTLM: {
            MKFilterByTLMController *vc = [[MKFilterByTLMController alloc] init];
            MKSBFilterByTLMV2Model *model = [[MKSBFilterByTLMV2Model alloc] init];
            model.pageTitle = @"Eddystone-TLM Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_BXPBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKSBFilterByBeaconV2Model *model = [[MKSBFilterByBeaconV2Model alloc] init];
            model.pageType = mk_filterByBeaconPageType_bxpBeacon;
            model.pageTitle = @"BXP-iBeacon Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_BXPButton: {
            MKFilterByBXPButtonController *vc = [[MKFilterByBXPButtonController alloc] init];
            MKSBFilterByBXPButtonV2Model *model = [[MKSBFilterByBXPButtonV2Model alloc] init];
            model.pageTitle = @"BXP-Button Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_BXPTag: {
            MKFilterByBXPTagController *vc = [[MKFilterByBXPTagController alloc] init];
            MKSBFilterByBXPTagV2Model *model = [[MKSBFilterByBXPTagV2Model alloc] init];
            model.pageTitle = @"BXP-T&S";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_PIR: {
            MKFilterByPirController *vc = [[MKFilterByPirController alloc] init];
            MKSBFilterByPirV2Model *model = [[MKSBFilterByPirV2Model alloc] init];
            model.pageTitle = @"MK-PIR Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_TOF: {
            MKFilterByTofController *vc = [[MKFilterByTofController alloc] init];
            MKSBFilterByTofV2Model *model = [[MKSBFilterByTofV2Model alloc] init];
            model.pageTitle = @"MK-TOF Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_NanoBeacon: {
            MKFilterByNanoController *vc = [[MKFilterByNanoController alloc] init];
            MKSBFilterByNanoBeaconV2Model *model = [[MKSBFilterByNanoBeaconV2Model alloc] init];
            model.pageTitle = @"NanoBeacon Info Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        case mk_filterByRawDataType_Other: {
            MKFilterByOtherController *vc = [[MKFilterByOtherController alloc] init];
            MKSBFilterByOtherV2Model *model = [[MKSBFilterByOtherV2Model alloc] init];
            model.pageTitle = @"Other Type Filter";
            vc.protocol = model;
            [nav pushViewController:vc animated:YES];
            break;
        }
        default:
            break;
    }
}

- (void)configBXPDeviceInfoStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBV2Interface sb_v2_configFilterByBXPDeviceInfoStatus:isOn sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)configBXPAccStatus:(BOOL)isOn
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBV2Interface sb_v2_configBXPAccFilterStatus:isOn sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)configBXPTHStatus:(BOOL)isOn
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBV2Interface sb_v2_configBXPTHFilterStatus:isOn sucBlock:sucBlock failedBlock:failedBlock];
}

#pragma mark - interface

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readFilterByRawDataStatus]) {
            [self operationFailedBlockWithMsg:@"Read Data Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - private method

- (BOOL)readFilterByRawDataStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readFilterTypeStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.iBeacon = [returnData[@"result"][@"iBeacon"] boolValue];
        self.uid = [returnData[@"result"][@"uid"] boolValue];
        self.url = [returnData[@"result"][@"url"] boolValue];
        self.tlm = [returnData[@"result"][@"tlm"] boolValue];
        self.bxpBeacon = [returnData[@"result"][@"bxp_beacon"] boolValue];
        self.bxpDeviceInfo = [returnData[@"result"][@"bxp_deviceInfo"] boolValue];
        self.bxpAcc = [returnData[@"result"][@"bxp_acc"] boolValue];
        self.bxpTH = [returnData[@"result"][@"bxp_th"] boolValue];
        self.bxpButton = [returnData[@"result"][@"bxp_button"] boolValue];
        self.bxpTag = [returnData[@"result"][@"bxp_ts"] boolValue];
        self.pir = [returnData[@"result"][@"bxp_pir"] boolValue];
        self.tof = [returnData[@"result"][@"bxp_tof"] boolValue];
        self.nanoBeacon = [returnData[@"result"][@"nano_beacon"] boolValue];
        self.other = [returnData[@"result"][@"other"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"FilterByRawDataParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter

- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("FilterByRawDataQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
