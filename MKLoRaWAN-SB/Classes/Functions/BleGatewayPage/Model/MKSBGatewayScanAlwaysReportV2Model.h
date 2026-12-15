//
//  MKSBGatewayScanAlwaysReportV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)扫描常开&定时上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaScanTimingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayScanAlwaysReportV2Model : NSObject <MKLoRaScanTimingPageProtocol>

@property (nonatomic, strong)NSArray <MKLoRaScanTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaScanTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

/// 时间点分钟档位仅支持00/10/20/30/40/50
- (NSArray <NSString *> *)timePointMinuteGearList;

@end

NS_ASSUME_NONNULL_END
