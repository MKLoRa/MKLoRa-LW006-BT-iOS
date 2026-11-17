//
//  MKSBDownlinkController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBDownlinkController.h"

#import "MKSBInterface.h"
#import "MKSBInterface+MKSBConfig.h"

@interface MKSBDownlinkPageAdapter : NSObject <MKLoRaDownlinkPageProtocol>

@property (nonatomic, assign) NSInteger positioningStrategy;

@end

@implementation MKSBDownlinkPageAdapter

- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE",@"WIFI+BLE+GPS"];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_readDownlinkPositioningStrategyWithSucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [returnData[@"result"][@"strategy"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBInterface sb_configDownlinkPositioningStrategy:self.positioningStrategy sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end

@implementation MKSBDownlinkController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBDownlinkPageAdapter alloc] init];
    }
    return self;
}

@end
