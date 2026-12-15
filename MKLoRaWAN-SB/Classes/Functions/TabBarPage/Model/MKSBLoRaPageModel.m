//
//  MKSBLoRaPageModel.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBLoRaPageModel.h"

#import "MKMacroDefines.h"

#import "MKSBInterface.h"
#import "MKSBV2Interface.h"

#import "MKSBConnectModel.h"

#import "MKLoRaApplicationController.h"
#import "MKLoRaFullSettingController.h"
#import "MKSBLoRaAppSettingModel.h"
#import "MKSBLoRaAppSettingV2Model.h"
#import "MKSBLoRaSettingModel.h"
#import "MKSBLoRaSettingV2Model.h"

@interface MKSBLoRaPageModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKSBLoRaPageModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readModem]) {
            [self operationFailedBlockWithMsg:@"Read Modem Error" block:failedBlock];
            return;
        }
        if (![self readRegion]) {
            [self operationFailedBlockWithMsg:@"Read Region Error" block:failedBlock];
            return;
        }
        if (![self readClassType]) {
            [self operationFailedBlockWithMsg:@"Read Class Type Error" block:failedBlock];
            return;
        }
        if (![self readNetworkStatus]) {
            [self operationFailedBlockWithMsg:@"Read Network Status Error" block:failedBlock];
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
- (BOOL)readModem {
    if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
        //V2协议：1:ABP，2:OTAA
        __block BOOL success = NO;
        [MKSBV2Interface sb_v2_readDataWithCmd:@"0502" taskID:mk_sb_v2_taskReadLorawanModemOperation sucBlock:^(id  _Nonnull returnData) {
            success = YES;
            self.modem = ([returnData[@"result"][@"modem"] integerValue] == 1) ? @"ABP" : @"OTAA";
            dispatch_semaphore_signal(self.semaphore);
        } failedBlock:^(NSError * _Nonnull error) {
            dispatch_semaphore_signal(self.semaphore);
        }];
        dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
        return success;
    }
    __block BOOL success = NO;
    [MKSBInterface sb_readLorawanModemWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.modem = ([returnData[@"result"][@"modem"] integerValue] == 1) ? @"ABP" : @"OTAA";
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readRegion {
    if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
        __block BOOL success = NO;
        [MKSBV2Interface sb_v2_readDataWithCmd:@"0501" taskID:mk_sb_v2_taskReadLorawanRegionOperation sucBlock:^(id  _Nonnull returnData) {
            success = YES;
            NSDictionary *regionDic = [self RegionDic];
            self.region = regionDic[returnData[@"result"][@"region"]];
            dispatch_semaphore_signal(self.semaphore);
        } failedBlock:^(NSError * _Nonnull error) {
            dispatch_semaphore_signal(self.semaphore);
        }];
        dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
        return success;
    }
    __block BOOL success = NO;
    [MKSBInterface sb_readLorawanRegionWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSDictionary *regionDic = [self RegionDic];
        self.region = regionDic[returnData[@"result"][@"region"]];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readClassType {
    self.classType = @"ClassA";
    return YES;
}

- (BOOL)readNetworkStatus {
    if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
        __block BOOL success = NO;
        [MKSBV2Interface sb_v2_readDataWithCmd:@"0500" taskID:mk_sb_v2_taskReadLorawanNetworkStatusOperation sucBlock:^(id  _Nonnull returnData) {
            success = YES;
            NSInteger type = [returnData[@"result"][@"status"] integerValue];
            if (type == 0) {
                self.networkStatus = @"Connecting";
            }else {
                self.networkStatus = @"Connected";
            }
            dispatch_semaphore_signal(self.semaphore);
        } failedBlock:^(NSError * _Nonnull error) {
            dispatch_semaphore_signal(self.semaphore);
        }];
        dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
        return success;
    }
    __block BOOL success = NO;
    [MKSBInterface sb_readLorawanNetworkStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSInteger type = [returnData[@"result"][@"status"] integerValue];
        if (type == 0) {
            self.networkStatus = @"Connecting";
        }else {
            self.networkStatus = @"Connected";
        }
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - MKLoRaPageProtocol

- (void)pushToLoRaSettingPageFromController:(UIViewController *)controller {
    MKSBLoRaSettingModel *protocol = nil;
    if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
        protocol = [[MKSBLoRaSettingV2Model alloc] init];
    }else {
        protocol = [[MKSBLoRaSettingModel alloc] init];
    }
    MKLoRaFullSettingController *vc = [[MKLoRaFullSettingController alloc] initWithProtocol:protocol];
    [controller.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPageFromController:(UIViewController *)controller {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
        vc.protocol = [[MKSBLoRaAppSettingV2Model alloc] init];
    }else {
        vc.protocol = [[MKSBLoRaAppSettingModel alloc] init];
    }
    [controller.navigationController pushViewController:vc animated:YES];
}

- (BOOL)loraPageHandleLeftButtonTapFromController:(UIViewController *)controller {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_sb_popToRootViewControllerNotification" object:nil];
    return YES;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"loraParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}
- (NSDictionary *)RegionDic {
    return @{
        @"0":@"AS923",
        @"1":@"AU915",
        @"2":@"CN470",
        @"3":@"CN779",
        @"4":@"EU433",
        @"5":@"EU868",
        @"6":@"KR920",
        @"7":@"IN865",
        @"8":@"US915",
        @"9":@"RU864",
        @"10":@"AS923-1",
        @"11":@"AS923-2",
        @"12":@"AS923-3",
        @"13":@"AS923-4"
    };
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
        _readQueue = dispatch_queue_create("LoRaQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
