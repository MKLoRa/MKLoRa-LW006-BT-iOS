//
//  MKSBV2TaskAdopter.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3，CMD占2字节
//
//  帧格式: HEAD(0xED) + FLAG(00读/01写/02通知) + CMD(2字节) + LEN + DATA
//

#import "MKSBV2TaskAdopter.h"

#import <CoreBluetooth/CoreBluetooth.h>

#import "MKBLEBaseSDKAdopter.h"
#import "MKBLEBaseSDKDefines.h"

#import "MKSBOperationID.h"

@implementation MKSBV2TaskAdopter

+ (NSDictionary *)parseReadDataWithCharacteristic:(CBCharacteristic *)characteristic {
    NSData *readData = characteristic.value;
    NSLog(@"+++++V2+++%@-----%@",characteristic.UUID.UUIDString,readData);
    if (!MKValidData(readData) || readData.length == 0) {
        return @{};
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
        //产品型号
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"modeID":(tempString ? tempString : @"")}
                                  operationID:mk_sb_v2_taskReadDeviceModelOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
        //固件版本
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"firmware":(tempString ? tempString : @"")}
                                  operationID:mk_sb_v2_taskReadFirmwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
        //硬件版本
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"hardware":(tempString ? tempString : @"")}
                                  operationID:mk_sb_v2_taskReadHardwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
        //软件版本
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"software":(tempString ? tempString : @"")}
                                  operationID:mk_sb_v2_taskReadSoftwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
        //厂商信息
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"manufacturer":(tempString ? tempString : @"")}
                                  operationID:mk_sb_v2_taskReadManufacturerOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        //密码验证: ed 01 CMD(2字节) 01 01
        NSString *content = [MKBLEBaseSDKAdopter hexStringFromData:readData];
        NSString *state = @"";
        if (content.length >= 12) {
            state = [content substringWithRange:NSMakeRange(10, 2)];
        }
        return [self dataParserGetDataSuccess:@{@"state":state} operationID:mk_sb_v2_connectPasswordOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
        return [self parseCustomData:readData];
    }
    return @{};
}

+ (NSDictionary *)parseWriteDataWithCharacteristic:(CBCharacteristic *)characteristic {
    return @{};
}

#pragma mark - 数据解析

+ (NSDictionary *)parseCustomData:(NSData *)readData {
    NSString *readString = [MKBLEBaseSDKAdopter hexStringFromData:readData];
    if (readString.length < 10 || ![readString hasPrefix:@"ed"]) {
        return @{};
    }
    NSInteger dataLen = [MKBLEBaseSDKAdopter getDecimalWithHex:readString range:NSMakeRange(8, 2)];
    if (readData.length != dataLen + 5) {
        return @{};
    }
    NSString *flag = [readString substringWithRange:NSMakeRange(2, 2)];
    NSString *cmd = [readString substringWithRange:NSMakeRange(4, 4)];
    NSString *content = [readString substringWithRange:NSMakeRange(10, dataLen * 2)];
    if ([flag isEqualToString:@"00"]) {
        //读取
        return [self parseCustomReadData:content cmd:cmd];
    }
    if ([flag isEqualToString:@"01"]) {
        //配置
        return [self parseCustomConfigData:content cmd:cmd];
    }
    return @{};
}

