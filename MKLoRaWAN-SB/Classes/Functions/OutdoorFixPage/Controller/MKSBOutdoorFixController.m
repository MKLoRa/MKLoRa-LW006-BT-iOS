//
//  MKSBOutdoorFixController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2024/7/5.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKSBOutdoorFixController.h"

#import "MKSBOutdoorFixModel.h"

@implementation MKSBOutdoorFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBOutdoorFixModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-SB", @"MKSBOutdoorFixController", @"sb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

@end
