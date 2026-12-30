//
//  MKSBGatewayOtherContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关Other Type上报内容数据源
//

#import "MKSBGatewayOtherContentV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@implementation MKSBGatewayOtherBlockOptionV2Model

- (BOOL)validParams {
    if (!ValidStr(self.dataType)) {
        //DataType为空等同于00
        self.dataType = @"00";
    }
    if (!ValidStr(self.dataType) || self.dataType.length != 2 || ![MKBLEBaseSDKAdopter checkHexCharacter:self.dataType]) {
        return NO;
    }
    if (self.minIndex < 1 || self.minIndex > 29 || self.maxIndex < 1 || self.maxIndex > 29) {
        return NO;
    }
    if (self.maxIndex < self.minIndex) {
        return NO;
    }
    return YES;
}

@end

@interface MKSBGatewayOtherContentV2Model ()

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@property (nonatomic, strong)NSMutableArray <MKSBGatewayOtherBlockOptionV2Model *>*optionModelList;

@end

@implementation MKSBGatewayOtherContentV2Model

- (BOOL)contentPageShowExtendedFields {
    return YES;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        if (![self readOtherContent]) {
            [self operationFailedBlockWithMsg:@"Read Other Content Error" block:failedBlock];
            return;
        }
        if (![self readOtherBlockOptions]) {
            [self operationFailedBlockWithMsg:@"Read Other Block Options Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configBlockOptionList:(NSArray *)list
                     sucBlock:(void (^)(void))sucBlock
                  failedBlock:(void (^)(NSError *error))failedBlock {
    NSMutableArray <mk_sb_otherTypeBlockDataProtocol>*optionList = (NSMutableArray <mk_sb_otherTypeBlockDataProtocol>*)[NSMutableArray array];
    for (NSInteger i = 0; i < list.count; i ++) {
        NSDictionary *item = list[i];
        if (![item isKindOfClass:[NSDictionary class]]) {
            continue;
        }
        MKSBGatewayOtherBlockOptionV2Model *model = [[MKSBGatewayOtherBlockOptionV2Model alloc] init];
        model.dataType = SafeStr(item[@"dataType"]);
        model.minIndex = [item[@"minIndex"] integerValue];
        model.maxIndex = [item[@"maxIndex"] integerValue];
        if (![model validParams]) {
            [self operationFailedBlockWithMsg:[NSString stringWithFormat:@"Data block %@ Params Error",@(i + 1)] block:failedBlock];
            return;
        }
        [optionList addObject:model];
    }
    dispatch_async(self.v2ReadQueue, ^{
        if (![self configOtherContent]) {
            [self operationFailedBlockWithMsg:@"Config Other Content Error" block:failedBlock];
            return;
        }
        if (![self configOtherBlockOptions:optionList]) {
            [self operationFailedBlockWithMsg:@"Config Other Block Options Error" block:failedBlock];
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
- (BOOL)readOtherContent {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayOtherTypeContentWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.macAddress = [returnData[@"result"][@"macAddress"] boolValue];
        self.rssi = [returnData[@"result"][@"rssi"] boolValue];
        self.timestamp = [returnData[@"result"][@"timestamp"] boolValue];
        self.advertising = [returnData[@"result"][@"advertising"] boolValue];
        self.response = [returnData[@"result"][@"response"] boolValue];
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configOtherContent {
    __block BOOL success = NO;
    NSArray *statusList = @[@(self.macAddress),@(self.rssi),@(self.timestamp),@(self.advertising),@(self.response)];
    [MKSBV2Interface sb_v2_configGatewayOtherTypeContent:statusList sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readOtherBlockOptions {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readGatewayOtherBlockOptionsWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        [self.optionModelList removeAllObjects];
        NSArray *optionList = returnData[@"result"][@"optionList"];
        for (NSInteger i = 0; i < optionList.count; i ++) {
            NSDictionary *dic = optionList[i];
            MKSBGatewayOtherBlockOptionV2Model *model = [[MKSBGatewayOtherBlockOptionV2Model alloc] init];
            model.dataType = SafeStr(dic[@"type"]);
            model.minIndex = [dic[@"start"] integerValue];
            model.maxIndex = [dic[@"end"] integerValue];
            [self.optionModelList addObject:model];
        }
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configOtherBlockOptions:(NSArray <mk_sb_otherTypeBlockDataProtocol>*)optionList {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configGatewayOtherBlockOptions:optionList sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"GatewayOtherContentParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (NSMutableArray *)blockList {
    NSMutableArray *list = [NSMutableArray array];
    for (MKSBGatewayOtherBlockOptionV2Model *model in self.optionModelList) {
        [list addObject:@{@"dataType":SafeStr(model.dataType),
                          @"minIndex":@(model.minIndex),
                          @"maxIndex":@(model.maxIndex)}];
    }
    return list;
}

- (NSMutableArray<MKSBGatewayOtherBlockOptionV2Model *> *)optionModelList {
    if (!_optionModelList) {
        _optionModelList = [NSMutableArray array];
    }
    return _optionModelList;
}

- (dispatch_semaphore_t)v2Semaphore {
    if (!_v2Semaphore) {
        _v2Semaphore = dispatch_semaphore_create(0);
    }
    return _v2Semaphore;
}

- (dispatch_queue_t)v2ReadQueue {
    if (!_v2ReadQueue) {
        _v2ReadQueue = dispatch_queue_create("gatewayOtherContentV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

@end
