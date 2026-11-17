//
//  MKSBAlarmFunctionController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBAlarmFunctionController.h"

#import "MKSBAlarmFunctionModel.h"

@implementation MKSBAlarmFunctionController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBAlarmFunctionModel alloc] init];
    }
    return self;
}

@end
