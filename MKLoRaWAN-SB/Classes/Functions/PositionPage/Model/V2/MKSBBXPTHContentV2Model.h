//
//  MKSBBXPTHContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2026/8/18.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaBXPTHContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBXPTHContentV2Model : NSObject <mk_sb_bxpTHContentProtocol, MKLoRaBXPTHContentPageProtocol>

@property (nonatomic, assign)BOOL txPower;

@property (nonatomic, assign)BOOL rangingData;

@property (nonatomic, assign)BOOL advInterval;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL humidity;

@property (nonatomic, assign)BOOL battery;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
