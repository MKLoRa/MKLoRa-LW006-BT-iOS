//
//  MKSBCentralManager.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBCentralManager.h"

#import "MKBLEBaseCentralManager.h"
#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"
#import "MKBLEBaseLogManager.h"

#import "MKSBPeripheral.h"
#import "MKSBOperation.h"
#import "CBPeripheral+MKSBAdd.h"

static NSString *const mk_sb_logName = @"mk_sb_bleLog";

NSString *const mk_sb_peripheralConnectStateChangedNotification = @"mk_sb_peripheralConnectStateChangedNotification";
NSString *const mk_sb_centralManagerStateChangedNotification = @"mk_sb_centralManagerStateChangedNotification";

NSString *const mk_sb_deviceDisconnectTypeNotification = @"mk_sb_deviceDisconnectTypeNotification";

static MKSBCentralManager *manager = nil;
static dispatch_once_t onceToken;

//@interface NSObject (MKSBCentralManager)
//
//@end
//
//@implementation NSObject (MKSBCentralManager)
//
//+ (void)load{
//    [MKSBCentralManager shared];
//}
//
//@end

@interface MKSBCentralManager ()

@property (nonatomic, copy)NSString *password;

@property (nonatomic, copy)void (^sucBlock)(CBPeripheral *peripheral);

@property (nonatomic, copy)void (^failedBlock)(NSError *error);

@property (nonatomic, assign)mk_sb_centralConnectStatus connectStatus;

@property (nonatomic, assign)mk_sb_protocolVersion protocolVersion;

@end

@implementation MKSBCentralManager

- (void)dealloc {
    [self logToLocal:@"MKSBCentralManager销毁"];
    NSLog(@"MKSBCentralManager销毁");
}

- (instancetype)init {
    if (self = [super init]) {
        [self logToLocal:@"MKSBCentralManager初始化"];
        self.protocolVersion = mk_sb_protocolVersion_v1;
        [[MKBLEBaseCentralManager shared] loadDataManager:self];
    }
    return self;
}

+ (MKSBCentralManager *)shared {
    dispatch_once(&onceToken, ^{
        if (!manager) {
            manager = [MKSBCentralManager new];
        }
    });
    return manager;
}

+ (void)sharedDealloc {
    [MKBLEBaseCentralManager singleDealloc];
    manager = nil;
    onceToken = 0;
}

+ (void)removeFromCentralList {
    [[MKBLEBaseCentralManager shared] removeDataManager:manager];
    manager = nil;
    onceToken = 0;
}

#pragma mark - MKBLEBaseScanProtocol
- (void)MKBLEBaseCentralManagerDiscoverPeripheral:(CBPeripheral *)peripheral
                                advertisementData:(NSDictionary<NSString *,id> *)advertisementData
                                             RSSI:(NSNumber *)RSSI {
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        NSLog(@"%@",advertisementData);
        NSDictionary *dataModel = [self parseModelWithRssi:RSSI advDic:advertisementData peripheral:peripheral];
        if (!MKValidDict(dataModel)) {
            return ;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            if ([self.delegate respondsToSelector:@selector(mk_sb_receiveDevice:)]) {
                [self.delegate mk_sb_receiveDevice:dataModel];
            }
        });
    });
}

- (void)MKBLEBaseCentralManagerStartScan {
    [self logToLocal:@"开始扫描"];
    if ([self.delegate respondsToSelector:@selector(mk_sb_startScan)]) {
        [self.delegate mk_sb_startScan];
    }
}

- (void)MKBLEBaseCentralManagerStopScan {
    [self logToLocal:@"停止扫描"];
    if ([self.delegate respondsToSelector:@selector(mk_sb_stopScan)]) {
        [self.delegate mk_sb_stopScan];
    }
}

