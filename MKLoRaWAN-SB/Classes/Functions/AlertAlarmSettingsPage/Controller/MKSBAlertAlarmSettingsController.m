//
//  MKSBAlertAlarmSettingsController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBAlertAlarmSettingsController.h"

#import "MKSBAlertAlarmSettingsModel.h"

@implementation MKSBAlertAlarmSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBAlertAlarmSettingsModel alloc] init];
    }
    return self;
}

@end
