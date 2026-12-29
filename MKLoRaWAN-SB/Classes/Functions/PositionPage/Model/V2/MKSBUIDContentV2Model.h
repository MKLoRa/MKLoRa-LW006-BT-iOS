//
//  MKSBUIDContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2022/10/28.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaUIDContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBUIDContentV2Model : NSObject <mk_sb_uidContentProtocol, MKLoRaUIDContentPageProtocol>

/// RSSI@0M
@property (nonatomic, assign)BOOL measured;

@property (nonatomic, assign)BOOL namespaceID;

@property (nonatomic, assign)BOOL instanceID;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