+ (NSDictionary *)parseCustomReadData:(NSString *)content cmd:(NSString *)cmd {
    NSDictionary *resultDic = @{};
    mk_sb_taskOperationID operationID = mk_sb_defaultTaskOperationID;
    
    if ([cmd isEqualToString:@"0011"]) {
        //产品固件版本
        resultDic = @{@"firmware":[self stringWithHex:content]};
        operationID = mk_sb_v2_taskReadFirmwareOperation;
    }else if ([cmd isEqualToString:@"0012"]) {
        //产品硬件版本
        resultDic = @{@"hardware":[self stringWithHex:content]};
        operationID = mk_sb_v2_taskReadHardwareOperation;
    }else if ([cmd isEqualToString:@"0013"]) {
        //产品需求版本
        resultDic = @{@"software":[self stringWithHex:content]};
        operationID = mk_sb_v2_taskReadSoftwareOperation;
    }else if ([cmd isEqualToString:@"0014"]) {
        //产品型号
        resultDic = @{@"modeID":[self stringWithHex:content]};
        operationID = mk_sb_v2_taskReadDeviceModelOperation;
    }else if ([cmd isEqualToString:@"0015"]) {
        //芯片MAC
        if (content.length < 12) {
            return @{};
        }
        NSString *macAddress = [NSString stringWithFormat:@"%@:%@:%@:%@:%@:%@",
                                [content substringWithRange:NSMakeRange(0, 2)],
                                [content substringWithRange:NSMakeRange(2, 2)],
                                [content substringWithRange:NSMakeRange(4, 2)],
                                [content substringWithRange:NSMakeRange(6, 2)],
                                [content substringWithRange:NSMakeRange(8, 2)],
                                [content substringWithRange:NSMakeRange(10, 2)]];
        resultDic = @{@"macAddress":[macAddress uppercaseString]};
        operationID = mk_sb_v2_taskReadMacAddressOperation;
    }else if ([cmd isEqualToString:@"0016"]) {
        //马达异常状态
        resultDic = @{@"status":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotorStatusOperation;
    }else if ([cmd isEqualToString:@"0018"]) {
        //LR1110版本信息
        resultDic = @{
            @"firmware":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)],
            @"hardware":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 2)],
            @"type":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(6, 2)],
        };
        operationID = mk_sb_v2_taskReadLR1110VersionOperation;
    }else if ([cmd isEqualToString:@"0019"]) {
        //硬件GPS型号
        resultDic = @{@"gpsModel":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGPSModelOperation;
    }else if ([cmd isEqualToString:@"0020"]) {
        //系统时间
        resultDic = @{@"timestamp":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadDeviceTimeOperation;
    }else if ([cmd isEqualToString:@"0021"]) {
        //时区
        resultDic = @{@"timeZone":[MKBLEBaseSDKAdopter signedHexTurnString:content]};
        operationID = mk_sb_v2_taskReadTimeZoneOperation;
    }else if ([cmd isEqualToString:@"0022"]) {
        //设备心跳间隔
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadHeartbeatIntervalOperation;
    }else if ([cmd isEqualToString:@"0023"]) {
        //指示灯开关
        NSMutableArray *statusList = [NSMutableArray array];
        for (NSInteger i = 0; i + 1 < content.length; i += 2) {
            NSString *value = [content substringWithRange:NSMakeRange(i, 2)];
            [statusList addObject:@([value isEqualToString:@"01"])];
        }
        resultDic = @{@"statusList":statusList};
        operationID = mk_sb_v2_taskReadIndicatorSettingsOperation;
    }else if ([cmd isEqualToString:@"0025"]) {
        //按键关机开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadOffByButtonOperation;
    }else if ([cmd isEqualToString:@"0026"]) {
        //关机信息包开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadShutdownPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"0028"]) {
        //三轴唤醒条件
        resultDic = @{
            @"threshold":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 2)],
            @"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadThreeAxisWakeupConditionsOperation;
    }else if ([cmd isEqualToString:@"0029"]) {
        //运动检测判断
        resultDic = @{
            @"threshold":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 2)],
            @"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadThreeAxisMotionParametersOperation;
    }else if ([cmd isEqualToString:@"0040"]) {
        //电池电压,单位mV
        resultDic = @{@"voltage":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadBatteryVoltageOperation;
    }else if ([cmd isEqualToString:@"0041"]) {
        //产测状态
        resultDic = @{@"status":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadFactoryTestStatusOperation;
    }else if ([cmd isEqualToString:@"0042"]) {
        //自检状态
        resultDic = @{@"status":content};
        operationID = mk_sb_v2_taskReadSelftestStatusOperation;
    }else if ([cmd isEqualToString:@"0104"]) {
        //低电百分比
        resultDic = @{@"prompt":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerPromptOperation;
    }else if ([cmd isEqualToString:@"0106"]) {
        //低电信息包开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadLowPowerPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"0108"]) {
        //充电自动开机开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadAutoPowerOnOperation;
    }else if ([cmd isEqualToString:@"0200"]) {
        //蓝牙登陆密码开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadConnectationNeedPasswordOperation;
    }else if ([cmd isEqualToString:@"0201"]) {
        //蓝牙连接密码
        resultDic = @{@"password":[self stringWithHex:content]};
        operationID = mk_sb_v2_taskReadPasswordOperation;
    }else if ([cmd isEqualToString:@"0202"]) {
        //蓝牙广播超时时间
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadBroadcastTimeoutOperation;
    }else if ([cmd isEqualToString:@"0203"]) {
        //Beacon模式开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadBeaconModeOperation;
    }else if ([cmd isEqualToString:@"0204"]) {
        //广播间隔
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAdvIntervalOperation;
    }else if ([cmd isEqualToString:@"0205"]) {
        //蓝牙TX Power
        resultDic = @{@"txPower":[MKBLEBaseSDKAdopter signedHexTurnString:content]};
        operationID = mk_sb_v2_taskReadTxPowerOperation;
    }else if ([cmd isEqualToString:@"0206"]) {
        //广播名称
        resultDic = @{@"deviceName":[self stringWithHex:content]};
        operationID = mk_sb_v2_taskReadDeviceNameOperation;
    }else if ([cmd isEqualToString:@"0300"]) {
        //工作模式
        resultDic = @{@"mode":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadWorkModeOperation;
    }else if ([cmd isEqualToString:@"0310"]) {
        //待机模式定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadStandbyModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0320"]) {
        //定期模式定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadPeriodicModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0321"]) {
        //定期模式上报间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadPeriodicModeReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0330"]) {
        //定时模式定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadTimingModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0331"]) {
        //定时模式时间点，每个时间点2字节，单位为分钟，1440表示24:00:00
        NSMutableArray *pointList = [NSMutableArray array];
        for (NSInteger i = 0; i + 3 < content.length; i += 4) {
            [pointList addObject:@([MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(i, 4)])];
        }
        resultDic = @{@"pointList":pointList};
        operationID = mk_sb_v2_taskReadTimingModeTimePointOperation;
    }else if ([cmd isEqualToString:@"0340"]) {
        //运动模式-运动开始事件信息开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeStartEventOperation;
    }else if ([cmd isEqualToString:@"0341"]) {
        //运动模式-运动开始定位开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeFixOnStartOperation;
    }else if ([cmd isEqualToString:@"0342"]) {
        //运动模式-运动开始定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModePosStrategyOnStartOperation;
    }else if ([cmd isEqualToString:@"0343"]) {
        //运动模式-运动开始定位次数
        resultDic = @{@"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModeNumberOfFixOnStartOperation;
    }else if ([cmd isEqualToString:@"0350"]) {
        //运动模式-运动中事件信息开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeTripEventOperation;
    }else if ([cmd isEqualToString:@"0351"]) {
        //运动模式-运动中定位开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeFixInTripOperation;
    }else if ([cmd isEqualToString:@"0352"]) {
        //运动模式-运动中定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModePosStrategyInTripOperation;
    }else if ([cmd isEqualToString:@"0353"]) {
        //运动模式-运动中定位间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModeReportIntervalInTripOperation;
    }else if ([cmd isEqualToString:@"0360"]) {
        //运动模式-运动结束事件信息开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeEndEventOperation;
    }else if ([cmd isEqualToString:@"0361"]) {
        //运动模式-运动结束定位开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeFixOnEndOperation;
    }else if ([cmd isEqualToString:@"0362"]) {
        //运动模式-运动结束定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModePosStrategyOnEndOperation;
    }else if ([cmd isEqualToString:@"0363"]) {
        //运动模式-运动结束定位间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModeReportIntervalOnEndOperation;
    }else if ([cmd isEqualToString:@"0364"]) {
        //运动模式-运动结束定位次数
        resultDic = @{@"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModeNumberOfFixOnEndOperation;
    }else if ([cmd isEqualToString:@"0365"]) {
        //运动模式-运动结束判断时间，单位10S
        resultDic = @{@"time":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModeTripEndTimeoutOperation;
    }else if ([cmd isEqualToString:@"0370"]) {
        //运动模式-静止定位开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadMotionModeFixOnStationaryOperation;
    }else if ([cmd isEqualToString:@"0371"]) {
        //运动模式-静止状态定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModePosStrategyOnStationaryOperation;
    }else if ([cmd isEqualToString:@"0372"]) {
        //运动模式-静止状态上报间隔，单位min
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadMotionModeReportIntervalOnStationaryOperation;
    }else if ([cmd isEqualToString:@"0600"]) {
        //下行请求定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadDownlinkPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0660"]) {
        //报警类型选择
        resultDic = @{@"type":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlarmTypeOperation;
    }else if ([cmd isEqualToString:@"0670"]) {
        //ManDown功能开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadManDownStatusOperation;
    }else if ([cmd isEqualToString:@"0671"]) {
        //ManDown检测超时时间
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadManDownTimeoutOperation;
    }else if ([cmd isEqualToString:@"0672"]) {
        //ManDown定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadManDownPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0673"]) {
        //ManDown定位上报间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadManDownReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0674"]) {
        //ManDown开始事件开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadManDownStartEventOperation;
    }else if ([cmd isEqualToString:@"0675"]) {
        //ManDown结束事件开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadManDownEndEventOperation;
    }else if ([cmd isEqualToString:@"0680"]) {
        //Alert报警触发按键
        resultDic = @{@"mode":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertTriggerModeOperation;
    }else if ([cmd isEqualToString:@"0681"]) {
        //Alert退出报警按键时长
        resultDic = @{@"exitTime":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertExitTimeOperation;
    }else if ([cmd isEqualToString:@"0682"]) {
        //Alert报警定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0684"]) {
        //Alert报警开始事件通知
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadAlertStartEventOperation;
    }else if ([cmd isEqualToString:@"0685"]) {
        //Alert报警结束事件通知，协议文档标注长度为2字节，按非0即开启处理
        resultDic = @{@"isOn":@([MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)] != 0)};
        operationID = mk_sb_v2_taskReadAlertEndEventOperation;
    }else if ([cmd isEqualToString:@"0690"]) {
        //SOS报警触发按键
        resultDic = @{@"mode":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosTriggerModeOperation;
    }else if ([cmd isEqualToString:@"0691"]) {
        //SOS按键退出时长
        resultDic = @{@"exitTime":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosExitTimeOperation;
    }else if ([cmd isEqualToString:@"0692"]) {
        //SOS报警定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0693"]) {
        //SOS持续定位上报间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0694"]) {
        //SOS报警开始事件通知
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadSosStartEventOperation;
    }else if ([cmd isEqualToString:@"0695"]) {
        //SOS报警结束事件通知，协议文档标注长度为2字节，按非0即开启处理
        resultDic = @{@"isOn":@([MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)] != 0)};
        operationID = mk_sb_v2_taskReadSosEndEventOperation;
    }else if ([cmd isEqualToString:@"0800"]) {
        //离线定位开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadOfflineFixStatusOperation;
    }else if ([cmd isEqualToString:@"0801"]) {
        //GPS极限上传开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadLCGpsExtrmeModeStatusOperation;
    }else if ([cmd isEqualToString:@"0808"]) {
        //室外蓝牙定位上报间隔，单位min
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadOutdoorBLEReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0809"]) {
        //室外GPS定位上报间隔，单位min
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadOutdoorGPSReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0810"]) {
        //WIFI定位机制
        resultDic = @{@"mechanism":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadWifiFixMechanismOperation;
    }else if ([cmd isEqualToString:@"0811"]) {
        //WIFI扫描超时时间，单位s
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadWifiPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0812"]) {
        //WIFI定位成功BSSID数量
        resultDic = @{@"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadWifiNumberOfBSSIDOperation;
    }else if ([cmd isEqualToString:@"0813"]) {
        //WIFI定位数据格式
        resultDic = @{@"dataType":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadWifiDataTypeOperation;
    }else if ([cmd isEqualToString:@"0400"]) {
        //PHY过滤规则
        resultDic = @{@"phyType":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadScanningPHYTypeOperation;
    }else if ([cmd isEqualToString:@"0401"]) {
        //RSSI过滤规则
        resultDic = @{@"rssi":[NSString stringWithFormat:@"%ld",(long)[[MKBLEBaseSDKAdopter signedHexTurnString:content] integerValue]]};
        operationID = mk_sb_v2_taskReadRssiFilterValueOperation;
    }else if ([cmd isEqualToString:@"0402"]) {
        //广播内容过滤逻辑
        resultDic = @{@"relationship":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"0820"]) {
        //蓝牙定位机制
        resultDic = @{@"priority":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadBluetoothFixMechanismOperation;
    }else if ([cmd isEqualToString:@"0821"]) {
        //蓝牙定位超时时间，单位s
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadBlePositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0822"]) {
        //蓝牙定位成功MAC数量
        resultDic = @{@"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadBlePositioningNumberOfMacOperation;
    }else if ([cmd isEqualToString:@"0831"]) {
        //GPS_L76K定位PDOP，单位0.1
        resultDic = @{@"pdop":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLCPDOPOperation;
    }else if ([cmd isEqualToString:@"0843"]) {
        //GPS_L76K粗定位超时时长，单位s
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLCPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0860"]) {
        //GPS_LR1110定位数据格式
        resultDic = @{@"dataType":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLRGPSDataTypeOperation;
    }else if ([cmd isEqualToString:@"0861"]) {
        //GPS_LR1110定位超时时间，单位s
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLRPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0862"]) {
        //GPS_LR1110定位搜星数量
        resultDic = @{@"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLRStatelliteThresholdOperation;
    }else if ([cmd isEqualToString:@"0863"]) {
        //GPS_LR1110定位星座
        resultDic = @{@"type":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLRPositioningSystemOperation;
    }else if ([cmd isEqualToString:@"0864"]) {
        //GPS_LR1110定位方式选择，0:辅助定位 1:自动扫描定位
        resultDic = @{@"isOn":@([content isEqualToString:@"00"])};
        operationID = mk_sb_v2_taskReadLRAutonomousAidingOperation;
    }else if ([cmd isEqualToString:@"0865"]) {
        //GPS_LR1110辅助定位经纬度
        if (content.length < 16) {
            return @{};
        }
        NSNumber *latitude = [MKBLEBaseSDKAdopter signedHexTurnString:[content substringWithRange:NSMakeRange(0, 8)]];
        NSNumber *longitude = [MKBLEBaseSDKAdopter signedHexTurnString:[content substringWithRange:NSMakeRange(8, 8)]];
        resultDic = @{
            @"latitude":[NSString stringWithFormat:@"%@",latitude],
            @"longitude":[NSString stringWithFormat:@"%@",longitude]
        };
        operationID = mk_sb_v2_taskReadLRLatitudeLongitudeOperation;
    }else if ([cmd isEqualToString:@"0866"]) {
        //星历更新事件开关
        if (content.length < 4) {
            return @{};
        }
        BOOL start = [[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"];
        BOOL end = [[content substringWithRange:NSMakeRange(2, 2)] isEqualToString:@"01"];
        resultDic = @{
            @"start":@(start),
            @"end":@(end)
        };
        operationID = mk_sb_v2_taskReadLRNotifyOnEphemerisStatusOperation;
    }else if ([cmd isEqualToString:@"0380"]) {
        //定时+定期模式定位策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadTimeSegmentedModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0381"]) {
        //定时+定期模式时间段，每组8字节：起始时间(2)+结束时间(2)+上报间隔(4)
        NSMutableArray *periodList = [NSMutableArray array];
        for (NSInteger i = 0; i + 15 < content.length; i += 16) {
            NSString *startHex = [content substringWithRange:NSMakeRange(i, 4)];
            NSString *endHex = [content substringWithRange:NSMakeRange(i + 4, 4)];
            NSString *intervalHex = [content substringWithRange:NSMakeRange(i + 8, 8)];
            [periodList addObject:@{
                @"start":[MKBLEBaseSDKAdopter getDecimalStringWithHex:startHex range:NSMakeRange(0, 4)],
                @"end":[MKBLEBaseSDKAdopter getDecimalStringWithHex:endHex range:NSMakeRange(0, 4)],
                @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:intervalHex range:NSMakeRange(0, 8)],
            }];
        }
        resultDic = @{@"periodList":periodList};
        operationID = mk_sb_v2_taskReadTimeSegmentedModeTimePeriodOperation;
    }else if ([cmd isEqualToString:@"0500"]) {
        //Lorawan网络状态
        resultDic = @{@"status":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanNetworkStatusOperation;
    }else if ([cmd isEqualToString:@"0501"]) {
        //Lorawan频段
        resultDic = @{@"region":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanRegionOperation;
    }else if ([cmd isEqualToString:@"0502"]) {
        //Lorawan入网类型，1:ABP 2:OTAA
        resultDic = @{@"modem":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanModemOperation;
    }else if ([cmd isEqualToString:@"0503"]) {
        //DEVEUI
        resultDic = @{@"devEUI":[content uppercaseString]};
        operationID = mk_sb_v2_taskReadLorawanDEVEUIOperation;
    }else if ([cmd isEqualToString:@"0504"]) {
        //APPEUI
        resultDic = @{@"appEUI":[content uppercaseString]};
        operationID = mk_sb_v2_taskReadLorawanAPPEUIOperation;
    }else if ([cmd isEqualToString:@"0505"]) {
        //APPKEY
        resultDic = @{@"appKey":[content uppercaseString]};
        operationID = mk_sb_v2_taskReadLorawanAPPKEYOperation;
    }else if ([cmd isEqualToString:@"0506"]) {
        //DEVADDR
        resultDic = @{@"devAddr":[content uppercaseString]};
        operationID = mk_sb_v2_taskReadLorawanDEVADDROperation;
    }else if ([cmd isEqualToString:@"0507"]) {
        //APPSKEY
        resultDic = @{@"appSkey":[content uppercaseString]};
        operationID = mk_sb_v2_taskReadLorawanAPPSKEYOperation;
    }else if ([cmd isEqualToString:@"0508"]) {
        //NWKSKEY
        resultDic = @{@"nwkSkey":[content uppercaseString]};
        operationID = mk_sb_v2_taskReadLorawanNWKSKEYOperation;
    }else if ([cmd isEqualToString:@"050A"]) {
        //ADR_ACK_LIMIT
        resultDic = @{@"value":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanADRACKLimitOperation;
    }else if ([cmd isEqualToString:@"050B"]) {
        //ADR_ACK_DELAY
        resultDic = @{@"value":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanADRACKDelayOperation;
    }else if ([cmd isEqualToString:@"050C"]) {
        //DevNonce
        resultDic = @{@"value":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanDevNonceOperation;
    }else if ([cmd isEqualToString:@"0520"]) {
        //CH，第一字节为低值，第二字节为高值
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"CHL":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 2)],
            @"CHH":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadLorawanCHOperation;
    }else if ([cmd isEqualToString:@"0521"]) {
        //入网DR
        resultDic = @{@"DR":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanJoinDROperation;
    }else if ([cmd isEqualToString:@"0522"]) {
        //数据发送策略：ADR开关、发送次数、DR范围
        if (content.length < 8) {
            return @{};
        }
        resultDic = @{
            @"isOn":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"transmissions":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
            @"DRL":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 2)],
            @"DRH":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(6, 2)],
        };
        operationID = mk_sb_v2_taskReadLorawanUplinkStrategyOperation;
    }else if ([cmd isEqualToString:@"0523"]) {
        //dutycycle
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadLorawanDutyCycleOperation;
    }else if ([cmd isEqualToString:@"0540"]) {
        //devtime间隔，单位小时
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanTimeSyncIntervalOperation;
    }else if ([cmd isEqualToString:@"0541"]) {
        //linkcheck间隔，单位小时
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLorawanNetworkCheckIntervalOperation;
    }else if ([self payloadConfigOperationIDWithCmd:cmd] != mk_sb_defaultTaskOperationID) {
        //上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = [self payloadConfigOperationIDWithCmd:cmd];
    }else if ([cmd isEqualToString:@"0701"]) {
        //网关策略选择
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayStrategyOperation;
    }else if ([cmd isEqualToString:@"0702"]) {
        //网关重复数据过滤规则
        resultDic = @{@"filter":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayDuplicateFilterOperation;
    }else if ([cmd isEqualToString:@"0703"]) {
        //扫描数据保留策略
        resultDic = @{@"strategy":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayRetainStrategyOperation;
    }else if ([cmd isEqualToString:@"0704"]) {
        //扫描数据最大上报长度
        resultDic = @{@"length":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayMaxReportLengthOperation;
    }else if ([cmd isEqualToString:@"0705"]) {
        //BXP设备可单独上报广播包
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadGatewayBXPSeparateReportOperation;
    }else if ([cmd isEqualToString:@"0710"]) {
        //定时扫描&立即上报-扫描时长
        resultDic = @{@"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayTimingScanDurationOperation;
    }else if ([cmd isEqualToString:@"0711"]) {
        //定时扫描&立即上报-定时扫描时间点
        resultDic = @{@"pointList":[self timePointListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayTimingScanTimePointOperation;
    }else if ([cmd isEqualToString:@"0718"]) {
        //定期扫描&立即上报-扫描参数
        if (content.length < 8) {
            return @{};
        }
        resultDic = @{
            @"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)],
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)],
        };
        operationID = mk_sb_v2_taskReadGatewayPeriodicScanParamsOperation;
    }else if ([cmd isEqualToString:@"0720"]) {
        //扫描常开&定期上报-上报间隔
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayScanAlwaysReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0728"]) {
        //定期扫描&定期上报-扫描参数
        if (content.length < 12) {
            return @{};
        }
        resultDic = @{
            @"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)],
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)],
            @"reportInterval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(8, 4)],
        };
        operationID = mk_sb_v2_taskReadGatewayPeriodicScanReportParamsOperation;
    }else if ([cmd isEqualToString:@"0730"]) {
        //扫描常开&定时上报-定时上报时间点
        resultDic = @{@"pointList":[self timePointListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayScanAlwaysReportTimePointOperation;
    }else if ([cmd isEqualToString:@"0738"]) {
        //定时扫描&定时上报-扫描时长
        resultDic = @{@"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayTimingScanReportDurationOperation;
    }else if ([cmd isEqualToString:@"0739"]) {
        //定时扫描&定时上报-定时扫描时间点
        resultDic = @{@"pointList":[self timePointListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayTimingScanReportScanPointOperation;
    }else if ([cmd isEqualToString:@"073A"]) {
        //定时扫描&定时上报-定时上报时间点
        resultDic = @{@"pointList":[self timePointListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayTimingScanReportReportPointOperation;
    }else if ([cmd isEqualToString:@"0740"]) {
        //定期扫描&定时上报-扫描参数
        if (content.length < 8) {
            return @{};
        }
        resultDic = @{
            @"duration":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)],
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)],
        };
        operationID = mk_sb_v2_taskReadGatewayPeriodicScanReportScanParamsOperation;
    }else if ([cmd isEqualToString:@"0741"]) {
        //定期扫描&定时上报-定时上报时间点
        resultDic = @{@"pointList":[self timePointListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayPeriodicScanReportReportPointOperation;
    }else if ([cmd isEqualToString:@"0B01"]) {
        //网关RSSI过滤规则
        resultDic = @{@"rssi":[MKBLEBaseSDKAdopter signedHexTurnString:content]};
        operationID = mk_sb_v2_taskReadGatewayRssiFilterOperation;
    }else if ([cmd isEqualToString:@"0B02"]) {
        //网关广播内容过滤逻辑
        resultDic = @{@"relationship":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGatewayFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"0B03"]) {
        //网关设备类型过滤开关，14字节开关
        NSMutableArray *statusList = [NSMutableArray array];
        for (NSInteger i = 0; i + 1 < content.length; i += 2) {
            NSString *value = [content substringWithRange:NSMakeRange(i, 2)];
            [statusList addObject:@([value isEqualToString:@"01"])];
        }
        resultDic = @{@"statusList":statusList};
        operationID = mk_sb_v2_taskReadGatewayDeviceTypeFilterOperation;
    }else if ([self gatewayContentOperationIDWithCmd:cmd] != mk_sb_defaultTaskOperationID) {
        //网关各类型上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = [self gatewayContentOperationIDWithCmd:cmd];
    }
    return [self dataParserGetDataSuccess:resultDic operationID:operationID];
}

+ (NSDictionary *)parseCustomConfigData:(NSString *)content cmd:(NSString *)cmd {
    BOOL success = [content isEqualToString:@"01"];
    mk_sb_taskOperationID operationID = mk_sb_defaultTaskOperationID;
    if ([cmd isEqualToString:@"0000"]) {
        operationID = mk_sb_v2_taskPowerOffOperation;
    }else if ([cmd isEqualToString:@"0001"]) {
        operationID = mk_sb_v2_taskRestartDeviceOperation;
    }else if ([cmd isEqualToString:@"0002"]) {
        operationID = mk_sb_v2_taskFactoryResetOperation;
    }else if ([cmd isEqualToString:@"0017"]) {
        operationID = mk_sb_v2_taskClearMotorStatusOperation;
    }else if ([cmd isEqualToString:@"0020"]) {
        operationID = mk_sb_v2_taskConfigDeviceTimeOperation;
    }else if ([cmd isEqualToString:@"0021"]) {
        operationID = mk_sb_v2_taskConfigTimeZoneOperation;
    }else if ([cmd isEqualToString:@"0022"]) {
        operationID = mk_sb_v2_taskConfigHeartbeatIntervalOperation;
    }else if ([cmd isEqualToString:@"0023"]) {
        operationID = mk_sb_v2_taskConfigIndicatorSettingsOperation;
    }else if ([cmd isEqualToString:@"0025"]) {
        operationID = mk_sb_v2_taskConfigOffByButtonOperation;
    }else if ([cmd isEqualToString:@"0026"]) {
        operationID = mk_sb_v2_taskConfigShutdownPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"0028"]) {
        operationID = mk_sb_v2_taskConfigThreeAxisWakeupConditionsOperation;
    }else if ([cmd isEqualToString:@"0029"]) {
        operationID = mk_sb_v2_taskConfigThreeAxisMotionParametersOperation;
    }else if ([cmd isEqualToString:@"0100"]) {
        operationID = mk_sb_v2_taskBatteryResetOperation;
    }else if ([cmd isEqualToString:@"0104"]) {
        operationID = mk_sb_v2_taskConfigLowPowerPromptOperation;
    }else if ([cmd isEqualToString:@"0106"]) {
        operationID = mk_sb_v2_taskConfigLowPowerPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"0108"]) {
        operationID = mk_sb_v2_taskConfigAutoPowerOnOperation;
    }else if ([cmd isEqualToString:@"0200"]) {
        operationID = mk_sb_v2_taskConfigNeedPasswordOperation;
    }else if ([cmd isEqualToString:@"0201"]) {
        operationID = mk_sb_v2_taskConfigPasswordOperation;
    }else if ([cmd isEqualToString:@"0202"]) {
        operationID = mk_sb_v2_taskConfigBroadcastTimeoutOperation;
    }else if ([cmd isEqualToString:@"0203"]) {
        operationID = mk_sb_v2_taskConfigBeaconModeOperation;
    }else if ([cmd isEqualToString:@"0204"]) {
        operationID = mk_sb_v2_taskConfigAdvIntervalOperation;
    }else if ([cmd isEqualToString:@"0205"]) {
        operationID = mk_sb_v2_taskConfigTxPowerOperation;
    }else if ([cmd isEqualToString:@"0206"]) {
        operationID = mk_sb_v2_taskConfigDeviceNameOperation;
    }else if ([cmd isEqualToString:@"0300"]) {
        operationID = mk_sb_v2_taskConfigWorkModeOperation;
    }else if ([cmd isEqualToString:@"0310"]) {
        operationID = mk_sb_v2_taskConfigStandbyModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0320"]) {
        operationID = mk_sb_v2_taskConfigPeriodicModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0321"]) {
        operationID = mk_sb_v2_taskConfigPeriodicModeReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0330"]) {
        operationID = mk_sb_v2_taskConfigTimingModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0331"]) {
        operationID = mk_sb_v2_taskConfigTimingModeTimePointOperation;
    }else if ([cmd isEqualToString:@"0340"]) {
        operationID = mk_sb_v2_taskConfigMotionModeStartEventOperation;
    }else if ([cmd isEqualToString:@"0341"]) {
        operationID = mk_sb_v2_taskConfigMotionModeFixOnStartOperation;
    }else if ([cmd isEqualToString:@"0342"]) {
        operationID = mk_sb_v2_taskConfigMotionModePosStrategyOnStartOperation;
    }else if ([cmd isEqualToString:@"0343"]) {
        operationID = mk_sb_v2_taskConfigMotionModeNumberOfFixOnStartOperation;
    }else if ([cmd isEqualToString:@"0350"]) {
        operationID = mk_sb_v2_taskConfigMotionModeTripEventOperation;
    }else if ([cmd isEqualToString:@"0351"]) {
        operationID = mk_sb_v2_taskConfigMotionModeFixInTripOperation;
    }else if ([cmd isEqualToString:@"0352"]) {
        operationID = mk_sb_v2_taskConfigMotionModePosStrategyInTripOperation;
    }else if ([cmd isEqualToString:@"0353"]) {
        operationID = mk_sb_v2_taskConfigMotionModeReportIntervalInTripOperation;
    }else if ([cmd isEqualToString:@"0360"]) {
        operationID = mk_sb_v2_taskConfigMotionModeEndEventOperation;
    }else if ([cmd isEqualToString:@"0361"]) {
        operationID = mk_sb_v2_taskConfigMotionModeFixOnEndOperation;
    }else if ([cmd isEqualToString:@"0362"]) {
        operationID = mk_sb_v2_taskConfigMotionModePosStrategyOnEndOperation;
    }else if ([cmd isEqualToString:@"0363"]) {
        operationID = mk_sb_v2_taskConfigMotionModeReportIntervalOnEndOperation;
    }else if ([cmd isEqualToString:@"0364"]) {
        operationID = mk_sb_v2_taskConfigMotionModeNumberOfFixOnEndOperation;
    }else if ([cmd isEqualToString:@"0365"]) {
        operationID = mk_sb_v2_taskConfigMotionModeTripEndTimeoutOperation;
    }else if ([cmd isEqualToString:@"0370"]) {
        operationID = mk_sb_v2_taskConfigMotionModeFixOnStationaryOperation;
    }else if ([cmd isEqualToString:@"0371"]) {
        operationID = mk_sb_v2_taskConfigMotionModePosStrategyOnStationaryOperation;
    }else if ([cmd isEqualToString:@"0372"]) {
        operationID = mk_sb_v2_taskConfigMotionModeReportIntervalOnStationaryOperation;
    }else if ([cmd isEqualToString:@"0600"]) {
        operationID = mk_sb_v2_taskConfigDownlinkPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0660"]) {
        operationID = mk_sb_v2_taskConfigAlarmTypeOperation;
    }else if ([cmd isEqualToString:@"0670"]) {
        operationID = mk_sb_v2_taskConfigManDownStatusOperation;
    }else if ([cmd isEqualToString:@"0671"]) {
        operationID = mk_sb_v2_taskConfigManDownTimeoutOperation;
    }else if ([cmd isEqualToString:@"0672"]) {
        operationID = mk_sb_v2_taskConfigManDownPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0673"]) {
        operationID = mk_sb_v2_taskConfigManDownReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0674"]) {
        operationID = mk_sb_v2_taskConfigManDownStartEventOperation;
    }else if ([cmd isEqualToString:@"0675"]) {
        operationID = mk_sb_v2_taskConfigManDownEndEventOperation;
    }else if ([cmd isEqualToString:@"0680"]) {
        operationID = mk_sb_v2_taskConfigAlertTriggerModeOperation;
    }else if ([cmd isEqualToString:@"0681"]) {
        operationID = mk_sb_v2_taskConfigAlertExitTimeOperation;
    }else if ([cmd isEqualToString:@"0682"]) {
        operationID = mk_sb_v2_taskConfigAlertPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0684"]) {
        operationID = mk_sb_v2_taskConfigAlertStartEventOperation;
    }else if ([cmd isEqualToString:@"0685"]) {
        operationID = mk_sb_v2_taskConfigAlertEndEventOperation;
    }else if ([cmd isEqualToString:@"0690"]) {
        operationID = mk_sb_v2_taskConfigSosTriggerModeOperation;
    }else if ([cmd isEqualToString:@"0691"]) {
        operationID = mk_sb_v2_taskConfigSosExitTimeOperation;
    }else if ([cmd isEqualToString:@"0692"]) {
        operationID = mk_sb_v2_taskConfigSosPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0693"]) {
        operationID = mk_sb_v2_taskConfigSosReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0694"]) {
        operationID = mk_sb_v2_taskConfigSosStartEventOperation;
    }else if ([cmd isEqualToString:@"0695"]) {
        operationID = mk_sb_v2_taskConfigSosEndEventOperation;
    }else if ([cmd isEqualToString:@"0800"]) {
        operationID = mk_sb_v2_taskConfigOfflineFixStatusOperation;
    }else if ([cmd isEqualToString:@"0801"]) {
        operationID = mk_sb_v2_taskConfigLCGpsExtrmeModeStatusOperation;
    }else if ([cmd isEqualToString:@"0808"]) {
        operationID = mk_sb_v2_taskConfigOutdoorBLEReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0809"]) {
        operationID = mk_sb_v2_taskConfigOutdoorGPSReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0810"]) {
        operationID = mk_sb_v2_taskConfigWifiFixMechanismOperation;
    }else if ([cmd isEqualToString:@"0811"]) {
        operationID = mk_sb_v2_taskConfigWifiPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0812"]) {
        operationID = mk_sb_v2_taskConfigWifiNumberOfBSSIDOperation;
    }else if ([cmd isEqualToString:@"0813"]) {
        operationID = mk_sb_v2_taskConfigWifiDataTypeOperation;
    }else if ([cmd isEqualToString:@"0400"]) {
        operationID = mk_sb_v2_taskConfigScanningPHYTypeOperation;
    }else if ([cmd isEqualToString:@"0401"]) {
        operationID = mk_sb_v2_taskConfigRssiFilterValueOperation;
    }else if ([cmd isEqualToString:@"0402"]) {
        operationID = mk_sb_v2_taskConfigFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"0820"]) {
        operationID = mk_sb_v2_taskConfigBluetoothFixMechanismOperation;
    }else if ([cmd isEqualToString:@"0821"]) {
        operationID = mk_sb_v2_taskConfigBlePositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0822"]) {
        operationID = mk_sb_v2_taskConfigBlePositioningNumberOfMacOperation;
    }else if ([cmd isEqualToString:@"0831"]) {
        operationID = mk_sb_v2_taskConfigLCPDOPOperation;
    }else if ([cmd isEqualToString:@"0843"]) {
        operationID = mk_sb_v2_taskConfigLCPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0860"]) {
        operationID = mk_sb_v2_taskConfigLRGPSDataTypeOperation;
    }else if ([cmd isEqualToString:@"0861"]) {
        operationID = mk_sb_v2_taskConfigLRPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0862"]) {
        operationID = mk_sb_v2_taskConfigLRStatelliteThresholdOperation;
    }else if ([cmd isEqualToString:@"0863"]) {
        operationID = mk_sb_v2_taskConfigLRPositioningSystemOperation;
    }else if ([cmd isEqualToString:@"0864"]) {
        operationID = mk_sb_v2_taskConfigLRAutonomousAidingOperation;
    }else if ([cmd isEqualToString:@"0865"]) {
        operationID = mk_sb_v2_taskConfigLRLatitudeLongitudeOperation;
    }else if ([cmd isEqualToString:@"0866"]) {
        operationID = mk_sb_v2_taskConfigLRNotifyOnEphemerisStatusOperation;
    }else if ([cmd isEqualToString:@"0380"]) {
        operationID = mk_sb_v2_taskConfigTimeSegmentedModePosStrategyOperation;
    }else if ([cmd isEqualToString:@"0381"]) {
        operationID = mk_sb_v2_taskConfigTimeSegmentedModeTimePeriodOperation;
    }else if ([cmd isEqualToString:@"0501"]) {
        operationID = mk_sb_v2_taskConfigLorawanRegionOperation;
    }else if ([cmd isEqualToString:@"0502"]) {
        operationID = mk_sb_v2_taskConfigLorawanModemOperation;
    }else if ([cmd isEqualToString:@"0503"]) {
        operationID = mk_sb_v2_taskConfigLorawanDEVEUIOperation;
    }else if ([cmd isEqualToString:@"0504"]) {
        operationID = mk_sb_v2_taskConfigLorawanAPPEUIOperation;
    }else if ([cmd isEqualToString:@"0505"]) {
        operationID = mk_sb_v2_taskConfigLorawanAPPKEYOperation;
    }else if ([cmd isEqualToString:@"0506"]) {
        operationID = mk_sb_v2_taskConfigLorawanDEVADDROperation;
    }else if ([cmd isEqualToString:@"0507"]) {
        operationID = mk_sb_v2_taskConfigLorawanAPPSKEYOperation;
    }else if ([cmd isEqualToString:@"0508"]) {
        operationID = mk_sb_v2_taskConfigLorawanNWKSKEYOperation;
    }else if ([cmd isEqualToString:@"050A"]) {
        operationID = mk_sb_v2_taskConfigLorawanADRACKLimitOperation;
    }else if ([cmd isEqualToString:@"050B"]) {
        operationID = mk_sb_v2_taskConfigLorawanADRACKDelayOperation;
    }else if ([cmd isEqualToString:@"050C"]) {
        operationID = mk_sb_v2_taskConfigLorawanDevNonceOperation;
    }else if ([cmd isEqualToString:@"0520"]) {
        operationID = mk_sb_v2_taskConfigLorawanCHOperation;
    }else if ([cmd isEqualToString:@"0521"]) {
        operationID = mk_sb_v2_taskConfigLorawanJoinDROperation;
    }else if ([cmd isEqualToString:@"0522"]) {
        operationID = mk_sb_v2_taskConfigLorawanUplinkStrategyOperation;
    }else if ([cmd isEqualToString:@"0523"]) {
        operationID = mk_sb_v2_taskConfigLorawanDutyCycleOperation;
    }else if ([cmd isEqualToString:@"0540"]) {
        operationID = mk_sb_v2_taskConfigLorawanTimeSyncIntervalOperation;
    }else if ([cmd isEqualToString:@"0541"]) {
        operationID = mk_sb_v2_taskConfigLorawanNetworkCheckIntervalOperation;
    }else if ([self configPayloadOperationIDWithCmd:cmd] != mk_sb_defaultTaskOperationID) {
        operationID = [self configPayloadOperationIDWithCmd:cmd];
    }else if ([cmd isEqualToString:@"0701"]) {
        operationID = mk_sb_v2_taskConfigGatewayStrategyOperation;
    }else if ([cmd isEqualToString:@"0702"]) {
        operationID = mk_sb_v2_taskConfigGatewayDuplicateFilterOperation;
    }else if ([cmd isEqualToString:@"0703"]) {
        operationID = mk_sb_v2_taskConfigGatewayRetainStrategyOperation;
    }else if ([cmd isEqualToString:@"0704"]) {
        operationID = mk_sb_v2_taskConfigGatewayMaxReportLengthOperation;
    }else if ([cmd isEqualToString:@"0705"]) {
        operationID = mk_sb_v2_taskConfigGatewayBXPSeparateReportOperation;
    }else if ([cmd isEqualToString:@"0710"]) {
        operationID = mk_sb_v2_taskConfigGatewayTimingScanDurationOperation;
    }else if ([cmd isEqualToString:@"0711"]) {
        operationID = mk_sb_v2_taskConfigGatewayTimingScanTimePointOperation;
    }else if ([cmd isEqualToString:@"0718"]) {
        operationID = mk_sb_v2_taskConfigGatewayPeriodicScanParamsOperation;
    }else if ([cmd isEqualToString:@"0720"]) {
        operationID = mk_sb_v2_taskConfigGatewayScanAlwaysReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0728"]) {
        operationID = mk_sb_v2_taskConfigGatewayPeriodicScanReportParamsOperation;
    }else if ([cmd isEqualToString:@"0730"]) {
        operationID = mk_sb_v2_taskConfigGatewayScanAlwaysReportTimePointOperation;
    }else if ([cmd isEqualToString:@"0738"]) {
        operationID = mk_sb_v2_taskConfigGatewayTimingScanReportDurationOperation;
    }else if ([cmd isEqualToString:@"0739"]) {
        operationID = mk_sb_v2_taskConfigGatewayTimingScanReportScanPointOperation;
    }else if ([cmd isEqualToString:@"073A"]) {
        operationID = mk_sb_v2_taskConfigGatewayTimingScanReportReportPointOperation;
    }else if ([cmd isEqualToString:@"0740"]) {
        operationID = mk_sb_v2_taskConfigGatewayPeriodicScanReportScanParamsOperation;
    }else if ([cmd isEqualToString:@"0741"]) {
        operationID = mk_sb_v2_taskConfigGatewayPeriodicScanReportReportPointOperation;
    }else if ([cmd isEqualToString:@"0B01"]) {
        operationID = mk_sb_v2_taskConfigGatewayRssiFilterOperation;
    }else if ([cmd isEqualToString:@"0B02"]) {
        operationID = mk_sb_v2_taskConfigGatewayFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"0B03"]) {
        operationID = mk_sb_v2_taskConfigGatewayDeviceTypeFilterOperation;
    }else if ([self configGatewayContentOperationIDWithCmd:cmd] != mk_sb_defaultTaskOperationID) {
        operationID = [self configGatewayContentOperationIDWithCmd:cmd];
    }
    return [self dataParserGetDataSuccess:@{@"success":@(success)} operationID:operationID];
}

#pragma mark - private method

+ (mk_sb_taskOperationID)payloadConfigOperationIDWithCmd:(NSString *)cmd {
    NSDictionary *operationIDs = @{
        @"0550":@(mk_sb_v2_taskReadDeviceInfoPayloadConfigOperation),
        @"0551":@(mk_sb_v2_taskReadHeartbeatPayloadConfigOperation),
        @"0552":@(mk_sb_v2_taskReadLowPowerPayloadConfigOperation),
        @"0553":@(mk_sb_v2_taskReadShutdownPayloadConfigOperation),
        @"0554":@(mk_sb_v2_taskReadEventPayloadConfigOperation),
        @"0555":@(mk_sb_v2_taskReadPositioningPayloadConfigOperation),
        @"0556":@(mk_sb_v2_taskReadBatteryPayloadConfigOperation),
        @"055A":@(mk_sb_v2_taskReadLocalStoragePayloadConfigOperation),
        @"055B":@(mk_sb_v2_taskReadGPSLimitPayloadConfigOperation),
        @"055C":@(mk_sb_v2_taskReadGatewayPayloadConfigOperation),
        @"055D":@(mk_sb_v2_taskReadProductConfigPayloadConfigOperation),
    };
    if (!operationIDs[cmd]) {
        return mk_sb_defaultTaskOperationID;
    }
    return [operationIDs[cmd] integerValue];
}

+ (mk_sb_taskOperationID)configPayloadOperationIDWithCmd:(NSString *)cmd {
    NSDictionary *operationIDs = @{
        @"0550":@(mk_sb_v2_taskConfigDeviceInfoPayloadConfigOperation),
        @"0551":@(mk_sb_v2_taskConfigHeartbeatPayloadConfigOperation),
        @"0552":@(mk_sb_v2_taskConfigLowPowerPayloadConfigOperation),
        @"0553":@(mk_sb_v2_taskConfigShutdownPayloadConfigOperation),
        @"0554":@(mk_sb_v2_taskConfigEventPayloadConfigOperation),
        @"0555":@(mk_sb_v2_taskConfigPositioningPayloadConfigOperation),
        @"0556":@(mk_sb_v2_taskConfigBatteryPayloadConfigOperation),
        @"055A":@(mk_sb_v2_taskConfigLocalStoragePayloadConfigOperation),
        @"055B":@(mk_sb_v2_taskConfigGPSLimitPayloadConfigOperation),
        @"055C":@(mk_sb_v2_taskConfigGatewayPayloadConfigOperation),
        @"055D":@(mk_sb_v2_taskConfigProductConfigPayloadConfigOperation),
    };
    if (!operationIDs[cmd]) {
        return mk_sb_defaultTaskOperationID;
    }
    return [operationIDs[cmd] integerValue];
}

+ (mk_sb_taskOperationID)gatewayContentOperationIDWithCmd:(NSString *)cmd {
    NSDictionary *operationIDs = @{
        @"0750":@(mk_sb_v2_taskReadGatewayBeaconContentOperation),
        @"0751":@(mk_sb_v2_taskReadGatewayUIDContentOperation),
        @"0752":@(mk_sb_v2_taskReadGatewayURLContentOperation),
        @"0753":@(mk_sb_v2_taskReadGatewayTLMContentOperation),
        @"0754":@(mk_sb_v2_taskReadGatewayBXPAccContentOperation),
        @"0755":@(mk_sb_v2_taskReadGatewayBXPTHContentOperation),
        @"0756":@(mk_sb_v2_taskReadGatewayBXPInfoContentOperation),
        @"0757":@(mk_sb_v2_taskReadGatewayBXPTagContentOperation),
        @"0759":@(mk_sb_v2_taskReadGatewayBXPTofContentOperation),
        @"075A":@(mk_sb_v2_taskReadGatewayBXPPirContentOperation),
        @"075B":@(mk_sb_v2_taskReadGatewayBXPBeaconContentOperation),
        @"075C":@(mk_sb_v2_taskReadGatewayBXPButtonContentOperation),
        @"075D":@(mk_sb_v2_taskReadGatewayNanoBeaconContentOperation),
    };
    if (!operationIDs[cmd]) {
        return mk_sb_defaultTaskOperationID;
    }
    return [operationIDs[cmd] integerValue];
}

+ (mk_sb_taskOperationID)configGatewayContentOperationIDWithCmd:(NSString *)cmd {
    NSDictionary *operationIDs = @{
        @"0750":@(mk_sb_v2_taskConfigGatewayBeaconContentOperation),
        @"0751":@(mk_sb_v2_taskConfigGatewayUIDContentOperation),
        @"0752":@(mk_sb_v2_taskConfigGatewayURLContentOperation),
        @"0753":@(mk_sb_v2_taskConfigGatewayTLMContentOperation),
        @"0754":@(mk_sb_v2_taskConfigGatewayBXPAccContentOperation),
        @"0755":@(mk_sb_v2_taskConfigGatewayBXPTHContentOperation),
        @"0756":@(mk_sb_v2_taskConfigGatewayBXPInfoContentOperation),
        @"0757":@(mk_sb_v2_taskConfigGatewayBXPTagContentOperation),
        @"0759":@(mk_sb_v2_taskConfigGatewayBXPTofContentOperation),
        @"075A":@(mk_sb_v2_taskConfigGatewayBXPPirContentOperation),
        @"075B":@(mk_sb_v2_taskConfigGatewayBXPBeaconContentOperation),
        @"075C":@(mk_sb_v2_taskConfigGatewayBXPButtonContentOperation),
        @"075D":@(mk_sb_v2_taskConfigGatewayNanoBeaconContentOperation),
    };
    if (!operationIDs[cmd]) {
        return mk_sb_defaultTaskOperationID;
    }
    return [operationIDs[cmd] integerValue];
}

/// 时间点数组，每字节表示10分钟单位（1~144）
+ (NSArray <NSNumber *>*)timePointListWithContent:(NSString *)content {
    NSMutableArray *pointList = [NSMutableArray array];
    for (NSInteger i = 0; i + 1 < content.length; i += 2) {
        NSString *value = [content substringWithRange:NSMakeRange(i, 2)];
        [pointList addObject:@([[MKBLEBaseSDKAdopter getDecimalStringWithHex:value range:NSMakeRange(0, 2)] integerValue])];
    }
    return pointList;
}

/// 按位解析，Bit0对应第一个字节最低位
+ (NSArray <NSNumber *>*)bitListWithContent:(NSString *)content {
    NSMutableArray *bitList = [NSMutableArray array];
    for (NSInteger i = 0; i + 1 < content.length; i += 2) {
        unsigned int value = 0;
        [[NSScanner scannerWithString:[content substringWithRange:NSMakeRange(i, 2)]] scanHexInt:&value];
        for (NSInteger bit = 0; bit < 8; bit ++) {
            [bitList addObject:@(((value >> bit) & 0x01) == 1)];
        }
    }
    return bitList;
}

+ (NSString *)stringWithHex:(NSString *)content {
    if (!MKValidStr(content)) {
        return @"";
    }
    NSMutableData *data = [NSMutableData data];
    for (NSInteger i = 0; i + 1 < content.length; i += 2) {
        unsigned int value = 0;
        [[NSScanner scannerWithString:[content substringWithRange:NSMakeRange(i, 2)]] scanHexInt:&value];
        uint8_t byte = (uint8_t)value;
        [data appendBytes:&byte length:1];
    }
    NSString *string = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    return (string ? string : @"");
}

+ (NSDictionary *)dataParserGetDataSuccess:(NSDictionary *)returnData
                               operationID:(mk_sb_taskOperationID)operationID {
    if (!MKValidDict(returnData)) {
        return @{};
    }
    return @{
        @"operationID":@(operationID),
        @"returnData":returnData,
    };
}

@end
