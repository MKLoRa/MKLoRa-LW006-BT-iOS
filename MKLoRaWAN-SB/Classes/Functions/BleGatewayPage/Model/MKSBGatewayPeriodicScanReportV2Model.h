//
//  MKSBGatewayPeriodicScanReportV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定期扫描&定期上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaPeriodicScanPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayPeriodicScanReportV2Model : NSObject <MKLoRaPeriodicScanPageProtocol>

@property (nonatomic, copy)NSString *scanDuration;

@property (nonatomic, copy)NSString *scanInterval;

@property (nonatomic, copy)NSString *reportInterval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
