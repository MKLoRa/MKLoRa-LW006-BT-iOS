//
//  MKSBNanoBeaconContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2026/7/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaNanoBeaconContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBNanoBeaconContentV2Model : NSObject <mk_sb_nanoBeaconProtocol, MKLoRaNanoBeaconContentPageProtocol>

@property (nonatomic, assign)BOOL mfgID;

@property (nonatomic, assign)BOOL advType;

@property (nonatomic, assign)BOOL voltage;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL secCnt;

@property (nonatomic, assign)BOOL triggerStatus;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
