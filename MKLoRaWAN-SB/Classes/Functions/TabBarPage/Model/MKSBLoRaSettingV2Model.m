//
//  MKSBLoRaSettingV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)LoRa Setting页面数据源
//

#import "MKSBLoRaSettingV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBLoRaSettingV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBLoRaSettingV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readModem]) {
            [self operationFailedBlockWithMsg:@"Read Modem Error" block:failedBlock];
            return;
        }
        if (![self readRegion]) {
            [self operationFailedBlockWithMsg:@"Read Region Error" block:failedBlock];
            return;
        }
        if (![self readDevEUI]) {
            [self operationFailedBlockWithMsg:@"Read DevEUI Error" block:failedBlock];
            return;
        }
        if (![self readAppEUI]) {
            [self operationFailedBlockWithMsg:@"Read AppEUI Error" block:failedBlock];
            return;
        }
        if (![self readAppKey]) {
            [self operationFailedBlockWithMsg:@"Read AppKey Error" block:failedBlock];
            return;
        }
        if (![self readDevAddr]) {
            [self operationFailedBlockWithMsg:@"Read DevAddr Error" block:failedBlock];
            return;
        }
        if (![self readAppSkey]) {
            [self operationFailedBlockWithMsg:@"Read AppSKEY Error" block:failedBlock];
            return;
        }
        if (![self readNwkSkey]) {
            [self operationFailedBlockWithMsg:@"Read NWKSKEY Error" block:failedBlock];
            return;
        }
        if (!self.needAdvanceSetting) {
            moko_dispatch_main_safe(^{
                if (sucBlock) {
                    sucBlock();
                }
            });
            return;
        }
        if (self.currentRegion == 1 || self.currentRegion == 8) {
            //AU915、US915
            if (![self readCHValue]) {
                [self operationFailedBlockWithMsg:@"Read CH Error" block:failedBlock];
                return;
            }
        }
        if (self.currentRegion == 5 || self.currentRegion == 9) {
            //EU868、RU864
            if (![self readDutyStatus]) {
                [self operationFailedBlockWithMsg:@"Read Duty Cycle Error" block:failedBlock];
                return;
            }
        }
        if (self.currentRegion == 5 || self.currentRegion == 6
            || self.currentRegion == 7 || self.currentRegion == 9) {
            //EU868、KR920、IN865、RU864
            if (![self readJoinValue]) {
                [self operationFailedBlockWithMsg:@"Read DR For Join Error" block:failedBlock];
                return;
            }
        }
        if (![self readUplinkStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Uplink  Strategy Error" block:failedBlock];
            return;
        }
        if (![self readACKLimit]) {
            [self operationFailedBlockWithMsg:@"Read ADR ACK LIMIT Error" block:failedBlock];
            return;
        }
        if (![self readACKDelay]) {
            [self operationFailedBlockWithMsg:@"Read ADR ACK DELAY Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self checkParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configModem]) {
            [self operationFailedBlockWithMsg:@"Config Modem Error" block:failedBlock];
            return;
        }
        if (![self configRegion]) {
            [self operationFailedBlockWithMsg:@"Config Region Error" block:failedBlock];
            return;
        }
        if (![self configDevEUI]) {
            [self operationFailedBlockWithMsg:@"Config DevEUI Error" block:failedBlock];
            return;
        }
        if (![self configAppEUI]) {
            [self operationFailedBlockWithMsg:@"Config AppEUI Error" block:failedBlock];
            return;
        }
        if (self.modem == 1) {
            //ABP
            if (![self configDevAddr]) {
                [self operationFailedBlockWithMsg:@"Config DevAddr Error" block:failedBlock];
                return;
            }
            if (![self configAppSkey]) {
                [self operationFailedBlockWithMsg:@"Config AppSKEY Error" block:failedBlock];
                return;
            }
            if (![self configNwkSkey]) {
                [self operationFailedBlockWithMsg:@"Config NWKSKEY Error" block:failedBlock];
                return;
            }
        }else if (self.modem == 2) {
            //OTAA
            if (![self configAppKey]) {
                [self operationFailedBlockWithMsg:@"Config AppKey Error" block:failedBlock];
                return;
            }
        }
        if (!self.needAdvanceSetting) {
            if (![self restartDevice]) {
                [self operationFailedBlockWithMsg:@"Connect network error" block:failedBlock];
                return;
            }
            moko_dispatch_main_safe(^{
                if (sucBlock) {
                    sucBlock();
                }
            });
            return;
        }
        if (self.currentRegion == 1 || self.currentRegion == 8) {
            //AU915、US915
            if (![self configCHValue]) {
                [self operationFailedBlockWithMsg:@"Config CH Error" block:failedBlock];
                return;
            }
        }
        if (self.currentRegion == 5 || self.currentRegion == 9) {
            //EU868、RU864
            if (![self configDutyStatus]) {
                [self operationFailedBlockWithMsg:@"Config Duty Cycle Error" block:failedBlock];
                return;
            }
        }
        if (self.currentRegion == 5 || self.currentRegion == 6
            || self.currentRegion == 7 || self.currentRegion == 9) {
            //EU868、KR920、IN865、RU864
            if (![self configJoinValue]) {
                [self operationFailedBlockWithMsg:@"Config DR For Join Error" block:failedBlock];
                return;
            }
        }
        if (![self configUplinkStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Uplink  Strategy Error" block:failedBlock];
            return;
        }
        if (![self configACKLimit]) {
            [self operationFailedBlockWithMsg:@"Config ADR ACK LIMIT Error" block:failedBlock];
            return;
        }
        if (![self configACKDelay]) {
            [self operationFailedBlockWithMsg:@"Config ADR ACK DELAY Error" block:failedBlock];
            return;
        }
        if (![self restartDevice]) {
            [self operationFailedBlockWithMsg:@"Connect network error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readModem {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanModemWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        //协议原值：1:ABP，2:OTAA
        self.modem = [returnData[@"result"][@"modem"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configModem {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanModem:self.modem sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readRegion {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanRegionWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        //设备返回的是协议region值，需要换算成列表下标（CN470、CN779、EU433已不支持）
        self.region = [self regionIndexWithRegionValue:[returnData[@"result"][@"region"] integerValue]];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configRegion {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanRegion:self.currentRegion sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDevEUI {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanDEVEUIWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.devEUI = returnData[@"result"][@"devEUI"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDevEUI {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanDEVEUI:self.devEUI sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAppEUI {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanAPPEUIWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.appEUI = returnData[@"result"][@"appEUI"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAppEUI {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanAPPEUI:self.appEUI sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAppKey {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanAPPKEYWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.appKey = returnData[@"result"][@"appKey"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAppKey {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanAPPKEY:self.appKey sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDevAddr {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanDEVADDRWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.devAddr = returnData[@"result"][@"devAddr"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDevAddr {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanDEVADDR:self.devAddr sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAppSkey {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanAPPSKEYWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.appSKey = returnData[@"result"][@"appSkey"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAppSkey {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanAPPSKEY:self.appSKey sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNwkSkey {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanNWKSKEYWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.nwkSKey = returnData[@"result"][@"nwkSkey"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNwkSkey {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanNWKSKEY:self.nwkSKey sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readCHValue {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanCHWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.CHL = [returnData[@"result"][@"CHL"] integerValue];
        self.CHH = [returnData[@"result"][@"CHH"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configCHValue {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanCH:self.CHL chh:self.CHH sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDutyStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanDutyCycleWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.dutyIsOn = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDutyStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanDutyCycle:self.dutyIsOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readJoinValue {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanJoinDRWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.join = [returnData[@"result"][@"DR"] integerValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configJoinValue {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanJoinDR:self.join sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readUplinkStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanUplinkStrategyWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.adrIsOn = [returnData[@"result"][@"isOn"] boolValue];
        self.DRL = [returnData[@"result"][@"DRL"] integerValue];
        self.DRH = [returnData[@"result"][@"DRH"] integerValue];
        //页面transmissions为从0开始的索引
        self.transmissions = [returnData[@"result"][@"transmissions"] integerValue] - 1;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configUplinkStrategy {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanUplinkStrategy:self.adrIsOn
                                         transmissions:self.transmissions
                                                   DRL:self.DRL
                                                   DRH:self.DRH
                                              sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readACKLimit {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanADRACKLimitWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.ackLimit = returnData[@"result"][@"value"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configACKLimit {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanADRACKLimit:[self.ackLimit integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readACKDelay {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLorawanADRACKDelayWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.ackDelay = returnData[@"result"][@"value"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configACKDelay {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLorawanADRACKDelay:[self.ackDelay integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)restartDevice {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_restartDeviceWithSucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"loraParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)checkParams {
    if (self.modem != 1 && self.modem != 2) {
        return NO;
    }
    if (!ValidStr(self.devEUI) || self.devEUI.length != 16) {
        return NO;
    }
    if (!ValidStr(self.appEUI) || self.appEUI.length != 16) {
        return NO;
    }
    if (self.modem == 1) {
        //ABP
        if (!ValidStr(self.devAddr) || self.devAddr.length != 8) {
            return NO;
        }
        if (!ValidStr(self.nwkSKey) || self.nwkSKey.length != 32) {
            return NO;
        }
        if (!ValidStr(self.appSKey) || self.appSKey.length != 32) {
            return NO;
        }
    }else {
        //OTAA
        if (!ValidStr(self.appKey) || self.appKey.length != 32) {
            return NO;
        }
    }
    if (self.currentRegion < 0 || self.currentRegion > 13) {
        return NO;
    }
    if (self.currentRegion == 2 || self.currentRegion == 3 || self.currentRegion == 4) {
        //CN470、CN779、EU433不再支持
        return NO;
    }
    if (self.needAdvanceSetting) {
        if (self.currentRegion == 1 || self.currentRegion == 8) {
            //AU915、US915
            if (self.CHL < 0 || self.CHL > 63 || self.CHH < self.CHL || self.CHH > 63) {
                return NO;
            }
        }
        if (self.currentRegion == 5 || self.currentRegion == 6
            || self.currentRegion == 7 || self.currentRegion == 9) {
            //EU868、KR920、IN865、RU864
            if (self.join < 0 || self.join > 5) {
                return NO;
            }
        }
        if (self.DRL < 0 || self.DRL > 6 || self.DRH < self.DRL || self.DRH > 6) {
            return NO;
        }
        if (self.transmissions < 0 || self.transmissions > 1) {
            return NO;
        }
        if (!ValidStr(self.ackLimit) || [self.ackLimit integerValue] < 1 || [self.ackLimit integerValue] > 255) {
            return NO;
        }
        if (!ValidStr(self.ackDelay) || [self.ackDelay integerValue] < 1 || [self.ackDelay integerValue] > 255) {
            return NO;
        }
    }
    return YES;
}

#pragma mark - private method
- (NSInteger)regionIndexWithRegionValue:(NSInteger)regionValue {
    //协议region值 0:AS923 1:AU915 5:EU868 6:KR920 7:IN865 8:US915 9:RU864 10~13:AS923-1~4
    switch (regionValue) {
        case 0:
            return 0;
        case 1:
            return 1;
        case 5:
            return 2;
        case 6:
            return 3;
        case 7:
            return 4;
        case 8:
            return 5;
        case 9:
            return 6;
        case 10:
            return 7;
        case 11:
            return 8;
        case 12:
            return 9;
        case 13:
            return 10;
        default:
            //CN470、CN779、EU433已不支持，按AS923处理
            return 0;
    }
}

#pragma mark - override
- (void)configAdvanceSettingDefaultParams {
    //协议region值：0:AS923 1:AU915 5:EU868 6:KR920 7:IN865 8:US915 9:RU864 10~13:AS923-1~4
    self.CHL = 0;
    if (self.currentRegion == 1 || self.currentRegion == 8) {
        //AU915、US915
        self.CHL = 8;
        self.CHH = 15;
    }else if (self.currentRegion == 5 || self.currentRegion == 6 || self.currentRegion == 7) {
        //EU868、KR920、IN865
        self.CHH = 2;
    }else if (self.currentRegion == 0 || self.currentRegion == 9
              || self.currentRegion == 10 || self.currentRegion == 11
              || self.currentRegion == 12 || self.currentRegion == 13) {
        //AS923、RU864、AS923-1、AS923-2、AS923-3、AS923-4
        self.CHH = 1;
    }
    self.dutyIsOn = NO;
    self.adrIsOn = YES;
    if (self.currentRegion == 0 || self.currentRegion == 1
        || self.currentRegion == 10 || self.currentRegion == 11
        || self.currentRegion == 12 || self.currentRegion == 13) {
        //AS923、AU915、AS923-1、AS923-2、AS923-3、AS923-4
        self.join = 2;
        self.DRL = 2;
        self.DRH = 2;
    }else {
        self.join = 0;
        self.DRL = 0;
        self.DRH = 0;
    }
}

- (NSArray <NSString *>*)RegionList {
    if (self.platform != 0) {
        //MOKO IoT DM
        return [super RegionList];
    }
    //LW006-N仅支持以下11个频段，CN470、CN779、EU433已不支持
    return @[@"AS923",@"AU915",@"EU868",@"KR920",@"IN865",@"US915",@"RU864",@"AS923-1",@"AS923-2",@"AS923-3",@"AS923-4"];
}

- (NSInteger)currentRegion {
    if (self.platform != 0) {
        //MOKO IoT DM
        return [super currentRegion];
    }
    //region为列表下标，需要换算成协议region值
    NSArray <NSNumber *>*valueList = @[@(0),@(1),@(5),@(6),@(7),@(8),@(9),@(10),@(11),@(12),@(13)];
    if (self.region < 0 || self.region >= valueList.count) {
        return self.region;
    }
    return [valueList[self.region] integerValue];
}

- (NSInteger)canonicalRegion {
    //页面按标准region值控制CH、Duty-cycle、DR For Join的显示
    return self.currentRegion;
}

#pragma mark - getter
- (dispatch_semaphore_t)v2Semaphore {
    if (!_v2Semaphore) {
        _v2Semaphore = dispatch_semaphore_create(0);
    }
    return _v2Semaphore;
}

- (dispatch_queue_t)v2ReadQueue {
    if (!_v2ReadQueue) {
        _v2ReadQueue = dispatch_queue_create("loraSettingV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

#pragma mark - MKLoRaFullSettingPageProtocol
- (BOOL)supportClassType {
    return NO;
}

- (BOOL)supportMessageType {
    return NO;
}

- (BOOL)supportServerPlatform {
    return NO;
}

- (BOOL)supportMaxRetransmissionTimes {
    return NO;
}

- (BOOL)supportADRACK {
    return YES;
}

@end