#pragma mark - MKBLEBaseCentralManagerStateProtocol
- (void)MKBLEBaseCentralManagerStateChanged:(MKCentralManagerState)centralManagerState {
    NSLog(@"蓝牙中心改变");
    NSString *string = [NSString stringWithFormat:@"蓝牙中心改变:%@",@(centralManagerState)];
    [self logToLocal:string];
    [[NSNotificationCenter defaultCenter] postNotificationName:mk_sb_centralManagerStateChangedNotification object:nil];
}

- (void)MKBLEBasePeripheralConnectStateChanged:(MKPeripheralConnectState)connectState {
    //连接成功的判断必须是发送密码成功之后
    if (connectState == MKPeripheralConnectStateUnknow) {
        self.connectStatus = mk_sb_centralConnectStatusUnknow;
    }else if (connectState == MKPeripheralConnectStateConnecting) {
        self.connectStatus = mk_sb_centralConnectStatusConnecting;
    }else if (connectState == MKPeripheralConnectStateConnectedFailed) {
        self.connectStatus = mk_sb_centralConnectStatusConnectedFailed;
    }else if (connectState == MKPeripheralConnectStateDisconnect) {
        self.connectStatus = mk_sb_centralConnectStatusDisconnect;
    }
    NSLog(@"当前连接状态发生改变了:%@",@(connectState));
    NSString *string = [NSString stringWithFormat:@"连接状态发生改变:%@",@(connectState)];
    [self logToLocal:string];
    [[NSNotificationCenter defaultCenter] postNotificationName:mk_sb_peripheralConnectStateChangedNotification object:nil];
}

#pragma mark - MKBLEBaseCentralManagerProtocol
- (void)peripheral:(CBPeripheral *)peripheral didUpdateValueForCharacteristic:(CBCharacteristic *)characteristic error:(NSError *)error {
    if (error) {
        [self logToLocal:@"+++++++++++++++++接收数据出错"];
        NSLog(@"+++++++++++++++++接收数据出错");
        return;
    }
    if (![characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA05"]]) {
        //非日志
        NSString *string = [MKBLEBaseSDKAdopter hexStringFromData:characteristic.value];
        [self saveToLogData:string appToDevice:NO];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
        //引起设备断开连接的类型
        NSString *content = [MKBLEBaseSDKAdopter hexStringFromData:characteristic.value];
        if (content.length < 10) {
            return;
        }
        //V1:ED 02 CMD(1字节) LEN DATA，V2:ED 02 CMD(2字节) LEN DATA
        NSRange typeRange = (content.length >= 12 ? NSMakeRange(10, 2) : NSMakeRange(8, 2));
        [[NSNotificationCenter defaultCenter] postNotificationName:mk_sb_deviceDisconnectTypeNotification
                                                            object:nil
                                                          userInfo:@{@"type":[content substringWithRange:typeRange]}];
        return;
    }
    
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA04"]]) {
        //设备存储的数据
        NSString *content = [MKBLEBaseSDKAdopter hexStringFromData:characteristic.value];
        if (!MKValidStr(content)) {
            return;
        }
        if ([self.dataDelegate respondsToSelector:@selector(mk_sb_receiveStorageData:)]) {
            [self.dataDelegate mk_sb_receiveStorageData:content];
        }
        return;
    }
    
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA05"]]) {
        //日志
        NSString *content = [[NSString alloc] initWithData:characteristic.value encoding:NSUTF8StringEncoding];
        if (!MKValidStr(content)) {
            return;
        }
        [self saveToLogData:content appToDevice:NO];
        if ([self.logDelegate respondsToSelector:@selector(mk_sb_receiveLog:)]) {
            [self.logDelegate mk_sb_receiveLog:content];
        }
        return;
    }
}
- (void)peripheral:(CBPeripheral *)peripheral didWriteValueForCharacteristic:(CBCharacteristic *)characteristic error:(nullable NSError *)error {
    if (error) {
        NSLog(@"+++++++++++++++++发送数据出错");
        [self logToLocal:@"发送数据出错"];
        return;
    }
    
}

#pragma mark - public method
- (CBCentralManager *)centralManager {
    return [MKBLEBaseCentralManager shared].centralManager;
}

