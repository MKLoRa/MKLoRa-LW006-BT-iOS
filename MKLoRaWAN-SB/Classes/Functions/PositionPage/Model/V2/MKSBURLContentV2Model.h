//
//  MKSBURLContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2022/10/28.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaURLContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBURLContentV2Model : NSObject <mk_sb_urlContentProtocol, MKLoRaURLContentPageProtocol>

/// RSSI@0M
@property (nonatomic, assign)BOOL measured;

@property (nonatomic, assign)BOOL url;


- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
