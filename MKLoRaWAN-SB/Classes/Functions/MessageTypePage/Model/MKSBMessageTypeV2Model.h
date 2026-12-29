//
//  MKSBMessageTypeV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Message Type Settings页面数据源
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKSBMessageTypeV2Model : NSObject

/// 设备信息包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger deviceType;

/// 设备信息包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger deviceMaxTimes;

/// 心跳包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger heartbeatType;

/// 心跳包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger heartbeatMaxTimes;

/// 低电状态包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger lowPowerType;

/// 低电状态包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger lowPowerMaxTimes;

/// 事件信息包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger eventType;

/// 事件信息包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger eventMaxTimes;

/// 定位数据包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger positioningType;

/// 定位数据包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger positioningMaxTimes;

/// 极限GPS定位包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger gpsLimitType;

/// 极限GPS定位包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger gpsLimitMaxTimes;

/// 蓝牙网关Beacon数据包上行类型 0:Unconfirmed 1:Confirmed
@property (nonatomic, assign)NSInteger beaconType;

/// 蓝牙网关Beacon数据包最大重传次数，显示0~3，下发时+1
@property (nonatomic, assign)NSInteger beaconMaxTimes;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
