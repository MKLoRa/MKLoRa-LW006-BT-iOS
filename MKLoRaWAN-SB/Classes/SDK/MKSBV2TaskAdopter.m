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

#import "MKSBSDKDataAdopter.h"
#import "MKBLEBaseSDKDefines.h"

#import "MKSBOperationID.h"
#import "MKSBTaskAdopter.h"

@implementation MKSBV2TaskAdopter

+ (NSDictionary *)parseReadDataWithCharacteristic:(CBCharacteristic *)characteristic {
    NSData *readData = characteristic.value;
    NSLog(@"+++++%@-----%@",characteristic.UUID.UUIDString,readData);
    if (!MKValidData(readData) || readData.length == 0) {
        return @{};
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
        //产品型号
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"modeID":tempString} operationID:mk_sb_v2_taskReadDeviceModelOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
        //固件版本
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"firmware":tempString} operationID:mk_sb_v2_taskReadFirmwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
        //硬件版本
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"hardware":tempString} operationID:mk_sb_v2_taskReadHardwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
        //软件版本
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"software":tempString} operationID:mk_sb_v2_taskReadSoftwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
        //厂商信息
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"manufacturer":tempString} operationID:mk_sb_v2_taskReadManufacturerOperation];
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
    if ([readString hasPrefix:@"ee"]) {
        //分包协议
        return [self parsePacketData:readData];
    }
    if (readString.length < 10 || ![readString hasPrefix:@"ed"]) {
        return @{};
    }
    NSInteger dataLen = [MKBLEBaseSDKAdopter getDecimalWithHex:readString range:NSMakeRange(8, 2)];
    if (readData.length != dataLen + 5) {
        return @{};
    }
    NSString *flag = [readString substringWithRange:NSMakeRange(2, 2)];
    //hexStringFromData 返回小写，cmd 统一转大写后再与协议命令字比较
    NSString *cmd = [[readString substringWithRange:NSMakeRange(4, 4)] uppercaseString];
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

+ (NSDictionary *)parsePacketData:(NSData *)readData {
    NSString *readString = [MKBLEBaseSDKAdopter hexStringFromData:readData];
    NSString *flag = [readString substringWithRange:NSMakeRange(2, 2)];
    //hexStringFromData 返回小写，cmd 统一转大写后再与协议命令字比较
    NSString *cmd = [[readString substringWithRange:NSMakeRange(4, 4)] uppercaseString];
    if ([flag isEqualToString:@"00"]) {
        //读取
        NSString *totalNum = [MKBLEBaseSDKAdopter getDecimalStringWithHex:readString range:NSMakeRange(8, 2)];
        NSString *index = [MKBLEBaseSDKAdopter getDecimalStringWithHex:readString range:NSMakeRange(10, 2)];
        NSInteger len = [MKBLEBaseSDKAdopter getDecimalWithHex:readString range:NSMakeRange(12, 2)];
        if ([index integerValue] >= [totalNum integerValue]) {
            return @{};
        }
        mk_sb_taskOperationID operationID = mk_sb_defaultTaskOperationID;
        
        NSData *subData = [readData subdataWithRange:NSMakeRange(7, len)];
        NSDictionary *resultDic= @{
            mk_sb_totalNumKey:totalNum,
            mk_sb_totalIndexKey:index,
            mk_sb_contentKey:(subData ? subData : [NSData data]),
        };
        if ([cmd isEqualToString:@"041A"]) {
            //读取Adv Name过滤规则
            operationID = mk_sb_v2_taskReadFilterAdvNameListOperation;
        }
        return [self dataParserGetDataSuccess:resultDic operationID:operationID];
    }
    if ([flag isEqualToString:@"01"]) {
        //配置
        mk_sb_taskOperationID operationID = mk_sb_defaultTaskOperationID;
        NSString *content = [readString substringWithRange:NSMakeRange(10, 2)];
        BOOL success = [content isEqualToString:@"01"];
        
        if ([cmd isEqualToString:@"041A"]) {
            //配置Adv Name过滤规则
            operationID = mk_sb_v2_taskConfigFilterAdvNameListOperation;
        }
        return [self dataParserGetDataSuccess:@{@"success":@(success)} operationID:operationID];
    }
    return @{};
}

