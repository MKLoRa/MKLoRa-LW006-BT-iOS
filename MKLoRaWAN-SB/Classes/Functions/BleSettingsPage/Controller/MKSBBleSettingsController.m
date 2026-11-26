//
//  MKSBBleSettingsController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2022/6/11.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKSBBleSettingsController.h"

#import "MKSBBleSettingsModel.h"

@implementation MKSBBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKSBBleSettingsModel *model = [[MKSBBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

@end
