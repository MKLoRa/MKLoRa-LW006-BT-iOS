//
//  MKSBGatewayTimingReportV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定时扫描&定时上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaTimingReportPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayTimingReportV2Model : NSObject <MKLoRaTimingReportPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, strong)NSArray <MKLoRaScanTimePointModel *>*scanPointList;

@property (nonatomic, strong)NSArray <MKLoRaScanTimePointModel *>*reportPointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configScanPointList:(NSArray <MKLoRaScanTimePointModel *>*)scanList
            reportPointList:(NSArray <MKLoRaScanTimePointModel *>*)reportList
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

/// 时间点分钟档位仅支持00/10/20/30/40/50
- (NSArray <NSString *> *)timePointMinuteGearList;

@end

NS_ASSUME_NONNULL_END
