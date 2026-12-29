//
//  MKSBLCGpsFixV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)GPS Fix(L76K)数据源
//

#import "MKSBLCGpsFixV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBLCGpsFixV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBLCGpsFixV2Model

#pragma mark - MKLoRaLCGpsFixPageProtocol
- (NSString *)pdopRangeText {
    return @"5 ~ 100";
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readPDOP]) {
            [self operationFailedBlockWithMsg:@"Read PDOP Error" block:failedBlock];
            return;
        }
        if (![self readGNSSStatelliteDataReportStatus]) {
            [self operationFailedBlockWithMsg:@"Read GNSS Statellite Data Report Status Error" block:failedBlock];
            return;
        }
        if (![self readAltitudeReportStatus]) {
            [self operationFailedBlockWithMsg:@"Read Altitude Report Status Error" block:failedBlock];
            return;
        }
        if (![self readPositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Coarse Positioning Timeout Error" block:failedBlock];
            return;
        }
        if (![self readFineFixTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Fine Fix Timeout Error" block:failedBlock];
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
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configPDOP]) {
            [self operationFailedBlockWithMsg:@"Config PDOP Error" block:failedBlock];
            return;
        }
        if (![self configGNSSStatelliteDataReportStatus]) {
            [self operationFailedBlockWithMsg:@"Config GNSS Statellite Data Report Status Error" block:failedBlock];
            return;
        }
        if (![self configAltitudeReportStatus]) {
            [self operationFailedBlockWithMsg:@"Config Altitude Report Status Error" block:failedBlock];
            return;
        }
        if (![self configPositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Coarse Positioning Timeout Error" block:failedBlock];
            return;
        }
        if (![self configFineFixTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Fine Fix Timeout Error" block:failedBlock];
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
- (BOOL)readPositioningTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLCPositioningTimeoutWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPositioningTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLCPositioningTimeout:[self.timeout integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPDOP {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLCPDOPWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.pdop = returnData[@"result"][@"pdop"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPDOP {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLCPDOP:[self.pdop integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGNSSStatelliteDataReportStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLCGNSSStatelliteDataReportStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.gnss = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGNSSStatelliteDataReportStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLCGNSSStatelliteDataReportStatus:self.gnss sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAltitudeReportStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLCAltitudeReportStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.altitude = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAltitudeReportStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLCAltitudeReportStatus:self.altitude sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFineFixTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLCFineFixTimeoutWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.fineTimeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFineFixTimeout {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLCFineFixTimeout:[self.fineTimeout integerValue] sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"LCGpsFixParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.pdop) || [self.pdop integerValue] < 5 || [self.pdop integerValue] > 100) {
        return NO;
    }
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 60 || [self.timeout integerValue] > 600) {
        return NO;
    }
    if (!ValidStr(self.fineTimeout) || [self.fineTimeout integerValue] < 5 || [self.fineTimeout integerValue] > 30) {
        return NO;
    }
    return YES;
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
        _v2ReadQueue = dispatch_queue_create("LCGpsFixV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
