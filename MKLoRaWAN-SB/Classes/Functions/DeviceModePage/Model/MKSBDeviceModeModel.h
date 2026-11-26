//
//  MKSBDeviceModeModel.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/11/26.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaDeviceModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBDeviceModeModel : NSObject <MKLoRaDeviceModePageProtocol>

/*
 0:Standby Mode
 1:Timing Mode
 2:Periodic Mode
 3:Motion Mode
 */
@property (nonatomic, assign)NSInteger mode;

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configModeWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