- (CBPeripheral *)peripheral {
    return [MKBLEBaseCentralManager shared].peripheral;
}

- (mk_sb_centralManagerStatus )centralStatus {
    return ([MKBLEBaseCentralManager shared].centralStatus == MKCentralManagerStateEnable)
    ? mk_sb_centralManagerStatusEnable
    : mk_sb_centralManagerStatusUnable;
}

- (void)startScan {
    NSArray *uuidList = @[[CBUUID UUIDWithString:@"AA0D"],
                          [CBUUID UUIDWithString:@"AA20"],
                          [CBUUID UUIDWithString:@"AA22"]];
    [[MKBLEBaseCentralManager shared] scanForPeripheralsWithServices:uuidList options:nil];
}

- (void)stopScan {
    [[MKBLEBaseCentralManager shared] stopScan];
}

- (void)connectPeripheral:(CBPeripheral *)peripheral
                 password:(NSString *)password
                 sucBlock:(void (^)(CBPeripheral * _Nonnull))sucBlock
              failedBlock:(void (^)(NSError * error))failedBlock {
    if (!peripheral) {
        [MKBLEBaseSDKAdopter operationConnectFailedBlock:failedBlock];
        return;
    }
    if (password.length != 8 || ![MKBLEBaseSDKAdopter asciiString:password]) {
        [self operationFailedBlockWithMsg:@"The password should be 8 characters." failedBlock:failedBlock];
        return;
    }
    self.password = @"";
    self.password = password;
    __weak typeof(self) weakSelf = self;
    [self connectPeripheral:peripheral successBlock:^(CBPeripheral *peripheral) {
        __strong typeof(self) sself = weakSelf;
        sself.sucBlock = nil;
        sself.failedBlock = nil;
        if (sucBlock) {
            sucBlock(peripheral);
        }
    } failedBlock:^(NSError *error) {
        __strong typeof(self) sself = weakSelf;
        sself.sucBlock = nil;
        sself.failedBlock = nil;
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

- (void)connectPeripheral:(nonnull CBPeripheral *)peripheral
                 sucBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    if (!peripheral) {
        [MKBLEBaseSDKAdopter operationConnectFailedBlock:failedBlock];
        return;
    }
    self.password = @"";
    __weak typeof(self) weakSelf = self;
    [self connectPeripheral:peripheral successBlock:^(CBPeripheral *peripheral) {
        __strong typeof(self) sself = weakSelf;
        sself.sucBlock = nil;
        sself.failedBlock = nil;
        if (sucBlock) {
            sucBlock(peripheral);
        }
    } failedBlock:^(NSError *error) {
        __strong typeof(self) sself = weakSelf;
        sself.sucBlock = nil;
        sself.failedBlock = nil;
        if (failedBlock) {
            failedBlock(error);
        }
    }];
}

- (void)connectPeripheral:(nonnull CBPeripheral *)peripheral
                 password:(nonnull NSString *)password
          protocolVersion:(mk_sb_protocolVersion)protocolVersion
                 sucBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    self.protocolVersion = protocolVersion;
    [self connectPeripheral:peripheral password:password sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)connectPeripheral:(nonnull CBPeripheral *)peripheral
          protocolVersion:(mk_sb_protocolVersion)protocolVersion
                 sucBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    self.protocolVersion = protocolVersion;
    [self connectPeripheral:peripheral sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)disconnect {
    [[MKBLEBaseCentralManager shared] disconnect];
}

- (void)addTaskWithTaskID:(mk_sb_taskOperationID)operationID
           characteristic:(CBCharacteristic *)characteristic
              commandData:(NSString *)commandData
             successBlock:(void (^)(id returnData))successBlock
             failureBlock:(void (^)(NSError *error))failureBlock {
    MKSBOperation <MKBLEBaseOperationProtocol>*operation = [self generateOperationWithOperationID:operationID
                                                                                   protocolVersion:mk_sb_protocolVersion_v1
                                                                                    characteristic:characteristic
                                                                                       commandData:commandData
                                                                                      successBlock:successBlock
                                                                                      failureBlock:failureBlock];
    if (!operation) {
        return;
    }
    [[MKBLEBaseCentralManager shared] addOperation:operation];
}

- (void)addReadTaskWithTaskID:(mk_sb_taskOperationID)operationID
               characteristic:(CBCharacteristic *)characteristic
                 successBlock:(void (^)(id returnData))successBlock
                 failureBlock:(void (^)(NSError *error))failureBlock {
    MKSBOperation <MKBLEBaseOperationProtocol>*operation = [self generateReadOperationWithOperationID:operationID
                                                                                       protocolVersion:mk_sb_protocolVersion_v1
                                                                                        characteristic:characteristic
                                                                                          successBlock:successBlock
                                                                                          failureBlock:failureBlock];
    if (!operation) {
        return;
    }
    [[MKBLEBaseCentralManager shared] addOperation:operation];
}

- (void)addV2TaskWithTaskID:(mk_sb_taskOperationID)operationID
            characteristic:(CBCharacteristic *)characteristic
               commandData:(NSString *)commandData
              successBlock:(void (^)(id returnData))successBlock
              failureBlock:(void (^)(NSError *error))failureBlock {
    MKSBOperation <MKBLEBaseOperationProtocol>*operation = [self generateOperationWithOperationID:operationID
                                                                                   protocolVersion:mk_sb_protocolVersion_v2
                                                                                    characteristic:characteristic
                                                                                       commandData:commandData
                                                                                      successBlock:successBlock
                                                                                      failureBlock:failureBlock];
    if (!operation) {
        return;
    }
    [[MKBLEBaseCentralManager shared] addOperation:operation];
}

- (void)addV2ReadTaskWithTaskID:(mk_sb_taskOperationID)operationID
                characteristic:(CBCharacteristic *)characteristic
                  successBlock:(void (^)(id returnData))successBlock
                  failureBlock:(void (^)(NSError *error))failureBlock {
    MKSBOperation <MKBLEBaseOperationProtocol>*operation = [self generateReadOperationWithOperationID:operationID
                                                                                       protocolVersion:mk_sb_protocolVersion_v2
                                                                                        characteristic:characteristic
                                                                                          successBlock:successBlock
                                                                                          failureBlock:failureBlock];
    if (!operation) {
        return;
    }
    [[MKBLEBaseCentralManager shared] addOperation:operation];
}

- (void)addOperation:(MKSBOperation *)operation {
    if (!operation) {
        return;
    }
    [[MKBLEBaseCentralManager shared] addOperation:operation];
}

- (BOOL)notifyStorageData:(BOOL)notify {
    if (self.connectStatus != mk_sb_centralConnectStatusConnected || [MKBLEBaseCentralManager shared].peripheral == nil || [MKBLEBaseCentralManager shared].peripheral.sb_storageData == nil) {
        return NO;
    }
    [[MKBLEBaseCentralManager shared].peripheral setNotifyValue:notify
                                              forCharacteristic:[MKBLEBaseCentralManager shared].peripheral.sb_storageData];
    return YES;
}

- (BOOL)notifyLogData:(BOOL)notify {
    if (self.connectStatus != mk_sb_centralConnectStatusConnected || self.peripheral == nil || self.peripheral.sb_log == nil) {
        return NO;
    }
    [self.peripheral setNotifyValue:notify forCharacteristic:self.peripheral.sb_log];
    return YES;
}

#pragma mark - password method
- (void)connectPeripheral:(CBPeripheral *)peripheral
             successBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    self.sucBlock = nil;
    self.sucBlock = sucBlock;
    self.failedBlock = nil;
    self.failedBlock = failedBlock;
    MKSBPeripheral *trackerPeripheral = [[MKSBPeripheral alloc] initWithPeripheral:peripheral];
    [[MKBLEBaseCentralManager shared] connectDevice:trackerPeripheral sucBlock:^(CBPeripheral * _Nonnull peripheral) {
        if (MKValidStr(self.password) && self.password.length == 8) {
            //需要密码登录
            [self logToLocal:@"密码登录"];
            [self sendPasswordToDevice];
            return;
        }
        //免密登录
        [self logToLocal:@"免密登录"];
        MKBLEBase_main_safe(^{
            self.connectStatus = mk_sb_centralConnectStatusConnected;
            [[NSNotificationCenter defaultCenter] postNotificationName:mk_sb_peripheralConnectStateChangedNotification object:nil];
            if (self.sucBlock) {
                self.sucBlock(peripheral);
            }
        });
    } failedBlock:failedBlock];
}

- (void)sendPasswordToDevice {
    //V1:ed010108+密码  V2:ed01000108+密码
    NSString *commandData = (self.protocolVersion == mk_sb_protocolVersion_v2) ? @"ed01000108" : @"ed010108";
    for (NSInteger i = 0; i < self.password.length; i ++) {
        int asciiCode = [self.password characterAtIndex:i];
        commandData = [commandData stringByAppendingString:[NSString stringWithFormat:@"%1lx",(unsigned long)asciiCode]];
    }
    __weak typeof(self) weakSelf = self;
    mk_sb_taskOperationID operationID = (self.protocolVersion == mk_sb_protocolVersion_v2) ? mk_sb_v2_connectPasswordOperation : mk_sb_connectPasswordOperation;
    MKSBOperation *operation = [[MKSBOperation alloc] initOperationWithID:operationID commandBlock:^{
        __strong typeof(self) sself = weakSelf;
        [sself saveToLogData:commandData appToDevice:YES];
        [[MKBLEBaseCentralManager shared] sendDataToPeripheral:commandData characteristic:[MKBLEBaseCentralManager shared].peripheral.sb_password type:CBCharacteristicWriteWithResponse];
    } completeBlock:^(NSError * _Nullable error, id  _Nullable returnData) {
        __strong typeof(self) sself = weakSelf;
        if (error || !MKValidDict(returnData) || ![returnData[@"state"] isEqualToString:@"01"]) {
            //密码错误
            [sself operationFailedBlockWithMsg:@"Password Error" failedBlock:sself.failedBlock];
            return ;
        }
        //密码正确
        MKBLEBase_main_safe(^{
            sself.connectStatus = mk_sb_centralConnectStatusConnected;
            [[NSNotificationCenter defaultCenter] postNotificationName:mk_sb_peripheralConnectStateChangedNotification object:nil];
            if (sself.sucBlock) {
                sself.sucBlock([MKBLEBaseCentralManager shared].peripheral);
            }
        });
    }];
    operation.protocolVersion = self.protocolVersion;
    [[MKBLEBaseCentralManager shared] addOperation:operation];
}

#pragma mark - task method
- (MKSBOperation <MKBLEBaseOperationProtocol>*)generateOperationWithOperationID:(mk_sb_taskOperationID)operationID
                                                                 protocolVersion:(mk_sb_protocolVersion)protocolVersion
                                                                 characteristic:(CBCharacteristic *)characteristic
                                                                    commandData:(NSString *)commandData
                                                                   successBlock:(void (^)(id returnData))successBlock
                                                                   failureBlock:(void (^)(NSError *error))failureBlock{
    if (![[MKBLEBaseCentralManager shared] readyToCommunication]) {
        [self operationFailedBlockWithMsg:@"The current connection device is in disconnect" failedBlock:failureBlock];
        return nil;
    }
    if (!MKValidStr(commandData)) {
        [self operationFailedBlockWithMsg:@"The data sent to the device cannot be empty" failedBlock:failureBlock];
        return nil;
    }
    if (!characteristic) {
        [self operationFailedBlockWithMsg:@"Characteristic error" failedBlock:failureBlock];
        return nil;
    }
    __weak typeof(self) weakSelf = self;
    MKSBOperation <MKBLEBaseOperationProtocol>*operation = [[MKSBOperation alloc] initOperationWithID:operationID commandBlock:^{
        __strong typeof(self) sself = weakSelf;
        [sself saveToLogData:commandData appToDevice:YES];
        [[MKBLEBaseCentralManager shared] sendDataToPeripheral:commandData characteristic:characteristic type:CBCharacteristicWriteWithResponse];
    } completeBlock:^(NSError * _Nullable error, id  _Nullable returnData) {
        __strong typeof(self) sself = weakSelf;
        if (error) {
            MKBLEBase_main_safe(^{
                if (failureBlock) {
                    failureBlock(error);
                }
            });
            return ;
        }
        if (!returnData) {
            [sself operationFailedBlockWithMsg:@"Request data error" failedBlock:failureBlock];
            return ;
        }
        NSDictionary *resultDic = @{@"msg":@"success",
                                    @"code":@"1",
                                    @"result":returnData,
                                    };
        MKBLEBase_main_safe(^{
            if (successBlock) {
                successBlock(resultDic);
            }
        });
    }];
    operation.protocolVersion = protocolVersion;
    return operation;
}

- (MKSBOperation <MKBLEBaseOperationProtocol>*)generateReadOperationWithOperationID:(mk_sb_taskOperationID)operationID
                                                                     protocolVersion:(mk_sb_protocolVersion)protocolVersion
                                                                     characteristic:(CBCharacteristic *)characteristic
                                                                       successBlock:(void (^)(id returnData))successBlock
                                                                       failureBlock:(void (^)(NSError *error))failureBlock{
    if (![[MKBLEBaseCentralManager shared] readyToCommunication]) {
        [self operationFailedBlockWithMsg:@"The current connection device is in disconnect" failedBlock:failureBlock];
        return nil;
    }
    if (!characteristic) {
        [self operationFailedBlockWithMsg:@"Characteristic error" failedBlock:failureBlock];
        return nil;
    }
    __weak typeof(self) weakSelf = self;
    MKSBOperation <MKBLEBaseOperationProtocol>*operation = [[MKSBOperation alloc] initOperationWithID:operationID commandBlock:^{
        [[MKBLEBaseCentralManager shared].peripheral readValueForCharacteristic:characteristic];
    } completeBlock:^(NSError * _Nullable error, id  _Nullable returnData) {
        __strong typeof(self) sself = weakSelf;
        if (error) {
            MKBLEBase_main_safe(^{
                if (failureBlock) {
                    failureBlock(error);
                }
            });
            return ;
        }
        if (!returnData) {
            [sself operationFailedBlockWithMsg:@"Request data error" failedBlock:failureBlock];
            return ;
        }
        NSDictionary *resultDic = @{@"msg":@"success",
                                    @"code":@"1",
                                    @"result":returnData,
                                    };
        MKBLEBase_main_safe(^{
            if (successBlock) {
                successBlock(resultDic);
            }
        });
    }];
    operation.protocolVersion = protocolVersion;
    return operation;
}

#pragma mark - private method
- (NSDictionary *)parseModelWithRssi:(NSNumber *)rssi advDic:(NSDictionary *)advDic peripheral:(CBPeripheral *)peripheral {
    if ([rssi integerValue] == 127 || !MKValidDict(advDic) || !peripheral) {
        return @{};
    }
    //AA0D/AA20:V1广播14字节  AA22:LW006-N，V2广播23字节
    NSDictionary *serviceData = advDic[@"kCBAdvDataServiceData"];
    if (!MKValidDict(serviceData)) {
        return @{};
    }
    CBUUID *matchedUUID = nil;
    NSData *manufacturerData = nil;
    for (CBUUID *uuid in @[[CBUUID UUIDWithString:@"AA0D"],[CBUUID UUIDWithString:@"AA20"],[CBUUID UUIDWithString:@"AA22"]]) {
        NSData *tempData = serviceData[uuid];
        if (MKValidData(tempData) && (tempData.length == 14 || tempData.length == 23)) {
            matchedUUID = uuid;
            manufacturerData = tempData;
            break;
        }
    }
    if (!manufacturerData) {
        return @{};
    }
    NSString *content = [MKBLEBaseSDKAdopter hexStringFromData:manufacturerData];
    if (manufacturerData.length == 23) {
        //LW006-N，V2协议广播内容
        return [self parseV2ModelWithRssi:rssi advDic:advDic peripheral:peripheral content:content];
    }
    
    NSString *deviceType = [content substringWithRange:NSMakeRange(0, 2)];
    BOOL hardModule = [[content substringWithRange:NSMakeRange(2, 2)] isEqualToString:@"01"];
    NSString *tempMac = [[content substringWithRange:NSMakeRange(4, 12)] uppercaseString];
    NSString *macAddress = [NSString stringWithFormat:@"%@:%@:%@:%@:%@:%@",
    [tempMac substringWithRange:NSMakeRange(0, 2)],
    [tempMac substringWithRange:NSMakeRange(2, 2)],
    [tempMac substringWithRange:NSMakeRange(4, 2)],
    [tempMac substringWithRange:NSMakeRange(6, 2)],
    [tempMac substringWithRange:NSMakeRange(8, 2)],
    [tempMac substringWithRange:NSMakeRange(10, 2)]];
    
    NSNumber *txPower = [MKBLEBaseSDKAdopter signedHexTurnString:[content substringWithRange:NSMakeRange(16, 2)]];
    
    NSString *battery = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(18, 2)];
    NSString *voltage = [NSString stringWithFormat:@"%.3f",([MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(20, 4)] * 0.001)];
    
    NSString *tempState = [content substringWithRange:NSMakeRange(24, 2)];
    NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:tempState];
    
    BOOL needPassword = [[binary substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
    
    mk_sb_protocolVersion protocolVersion = [self protocolVersionWithUUID:matchedUUID deviceType:deviceType];
    
    [self logToLocal:[@"扫描到设备:" stringByAppendingString:content]];
    
    return @{
        @"rssi":rssi,
        @"peripheral":peripheral,
        @"deviceName":(advDic[CBAdvertisementDataLocalNameKey] ? advDic[CBAdvertisementDataLocalNameKey] : @""),
        @"deviceType":deviceType,
        @"txPower":txPower,
        @"hardModule":@(hardModule),
        @"needPassword":@(needPassword),
        @"macAddress":macAddress,
        @"voltage":voltage,
        @"battery":battery,
        @"protocolVersion":@(protocolVersion),
        @"connectable":advDic[CBAdvertisementDataIsConnectable],
    };
}

/**
 解析LW006-N的V2广播内容，共23字节

 设备类型(1)+MAC(6)+电池电压(2)+低电状态(1)+充电状态(1)+电池电量(1)+密码开关(1)+工作模式(1)+辅助功能(1)+DEVEUI(8)
 */
- (NSDictionary *)parseV2ModelWithRssi:(NSNumber *)rssi
                                advDic:(NSDictionary *)advDic
                            peripheral:(CBPeripheral *)peripheral
                               content:(NSString *)content {
    NSString *deviceType = [content substringWithRange:NSMakeRange(0, 2)];
    NSString *tempMac = [[content substringWithRange:NSMakeRange(2, 12)] uppercaseString];
    NSString *macAddress = [NSString stringWithFormat:@"%@:%@:%@:%@:%@:%@",
    [tempMac substringWithRange:NSMakeRange(0, 2)],
    [tempMac substringWithRange:NSMakeRange(2, 2)],
    [tempMac substringWithRange:NSMakeRange(4, 2)],
    [tempMac substringWithRange:NSMakeRange(6, 2)],
    [tempMac substringWithRange:NSMakeRange(8, 2)],
    [tempMac substringWithRange:NSMakeRange(10, 2)]];
    
    NSString *voltage = [NSString stringWithFormat:@"%.3f",([MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(14, 4)] * 0.001)];
    BOOL lowBattery = [[content substringWithRange:NSMakeRange(18, 2)] isEqualToString:@"01"];
    NSInteger chargeStatus = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(20, 2)];
    NSString *battery = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(22, 2)];
    BOOL needPassword = [[content substringWithRange:NSMakeRange(24, 2)] isEqualToString:@"01"];
    NSInteger workMode = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(26, 2)];
    NSInteger auxFunction = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(28, 2)];
    NSString *devEUI = [[content substringWithRange:NSMakeRange(30, 16)] uppercaseString];
    
    //0X20:LW006-N硬件无独立GPS  0X30:LW006-N硬件有独立GPS
    NSInteger type = [MKBLEBaseSDKAdopter getDecimalWithHex:deviceType range:NSMakeRange(0, 2)];
    BOOL hardModule = (type == 0x30);
    NSNumber *txPower = (advDic[CBAdvertisementDataTxPowerLevelKey] ? advDic[CBAdvertisementDataTxPowerLevelKey] : @(0));
    
    [self logToLocal:[@"扫描到设备:" stringByAppendingString:content]];
    
    return @{
        @"rssi":rssi,
        @"peripheral":peripheral,
        @"deviceName":(advDic[CBAdvertisementDataLocalNameKey] ? advDic[CBAdvertisementDataLocalNameKey] : @""),
        @"deviceType":deviceType,
        @"txPower":txPower,
        @"hardModule":@(hardModule),
        @"needPassword":@(needPassword),
        @"macAddress":macAddress,
        @"voltage":voltage,
        @"battery":battery,
        @"lowBattery":@(lowBattery),
        @"chargeStatus":@(chargeStatus),
        @"workMode":@(workMode),
        @"auxFunction":@(auxFunction),
        @"devEUI":devEUI,
        @"protocolVersion":@(mk_sb_protocolVersion_v2),
        @"connectable":advDic[CBAdvertisementDataIsConnectable],
    };
}

