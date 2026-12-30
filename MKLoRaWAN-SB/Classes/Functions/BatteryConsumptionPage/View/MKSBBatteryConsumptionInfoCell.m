//
//  MKSBBatteryConsumptionInfoCell.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKSBBatteryConsumptionInfoCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKCustomUIAdopter.h"

@implementation MKSBBatteryConsumptionInfoCellModel
@end

@interface MKSBBatteryConsumptionInfoCell ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *batteryPowerLabel;

@property (nonatomic, strong)UILabel *loraPowerLabel;

@property (nonatomic, strong)UILabel *loraSendCountLabel;

@property (nonatomic, strong)UILabel *workTimeLabel;

@property (nonatomic, strong)UILabel *advCountLabel;

@property (nonatomic, strong)UILabel *axisSleepTimeLabel;

@property (nonatomic, strong)UILabel *axisWakeupTimeLabel;

@property (nonatomic, strong)UILabel *buzzerNormalTimeLabel;

@property (nonatomic, strong)UILabel *buzzerAlarmTimeLabel;

@property (nonatomic, strong)UILabel *motorVibrationTimeLabel;

@property (nonatomic, strong)UILabel *bleFixTimeLabel;

@property (nonatomic, strong)UILabel *wifiFixTimeLabel;

@property (nonatomic, strong)UILabel *gpsL76KTimeLabel;

@property (nonatomic, strong)UILabel *gpsLr1110TimeLabel;

@property (nonatomic, strong)UILabel *bleGatewayScanTimeLabel;

@property (nonatomic, strong)UILabel *powerIndicatorTimeLabel;

@property (nonatomic, strong)UILabel *positioningIndicatorTimeLabel;

@property (nonatomic, strong)UILabel *networkIndicatorTimeLabel;

@property (nonatomic, strong)UILabel *alarmIndicatorTimeLabel;

@property (nonatomic, strong)UILabel *motionStaticReportCountLabel;

@property (nonatomic, strong)UILabel *motionMovingReportCountLabel;

@property (nonatomic, strong)NSArray<UILabel *> *valueLabelList;

@end

@implementation MKSBBatteryConsumptionInfoCell

