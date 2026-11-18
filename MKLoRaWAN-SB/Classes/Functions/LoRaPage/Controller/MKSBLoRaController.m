//
//  MKSBLoRaController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBLoRaController.h"

#import "MKSBLoRaPageModel.h"
#import "MKLoRaApplicationController.h"

#import "MKSBLoRaAppSettingModel.h"
#import "MKLoRaFullSettingController.h"
#import "MKSBLoRaSettingModel.h"

@implementation MKSBLoRaController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBLoRaPageModel alloc] init];
    }
    return self;
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_sb_popToRootViewControllerNotification" object:nil];
}

#pragma mark - Subclass Override

- (void)pushToLoRaSettingPage {
    MKLoRaFullSettingController *vc = [[MKLoRaFullSettingController alloc] initWithProtocol:[[MKSBLoRaSettingModel alloc] init]];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKSBLoRaAppSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
