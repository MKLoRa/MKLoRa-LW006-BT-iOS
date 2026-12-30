//
//  MKSBOtherTypeContentV2Model.m
//  MKLoRaWAN-AL_Example
//
//  Created by aa on 2022/10/31.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKSBOtherTypeContentV2Model.h"


#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"

@implementation MKSBOtherBlockOptionV2Model

- (BOOL)validParams {
    if (!ValidStr(self.dataType)) {
        //新需求，DataType为空等同于00，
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

@interface MKSBOtherTypeContentV2Model ()

@property (nonatomic, strong)NSMutableArray <MKSBOtherBlockOptionV2Model *>*optionModelList;

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKSBOtherTypeContentV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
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
    for (id item in list) {
        if (![item isKindOfClass:[NSDictionary class]]) {
            continue;
        }
        MKSBOtherBlockOptionV2Model *model = [[MKSBOtherBlockOptionV2Model alloc] init];
        model.dataType = SafeStr(item[@"dataType"]);
        model.minIndex = [item[@"minIndex"] integerValue];
        model.maxIndex = [item[@"maxIndex"] integerValue];
        [optionList addObject:model];
    }
    dispatch_async(self.readQueue, ^{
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

- (BOOL)readOtherBlockOptions {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readOtherBlockOptionsWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSArray *list = returnData[@"result"][@"optionList"];
        for (NSInteger i = 0; i < list.count; i ++) {
            NSDictionary *dic = list[i];
            MKSBOtherBlockOptionV2Model *model = [[MKSBOtherBlockOptionV2Model alloc] init];
            model.dataType = ([dic[@"type"] isEqualToString:@"00"] ? @"" : dic[@"type"]);
            model.minIndex = [dic[@"start"] integerValue];
            model.maxIndex = [dic[@"end"] integerValue];
            [self.optionModelList addObject:model];
        }
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configOtherBlockOptions:(NSArray <mk_sb_otherTypeBlockDataProtocol>*)optionsList {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_configOtherBlockOptions:optionsList sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"OtherContentParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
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
        _readQueue = dispatch_queue_create("OtherContentQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

- (NSMutableArray *)blockList {
    NSMutableArray *list = [NSMutableArray array];
    for (MKSBOtherBlockOptionV2Model *model in self.optionModelList) {
        [list addObject:@{@"dataType":SafeStr(model.dataType),
                          @"minIndex":@(model.minIndex),
                          @"maxIndex":@(model.maxIndex)}];
    }
    return list;
}

- (NSMutableArray<MKSBOtherBlockOptionV2Model *> *)optionModelList {
    if (!_optionModelList) {
        _optionModelList = [NSMutableArray array];
    }
    return _optionModelList;
}

@end
