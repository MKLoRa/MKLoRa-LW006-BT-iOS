//
//  MKSBGatewayPeriodicScanV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定期扫描&立即上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaPeriodicImmediatelyPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayPeriodicScanV2Model : NSObject <MKLoRaPeriodicImmediatelyPageProtocol>

@property (nonatomic, copy)NSString *duration;

@property (nonatomic, copy)NSString *interval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
