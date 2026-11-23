//
//  MKSBAboutModel.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKSBAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW006";
        self.appVersionLabel = @"APP Version:1.0.5";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-SB", @"MKSBAboutModel", @"sb_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-SB", @"MKSBAboutModel", @"sb_aboutBottomIcon.png");
}

@end
