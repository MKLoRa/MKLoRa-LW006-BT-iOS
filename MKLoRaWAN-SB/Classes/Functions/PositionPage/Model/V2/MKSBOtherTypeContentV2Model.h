//
//  MKSBOtherTypeContentV2Model.h
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2022/10/31.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKSBSDKNormalDefines.h"
#import "MKLoRaOtherTypeContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBOtherBlockOptionV2Model : NSObject<mk_sb_otherTypeBlockDataProtocol>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.1~29.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.minIndex~29. 
@property (nonatomic, assign)NSInteger maxIndex;

- (BOOL)validParams;

@end

@interface MKSBOtherTypeContentV2Model : NSObject <MKLoRaOtherTypeContentPageProtocol>

@property (nonatomic, strong)NSMutableArray *blockList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configBlockOptionList:(NSArray <MKSBOtherBlockOptionV2Model *>*)list
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
