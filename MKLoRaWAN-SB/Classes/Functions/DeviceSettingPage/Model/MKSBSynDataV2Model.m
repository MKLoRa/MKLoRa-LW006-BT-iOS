//
//  MKSBSynDataV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Local Data Sync数据源
//

#import "MKSBSynDataV2Model.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKLoRaSyncDatabaseManager.h"

#import "MKSBV2Interface.h"
#import "MKSBV2Interface+MKSBConfig.h"
#import "MKSBCentralManager.h"

@interface MKSBSynDataV2Model ()<mk_sb_storageDataDelegate>

@property (nonatomic, copy)void (^receiveHandler)(NSString *content);

@property (nonatomic, strong)NSDateFormatter *formatter;

@end

@implementation MKSBSynDataV2Model

#pragma mark - MKLoRaSynDataPageProtocol
- (void)readNumberOfDaysStoredData:(NSInteger)days
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKSBV2Interface sb_v2_readNumberOfDaysStoredData:days sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)pauseSendLocalData:(BOOL)pause
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKSBV2Interface sb_v2_pauseSendLocalData:pause sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)clearAllDatasWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKSBV2Interface sb_v2_clearAllDatasWithSucBlock:sucBlock failedBlock:failedBlock];
}

- (void)startReceiveStorageDataWithHandler:(void (^)(NSString * _Nonnull content))handler {
    self.receiveHandler = handler;
    [[MKSBCentralManager shared] notifyStorageData:YES];
    [MKSBCentralManager shared].dataDelegate = self;
}

- (void)stopReceiveStorageData {
    [[MKSBCentralManager shared] notifyStorageData:NO];
}

- (void)keepAlive {
    [MKSBV2Interface sb_v2_readThreeAxisWakeupConditionsWithSucBlock:^(id  _Nonnull returnData) {
        
    } failedBlock:^(NSError * _Nonnull error) {
        
    }];
}

- (NSDictionary *)parseSynDataSummary:(NSString *)content {
    if (content.length < 16) {
        //长度不足的异常包，直接丢弃解析
        return @{
            @"dataNumber": @(1),
            @"totalSum": @"",
        };
    }
    NSInteger number = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(10, 2)];
    //结束帧固定为8字节：ED 02 00 01 LEN + 0X00 + 总条数(2字节)
    //只有结构完整且条数为0的帧才按结束帧处理，避免空包/异常包把Count重置为0
    BOOL isSummaryFrame = (number == 0
                           && content.length == 16
                           && [[content substringToIndex:4].lowercaseString isEqualToString:@"ed02"]);
    if (!isSummaryFrame) {
        return @{
            @"dataNumber": @(number == 0 ? 1 : number),
            @"totalSum": @"",
        };
    }
    NSString *totalSum = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(12, 4)];
    return @{
        @"dataNumber": @(0),
        @"totalSum": SafeStr(totalSum),
    };
}

- (NSArray<NSDictionary *> *)parseSynDataContent:(NSString *)content {
    if (content.length <= 12) {
        return @[];
    }
    content = [content substringFromIndex:12];
    
    NSInteger index = 0;
    NSMutableArray *dataList = [NSMutableArray array];
    NSString *date = [self.formatter stringFromDate:[NSDate date]];
    for (NSInteger i = 0; i < content.length; i ++) {
        if (index >= content.length) {
            break;
        }
        NSInteger subLen = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(index, 2)];
        index += 2;
        if (subLen <= 0 || content.length < (index + subLen * 2)) {
            break;
        }
        NSString *subContent = [content substringWithRange:NSMakeRange(index, subLen * 2)];
        index += subLen * 2;
        NSDictionary *dic = @{
            @"date":date,
            @"rawData":subContent,
        };
        [dataList addObject:dic];
    }
    return dataList;
}

#pragma mark - 本地缓存
- (void)readLocalDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaSyncDatabaseManager readDataListWithDatabaseName:@"LoRaWANMTDB"
                                                  tableName:@"LoRaWANMTTable"
                                                   sucBlock:sucBlock
                                                failedBlock:failedBlock];
}

- (BOOL)clearLocalData {
    return [MKLoRaSyncDatabaseManager clearDataTableWithDatabaseName:@"LoRaWANMTDB"
                                                           tableName:@"LoRaWANMTTable"];
}

- (void)saveLocalDataList:(NSArray<NSDictionary *> *)dataList
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKLoRaSyncDatabaseManager insertDataList:dataList
                                 databaseName:@"LoRaWANMTDB"
                                    tableName:@"LoRaWANMTTable"
                                     sucBlock:sucBlock
                                  failedBlock:failedBlock];
}

#pragma mark - 页面配置
- (NSString *)synDataPageTitle {
    return @"Local Data Sync";
}

- (NSString *)synDataPageExportFileName {
    return @"LoRaWAN-SB Data.txt";
}

- (NSString *)synDataPageDaysKey {
    return @"sb_readRecordDataDayNumKey";
}

- (NSString *)synDataPageTotalSumKey {
    return @"sb_recordDataTotalSumKey";
}

- (BOOL)synDataPageShowMacAddress {
    return NO;
}

- (BOOL)synDataPageShowRSSI {
    return NO;
}

- (BOOL)synDataPageShowDeviceType {
    return NO;
}

- (BOOL)synDataPageExportDetail {
    return NO;
}

- (BOOL)synDataPagePauseOnBack {
    return YES;
}

- (UIImage *)synDataPageIcon:(MKLoRaSynDataPageIconType)type {
    switch (type) {
        case MKLoRaSynDataPageIconTypeSyncEnable:
            return LOADICON(@"MKLoRaWAN-SB", @"MKSBSynDataV2Model", @"sb_sync_enableIcon.png");
        case MKLoRaSynDataPageIconTypeSyncDisable:
            return LOADICON(@"MKLoRaWAN-SB", @"MKSBSynDataV2Model", @"sb_sync_disableIcon.png");
        case MKLoRaSynDataPageIconTypeDeleteEnable:
            return LOADICON(@"MKLoRaWAN-SB", @"MKSBSynDataV2Model", @"sb_delete_enableIcon.png");
        case MKLoRaSynDataPageIconTypeDeleteDisable:
            return LOADICON(@"MKLoRaWAN-SB", @"MKSBSynDataV2Model", @"sb_delete_disableIcon.png");
        case MKLoRaSynDataPageIconTypeExportEnable:
            return LOADICON(@"MKLoRaWAN-SB", @"MKSBSynDataV2Model", @"sb_export_enableIcon.png");
        case MKLoRaSynDataPageIconTypeExportDisable:
            return LOADICON(@"MKLoRaWAN-SB", @"MKSBSynDataV2Model", @"sb_export_disableIcon.png");
        default:
            return nil;
    }
}

#pragma mark - mk_sb_storageDataDelegate
- (void)mk_sb_receiveStorageData:(NSString *)content {
    if (self.receiveHandler) {
        self.receiveHandler(content);
    }
}

#pragma mark - getter
- (NSDateFormatter *)formatter {
    if (!_formatter) {
        _formatter = [[NSDateFormatter alloc] init];
        _formatter.dateFormat = @"YYYY/MM/dd hh:mm:ss";
    }
    return _formatter;
}

@end
