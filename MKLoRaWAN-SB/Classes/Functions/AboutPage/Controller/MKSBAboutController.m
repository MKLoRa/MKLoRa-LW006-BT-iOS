//
//  MKSBAboutController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBAboutController.h"

#import "MKMacroDefines.h"

#import "MKSBAboutModel.h"

@implementation MKSBAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-SB", @"MKSBAboutController", @"sb_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-SB", @"MKSBAboutController", @"sb_aboutBottomIcon.png");
}

@end
