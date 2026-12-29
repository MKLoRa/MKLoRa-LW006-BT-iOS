//
//  MKSBBXPBeaconContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2026/8/18.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaBXPBeaconContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBXPBeaconContentV2Model : NSObject <mk_sb_bxpBeaconContentProtocol, MKLoRaBXPBeaconContentPageProtocol>

@property (nonatomic, assign)BOOL uuid;

@property (nonatomic, assign)BOOL major;

@property (nonatomic, assign)BOOL minor;

/// Measured RSSI@1M
@property (nonatomic, assign)BOOL measured;

@property (nonatomic, assign)BOOL txPower;

@property (nonatomic, assign)BOOL advInterval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
