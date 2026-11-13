//
//  MKSBBleFixController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBBleFixController.h"
#import "MKFilterBleFixController.h"
#import "MKSBBleFixDataModel.h"

@implementation MKSBBleFixController

- (instancetype)init {
    MKSBBleFixDataModel *model = [[MKSBBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
