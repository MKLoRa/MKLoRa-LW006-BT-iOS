//
//  MKSBDeviceModeController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/30.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBDeviceModeController.h"

#import "MKSBDeviceModeModel.h"

@implementation MKSBDeviceModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBDeviceModeModel alloc] init];
    }
    return self;
}

@end