+ (NSDictionary *)parseCustomReadData:(NSString *)content cmd:(NSString *)cmd {
    mk_sb_taskOperationID operationID = mk_sb_defaultTaskOperationID;
    NSDictionary *resultDic = @{};
    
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
    }else if ([cmd isEqualToString:@"0802"]) {
        //GPS定位方式
        resultDic = @{@"type":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadGPSPositioningOperation;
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
        //指示灯开关，2字节按位返回，Bit0~Bit10依次对应设备状态、低电量、充电中、充满电、蓝牙广播、网络检测、定位中、定位成功、定位失败、Alert报警、SOS报警
        NSMutableArray *statusList = [NSMutableArray array];
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        for (NSInteger i = 0; i < 11; i ++) {
            NSInteger index = binary.length - 1 - i;
            NSString *bitString = @"0";
            if (index >= 0) {
                bitString = [binary substringWithRange:NSMakeRange(index, 1)];
            }
            [statusList addObject:@([bitString isEqualToString:@"1"])];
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
    }else if ([cmd isEqualToString:@"0101"]) {
        //当前周期电池电量消耗
        NSInteger index = 0;
        NSString *batteryPower = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *loraPowerConsumption = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *loraSendCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *workTimes = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *advCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *axisSleepTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *axisWakeupTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *buzzerNormalTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *buzzerAlarmTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motorVibrationTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *bleFixTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *wifiFixTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *gpsL76KTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *gpsLr1110Time = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *bleGatewayScanTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *powerIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *positioningIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *networkIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *alarmIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motionStaticReportCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motionMovingReportCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        
        resultDic = @{
            @"batteryPower":batteryPower,
            @"loraPowerConsumption":loraPowerConsumption,
            @"loraSendCount":loraSendCount,
            @"workTimes":workTimes,
            @"advCount":advCount,
            @"axisSleepTime":axisSleepTime,
            @"axisWakeupTime":axisWakeupTime,
            @"buzzerNormalTime":buzzerNormalTime,
            @"buzzerAlarmTime":buzzerAlarmTime,
            @"motorVibrationTime":motorVibrationTime,
            @"bleFixTime":bleFixTime,
            @"wifiFixTime":wifiFixTime,
            @"gpsL76KTime":gpsL76KTime,
            @"gpsLr1110Time":gpsLr1110Time,
            @"bleGatewayScanTime":bleGatewayScanTime,
            @"powerIndicatorTime":powerIndicatorTime,
            @"positioningIndicatorTime":positioningIndicatorTime,
            @"networkIndicatorTime":networkIndicatorTime,
            @"alarmIndicatorTime":alarmIndicatorTime,
            @"motionStaticReportCount":motionStaticReportCount,
            @"motionMovingReportCount":motionMovingReportCount
        };
        operationID = mk_sb_v2_taskReadBatteryInformationOperation;
    }else if ([cmd isEqualToString:@"0102"]) {
        //上一周期电池电量消耗
        NSInteger index = 0;
        NSString *batteryPower = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *loraPowerConsumption = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *loraSendCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *workTimes = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *advCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *axisSleepTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *axisWakeupTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *buzzerNormalTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *buzzerAlarmTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motorVibrationTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *bleFixTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *wifiFixTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *gpsL76KTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *gpsLr1110Time = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *bleGatewayScanTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *powerIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *positioningIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *networkIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *alarmIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motionStaticReportCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motionMovingReportCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        
        resultDic = @{
            @"batteryPower":batteryPower,
            @"loraPowerConsumption":loraPowerConsumption,
            @"loraSendCount":loraSendCount,
            @"workTimes":workTimes,
            @"advCount":advCount,
            @"axisSleepTime":axisSleepTime,
            @"axisWakeupTime":axisWakeupTime,
            @"buzzerNormalTime":buzzerNormalTime,
            @"buzzerAlarmTime":buzzerAlarmTime,
            @"motorVibrationTime":motorVibrationTime,
            @"bleFixTime":bleFixTime,
            @"wifiFixTime":wifiFixTime,
            @"gpsL76KTime":gpsL76KTime,
            @"gpsLr1110Time":gpsLr1110Time,
            @"bleGatewayScanTime":bleGatewayScanTime,
            @"powerIndicatorTime":powerIndicatorTime,
            @"positioningIndicatorTime":positioningIndicatorTime,
            @"networkIndicatorTime":networkIndicatorTime,
            @"alarmIndicatorTime":alarmIndicatorTime,
            @"motionStaticReportCount":motionStaticReportCount,
            @"motionMovingReportCount":motionMovingReportCount
        };
        operationID = mk_sb_v2_taskReadLastCycleBatteryInformationOperation;
    }else if ([cmd isEqualToString:@"0103"]) {
        //所有周期电池电量消耗
        NSInteger index = 0;
        NSString *batteryPower = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *loraPowerConsumption = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *loraSendCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *workTimes = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *advCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *axisSleepTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *axisWakeupTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *buzzerNormalTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *buzzerAlarmTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motorVibrationTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *bleFixTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *wifiFixTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *gpsL76KTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *gpsLr1110Time = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *bleGatewayScanTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *powerIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *positioningIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *networkIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *alarmIndicatorTime = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motionStaticReportCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        index += 8;
        
        NSString *motionMovingReportCount = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(index, 8)];
        
        resultDic = @{
            @"batteryPower":batteryPower,
            @"loraPowerConsumption":loraPowerConsumption,
            @"loraSendCount":loraSendCount,
            @"workTimes":workTimes,
            @"advCount":advCount,
            @"axisSleepTime":axisSleepTime,
            @"axisWakeupTime":axisWakeupTime,
            @"buzzerNormalTime":buzzerNormalTime,
            @"buzzerAlarmTime":buzzerAlarmTime,
            @"motorVibrationTime":motorVibrationTime,
            @"bleFixTime":bleFixTime,
            @"wifiFixTime":wifiFixTime,
            @"gpsL76KTime":gpsL76KTime,
            @"gpsLr1110Time":gpsLr1110Time,
            @"bleGatewayScanTime":bleGatewayScanTime,
            @"powerIndicatorTime":powerIndicatorTime,
            @"positioningIndicatorTime":positioningIndicatorTime,
            @"networkIndicatorTime":networkIndicatorTime,
            @"alarmIndicatorTime":alarmIndicatorTime,
            @"motionStaticReportCount":motionStaticReportCount,
            @"motionMovingReportCount":motionMovingReportCount
        };
        operationID = mk_sb_v2_taskReadAllCycleBatteryInformationOperation;
    }else if ([cmd isEqualToString:@"010A"]) {
        //低电判断条件1:低电电压值
        resultDic = @{@"threshold":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerCondition1VoltageOperation;
    }else if ([cmd isEqualToString:@"010B"]) {
        //低电判断条件1:最小采样间隔
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerCondition1IntervalOperation;
    }else if ([cmd isEqualToString:@"010C"]) {
        //低电判断条件1:连续采样次数
        resultDic = @{@"times":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerCondition1TimesOperation;
    }else if ([cmd isEqualToString:@"010D"]) {
        //低电判断条件2:低电电压值
        resultDic = @{@"threshold":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerCondition2VoltageOperation;
    }else if ([cmd isEqualToString:@"010E"]) {
        //低电判断条件2:最小采样间隔
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerCondition2IntervalOperation;
    }else if ([cmd isEqualToString:@"010F"]) {
        //低电判断条件2:连续采样次数
        resultDic = @{@"times":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerCondition2TimesOperation;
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
    }else if ([cmd isEqualToString:@"0107"]) {
        //低电状态下低电信息包上报间隔，单位30mins
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLowPowerReportIntervalOperation;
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
    }else if ([cmd isEqualToString:@"067F"]) {
        //报警优先级
        resultDic = @{@"priority":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlarmPriorityOperation;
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
    }else if ([cmd isEqualToString:@"0683"]) {
        //Alert持续报警下的定位上报间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0684"]) {
        //Alert报警开始事件通知
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadAlertStartEventOperation;
    }else if ([cmd isEqualToString:@"0685"]) {
        //Alert报警结束事件通知，协议文档标注长度为2字节，按非0即开启处理
        resultDic = @{@"isOn":@([MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)] != 0)};
        operationID = mk_sb_v2_taskReadAlertEndEventOperation;
    }else if ([cmd isEqualToString:@"0686"]) {
        //Alert报警结束方式
        resultDic = @{@"method":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertEndMethodOperation;
    }else if ([cmd isEqualToString:@"0687"]) {
        //Alert按次数结束下的定位次数
        resultDic = @{@"count":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertFixCountOperation;
    }else if ([cmd isEqualToString:@"0688"]) {
        //Alert按次数结束下的定位间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertFixIntervalByCountOperation;
    }else if ([cmd isEqualToString:@"0689"]) {
        //Alert按时长结束下的超时时长，单位秒
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertTimeoutByDurationOperation;
    }else if ([cmd isEqualToString:@"068A"]) {
        //Alert按时长结束下的定位间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertFixIntervalByDurationOperation;
    }else if ([cmd isEqualToString:@"068B"]) {
        //Alert报警蜂鸣器声效
        resultDic = @{@"buzzer":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertBuzzerOperation;
    }else if ([cmd isEqualToString:@"068C"]) {
        //Alert报警马达震动强度
        resultDic = @{@"intensity":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadAlertMotorIntensityOperation;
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
    }else if ([cmd isEqualToString:@"0696"]) {
        //SOS报警结束方式
        resultDic = @{@"method":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosEndMethodOperation;
    }else if ([cmd isEqualToString:@"0697"]) {
        //SOS定位结束次数
        resultDic = @{@"count":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosFixCountOperation;
    }else if ([cmd isEqualToString:@"0698"]) {
        //SOS按次数结束下的定位间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosFixIntervalByCountOperation;
    }else if ([cmd isEqualToString:@"0699"]) {
        //SOS按时长结束下的结束超时时长，单位秒
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosTimeoutByDurationOperation;
    }else if ([cmd isEqualToString:@"069A"]) {
        //SOS按时长结束下的定位间隔，单位秒
        resultDic = @{@"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosFixIntervalByDurationOperation;
    }else if ([cmd isEqualToString:@"069B"]) {
        //SOS报警蜂鸣器声效
        resultDic = @{@"buzzer":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosBuzzerOperation;
    }else if ([cmd isEqualToString:@"069C"]) {
        //SOS报警马达震动强度
        resultDic = @{@"intensity":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadSosMotorIntensityOperation;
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
    }else if ([cmd isEqualToString:@"0403"]) {
        //读取过滤设备类型开关
        BOOL other = ([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]);
        BOOL iBeacon = ([[content substringWithRange:NSMakeRange(2, 2)] isEqualToString:@"01"]);
        BOOL uid = ([[content substringWithRange:NSMakeRange(4, 2)] isEqualToString:@"01"]);
        BOOL url = ([[content substringWithRange:NSMakeRange(6, 2)] isEqualToString:@"01"]);
        BOOL tlm = ([[content substringWithRange:NSMakeRange(8, 2)] isEqualToString:@"01"]);
        BOOL bxp_acc = ([[content substringWithRange:NSMakeRange(10, 2)] isEqualToString:@"01"]);
        BOOL bxp_th = ([[content substringWithRange:NSMakeRange(12, 2)] isEqualToString:@"01"]);
        BOOL bxp_ts = ([[content substringWithRange:NSMakeRange(14, 2)] isEqualToString:@"01"]);
        BOOL bxp_deviceInfo = ([[content substringWithRange:NSMakeRange(16, 2)] isEqualToString:@"01"]);
        BOOL bxp_button = ([[content substringWithRange:NSMakeRange(18, 2)] isEqualToString:@"01"]);
        BOOL bxp_pir = ([[content substringWithRange:NSMakeRange(20, 2)] isEqualToString:@"01"]);
        BOOL bxp_tof = ([[content substringWithRange:NSMakeRange(22, 2)] isEqualToString:@"01"]);
        BOOL bxp_beacon = ([[content substringWithRange:NSMakeRange(24, 2)] isEqualToString:@"01"]);
        BOOL nano_beacon = ([[content substringWithRange:NSMakeRange(26, 2)] isEqualToString:@"01"]);
        
        resultDic = @{
            @"other":@(other),
            @"iBeacon":@(iBeacon),
            @"uid":@(uid),
            @"url":@(url),
            @"tlm":@(tlm),
            @"bxp_acc":@(bxp_acc),
            @"bxp_th":@(bxp_th),
            @"bxp_ts":@(bxp_ts),
            @"bxp_deviceInfo":@(bxp_deviceInfo),
            @"bxp_button":@(bxp_button),
            @"bxp_pir":@(bxp_pir),
            @"bxp_tof":@(bxp_tof),
            @"bxp_beacon":@(bxp_beacon),
            @"nano_beacon":@(nano_beacon),
        };
        operationID = mk_sb_v2_taskReadFilterTypeStatusOperation;
    }else if ([cmd isEqualToString:@"0410"]) {
        //读取精准过滤MAC开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByMacPreciseMatchOperation;
    }else if ([cmd isEqualToString:@"0411"]) {
        //读取反向过滤MAC开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByMacReverseFilterOperation;
    }else if ([cmd isEqualToString:@"0412"]) {
        //读取MAC过滤列表
        NSArray *macList = [MKSBSDKDataAdopter parseFilterMacList:content];
        resultDic = @{
            @"macList":(MKValidArray(macList) ? macList : @[]),
        };
        operationID = mk_sb_v2_taskReadFilterMACAddressListOperation;
    }else if ([cmd isEqualToString:@"0418"]) {
        //读取精准过滤Adv Name开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByAdvNamePreciseMatchOperation;
    }else if ([cmd isEqualToString:@"0419"]) {
        //读取反向过滤Adv Name开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByAdvNameReverseFilterOperation;
    }else if ([cmd isEqualToString:@"0420"]) {
        //读取iBeacon类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"0421"]) {
        //读取iBeacon类型过滤的Major范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_sb_v2_taskReadFilterByBeaconMajorRangeOperation;
    }else if ([cmd isEqualToString:@"0422"]) {
        //读取iBeacon类型过滤的Minor范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_sb_v2_taskReadFilterByBeaconMinorRangeOperation;
    }else if ([cmd isEqualToString:@"0423"]) {
        //读取iBeacon类型过滤的UUID
        resultDic = @{
            @"uuid":content,
        };
        operationID = mk_sb_v2_taskReadFilterByBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"0428"]) {
        //读取UID类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByUIDStatusOperation;
    }else if ([cmd isEqualToString:@"0429"]) {
        //读取UID类型过滤的Namespace ID
        resultDic = @{
            @"namespaceID":content,
        };
        operationID = mk_sb_v2_taskReadFilterByUIDNamespaceIDOperation;
    }else if ([cmd isEqualToString:@"042a"]) {
        //读取UID类型过滤的Instance ID
        resultDic = @{
            @"instanceID":content,
        };
        operationID = mk_sb_v2_taskReadFilterByUIDInstanceIDOperation;
    }else if ([cmd isEqualToString:@"0430"]) {
        //读取URL类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByURLStatusOperation;
    }else if ([cmd isEqualToString:@"0431"]) {
        //读取URL类型过滤内容
        NSString *url = [self stringWithHex:content];
        resultDic = @{
            @"url":(MKValidStr(url) ? url : @""),
        };
        operationID = mk_sb_v2_taskReadFilterByURLContentOperation;
    }else if ([cmd isEqualToString:@"0438"]) {
        //读取TLM类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByTLMStatusOperation;
    }else if ([cmd isEqualToString:@"0439"]) {
        //读取TLM过滤数据类型
        NSString *version = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"version":version
        };
        operationID = mk_sb_v2_taskReadFilterByTLMVersionOperation;
    }else if ([cmd isEqualToString:@"0440"]) {
        //读取BXP-iBeacon类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByBXPBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"0441"]) {
        //读取BXP-iBeacon类型过滤的Major范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_sb_v2_taskReadFilterByBXPBeaconMajorRangeOperation;
    }else if ([cmd isEqualToString:@"0442"]) {
        //读取BXP-iBeacon类型过滤的Minor范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_sb_v2_taskReadFilterByBXPBeaconMinorRangeOperation;
    }else if ([cmd isEqualToString:@"0443"]) {
        //读取BXP-iBeacon类型过滤的UUID
        resultDic = @{
            @"uuid":content,
        };
        operationID = mk_sb_v2_taskReadFilterByBXPBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"0450"]) {
        //读取BeaconX Pro-ACC设备过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadBXPAccFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0458"]) {
        //读取BeaconX Pro-T&H设备过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadBXPTHFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0460"]) {
        //读取BXP-DeviceInfo类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadBXPDeviceInfoFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0468"]) {
        //读取BXP-Button过滤条件开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadBXPButtonFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0469"]) {
        //读取BXP-Button报警过滤开关
        BOOL singlePresse = ([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]);
        BOOL doublePresse = ([[content substringWithRange:NSMakeRange(2, 2)] isEqualToString:@"01"]);
        BOOL longPresse = ([[content substringWithRange:NSMakeRange(4, 2)] isEqualToString:@"01"]);
        BOOL abnormal = ([[content substringWithRange:NSMakeRange(6, 2)] isEqualToString:@"01"]);
        resultDic = @{
            @"singlePresse":@(singlePresse),
            @"doublePresse":@(doublePresse),
            @"longPresse":@(longPresse),
            @"abnormal":@(abnormal),
        };
        operationID = mk_sb_v2_taskReadBXPButtonAlarmFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0470"]) {
        //读取BXP-T&S TagID类型开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByBXPTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"0471"]) {
        //读取BXP-T&S TagID类型精准过滤tagID开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadPreciseMatchTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"0472"]) {
        //读取读取BXP-T&S TagID类型反向过滤tagID开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadReverseFilterTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"0473"]) {
        //读取BXP-T&S TagID过滤规则
        NSArray *tagIDList = [MKSBSDKDataAdopter parseFilterMacList:content];
        resultDic = @{
            @"tagIDList":(MKValidArray(tagIDList) ? tagIDList : @[]),
        };
        operationID = mk_sb_v2_taskReadFilterBXPTagIDListOperation;
    }else if ([cmd isEqualToString:@"0478"]) {
        //读取BXP-TOF设备过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterBXPTofStatusOperation;
    }else if ([cmd isEqualToString:@"0479"]) {
        //读取BXP-TOF设备过滤MFG code
        NSArray *codeList = [MKSBSDKDataAdopter parseFilterMacList:content];
        resultDic = @{
            @"codeList":(MKValidArray(codeList) ? codeList : @[]),
        };
        operationID = mk_sb_v2_taskReadFilterBXPTofMfgCodeListOperation;
    }else if ([cmd isEqualToString:@"0480"]) {
        //读取PIR过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByPirStatusOperation;
    }else if ([cmd isEqualToString:@"0481"]) {
        //读取PIR设备过滤sensor_detection_status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_sb_v2_taskReadFilterByPirDetectionStatusOperation;
    }else if ([cmd isEqualToString:@"0482"]) {
        //读取PIR设备过滤sensor_sensitivity
        NSString *sensitivity = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"sensitivity":sensitivity,
        };
        operationID = mk_sb_v2_taskReadFilterByPirSensorSensitivityOperation;
    }else if ([cmd isEqualToString:@"0483"]) {
        //读取PIR设备过滤door_status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_sb_v2_taskReadFilterByPirDoorStatusOperation;
    }else if ([cmd isEqualToString:@"0484"]) {
        //读取PIR设备过滤delay_response_status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_sb_v2_taskReadFilterByPirDelayResponseStatusOperation;
    }else if ([cmd isEqualToString:@"0485"]) {
        //读取PIR设备Major过滤范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_sb_v2_taskReadFilterByPirMajorRangeOperation;
    }else if ([cmd isEqualToString:@"0486"]) {
        //读取PIR设备Minor过滤范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_sb_v2_taskReadFilterByPirMinorRangeOperation;
    }else if ([cmd isEqualToString:@"0490"]) {
        //读取NanoBeaconInfo类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByNanoBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"0491"]) {
        //读取NanoBeaconInfo类型过滤ADV TYPE
        NSString *type = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"type":type,
        };
        operationID = mk_sb_v2_taskReadFilterByNanoBeaconAdvTypeOperation;
    }else if ([cmd isEqualToString:@"0492"]) {
        //读取NanoBeaconInfo类型过滤Trigger Status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_sb_v2_taskReadFilterByNanoBeaconTriggerStatusOperation;
    }else if ([cmd isEqualToString:@"04D0"]) {
        //读取iBeacon上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL uuid = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL major = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL minor = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL measured = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"uuid":@(uuid),
            @"major":@(major),
            @"minor":@(minor),
            @"measured":@(measured),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBeaconContentOperation;
    }else if ([cmd isEqualToString:@"04D1"]) {
        //读取UID上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL measured = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL namespaceID = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL instanceID = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"namespaceID":@(namespaceID),
            @"instanceID":@(instanceID),
            @"measured":@(measured),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadUIDContentOperation;
    }else if ([cmd isEqualToString:@"04D2"]) {
        //读取URL上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL measured = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL url = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"url":@(url),
            @"measured":@(measured),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadURLContentOperation;
    }else if ([cmd isEqualToString:@"04D3"]) {
        //读取TLM上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL version = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL battery = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL temperature = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL ADV_CNT = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL SEC_CNT = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"version":@(version),
            @"battery":@(battery),
            @"temperature":@(temperature),
            @"ADV_CNT":@(ADV_CNT),
            @"SEC_CNT":@(SEC_CNT),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadTLMContentOperation;
    }else if ([cmd isEqualToString:@"04D4"]) {
        //读取BXP-ACC上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL txPower = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL rangingData = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL advInterval = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL battery = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL sampleRate = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL fullScale = [[binary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL motionThreshold = [[binary substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        BOOL axisData = [[binary substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"txPower":@(txPower),
            @"rangingData":@(rangingData),
            @"advInterval":@(advInterval),
            @"battery":@(battery),
            @"sampleRate":@(sampleRate),
            @"fullScale":@(fullScale),
            @"motionThreshold":@(motionThreshold),
            @"axisData":@(axisData),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPACCContentOperation;
    }else if ([cmd isEqualToString:@"04D5"]) {
        //读取BXP-T&H上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL txPower = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL rangingData = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL advInterval = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL battery = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL temperature = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL humidity = [[binary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"txPower":@(txPower),
            @"rangingData":@(rangingData),
            @"advInterval":@(advInterval),
            @"battery":@(battery),
            @"temperature":@(temperature),
            @"humidity":@(humidity),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPTHContentOperation;
    }else if ([cmd isEqualToString:@"04D6"]) {
        //读取BXP-Device Info上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL txPower = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL rangingData = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL advInterval = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL battery = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL deviceProperty = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL switchStatus = [[binary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL firmwareVersion = [[binary substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        BOOL deviceName = [[binary substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"txPower":@(txPower),
            @"rangingData":@(rangingData),
            @"advInterval":@(advInterval),
            @"battery":@(battery),
            @"deviceProperty":@(deviceProperty),
            @"switchStatus":@(switchStatus),
            @"firmwareVersion":@(firmwareVersion),
            @"deviceName":@(deviceName),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPDeviceInfoContentOperation;
    }else if ([cmd isEqualToString:@"04D7"]) {
        //读取BXP-T&S上报内容
        NSString *binaryHigh = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(0, 2)]];
        NSString *binaryLow = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(2, 2)]];
        
        BOOL sensorStatus = [[binaryLow substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL hallCount = [[binaryLow substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL motionCount = [[binaryLow substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL axisData = [[binaryLow substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL temperature = [[binaryLow substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL humidity = [[binaryLow substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL battery = [[binaryLow substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        BOOL tagID = [[binaryLow substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
        
        BOOL deviceName = [[binaryHigh substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"sensorStatus":@(sensorStatus),
            @"hallCount":@(hallCount),
            @"motionCount":@(motionCount),
            @"axisData":@(axisData),
            @"temperature":@(temperature),
            @"humidity":@(humidity),
            @"battery":@(battery),
            @"tagID":@(tagID),
            @"deviceName":@(deviceName),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPTagContentOperation;
    }else if ([cmd isEqualToString:@"04D9"]) {
        //读取BXP-Tof上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL mfg = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL beacon = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL battery = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL ranging = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL user = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL subType = [[binary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL deviceName = [[binary substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"mfg":@(mfg),
            @"beacon":@(beacon),
            @"battery":@(battery),
            @"ranging":@(ranging),
            @"user":@(user),
            @"subType":@(subType),
            @"deviceName":@(deviceName),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPTofContentOperation;
    }else if ([cmd isEqualToString:@"04DA"]) {
        //读取BXP-Pir上报内容
        NSString *binaryHigh = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(0, 2)]];
        NSString *binaryLow = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(2, 2)]];
        
        BOOL pirDelayResponse = [[binaryLow substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL doorStatus = [[binaryLow substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL sensorSensitivity = [[binaryLow substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL sensorDetection = [[binaryLow substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL battery = [[binaryLow substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL major = [[binaryLow substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL minor = [[binaryLow substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        BOOL rssi1m = [[binaryLow substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
        
        BOOL deviceName = [[binaryHigh substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"pirDelayResponse":@(pirDelayResponse),
            @"doorStatus":@(doorStatus),
            @"sensorSensitivity":@(sensorSensitivity),
            @"sensorDetection":@(sensorDetection),
            @"battery":@(battery),
            @"major":@(major),
            @"minor":@(minor),
            @"rssi1m":@(rssi1m),
            @"deviceName":@(deviceName),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPPirContentOperation;
    }else if ([cmd isEqualToString:@"04DB"]) {
        //读取BXP-iBeacon上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL uuid = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL major = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL minor = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL measured = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL txPower = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL advInterval = [[binary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"uuid":@(uuid),
            @"major":@(major),
            @"minor":@(minor),
            @"measured":@(measured),
            @"txPower":@(txPower),
            @"advInterval":@(advInterval),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPBeaconContentOperation;
    }else if ([cmd isEqualToString:@"04DC"]) {
        //读取BXP-Button上报内容
        NSString *binaryHight = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(0, 2)]];
        NSString *binaryLow = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(2, 2)]];
        
        BOOL frameType = [[binaryLow substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL statusFlag = [[binaryLow substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL triggerCount = [[binaryLow substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL deviceID = [[binaryLow substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL firmwareType = [[binaryLow substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL deviceName = [[binaryLow substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL fullScale = [[binaryLow substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        BOOL motionThreshold = [[binaryLow substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
        
        BOOL axisData = [[binaryHight substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL temperature = [[binaryHight substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL rangingData = [[binaryHight substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL battery = [[binaryHight substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL txPower = [[binaryHight substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"firmwareType":@(firmwareType),
            @"statusFlag":@(statusFlag),
            @"triggerCount":@(triggerCount),
            @"deviceID":@(deviceID),
            @"frameType":@(frameType),
            @"deviceName":@(deviceName),
            @"fullScale":@(fullScale),
            @"motionThreshold":@(motionThreshold),
            @"axisData":@(axisData),
            @"temperature":@(temperature),
            @"rangingData":@(rangingData),
            @"battery":@(battery),
            @"txPower":@(txPower),
            @"content":@(contentValue),
        };
        operationID = mk_sb_v2_taskReadBXPButtonContentOperation;
    }else if ([cmd isEqualToString:@"04DD"]) {
        //读取NanoBeacon上报内容
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        
        BOOL mfgID = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL advType = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL voltage = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL temperature = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL secCnt = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL triggerStatus = [[binary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        
        NSInteger contentValue = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"mfgID":@(mfgID),
            @"advType":@(advType),
            @"voltage":@(voltage),
            @"temperature":@(temperature),
            @"secCnt":@(secCnt),
            @"triggerStatus":@(triggerStatus),
        };
        operationID = mk_sb_v2_taskReadNanoBeaconContentOperation;
    }else if ([cmd isEqualToString:@"04EF"]) {
        //读取Other上报数据块
        NSArray *list = [MKSBSDKDataAdopter parseOtherBlockOptionList:content];
        
        resultDic = @{
            @"optionList":list,
        };
        operationID = mk_sb_v2_taskReadOtherBlockOptionsOperation;
    }else if ([cmd isEqualToString:@"04F8"]) {
        //读取Other过滤条件开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_sb_v2_taskReadFilterByOtherStatusOperation;
    }else if ([cmd isEqualToString:@"04F9"]) {
        //读取Other过滤条件的逻辑关系
        NSString *relationship = [MKSBSDKDataAdopter parseOtherRelationship:content];
        resultDic = @{
            @"relationship":relationship,
        };
        operationID = mk_sb_v2_taskReadFilterByOtherRelationshipOperation;
    }else if ([cmd isEqualToString:@"04FA"]) {
        //读取Other的过滤条件列表
        NSArray *conditionList = [MKSBSDKDataAdopter parseOtherFilterConditionList:content];
        resultDic = @{
            @"conditionList":conditionList,
        };
        operationID = mk_sb_v2_taskReadFilterByOtherConditionsOperation;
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
    }else if ([cmd isEqualToString:@"0823"]) {
        //蓝牙Beacon电压上报开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadBeaconVoltageReportStatusOperation;
    }else if ([cmd isEqualToString:@"0831"]) {
        //GPS_L76K定位PDOP，单位0.1
        resultDic = @{@"pdop":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLCPDOPOperation;
    }else if ([cmd isEqualToString:@"0833"]) {
        //GPS_L76K定位成功时上报卫星信号强度开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadLCGNSSStatelliteDataReportStatusOperation;
    }else if ([cmd isEqualToString:@"0834"]) {
        //GPS_L76K上报海拔高度数据开关
        resultDic = @{@"isOn":@([content isEqualToString:@"01"])};
        operationID = mk_sb_v2_taskReadLCAltitudeReportStatusOperation;
    }else if ([cmd isEqualToString:@"0843"]) {
        //GPS_L76K粗定位超时时长，单位s
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLCPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0844"]) {
        //GPS_L76K精定位超时时长，单位s
        resultDic = @{@"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)]};
        operationID = mk_sb_v2_taskReadLCFineFixTimeoutOperation;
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
            @"longitude":[NSString stringWithFormat:@"%@",longitude],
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
            @"end":@(end),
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
    }else if ([cmd isEqualToString:@"0550"]) {
        //读取设备信息包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadDeviceInfoPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0551"]) {
        //读取心跳包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadHeartbeatPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0552"]) {
        //读取低电状态包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadLowPowerPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0553"]) {
        //读取关机信息包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadShutdownPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0554"]) {
        //读取事件信息包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadEventPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0555"]) {
        //读取定位数据包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadPositioningPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0556"]) {
        //读取电池消耗包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadBatteryPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055A"]) {
        //读取本地存储包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadLocalStoragePayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055B"]) {
        //读取极限GPS定位包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadGPSLimitPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055C"]) {
        //读取蓝牙网关Beacon数据包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadGatewayPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055D"]) {
        //读取产品配置包上行配置，Byte0:确认帧开关，Byte1:确认帧传输次数
        if (content.length < 4) {
            return @{};
        }
        resultDic = @{
            @"type":@([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]),
            @"retransmissionTimes":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)],
        };
        operationID = mk_sb_v2_taskReadProductConfigPayloadConfigOperation;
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
    }else if ([cmd isEqualToString:@"0750"]) {
        //读取网关Beacon上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBeaconContentOperation;
    }else if ([cmd isEqualToString:@"0751"]) {
        //读取网关UID上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayUIDContentOperation;
    }else if ([cmd isEqualToString:@"0752"]) {
        //读取网关URL上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayURLContentOperation;
    }else if ([cmd isEqualToString:@"0753"]) {
        //读取网关TLM上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayTLMContentOperation;
    }else if ([cmd isEqualToString:@"0754"]) {
        //读取网关BXP-Acc上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPAccContentOperation;
    }else if ([cmd isEqualToString:@"0755"]) {
        //读取网关BXP-TH上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPTHContentOperation;
    }else if ([cmd isEqualToString:@"0756"]) {
        //读取网关BXP-Info上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPInfoContentOperation;
    }else if ([cmd isEqualToString:@"0757"]) {
        //读取网关BXP-Tag上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPTagContentOperation;
    }else if ([cmd isEqualToString:@"0759"]) {
        //读取网关BXP-Tof上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPTofContentOperation;
    }else if ([cmd isEqualToString:@"075A"]) {
        //读取网关BXP-Pir上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPPirContentOperation;
    }else if ([cmd isEqualToString:@"075B"]) {
        //读取网关BXP-Beacon上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPBeaconContentOperation;
    }else if ([cmd isEqualToString:@"075C"]) {
        //读取网关BXP-Button上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayBXPButtonContentOperation;
    }else if ([cmd isEqualToString:@"075D"]) {
        //读取网关NanoBeacon上报内容，按位返回
        resultDic = @{@"bitList":[self bitListWithContent:content]};
        operationID = mk_sb_v2_taskReadGatewayNanoBeaconContentOperation;
    }else if ([cmd isEqualToString:@"0770"]) {
        //读取网关Other Type上报内容，按位返回
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(0, 2)]];
        BOOL macAddress = [[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL rssi = [[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL timestamp = [[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL advertising = [[binary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL response = [[binary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        resultDic = @{
            @"macAddress":@(macAddress),
            @"rssi":@(rssi),
            @"timestamp":@(timestamp),
            @"advertising":@(advertising),
            @"response":@(response),
        };
        operationID = mk_sb_v2_taskReadGatewayOtherTypeContentOperation;
    }else if ([cmd isEqualToString:@"0771"]) {
        //读取网关Other Type数据块选项
        resultDic = @{@"optionList":[MKSBSDKDataAdopter parseOtherBlockOptionList:content]};
        operationID = mk_sb_v2_taskReadGatewayOtherBlockOptionsOperation;
    }
    return [self dataParserGetDataSuccess:resultDic operationID:operationID];
}

+ (NSDictionary *)parseCustomConfigData:(NSString *)content cmd:(NSString *)cmd {
    mk_sb_taskOperationID operationID = mk_sb_defaultTaskOperationID;
    BOOL success = [content isEqualToString:@"01"];
    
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
    }else if ([cmd isEqualToString:@"010A"]) {
        operationID = mk_sb_v2_taskConfigLowPowerCondition1VoltageOperation;
    }else if ([cmd isEqualToString:@"010B"]) {
        operationID = mk_sb_v2_taskConfigLowPowerCondition1IntervalOperation;
    }else if ([cmd isEqualToString:@"010C"]) {
        operationID = mk_sb_v2_taskConfigLowPowerCondition1TimesOperation;
    }else if ([cmd isEqualToString:@"010D"]) {
        operationID = mk_sb_v2_taskConfigLowPowerCondition2VoltageOperation;
    }else if ([cmd isEqualToString:@"010E"]) {
        operationID = mk_sb_v2_taskConfigLowPowerCondition2IntervalOperation;
    }else if ([cmd isEqualToString:@"010F"]) {
        operationID = mk_sb_v2_taskConfigLowPowerCondition2TimesOperation;
    }else if ([cmd isEqualToString:@"0802"]) {
        operationID = mk_sb_v2_taskConfigGPSPositioningOperation;
    }else if ([cmd isEqualToString:@"0104"]) {
        operationID = mk_sb_v2_taskConfigLowPowerPromptOperation;
    }else if ([cmd isEqualToString:@"0106"]) {
        operationID = mk_sb_v2_taskConfigLowPowerPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"0108"]) {
        operationID = mk_sb_v2_taskConfigAutoPowerOnOperation;
    }else if ([cmd isEqualToString:@"0107"]) {
        operationID = mk_sb_v2_taskConfigLowPowerReportIntervalOperation;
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
    }else if ([cmd isEqualToString:@"067F"]) {
        operationID = mk_sb_v2_taskConfigAlarmPriorityOperation;
    }else if ([cmd isEqualToString:@"0680"]) {
        operationID = mk_sb_v2_taskConfigAlertTriggerModeOperation;
    }else if ([cmd isEqualToString:@"0681"]) {
        operationID = mk_sb_v2_taskConfigAlertExitTimeOperation;
    }else if ([cmd isEqualToString:@"0682"]) {
        operationID = mk_sb_v2_taskConfigAlertPosStrategyOperation;
    }else if ([cmd isEqualToString:@"0683"]) {
        operationID = mk_sb_v2_taskConfigAlertReportIntervalOperation;
    }else if ([cmd isEqualToString:@"0684"]) {
        operationID = mk_sb_v2_taskConfigAlertStartEventOperation;
    }else if ([cmd isEqualToString:@"0685"]) {
        operationID = mk_sb_v2_taskConfigAlertEndEventOperation;
    }else if ([cmd isEqualToString:@"0686"]) {
        operationID = mk_sb_v2_taskConfigAlertEndMethodOperation;
    }else if ([cmd isEqualToString:@"0687"]) {
        operationID = mk_sb_v2_taskConfigAlertFixCountOperation;
    }else if ([cmd isEqualToString:@"0688"]) {
        operationID = mk_sb_v2_taskConfigAlertFixIntervalByCountOperation;
    }else if ([cmd isEqualToString:@"0689"]) {
        operationID = mk_sb_v2_taskConfigAlertTimeoutByDurationOperation;
    }else if ([cmd isEqualToString:@"068A"]) {
        operationID = mk_sb_v2_taskConfigAlertFixIntervalByDurationOperation;
    }else if ([cmd isEqualToString:@"068B"]) {
        operationID = mk_sb_v2_taskConfigAlertBuzzerOperation;
    }else if ([cmd isEqualToString:@"068C"]) {
        operationID = mk_sb_v2_taskConfigAlertMotorIntensityOperation;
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
    }else if ([cmd isEqualToString:@"0696"]) {
        operationID = mk_sb_v2_taskConfigSosEndMethodOperation;
    }else if ([cmd isEqualToString:@"0697"]) {
        operationID = mk_sb_v2_taskConfigSosFixCountOperation;
    }else if ([cmd isEqualToString:@"0698"]) {
        operationID = mk_sb_v2_taskConfigSosFixIntervalByCountOperation;
    }else if ([cmd isEqualToString:@"0699"]) {
        operationID = mk_sb_v2_taskConfigSosTimeoutByDurationOperation;
    }else if ([cmd isEqualToString:@"069A"]) {
        operationID = mk_sb_v2_taskConfigSosFixIntervalByDurationOperation;
    }else if ([cmd isEqualToString:@"069B"]) {
        operationID = mk_sb_v2_taskConfigSosBuzzerOperation;
    }else if ([cmd isEqualToString:@"069C"]) {
        operationID = mk_sb_v2_taskConfigSosMotorIntensityOperation;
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
    }else if ([cmd isEqualToString:@"0900"]) {
        operationID = mk_sb_v2_taskReadNumberOfDaysStoredDataOperation;
    }else if ([cmd isEqualToString:@"0901"]) {
        operationID = mk_sb_v2_taskClearAllDatasOperation;
    }else if ([cmd isEqualToString:@"0902"]) {
        operationID = mk_sb_v2_taskPauseSendLocalDataOperation;
    }else if ([cmd isEqualToString:@"0400"]) {
        operationID = mk_sb_v2_taskConfigScanningPHYTypeOperation;
    }else if ([cmd isEqualToString:@"0401"]) {
        operationID = mk_sb_v2_taskConfigRssiFilterValueOperation;
    }else if ([cmd isEqualToString:@"0402"]) {
        operationID = mk_sb_v2_taskConfigFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"0410"]) {
        //配置精准过滤MAC开关
        operationID = mk_sb_v2_taskConfigFilterByMacPreciseMatchOperation;
    }else if ([cmd isEqualToString:@"0411"]) {
        //配置反向过滤MAC开关
        operationID = mk_sb_v2_taskConfigFilterByMacReverseFilterOperation;
    }else if ([cmd isEqualToString:@"0412"]) {
        //配置MAC过滤规则
        operationID = mk_sb_v2_taskConfigFilterMACAddressListOperation;
    }else if ([cmd isEqualToString:@"0418"]) {
        //配置精准过滤Adv Name开关
        operationID = mk_sb_v2_taskConfigFilterByAdvNamePreciseMatchOperation;
    }else if ([cmd isEqualToString:@"0419"]) {
        //配置反向过滤Adv Name开关
        operationID = mk_sb_v2_taskConfigFilterByAdvNameReverseFilterOperation;
    }else if ([cmd isEqualToString:@"0420"]) {
        //配置iBeacon类型过滤开关
        operationID = mk_sb_v2_taskConfigFilterByBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"0421"]) {
        //配置iBeacon类型过滤Major范围
        operationID = mk_sb_v2_taskConfigFilterByBeaconMajorOperation;
    }else if ([cmd isEqualToString:@"0422"]) {
        //配置iBeacon类型过滤Minor范围
        operationID = mk_sb_v2_taskConfigFilterByBeaconMinorOperation;
    }else if ([cmd isEqualToString:@"0423"]) {
        //配置iBeacon类型过滤UUID
        operationID = mk_sb_v2_taskConfigFilterByBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"0428"]) {
        //配置UID类型过滤开关
        operationID = mk_sb_v2_taskConfigFilterByUIDStatusOperation;
    }else if ([cmd isEqualToString:@"0429"]) {
        //配置UID类型过滤Namespace ID.
        operationID = mk_sb_v2_taskConfigFilterByUIDNamespaceIDOperation;
    }else if ([cmd isEqualToString:@"042a"]) {
        //配置UID类型过滤Instace ID.
        operationID = mk_sb_v2_taskConfigFilterByUIDInstanceIDOperation;
    }else if ([cmd isEqualToString:@"0430"]) {
        //配置URL类型过滤开关
        operationID = mk_sb_v2_taskConfigFilterByURLStatusOperation;
    }else if ([cmd isEqualToString:@"0431"]) {
        //配置URL类型过滤的内容
        operationID = mk_sb_v2_taskConfigFilterByURLContentOperation;
    }else if ([cmd isEqualToString:@"0438"]) {
        //配置TLM类型开关
        operationID = mk_sb_v2_taskConfigFilterByTLMStatusOperation;
    }else if ([cmd isEqualToString:@"0439"]) {
        //配置TLM过滤数据类型
        operationID = mk_sb_v2_taskConfigFilterByTLMVersionOperation;
    }else if ([cmd isEqualToString:@"0440"]) {
        //配置BXP-iBeacon类型过滤开关
        operationID = mk_sb_v2_taskConfigFilterByBXPBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"0441"]) {
        //配置BXP-iBeacon类型过滤Major范围
        operationID = mk_sb_v2_taskConfigFilterByBXPBeaconMajorOperation;
    }else if ([cmd isEqualToString:@"0442"]) {
        //配置BXP-iBeacon类型过滤Minor范围
        operationID = mk_sb_v2_taskConfigFilterByBXPBeaconMinorOperation;
    }else if ([cmd isEqualToString:@"0443"]) {
        //配置BXP-iBeacon类型过滤UUID
        operationID = mk_sb_v2_taskConfigFilterByBXPBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"0450"]) {
        //配置BeaconX Pro-ACC设备过滤开关
        operationID = mk_sb_v2_taskConfigBXPAccFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0458"]) {
        //配置BeaconX Pro-TH设备过滤开关
        operationID = mk_sb_v2_taskConfigBXPTHFilterStatusOperation;
    }else if ([cmd isEqualToString:@"0460"]) {
        //配置BXP-DeviceInfo过滤开关
        operationID = mk_sb_v2_taskConfigFilterByBXPDeviceInfoStatusOperation;
    }else if ([cmd isEqualToString:@"0468"]) {
        //配置BXP-Button过滤开关
        operationID = mk_sb_v2_taskConfigFilterByBXPButtonStatusOperation;
    }else if ([cmd isEqualToString:@"0469"]) {
        //配置BXP-Button类型过滤内容
        operationID = mk_sb_v2_taskConfigFilterByBXPButtonAlarmStatusOperation;
    }else if ([cmd isEqualToString:@"0470"]) {
        //配置BXP-T&S TagID类型过滤开关
        operationID = mk_sb_v2_taskConfigFilterByBXPTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"0471"]) {
        //配置BXP-T&S TagID类型精准过滤Tag-ID开关
        operationID = mk_sb_v2_taskConfigPreciseMatchTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"0472"]) {
        //配置BXP-T&S TagID类型反向过滤Tag-ID开关
        operationID = mk_sb_v2_taskConfigReverseFilterTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"0473"]) {
        //配置BXP-T&S TagID过滤规则
        operationID = mk_sb_v2_taskConfigFilterBXPTagIDListOperation;
    }else if ([cmd isEqualToString:@"0478"]) {
        //配置BXP-TOF设备过滤开关
        operationID = mk_sb_v2_taskConfigFilterByTofStatusOperation;
    }else if ([cmd isEqualToString:@"0479"]) {
        //配置BXP-TOF设备过滤开关
        operationID = mk_sb_v2_taskConfigFilterBXPTofListOperation;
    }else if ([cmd isEqualToString:@"0480"]) {
        //配置PIR设备过滤开关
        operationID = mk_sb_v2_taskConfigFilterByPirStatusOperation;
    }else if ([cmd isEqualToString:@"0481"]) {
        //配置PIR设备过滤sensor_detection_status
        operationID = mk_sb_v2_taskConfigFilterByPirDetectionStatusOperation;
    }else if ([cmd isEqualToString:@"0482"]) {
        //配置PIR设备过滤sensor_sensitivity
        operationID = mk_sb_v2_taskConfigFilterByPirSensorSensitivityOperation;
    }else if ([cmd isEqualToString:@"0483"]) {
        //配置PIR设备过滤door_status
        operationID = mk_sb_v2_taskConfigFilterByPirDoorStatusOperation;
    }else if ([cmd isEqualToString:@"0484"]) {
        //配置PIR设备过滤delay_response_status
        operationID = mk_sb_v2_taskConfigFilterByPirDelayResponseStatusOperation;
    }else if ([cmd isEqualToString:@"0485"]) {
        //配置PIR设备Major过滤范围
        operationID = mk_sb_v2_taskConfigFilterByPirMajorOperation;
    }else if ([cmd isEqualToString:@"0486"]) {
        //配置PIR设备Minor过滤范围
        operationID = mk_sb_v2_taskConfigFilterByPirMinorOperation;
    }else if ([cmd isEqualToString:@"0490"]) {
        //配置NanoBeaconInfo类型过滤开关
        operationID = mk_sb_v2_taskConfigFilterByNanoBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"0491"]) {
        //配置NanoBeaconInfo类型过滤ADV TYPE
        operationID = mk_sb_v2_taskConfigFilterByNanoBeaconAdvTypeOperation;
    }else if ([cmd isEqualToString:@"0492"]) {
        //配置NanoBeaconInfo类型过滤Trigger Status
        operationID = mk_sb_v2_taskConfigFilterByNanoBeaconTriggerStatusOperation;
    }else if ([cmd isEqualToString:@"04D0"]) {
        //配置iBeacon上报内容
        operationID = mk_sb_v2_taskConfigBeaconContentOperation;
    }else if ([cmd isEqualToString:@"04D1"]) {
        //配置UID上报内容
        operationID = mk_sb_v2_taskConfigUIDContentOperation;
    }else if ([cmd isEqualToString:@"04D2"]) {
        //配置URL上报内容
        operationID = mk_sb_v2_taskConfigURLContentOperation;
    }else if ([cmd isEqualToString:@"04D3"]) {
        //配置TLM上报内容
        operationID = mk_sb_v2_taskConfigTLMContentOperation;
    }else if ([cmd isEqualToString:@"04D4"]) {
        //配置BXP-ACC上报内容
        operationID = mk_sb_v2_taskConfigBXPACCContentOperation;
    }else if ([cmd isEqualToString:@"04D5"]) {
        //配置BXP-TH上报内容
        operationID = mk_sb_v2_taskConfigBXPTHContentOperation;
    }else if ([cmd isEqualToString:@"04D6"]) {
        //配置BXP-Device Info上报内容
        operationID = mk_sb_v2_taskConfigBXPDeviceInfoContentOperation;
    }else if ([cmd isEqualToString:@"04D7"]) {
        //配置BXP-T&S上报内容
        operationID = mk_sb_v2_taskConfigBXPTagContentOperation;
    }else if ([cmd isEqualToString:@"04D9"]) {
        //配置BXP-Tof上报内容
        operationID = mk_sb_v2_taskConfigBXPTofContentOperation;
    }else if ([cmd isEqualToString:@"04DA"]) {
        //配置BXP-Pir上报内容
        operationID = mk_sb_v2_taskConfigBXPPirContentOperation;
    }else if ([cmd isEqualToString:@"04DB"]) {
        //配置BXP-iBeacon上报内容
        operationID = mk_sb_v2_taskConfigBXPBeaconContentOperation;
    }else if ([cmd isEqualToString:@"04DC"]) {
        //配置BXP-Button上报内容
        operationID = mk_sb_v2_taskConfigBXPButtonContentOperation;
    }else if ([cmd isEqualToString:@"04DD"]) {
        //配置NanoBeacon
        operationID = mk_sb_v2_taskConfigNanoBeaconContentOperation;
    }else if ([cmd isEqualToString:@"04EF"]) {
        //配置Other上报数据块
        operationID = mk_sb_v2_taskConfigOtherBlockOptionsOperation;
    }else if ([cmd isEqualToString:@"04F8"]) {
        //配置Other过滤关系开关
        operationID = mk_sb_v2_taskConfigFilterByOtherStatusOperation;
    }else if ([cmd isEqualToString:@"04F9"]) {
        //配置Other过滤条件逻辑关系
        operationID = mk_sb_v2_taskConfigFilterByOtherRelationshipOperation;
    }else if ([cmd isEqualToString:@"04FA"]) {
        //配置Other过滤条件列表
        operationID = mk_sb_v2_taskConfigFilterByOtherConditionsOperation;
    }else if ([cmd isEqualToString:@"0820"]) {
        operationID = mk_sb_v2_taskConfigBluetoothFixMechanismOperation;
    }else if ([cmd isEqualToString:@"0821"]) {
        operationID = mk_sb_v2_taskConfigBlePositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0822"]) {
        operationID = mk_sb_v2_taskConfigBlePositioningNumberOfMacOperation;
    }else if ([cmd isEqualToString:@"0823"]) {
        operationID = mk_sb_v2_taskConfigBeaconVoltageReportStatusOperation;
    }else if ([cmd isEqualToString:@"0831"]) {
        operationID = mk_sb_v2_taskConfigLCPDOPOperation;
    }else if ([cmd isEqualToString:@"0833"]) {
        operationID = mk_sb_v2_taskConfigLCGNSSStatelliteDataReportStatusOperation;
    }else if ([cmd isEqualToString:@"0834"]) {
        operationID = mk_sb_v2_taskConfigLCAltitudeReportStatusOperation;
    }else if ([cmd isEqualToString:@"0843"]) {
        operationID = mk_sb_v2_taskConfigLCPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"0844"]) {
        operationID = mk_sb_v2_taskConfigLCFineFixTimeoutOperation;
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
    }else if ([cmd isEqualToString:@"0550"]) {
        //配置设备信息包上行配置
        operationID = mk_sb_v2_taskConfigDeviceInfoPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0551"]) {
        //配置心跳包上行配置
        operationID = mk_sb_v2_taskConfigHeartbeatPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0552"]) {
        //配置低电状态包上行配置
        operationID = mk_sb_v2_taskConfigLowPowerPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0553"]) {
        //配置关机信息包上行配置
        operationID = mk_sb_v2_taskConfigShutdownPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0554"]) {
        //配置事件信息包上行配置
        operationID = mk_sb_v2_taskConfigEventPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0555"]) {
        //配置定位数据包上行配置
        operationID = mk_sb_v2_taskConfigPositioningPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"0556"]) {
        //配置电池消耗包上行配置
        operationID = mk_sb_v2_taskConfigBatteryPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055A"]) {
        //配置本地存储包上行配置
        operationID = mk_sb_v2_taskConfigLocalStoragePayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055B"]) {
        //配置极限GPS定位包上行配置
        operationID = mk_sb_v2_taskConfigGPSLimitPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055C"]) {
        //配置蓝牙网关Beacon数据包上行配置
        operationID = mk_sb_v2_taskConfigGatewayPayloadConfigOperation;
    }else if ([cmd isEqualToString:@"055D"]) {
        //配置产品配置包上行配置
        operationID = mk_sb_v2_taskConfigProductConfigPayloadConfigOperation;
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
    }else if ([cmd isEqualToString:@"0770"]) {
        operationID = mk_sb_v2_taskConfigGatewayOtherTypeContentOperation;
    }else if ([cmd isEqualToString:@"0771"]) {
        operationID = mk_sb_v2_taskConfigGatewayOtherBlockOptionsOperation;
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
    }else if ([cmd isEqualToString:@"0750"]) {
        //配置网关Beacon上报内容
        operationID = mk_sb_v2_taskConfigGatewayBeaconContentOperation;
    }else if ([cmd isEqualToString:@"0751"]) {
        //配置网关UID上报内容
        operationID = mk_sb_v2_taskConfigGatewayUIDContentOperation;
    }else if ([cmd isEqualToString:@"0752"]) {
        //配置网关URL上报内容
        operationID = mk_sb_v2_taskConfigGatewayURLContentOperation;
    }else if ([cmd isEqualToString:@"0753"]) {
        //配置网关TLM上报内容
        operationID = mk_sb_v2_taskConfigGatewayTLMContentOperation;
    }else if ([cmd isEqualToString:@"0754"]) {
        //配置网关BXP-Acc上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPAccContentOperation;
    }else if ([cmd isEqualToString:@"0755"]) {
        //配置网关BXP-TH上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPTHContentOperation;
    }else if ([cmd isEqualToString:@"0756"]) {
        //配置网关BXP-Info上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPInfoContentOperation;
    }else if ([cmd isEqualToString:@"0757"]) {
        //配置网关BXP-Tag上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPTagContentOperation;
    }else if ([cmd isEqualToString:@"0759"]) {
        //配置网关BXP-Tof上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPTofContentOperation;
    }else if ([cmd isEqualToString:@"075A"]) {
        //配置网关BXP-Pir上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPPirContentOperation;
    }else if ([cmd isEqualToString:@"075B"]) {
        //配置网关BXP-Beacon上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPBeaconContentOperation;
    }else if ([cmd isEqualToString:@"075C"]) {
        //配置网关BXP-Button上报内容
        operationID = mk_sb_v2_taskConfigGatewayBXPButtonContentOperation;
    }else if ([cmd isEqualToString:@"075D"]) {
        //配置网关NanoBeacon上报内容
        operationID = mk_sb_v2_taskConfigGatewayNanoBeaconContentOperation;
    }
    return [self dataParserGetDataSuccess:@{@"success":@(success)} operationID:operationID];
}

#pragma mark -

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

+ (NSDictionary *)dataParserGetDataSuccess:(NSDictionary *)returnData operationID:(mk_sb_taskOperationID)operationID{
    if (!returnData) {
        return @{};
    }
    return @{@"returnData":returnData,@"operationID":@(operationID)};
}

@end
