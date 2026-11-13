//
//  MKSBBleFixDataModel.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#import "MKSBFilterBleFixProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBleFixDataModel : NSObject<MKSBFilterBleFixProtocol>

/// 导航栏标题
@property (nonatomic, copy) NSString *pageTitle;

/// 保存按钮图标名（不带 .png）
@property (nonatomic, copy) NSString *saveIconName;

@end

NS_ASSUME_NONNULL_END
