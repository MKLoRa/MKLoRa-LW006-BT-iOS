//
//  MKSBGatewayScanReportV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Scan&Report Strategies数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaScanReportPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayScanReportV2Model : NSObject <MKLoRaScanReportPageProtocol>

/*
 0:No Scan & No report
 1:Timing scan & Immediately report
 2:Periodic scan & Immediately report
 3:Scan always on & Periodic report
 4:Periodic scan & Periodic report
 5:Scan always on & Timing report
 6:Timing scan & Timing report
 7:Periodic scan & Timing report
 */
@property (nonatomic, assign)NSInteger strategy;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
