//
//  MKSBGatewayScanAlwaysV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)扫描常开&定期上报数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaScanAlwaysPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayScanAlwaysV2Model : NSObject <MKLoRaScanAlwaysPageProtocol>

@property (nonatomic, copy)NSString *interval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
