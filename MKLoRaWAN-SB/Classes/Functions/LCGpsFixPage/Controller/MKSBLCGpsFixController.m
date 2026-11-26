//
//  MKSBLCGpsFixController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/30.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBLCGpsFixController.h"

#import "MKMacroDefines.h"

#import "MKSBLCGpsFixModel.h"

@implementation MKSBLCGpsFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBLCGpsFixModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override
- (UIImage *)rightButtonImage {
    return LOADICON(@"MKLoRaWAN-SB", @"MKSBLCGpsFixController", @"sb_slotSaveIcon@2x.png");
}

@end
