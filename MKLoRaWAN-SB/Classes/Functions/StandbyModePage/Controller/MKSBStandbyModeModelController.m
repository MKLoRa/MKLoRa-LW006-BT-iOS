//
//  MKSBStandbyModeModelController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/30.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBStandbyModeModelController.h"

#import "MKSBStandbyModeModel.h"

@implementation MKSBStandbyModeModelController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBStandbyModeModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (NSArray<NSString *> *)posStrategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE",@"WIFI+BLE+GPS"];
}

@end
