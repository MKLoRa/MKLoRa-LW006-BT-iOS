//
//  MKSBGatewaySettingV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关主参数数据源
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewaySettingV2Model : NSObject

/// 网关策略选择(0x0701)，0:关闭，1:定时扫描&立即上报，2:定期扫描&立即上报，3:扫描常开&定期上报，
/// 4:定期扫描&定期上报，5:扫描常开&定时上报，6:定时扫描&定时上报，7:定期扫描&定时上报
/// 只在Scan&Report Strategies页面配置，本页面仅读取，保存时不重复配置
@property (nonatomic, assign)NSInteger strategy;

/// 网关重复数据过滤规则(0x0702)，0:None，1:MAC，2:MAC+Type，3:MAC+RAW Data
@property (nonatomic, assign)NSInteger filter;

/// 扫描数据保留策略(0x0703)，0:优先保留当前周期，1:优先保留下一周期
@property (nonatomic, assign)NSInteger retainStrategy;

/// 扫描数据最大上报长度(0x0704)，115或者242
@property (nonatomic, assign)NSInteger maxLength;

/// BXP设备可单独上报广播包(0x0705)
@property (nonatomic, assign)BOOL bxpSeparateReport;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
