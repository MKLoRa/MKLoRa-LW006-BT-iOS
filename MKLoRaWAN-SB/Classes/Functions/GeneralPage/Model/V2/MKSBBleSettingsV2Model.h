//
//  MKSBBleSettingsV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙广播参数数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaBleSettingsPageProtocol.h"

@class UIViewController;

NS_ASSUME_NONNULL_BEGIN

@interface MKSBBleSettingsV2Model : NSObject <MKLoRaBleSettingsPageProtocol>

@property (nonatomic, copy)NSString *advName;

/*
 0,   //RadioTxPower:-40dBm
 1,   //-20dBm
 2,   //-16dBm
 3,   //-12dBm
 4,   //-8dBm
 5,   //-4dBm
 6,   //0dBm
 7,   //2dBm
 8,   //3dBm
 9,   //4dBm
 10,  //5dBm
 11,  //6dBm
 12,  //7dBm
 13,  //8dBm
 */
@property (nonatomic, assign)NSInteger txPower;

@property (nonatomic, copy)NSString *interval;

@property (nonatomic, assign)BOOL beaconMode;

@property (nonatomic, copy)NSString *timeout;

@property (nonatomic, assign)BOOL needPassword;

/// Change Password 弹窗所需的控制器（weak 持有）
@property (nonatomic, weak)UIViewController *settingsController;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
