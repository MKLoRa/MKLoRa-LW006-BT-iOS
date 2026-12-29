//
//  MKSBFilterByRawDataModel.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 20236/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBFilterByRawDataModel.h"

#import "MKMacroDefines.h"

#import "MKSBInterface.h"

#import "MKFilterByBeaconController.h"
#import "MKFilterByUIDController.h"
#import "MKFilterByURLController.h"
#import "MKFilterByTLMController.h"
#import "MKFilterByBXPButtonController.h"
#import "MKFilterByBXPTagController.h"
#import "MKFilterByPirController.h"
#import "MKFilterByOtherController.h"

#import "MKSBFilterByBeaconModel.h"
#import "MKSBFilterByUIDModel.h"
#import "MKSBFilterByURLModel.h"
#import "MKSBFilterByTLMModel.h"
#import "MKSBFilterByBXPButtonModel.h"
#import "MKSBFilterByBXPTagModel.h"
#import "MKSBFilterByPirModel.h"
#import "MKSBFilterByOtherModel.h"

@interface MKSBFilterByRawDataModel ()

@property (nonatomic, strong) dispatch_queue_t readQueue;

@property (nonatomic, strong) dispatch_semaphore_t semaphore;

@end

@implementation MKSBFilterByRawDataModel

@synthesize pageTitle = _pageTitle;

@synthesize iBeacon = _iBeacon;

@synthesize uid = _uid;

@synthesize url = _url;

@synthesize tlm = _tlm;

@synthesize bxpBeacon = _bxpBeacon;

@synthesize bxpDeviceInfo = _bxpDeviceInfo;

@synthesize bxpAcc = _bxpAcc;

@synthesize bxpTH = _bxpTH;

@synthesize bxpButton = _bxpButton;

@synthesize bxpTag = _bxpTag;

@synthesize other = _other;

@synthesize pir = _pir;

@synthesize tof = _tof;

@synthesize nanoBeacon = _nanoBeacon;

#pragma mark - MKFilterByRawDataProtocol

- (NSString *)pageTitle {
    return @"Filter by Raw Data";
}

/// SB 硬件 section2 只支持 4 种
- (NSArray<NSNumber *> *)supportedRawDataTypesForSection2 {
    return @[@(mk_filterByRawDataType_BXPButton),
             @(mk_filterByRawDataType_BXPTag),
             @(mk_filterByRawDataType_PIR),
             @(mk_filterByRawDataType_Other)];
}

/// section2 点击 push 对应子 Controller
- (void)pushFilterControllerForRawType:(mk_filterByRawDataType)rawType
                          navController:(UINavigationController *)navController {
    switch (rawType) {
        case mk_filterByRawDataType_BXPButton: {
            MKFilterByBXPButtonController *vc = [[MKFilterByBXPButtonController alloc] init];
            MKSBFilterByBXPButtonModel *model = [[MKSBFilterByBXPButtonModel alloc] init];
            model.pageTitle = @"BXP-Button Filter";
            vc.protocol = (id<MKFilterByBXPButtonProtocol>)model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPTag: {
            MKFilterByBXPTagController *vc = [[MKFilterByBXPTagController alloc] init];
            MKSBFilterByBXPTagModel *model = [[MKSBFilterByBXPTagModel alloc] init];
            model.pageTitle = @"BXP-T&S";
            vc.protocol = (id<MKFilterByBXPTagProtocol>)model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_PIR: {
            MKFilterByPirController *vc = [[MKFilterByPirController alloc] init];
            MKSBFilterByPirModel *model = [[MKSBFilterByPirModel alloc] init];
            model.pageTitle = @"MK-PIR Filter";
            vc.protocol = (id<MKFilterByPirProtocol>)model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_Other: {
            MKFilterByOtherController *vc = [[MKFilterByOtherController alloc] init];
            MKSBFilterByOtherModel *model = [[MKSBFilterByOtherModel alloc] init];
            model.pageTitle = @"Other Type Filter";
            vc.protocol = (id<MKFilterByOtherProtocol>)model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        default:
            break;
    }
}

#pragma mark - section1: BXP 三个开关（SB 的 Interface）

- (void)configBXPDeviceInfoStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_configFilterByBXPDeviceInfoStatus:isOn sucBlock:^{
        self.bxpDeviceInfo = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPAccStatus:(BOOL)isOn
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_configBXPAccFilterStatus:isOn sucBlock:^{
        self.bxpAcc = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPTHStatus:(BOOL)isOn
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_configBXPTHFilterStatus:isOn sucBlock:^{
        self.bxpTH = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

#pragma mark - 读设备

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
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

#pragma mark - interface

- (BOOL)readFilterByRawDataStatus {
    __block BOOL success = NO;
    [MKSBInterface sb_readFilterTypeStatusWithSucBlock:^(id  _Nonnull returnData) {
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
        self.bxpTag = [returnData[@"result"][@"bxp_tag"] boolValue];
        self.pir = [returnData[@"result"][@"pir"] boolValue];
        self.other = [returnData[@"result"][@"other"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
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
