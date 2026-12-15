//
//  MKSBGatewayTimingScanV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定时扫描&立即上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaTimingImmediatelyPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayTimingScanV2Model : NSObject <MKLoRaTimingImmediatelyPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, strong)NSArray <MKLoRaScanTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaScanTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

/// 扫描时间点分钟档位仅支持00/10/20/30/40/50
- (NSArray <NSString *> *)timePointMinuteGearList;

@end

NS_ASSUME_NONNULL_END
