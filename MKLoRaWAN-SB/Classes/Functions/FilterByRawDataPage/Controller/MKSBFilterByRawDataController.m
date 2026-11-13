//
//  MKSBFilterByRawDataController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 20236/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKSBFilterByRawDataModel.h"

@implementation MKSBFilterByRawDataController

- (instancetype)init {
    MKSBFilterByRawDataModel *model = [[MKSBFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
