//
//  MKSBLoRaAppSettingModel.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaApplicationPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBLoRaAppSettingModel : NSObject<MKLoRaApplicationPageProtocol>

@property (nonatomic, copy)NSString *timeSyncInterval;

@property (nonatomic, copy)NSString *checkInterval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;


- (void)pushToMessageTypePageFromController:(UIViewController *)controller;

@end

NS_ASSUME_NONNULL_END