+ (MKSBBatteryConsumptionInfoCell *)initCellWithTableView:(UITableView *)tableView {
    MKSBBatteryConsumptionInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKSBBatteryConsumptionInfoCellIdenty"];
    if (!cell) {
        cell = [[MKSBBatteryConsumptionInfoCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKSBBatteryConsumptionInfoCellIdenty"];
    }
    return cell;
}

+ (CGFloat)cellHeight {
    CGFloat height = 10.f + MKFont(15.f).lineHeight;
    height += (MKFont(13.f).lineHeight + 10.f) * 21;
    return height + 10.f;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        for (UILabel *label in self.valueLabelList) {
            [self.contentView addSubview:label];
        }
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    UIView *lastView = self.msgLabel;
    for (UILabel *label in self.valueLabelList) {
        [label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.right.mas_equalTo(-15.f);
            make.top.mas_equalTo(lastView.mas_bottom).mas_offset(10.f);
            make.height.mas_equalTo(MKFont(13.f).lineHeight);
        }];
        lastView = label;
    }
}

#pragma mark - setter
- (void)setDataModel:(MKSBBatteryConsumptionInfoCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKSBBatteryConsumptionInfoCellModel.class]) {
        return;
    }
    self.msgLabel.text = SafeStr(_dataModel.msg);
    self.batteryPowerLabel.text = [NSString stringWithFormat:@"%.3f %@",([_dataModel.batteryPower doubleValue] * 0.001),@"mAH"];
    self.loraPowerLabel.text = [SafeStr(_dataModel.loraPowerConsumption) stringByAppendingString:@" mAS"];
    self.loraSendCountLabel.text = [SafeStr(_dataModel.loraSendCount) stringByAppendingString:@" times"];
    self.workTimeLabel.text = [SafeStr(_dataModel.workTimes) stringByAppendingString:@" s"];
    self.advCountLabel.text = [SafeStr(_dataModel.advCount) stringByAppendingString:@" times"];
    self.axisSleepTimeLabel.text = [SafeStr(_dataModel.axisSleepTime) stringByAppendingString:@" s"];
    self.axisWakeupTimeLabel.text = [SafeStr(_dataModel.axisWakeupTime) stringByAppendingString:@" s"];
    self.buzzerNormalTimeLabel.text = [SafeStr(_dataModel.buzzerNormalTime) stringByAppendingString:@" s"];
    self.buzzerAlarmTimeLabel.text = [SafeStr(_dataModel.buzzerAlarmTime) stringByAppendingString:@" s"];
    self.motorVibrationTimeLabel.text = [SafeStr(_dataModel.motorVibrationTime) stringByAppendingString:@" s"];
    self.bleFixTimeLabel.text = [SafeStr(_dataModel.bleFixTime) stringByAppendingString:@" s"];
    self.wifiFixTimeLabel.text = [SafeStr(_dataModel.wifiFixTime) stringByAppendingString:@" s"];
    self.gpsL76KTimeLabel.text = [SafeStr(_dataModel.gpsL76KTime) stringByAppendingString:@" s"];
    self.gpsLr1110TimeLabel.text = [SafeStr(_dataModel.gpsLr1110Time) stringByAppendingString:@" s"];
    self.bleGatewayScanTimeLabel.text = [SafeStr(_dataModel.bleGatewayScanTime) stringByAppendingString:@" s"];
    self.powerIndicatorTimeLabel.text = [SafeStr(_dataModel.powerIndicatorTime) stringByAppendingString:@" s"];
    self.positioningIndicatorTimeLabel.text = [SafeStr(_dataModel.positioningIndicatorTime) stringByAppendingString:@" s"];
    self.networkIndicatorTimeLabel.text = [SafeStr(_dataModel.networkIndicatorTime) stringByAppendingString:@" s"];
    self.alarmIndicatorTimeLabel.text = [SafeStr(_dataModel.alarmIndicatorTime) stringByAppendingString:@" s"];
    self.motionStaticReportCountLabel.text = [SafeStr(_dataModel.motionStaticReportCount) stringByAppendingString:@" times"];
    self.motionMovingReportCountLabel.text = [SafeStr(_dataModel.motionMovingReportCount) stringByAppendingString:@" times"];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
    }
    return _msgLabel;
}

- (UILabel *)batteryPowerLabel {
    if (!_batteryPowerLabel) {
        _batteryPowerLabel = [self fetchValueLabel];
    }
    return _batteryPowerLabel;
}

- (UILabel *)loraPowerLabel {
    if (!_loraPowerLabel) {
        _loraPowerLabel = [self fetchValueLabel];
    }
    return _loraPowerLabel;
}

- (UILabel *)loraSendCountLabel {
    if (!_loraSendCountLabel) {
        _loraSendCountLabel = [self fetchValueLabel];
    }
    return _loraSendCountLabel;
}

- (UILabel *)workTimeLabel {
    if (!_workTimeLabel) {
        _workTimeLabel = [self fetchValueLabel];
    }
    return _workTimeLabel;
}

- (UILabel *)advCountLabel {
    if (!_advCountLabel) {
        _advCountLabel = [self fetchValueLabel];
    }
    return _advCountLabel;
}

- (UILabel *)axisSleepTimeLabel {
    if (!_axisSleepTimeLabel) {
        _axisSleepTimeLabel = [self fetchValueLabel];
    }
    return _axisSleepTimeLabel;
}

- (UILabel *)axisWakeupTimeLabel {
    if (!_axisWakeupTimeLabel) {
        _axisWakeupTimeLabel = [self fetchValueLabel];
    }
    return _axisWakeupTimeLabel;
}

- (UILabel *)buzzerNormalTimeLabel {
    if (!_buzzerNormalTimeLabel) {
        _buzzerNormalTimeLabel = [self fetchValueLabel];
    }
    return _buzzerNormalTimeLabel;
}

- (UILabel *)buzzerAlarmTimeLabel {
    if (!_buzzerAlarmTimeLabel) {
        _buzzerAlarmTimeLabel = [self fetchValueLabel];
    }
    return _buzzerAlarmTimeLabel;
}

