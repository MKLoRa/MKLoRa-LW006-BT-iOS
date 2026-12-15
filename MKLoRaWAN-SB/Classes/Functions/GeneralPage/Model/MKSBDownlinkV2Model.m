//
//  MKSBDownlinkV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)下行请求定位策略数据源
//

#import "MKSBDownlinkV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBOperationID.h"
#import "MKSBV2Interface.h"

@implementation MKSBDownlinkV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKSBV2Interface sb_v2_readDataWithCmd:@"0600" taskID:mk_sb_v2_taskReadDownlinkPosStrategyOperation sucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [returnData[@"result"][@"strategy"] integerValue];
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    } failedBlock:^(NSError * _Nonnull error) {
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *value = [MKBLEBaseSDKAdopter fetchHexValue:self.positioningStrategy byteLen:1];
    [MKSBV2Interface sb_v2_configDataWithCmd:@"0600" data:value taskID:mk_sb_v2_taskConfigDownlinkPosStrategyOperation sucBlock:^{
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    } failedBlock:^(NSError * _Nonnull error) {
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

#pragma mark - MKLoRaDownlinkPageProtocol optional
- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+BLE",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE+GPS",@"BLE*GPS"];
}

@end
