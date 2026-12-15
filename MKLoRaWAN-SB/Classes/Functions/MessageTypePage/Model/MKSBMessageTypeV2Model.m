//
//  MKSBMessageTypeV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Message Type Settings页面数据源
//

#import "MKSBMessageTypeV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKSBV2Interface.h"

@implementation MKSBMessageTypeV2ItemModel

@end

@interface MKSBMessageTypeV2Model ()

@property (nonatomic, strong)NSMutableArray <MKSBMessageTypeV2ItemModel *>*itemList;

@property (nonatomic, strong)dispatch_queue_t v2ReadQueue;

@property (nonatomic, strong)dispatch_semaphore_t v2Semaphore;

@end

@implementation MKSBMessageTypeV2Model

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.v2ReadQueue, ^{
        for (MKSBMessageTypeV2ItemModel *item in self.dataList) {
            if (![self readPayloadWithItem:item]) {
                NSString *msg = [NSString stringWithFormat:@"Read %@ Error",item.title];
                [self operationFailedBlockWithMsg:msg block:failedBlock];
                return;
            }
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
        for (MKSBMessageTypeV2ItemModel *item in self.dataList) {
            if (![self configPayloadWithItem:item]) {
                NSString *msg = [NSString stringWithFormat:@"Config %@ Error",item.title];
                [self operationFailedBlockWithMsg:msg block:failedBlock];
                return;
            }
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readPayloadWithItem:(MKSBMessageTypeV2ItemModel *)item {
    __block BOOL success = NO;
    [MKSBV2Interface sb_v2_readDataWithCmd:item.cmd taskID:item.readOperationID sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        //Byte0:确认帧开关，Byte1:确认帧传输次数(1~4)
        item.type = ([returnData[@"result"][@"type"] boolValue] ? 1 : 0);
        item.maxTimes = [returnData[@"result"][@"retransmissionTimes"] integerValue] - 1;
        dispatch_semaphore_signal(self.v2Semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.v2Semaphore);
    }];
    dispatch_semaphore_wait(self.v2Semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPayloadWithItem:(MKSBMessageTypeV2ItemModel *)item {
    __block BOOL success = NO;
    //页面次数为从0开始的索引，下发时+1
    NSString *value = [NSString stringWithFormat:@"%@%@",
                       [MKBLEBaseSDKAdopter fetchHexValue:item.type byteLen:1],
                       [MKBLEBaseSDKAdopter fetchHexValue:(item.maxTimes + 1) byteLen:1]];
    [MKSBV2Interface sb_v2_configDataWithCmd:item.cmd data:value taskID:item.configOperationID sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"MessageTypeParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    for (MKSBMessageTypeV2ItemModel *item in self.dataList) {
        if (item.type != 0 && item.type != 1) {
            return NO;
        }
        if (item.maxTimes < 0 || item.maxTimes > 3) {
            return NO;
        }
    }
    return YES;
}

- (MKSBMessageTypeV2ItemModel *)itemWithTitle:(NSString *)title
                                          cmd:(NSString *)cmd
                                readOperation:(mk_sb_taskOperationID)readOperation
                              configOperation:(mk_sb_taskOperationID)configOperation {
    MKSBMessageTypeV2ItemModel *item = [[MKSBMessageTypeV2ItemModel alloc] init];
    item.title = title;
    item.cmd = cmd;
    item.readOperationID = readOperation;
    item.configOperationID = configOperation;
    return item;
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
        _v2ReadQueue = dispatch_queue_create("MessageTypeV2Queue", DISPATCH_QUEUE_SERIAL);
    }
    return _v2ReadQueue;
}

- (NSArray <MKSBMessageTypeV2ItemModel *>*)dataList {
    if (!_itemList) {
        _itemList = [NSMutableArray array];
        [_itemList addObject:[self itemWithTitle:@"Device Info Payload"
                                             cmd:@"0550"
                                   readOperation:mk_sb_v2_taskReadDeviceInfoPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigDeviceInfoPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Heartbeat Payload"
                                             cmd:@"0551"
                                   readOperation:mk_sb_v2_taskReadHeartbeatPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigHeartbeatPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Low Power Payload"
                                             cmd:@"0552"
                                   readOperation:mk_sb_v2_taskReadLowPowerPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigLowPowerPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Shutdown Payload"
                                             cmd:@"0553"
                                   readOperation:mk_sb_v2_taskReadShutdownPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigShutdownPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Event Payload"
                                             cmd:@"0554"
                                   readOperation:mk_sb_v2_taskReadEventPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigEventPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Positioning Payload"
                                             cmd:@"0555"
                                   readOperation:mk_sb_v2_taskReadPositioningPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigPositioningPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Battery Consumption Payload"
                                             cmd:@"0556"
                                   readOperation:mk_sb_v2_taskReadBatteryPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigBatteryPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Local Storage Payload"
                                             cmd:@"055A"
                                   readOperation:mk_sb_v2_taskReadLocalStoragePayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigLocalStoragePayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"GPS Limit Payload"
                                             cmd:@"055B"
                                   readOperation:mk_sb_v2_taskReadGPSLimitPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigGPSLimitPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"BLE Gateway Payload"
                                             cmd:@"055C"
                                   readOperation:mk_sb_v2_taskReadGatewayPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigGatewayPayloadConfigOperation]];
        [_itemList addObject:[self itemWithTitle:@"Product Config Payload"
                                             cmd:@"055D"
                                   readOperation:mk_sb_v2_taskReadProductConfigPayloadConfigOperation
                                 configOperation:mk_sb_v2_taskConfigProductConfigPayloadConfigOperation]];
    }
    return _itemList;
}

@end