- (UILabel *)motorVibrationTimeLabel {
    if (!_motorVibrationTimeLabel) {
        _motorVibrationTimeLabel = [self fetchValueLabel];
    }
    return _motorVibrationTimeLabel;
}

- (UILabel *)bleFixTimeLabel {
    if (!_bleFixTimeLabel) {
        _bleFixTimeLabel = [self fetchValueLabel];
    }
    return _bleFixTimeLabel;
}

- (UILabel *)wifiFixTimeLabel {
    if (!_wifiFixTimeLabel) {
        _wifiFixTimeLabel = [self fetchValueLabel];
    }
    return _wifiFixTimeLabel;
}

- (UILabel *)gpsL76KTimeLabel {
    if (!_gpsL76KTimeLabel) {
        _gpsL76KTimeLabel = [self fetchValueLabel];
    }
    return _gpsL76KTimeLabel;
}

- (UILabel *)gpsLr1110TimeLabel {
    if (!_gpsLr1110TimeLabel) {
        _gpsLr1110TimeLabel = [self fetchValueLabel];
    }
    return _gpsLr1110TimeLabel;
}

- (UILabel *)bleGatewayScanTimeLabel {
    if (!_bleGatewayScanTimeLabel) {
        _bleGatewayScanTimeLabel = [self fetchValueLabel];
    }
    return _bleGatewayScanTimeLabel;
}

- (UILabel *)powerIndicatorTimeLabel {
    if (!_powerIndicatorTimeLabel) {
        _powerIndicatorTimeLabel = [self fetchValueLabel];
    }
    return _powerIndicatorTimeLabel;
}

- (UILabel *)positioningIndicatorTimeLabel {
    if (!_positioningIndicatorTimeLabel) {
        _positioningIndicatorTimeLabel = [self fetchValueLabel];
    }
    return _positioningIndicatorTimeLabel;
}

- (UILabel *)networkIndicatorTimeLabel {
    if (!_networkIndicatorTimeLabel) {
        _networkIndicatorTimeLabel = [self fetchValueLabel];
    }
    return _networkIndicatorTimeLabel;
}

- (UILabel *)alarmIndicatorTimeLabel {
    if (!_alarmIndicatorTimeLabel) {
        _alarmIndicatorTimeLabel = [self fetchValueLabel];
    }
    return _alarmIndicatorTimeLabel;
}

- (UILabel *)motionStaticReportCountLabel {
    if (!_motionStaticReportCountLabel) {
        _motionStaticReportCountLabel = [self fetchValueLabel];
    }
    return _motionStaticReportCountLabel;
}

- (UILabel *)motionMovingReportCountLabel {
    if (!_motionMovingReportCountLabel) {
        _motionMovingReportCountLabel = [self fetchValueLabel];
    }
    return _motionMovingReportCountLabel;
}

- (NSArray<UILabel *> *)valueLabelList {
    if (!_valueLabelList) {
        _valueLabelList = @[
            self.batteryPowerLabel,
            self.loraPowerLabel,
            self.loraSendCountLabel,
            self.workTimeLabel,
            self.advCountLabel,
            self.axisSleepTimeLabel,
            self.axisWakeupTimeLabel,
            self.buzzerNormalTimeLabel,
            self.buzzerAlarmTimeLabel,
            self.motorVibrationTimeLabel,
            self.bleFixTimeLabel,
            self.wifiFixTimeLabel,
            self.gpsL76KTimeLabel,
            self.gpsLr1110TimeLabel,
            self.bleGatewayScanTimeLabel,
            self.powerIndicatorTimeLabel,
            self.positioningIndicatorTimeLabel,
            self.networkIndicatorTimeLabel,
            self.alarmIndicatorTimeLabel,
            self.motionStaticReportCountLabel,
            self.motionMovingReportCountLabel,
        ];
    }
    return _valueLabelList;
}

- (UILabel *)fetchValueLabel {
    UILabel *label = [[UILabel alloc] init];
    label.textColor = DEFAULT_TEXT_COLOR;
    label.textAlignment = NSTextAlignmentLeft;
    label.font = MKFont(13.f);
    return label;
}

@end
