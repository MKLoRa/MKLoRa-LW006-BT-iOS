//
//  MKSBTLMContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2022/10/28.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaTLMContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBTLMContentV2Model : NSObject <mk_sb_tlmContentProtocol, MKLoRaTLMContentPageProtocol>

@property (nonatomic, assign)BOOL version;

@property (nonatomic, assign)BOOL battery;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL ADV_CNT;

@property (nonatomic, assign)BOOL SEC_CNT;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
