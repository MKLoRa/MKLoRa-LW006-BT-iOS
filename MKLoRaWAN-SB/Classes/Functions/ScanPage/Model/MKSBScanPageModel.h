//
//  MKSBScanPageModel.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class CBPeripheral;
@interface MKSBScanPageModel : NSObject

/**
 当前model所在的row
 */
@property (nonatomic, assign)NSInteger index;

@property (nonatomic, assign)NSInteger rssi;

@property (nonatomic, strong)CBPeripheral *peripheral;

@property (nonatomic, copy)NSString *deviceName;

/// 设备类型 @"00":LR1110    @"01":L76
@property (nonatomic, copy)NSString *deviceType;

/// 设备蓝牙协议版本，1:V1(CMD占1字节)  2:V2(CMD占2字节)
@property (nonatomic, assign)NSInteger protocolVersion;

@property (nonatomic, copy)NSString *macAddress;

/// 电池电量百分比
@property (nonatomic, copy)NSString *battery;

/// 是否低电，YES:Low  NO:Full
@property (nonatomic, assign)BOOL lowBattery;

/// 充电状态 0:未充电  1:充电中  2:充满电
@property (nonatomic, assign)NSInteger chargeStatus;

/// 工作模式 0:待机 1:定期 2:定时 3:运动静止 4:运动开始 5:运动中 6:运动结束 7:定时+定期 8:自检失败
@property (nonatomic, assign)NSInteger workMode;

/// 辅助功能 0:无辅助功能 1:Man Down 2:下行请求定位 3:Alert报警 4:SOS报警
@property (nonatomic, assign)NSInteger auxFunction;

/// DEVEUI
@property (nonatomic, copy)NSString *devEUI;

/// 电压，0.001v
@property (nonatomic, copy)NSString *voltage;

/// 是否需要密码连接
@property (nonatomic, assign)BOOL needPassword;

/// 是否可连接
@property (nonatomic, assign)BOOL connectable;

/// 硬件是否有L76K模块
@property (nonatomic, assign)BOOL hardModule;

@property (nonatomic, strong)NSNumber *txPower;

/// cell上面显示的时间
@property (nonatomic, copy)NSString *scanTime;

/**
 上一次扫描到的时间
 */
@property (nonatomic, copy)NSString *lastScanDate;

@end

NS_ASSUME_NONNULL_END
