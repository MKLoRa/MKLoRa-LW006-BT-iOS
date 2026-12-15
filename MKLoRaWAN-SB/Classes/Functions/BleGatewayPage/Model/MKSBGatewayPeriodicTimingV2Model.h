//
//  MKSBGatewayPeriodicTimingV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定期扫描&定时上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaPeriodicTimingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayPeriodicTimingV2Model : NSObject <MKLoRaPeriodicTimingPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, copy)NSString *interval;

@property (nonatomic, strong)NSArray <MKLoRaScanTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaScanTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

/// 时间点分钟档位仅支持00/10/20/30/40/50
- (NSArray <NSString *> *)timePointMinuteGearList;

@end

NS_ASSUME_NONNULL_END