/**
 根据广播UUID和deviceType判断设备使用的协议版本

 @param uuid 广播UUID
 @param deviceType 设备类型
 @return 协议版本
 */
- (mk_sb_protocolVersion)protocolVersionWithUUID:(CBUUID *)uuid deviceType:(NSString *)deviceType {
    //AA22为LW006-N，走V2协议
    if ([uuid isEqual:[CBUUID UUIDWithString:@"AA22"]]) {
        return mk_sb_protocolVersion_v2;
    }
    if (!MKValidStr(deviceType) || deviceType.length != 2) {
        return mk_sb_protocolVersion_v1;
    }
    //0X20:LW006-N硬件无独立GPS  0X30:LW006-N硬件有独立GPS
    NSInteger type = [MKBLEBaseSDKAdopter getDecimalWithHex:deviceType range:NSMakeRange(0, 2)];
    if (type == 0x20 || type == 0x30) {
        return mk_sb_protocolVersion_v2;
    }
    return mk_sb_protocolVersion_v1;
}

- (void)operationFailedBlockWithMsg:(NSString *)message failedBlock:(void (^)(NSError *error))failedBlock {
    NSError *error = [[NSError alloc] initWithDomain:@"com.moko.MPCentralManager"
                                                code:-999
                                            userInfo:@{@"errorInfo":message}];
    MKBLEBase_main_safe(^{
        if (failedBlock) {
            failedBlock(error);
        }
    });
}

- (void)saveToLogData:(NSString *)string appToDevice:(BOOL)app {
    if (!MKValidStr(string)) {
        return;
    }
    NSString *fuction = (app ? @"App To Device" : @"Device To App");
    NSString *recordString = [NSString stringWithFormat:@"%@---->%@",fuction,string];
    [self logToLocal:recordString];
}

- (void)logToLocal:(NSString *)string {
    if (!MKValidStr(string)) {
        return;
    }
    [MKBLEBaseLogManager saveDataWithFileName:mk_sb_logName dataList:@[string]];
}

@end
