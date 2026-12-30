//
//  MKSBSelftestV2Model.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKSBSelftestV2Model.h"

#import "MKMacroDefines.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@interface MKSBSelftestV2Model ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKSBSelftestV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readSelftestStatus]) {
            [self operationFailedBlockWithMsg:@"Read Self Test Status Error" block:failedBlock];
            return;
        }
        if (![self readPCBAStatus]) {
            [self operationFailedBlockWithMsg:@"Read PCBA Status Error" block:failedBlock];
            return;
        }
        if (![self readGPSPositioning]) {
            [self operationFailedBlockWithMsg:@"Read GPS Positioning Error" block:failedBlock];
            return;
        }
        if (![self readMotorState]) {
            [self operationFailedBlockWithMsg:@"Read Motor State Error" block:failedBlock];
            return;
        }
        if (![self readHardVersion]) {
            [self operationFailedBlockWithMsg:@"Read Hardware Version Error" block:failedBlock];
            return;
        }
        if (![self readVoltageThreshold1]) {
            [self operationFailedBlockWithMsg:@"Read Condition 1 Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self readSampleInterval1]) {
            [self operationFailedBlockWithMsg:@"Read Condition 1 Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self readSampleTimes1]) {
            [self operationFailedBlockWithMsg:@"Read Condition 1 Sample Times Error" block:failedBlock];
            return;
        }
        if (![self readVoltageThreshold2]) {
            [self operationFailedBlockWithMsg:@"Read Condition 2 Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self readSampleInterval2]) {
            [self operationFailedBlockWithMsg:@"Read Condition 2 Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self readSampleTimes2]) {
            [self operationFailedBlockWithMsg:@"Read Condition 2 Sample Times Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            sucBlock();
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configGPSPositioning]) {
            [self operationFailedBlockWithMsg:@"Config GPS Positioning Error" block:failedBlock];
            return;
        }
        if (![self configVoltageThreshold1]) {
            [self operationFailedBlockWithMsg:@"Config Condition 1 Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self configSampleInterval1]) {
            [self operationFailedBlockWithMsg:@"Config Condition 1 Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self configSampleTimes1]) {
            [self operationFailedBlockWithMsg:@"Config Condition 1 Sample Times Error" block:failedBlock];
            return;
        }
        if (![self configVoltageThreshold2]) {
            [self operationFailedBlockWithMsg:@"Config Condition 2 Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self configSampleInterval2]) {
            [self operationFailedBlockWithMsg:@"Config Condition 2 Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self configSampleTimes2]) {
            [self operationFailedBlockWithMsg:@"Config Condition 2 Sample Times Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (BOOL)validParams {
    if (self.voltageThreshold1 < 0 || self.voltageThreshold1 > 20) {
        return NO;
    }
    if (!ValidStr(self.sampleInterval1) || [self.sampleInterval1 integerValue] < 1 || [self.sampleInterval1 integerValue] > 14400) {
        return NO;
    }
    if (!ValidStr(self.sampleTimes1) || [self.sampleTimes1 integerValue] < 1 || [self.sampleTimes1 integerValue] > 100) {
        return NO;
    }
    
    if (self.voltageThreshold2 < 0 || self.voltageThreshold2 > 20) {
        return NO;
    }
    if (!ValidStr(self.sampleInterval2) || [self.sampleInterval2 integerValue] < 1 || [self.sampleInterval2 integerValue] > 14400) {
        return NO;
    }
    if (!ValidStr(self.sampleTimes2) || [self.sampleTimes2 integerValue] < 1 || [self.sampleTimes2 integerValue] > 100) {
        return NO;
    }
    
    return YES;
}

#pragma mark - read interface
- (BOOL)readSelftestStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readSelftestStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSString *binary = [self binaryByhex:returnData[@"result"][@"status"]];
        if (binary.length == 8) {
            self.gpsFault = [binary substringWithRange:NSMakeRange(7, 1)];
            self.axisFault = [binary substringWithRange:NSMakeRange(6, 1)];
            self.flashFault = [binary substringWithRange:NSMakeRange(5, 1)];
        }
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPCBAStatus {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readFactoryTestStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.pcbaStatus = returnData[@"result"][@"status"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGPSPositioning {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGPSPositioningWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.gpsPositioning = [returnData[@"result"][@"type"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMotorState {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readMotorStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.motorState = [returnData[@"result"][@"status"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readHardVersion {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGPSModelWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.hwVersion = [returnData[@"result"][@"gpsModel"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readVoltageThreshold1 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerCondition1VoltageThresholdWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.voltageThreshold1 = [returnData[@"result"][@"threshold"] integerValue] - 44;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSampleInterval1 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerCondition1MinSampleIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleInterval1 = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSampleTimes1 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerCondition1SampleTimesWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleTimes1 = returnData[@"result"][@"times"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readVoltageThreshold2 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerCondition2VoltageThresholdWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.voltageThreshold2 = [returnData[@"result"][@"threshold"] integerValue] - 44;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSampleInterval2 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerCondition2MinSampleIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleInterval2 = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSampleTimes2 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readLowPowerCondition2SampleTimesWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleTimes2 = returnData[@"result"][@"times"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - config interface
- (BOOL)configGPSPositioning {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGPSPositioning:self.gpsPositioning sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configVoltageThreshold1 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerCondition1VoltageThreshold:(self.voltageThreshold1 + 44) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configSampleInterval1 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerCondition1MinSampleInterval:[self.sampleInterval1 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configSampleTimes1 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerCondition1SampleTimes:[self.sampleTimes1 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configVoltageThreshold2 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerCondition2VoltageThreshold:(self.voltageThreshold2 + 44) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configSampleInterval2 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerCondition2MinSampleInterval:[self.sampleInterval2 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configSampleTimes2 {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configLowPowerCondition2SampleTimes:[self.sampleTimes2 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (NSString *)binaryByhex:(NSString *)hex {
    NSDictionary *hexDic = @{
                             @"0":@"0000",@"1":@"0001",@"2":@"0010",
                             @"3":@"0011",@"4":@"0100",@"5":@"0101",
                             @"6":@"0110",@"7":@"0111",@"8":@"1000",
                             @"9":@"1001",@"A":@"1010",@"a":@"1010",
                             @"B":@"1011",@"b":@"1011",@"C":@"1100",
                             @"c":@"1100",@"D":@"1101",@"d":@"1101",
                             @"E":@"1110",@"e":@"1110",@"F":@"1111",
                             @"f":@"1111",
                             };
    NSString *binaryString = @"";
    for (int i=0; i<[hex length]; i++) {
        NSRange rage;
        rage.length = 1;
        rage.location = i;
        NSString *key = [hex substringWithRange:rage];
        binaryString = [NSString stringWithFormat:@"%@%@",binaryString,
                        [NSString stringWithFormat:@"%@",[hexDic objectForKey:key]]];
        
    }
    
    return binaryString;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"selftestV2"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    });
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("selftestV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
