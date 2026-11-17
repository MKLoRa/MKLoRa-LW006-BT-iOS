//
//  MKSBAxisSettingController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBAxisSettingController.h"

#import "MKSBAxisSettingDataModel.h"

@implementation MKSBAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
