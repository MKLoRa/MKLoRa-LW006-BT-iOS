//
//  MKSBSosAlarmSettingsController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBSosAlarmSettingsController.h"

#import "MKSBSosAlarmSettingsModel.h"

@implementation MKSBSosAlarmSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBSosAlarmSettingsModel alloc] init];
    }
    return self;
}

@end
