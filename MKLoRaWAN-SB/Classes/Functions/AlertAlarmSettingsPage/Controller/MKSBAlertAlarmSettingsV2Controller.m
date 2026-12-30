//
//  MKSBAlertAlarmSettingsV2Controller.m
//  MKLoRaWAN-SB
//
//  Created by aa on 2024/7/1.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKSBAlertAlarmSettingsV2Controller.h"

#import "Masonry.h"

#import "MLInputDodger.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"

#import "MKHudManager.h"
#import "MKTextFieldCell.h"
#import "MKTextSwitchCell.h"
#import "MKTextButtonCell.h"
#import "MKTableSectionLineHeader.h"
#import "MKLoRaAlarmFunctionCell.h"

#import "MKSBAlertAlarmSettingsV2Model.h"

@interface MKSBAlertAlarmSettingsV2Controller ()<UITableViewDelegate,
UITableViewDataSource,
MKTextFieldCellDelegate,
mk_textSwitchCellDelegate,
MKTextButtonCellDelegate,
MKLoRaAlarmFunctionCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

///Trigger Mode
@property (nonatomic, strong)NSMutableArray *section0List;

///Exit Alert Alarm
@property (nonatomic, strong)NSMutableArray *section1List;

///Positioning Strategy、Reporting Data Logic
@property (nonatomic, strong)NSMutableArray *section2List;

///Notify Event On Alert Start/End
@property (nonatomic, strong)NSMutableArray *section3List;

///Sound Types、Vibration Intensity
@property (nonatomic, strong)NSMutableArray *section4List;

///Continuous Alarm Settings
@property (nonatomic, strong)NSMutableArray *section5List;

///Exit By Report Count Settings
@property (nonatomic, strong)NSMutableArray *section6List;

///Exit By Alarm Duration Settings
@property (nonatomic, strong)NSMutableArray *section7List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKSBAlertAlarmSettingsV2Model *dataModel;

@end

@implementation MKSBAlertAlarmSettingsV2Controller

- (void)dealloc {
    NSLog(@"MKSBAlertAlarmSettingsV2Controller销毁");
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    self.view.shiftHeightAsDodgeViewForMLInputDodger = 50.0f;
    [self.view registerAsDodgeViewForMLInputDodgerWithOriginalY:self.view.frame.origin.y];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self readDataFromDevice];
}

#pragma mark - super method
- (void)rightButtonMethod {
    [self configDataToDevice];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    if (section == 0 || section == 4) {
        return 10.f;
    }
    if (section == 1 || section == 2 || section == 3) {
        return 0.f;
    }
    return 30.f;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    MKTableSectionLineHeader *headerView = [MKTableSectionLineHeader initHeaderViewWithTableView:tableView];
    headerView.headerModel = self.headerList[section];
    return headerView;
}

#pragma mark - UITableViewDataSource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.headerList.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return self.section0List.count;
    }
    if (section == 1) {
        return self.section1List.count;
    }
    if (section == 2) {
        return self.section2List.count;
    }
    if (section == 3) {
        return self.section3List.count;
    }
    if (section == 4) {
        return self.section4List.count;
    }
    if (section == 5) {
        return self.section5List.count;
    }
    if (section == 6) {
        return self.section6List.count;
    }
    return self.section7List.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0 || indexPath.section == 2 || indexPath.section == 4) {
        //Trigger Mode、Positioning Strategy、Reporting Data Logic、Sound Types、Vibration Intensity
        MKTextButtonCell *cell = [MKTextButtonCell initCellWithTableView:tableView];
        if (indexPath.section == 0) {
            cell.dataModel = self.section0List[indexPath.row];
        }else if (indexPath.section == 2) {
            cell.dataModel = self.section2List[indexPath.row];
        }else {
            cell.dataModel = self.section4List[indexPath.row];
        }
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 1) {
        //Exit Alert Alarm
        MKLoRaAlarmFunctionCell *cell = [MKLoRaAlarmFunctionCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 3) {
        //Notify Event On Alert Start/End
        MKTextSwitchCell *cell = [MKTextSwitchCell initCellWithTableView:tableView];
        cell.dataModel = self.section3List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
    if (indexPath.section == 5) {
        cell.dataModel = self.section5List[indexPath.row];
    }else if (indexPath.section == 6) {
        cell.dataModel = self.section6List[indexPath.row];
    }else {
        cell.dataModel = self.section7List[indexPath.row];
    }
    cell.delegate = self;
    return cell;
}

#pragma mark - MKLoRaAlarmFunctionCellDelegate
- (void)mk_loraModule_exitAlarmTypeChanged:(NSString *)value {
    //Exit Alert Alarm
    MKLoRaAlarmFunctionCellModel *cellModel = self.section1List[0];
    cellModel.exitTime = value;
    self.dataModel.exitTime = value;
}

#pragma mark - MKTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// @param index 当前cell所在的index
/// @param value 当前textField的值
- (void)mk_deviceTextCellValueChanged:(NSInteger)index textValue:(NSString *)value {
    if (index == 0) {
        //Report Interval
        MKTextFieldCellModel *cellModel = self.section5List[0];
        cellModel.textFieldValue = value;
        self.dataModel.interval = value;
        return;
    }
    if (index == 1) {
        //Max. Report Count
        MKTextFieldCellModel *cellModel = self.section6List[0];
        cellModel.textFieldValue = value;
        self.dataModel.fixCount = value;
        return;
    }
    if (index == 2) {
        //Report Interval
        MKTextFieldCellModel *cellModel = self.section6List[1];
        cellModel.textFieldValue = value;
        self.dataModel.fixIntervalByCount = value;
        return;
    }
    if (index == 3) {
        //Max. Alarm Duration
        MKTextFieldCellModel *cellModel = self.section7List[0];
        cellModel.textFieldValue = value;
        self.dataModel.timeoutByDuration = value;
        return;
    }
    if (index == 4) {
        //Report Interval
        MKTextFieldCellModel *cellModel = self.section7List[1];
        cellModel.textFieldValue = value;
        self.dataModel.fixIntervalByDuration = value;
        return;
    }
}

#pragma mark - mk_textSwitchCellDelegate
/// 开关状态发生改变了
/// @param isOn 当前开关状态
/// @param index 当前cell所在的index
- (void)mk_textSwitchCellStatusChanged:(BOOL)isOn index:(NSInteger)index {
    if (index == 0) {
        //Notify Event On Alert Start
        MKTextSwitchCellModel *cellModel = self.section3List[0];
        cellModel.isOn = isOn;
        self.dataModel.start = isOn;
        return;
    }
    if (index == 1) {
        //Notify Event On Alert End
        MKTextSwitchCellModel *cellModel = self.section3List[1];
        cellModel.isOn = isOn;
        self.dataModel.end = isOn;
        return;
    }
}

#pragma mark - MKTextButtonCellDelegate
/// 右侧按钮点击触发的回调事件
/// @param index 当前cell所在的index
/// @param dataListIndex 点击按钮选中的dataList里面的index
/// @param value dataList[dataListIndex]
- (void)mk_loraTextButtonCellSelected:(NSInteger)index
                        dataListIndex:(NSInteger)dataListIndex
                                value:(NSString *)value {
    if (index == 0) {
        //Alert Trigger Mode
        MKTextButtonCellModel *cellModel = self.section0List[0];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.mode = dataListIndex;
        return;
    }
    if (index == 1) {
        //Positioning Strategy Of Alert
        MKTextButtonCellModel *cellModel = self.section2List[0];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.strategy = dataListIndex;
        return;
    }
    if (index == 2) {
        //Alert Reporting Data Logic
        MKTextButtonCellModel *cellModel = self.section2List[1];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.endMethod = dataListIndex;
        return;
    }
    if (index == 3) {
        //Alert Alarm Sound Types
        MKTextButtonCellModel *cellModel = self.section4List[0];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.buzzer = dataListIndex;
        return;
    }
    if (index == 4) {
        //Alert Alarm Vibration Intensity
        MKTextButtonCellModel *cellModel = self.section4List[1];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.motorIntensity = [self vibrationValueWithIndex:dataListIndex];
        return;
    }
}

#pragma mark - interface
- (void)readDataFromDevice {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self loadSectionDatas];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)configDataToDevice {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel configDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - loadSectionDatas
- (void)loadSectionDatas {
    [self loadSection0Datas];
    [self loadSection1Datas];
    [self loadSection2Datas];
    [self loadSection3Datas];
    [self loadSection4Datas];
    [self loadSection5Datas];
    [self loadSection6Datas];
    [self loadSection7Datas];
    
    NSArray *titles = @[@"",@"",@"",@"",@"",@"Continuous Alarm Settings",@"Exit By Report Count Settings",@"Exit By Alarm Duration Settings"];
    for (NSString *title in titles) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        headerModel.text = title;
        headerModel.msgTextFont = MKFont(13.f);
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKTextButtonCellModel *cellModel = [[MKTextButtonCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Alert Trigger Mode";
    cellModel.buttonLabelFont = MKFont(13.f);
    cellModel.dataList = [self.dataModel triggerModeDataList];
    cellModel.dataListIndex = self.dataModel.mode;
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKLoRaAlarmFunctionCellModel *exitModel = [[MKLoRaAlarmFunctionCellModel alloc] init];
    exitModel.msg = @"Exit Alert Alarm";
    exitModel.exitTime = self.dataModel.exitTime;
    [self.section1List addObject:exitModel];
}

- (void)loadSection2Datas {
    MKTextButtonCellModel *strategyModel = [[MKTextButtonCellModel alloc] init];
    strategyModel.index = 1;
    strategyModel.msg = @"Positioning Strategy Of Alert";
    strategyModel.buttonLabelFont = MKFont(13.f);
    strategyModel.dataList = [self.dataModel strategyDataList];
    strategyModel.dataListIndex = self.dataModel.strategy;
    [self.section2List addObject:strategyModel];
    
    MKTextButtonCellModel *endMethodModel = [[MKTextButtonCellModel alloc] init];
    endMethodModel.index = 2;
    endMethodModel.msg = @"Alert Reporting Data Logic";
    endMethodModel.buttonLabelFont = MKFont(13.f);
    endMethodModel.dataList = [self.dataModel endMethodDataList];
    endMethodModel.dataListIndex = self.dataModel.endMethod;
    [self.section2List addObject:endMethodModel];
}

- (void)loadSection3Datas {
    MKTextSwitchCellModel *startModel = [[MKTextSwitchCellModel alloc] init];
    startModel.index = 0;
    startModel.msg = @"Notify Event On Alert Start";
    startModel.isOn = self.dataModel.start;
    [self.section3List addObject:startModel];
    
    MKTextSwitchCellModel *endModel = [[MKTextSwitchCellModel alloc] init];
    endModel.index = 1;
    endModel.msg = @"Notify Event On Alert End";
    endModel.isOn = self.dataModel.end;
    [self.section3List addObject:endModel];
}

- (void)loadSection4Datas {
    MKTextButtonCellModel *buzzerModel = [[MKTextButtonCellModel alloc] init];
    buzzerModel.index = 3;
    buzzerModel.msg = @"Alert Alarm Sound Types";
    buzzerModel.buttonLabelFont = MKFont(13.f);
    buzzerModel.dataList = [self.dataModel buzzerDataList];
    buzzerModel.dataListIndex = self.dataModel.buzzer;
    [self.section4List addObject:buzzerModel];
    
    MKTextButtonCellModel *motorModel = [[MKTextButtonCellModel alloc] init];
    motorModel.index = 4;
    motorModel.msg = @"Alert Alarm Vibration Intensity";
    motorModel.buttonLabelFont = MKFont(13.f);
    motorModel.dataList = [self vibrationDataList];
    motorModel.dataListIndex = [self vibrationIndex];
    [self.section4List addObject:motorModel];
}

- (void)loadSection5Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Report Interval";
    cellModel.textPlaceholder = @"10~600";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 3;
    cellModel.unit = @"s";
    cellModel.textFieldValue = self.dataModel.interval;
    [self.section5List addObject:cellModel];
}

- (void)loadSection6Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 1;
    cellModel.msg = @"Max. Report Count";
    cellModel.textPlaceholder = @"1~255";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 3;
    cellModel.unit = @"Times";
    cellModel.textFieldValue = self.dataModel.fixCount;
    [self.section6List addObject:cellModel];
    
    MKTextFieldCellModel *intervalModel = [[MKTextFieldCellModel alloc] init];
    intervalModel.index = 2;
    intervalModel.msg = @"Report Interval";
    intervalModel.textPlaceholder = @"10~600";
    intervalModel.textFieldType = mk_realNumberOnly;
    intervalModel.maxLength = 3;
    intervalModel.unit = @"s";
    intervalModel.textFieldValue = self.dataModel.fixIntervalByCount;
    [self.section6List addObject:intervalModel];
}

- (void)loadSection7Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 3;
    cellModel.msg = @"Max. Alarm Duration";
    cellModel.textPlaceholder = @"10~65535";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 5;
    cellModel.unit = @"s";
    cellModel.textFieldValue = self.dataModel.timeoutByDuration;
    [self.section7List addObject:cellModel];
    
    MKTextFieldCellModel *intervalModel = [[MKTextFieldCellModel alloc] init];
    intervalModel.index = 4;
    intervalModel.msg = @"Report Interval";
    intervalModel.textPlaceholder = @"10~600";
    intervalModel.textFieldType = mk_realNumberOnly;
    intervalModel.maxLength = 3;
    intervalModel.unit = @"s";
    intervalModel.textFieldValue = self.dataModel.fixIntervalByDuration;
    [self.section7List addObject:intervalModel];
}

#pragma mark - vibration
- (NSArray<NSString *> *)vibrationDataList {
    return @[@"No",@"Low",@"Medium",@"High"];
}

/// 协议0x068C为0~100的百分比，页面按No(0)/Low(10)/Medium(50)/High(80)四档展示
- (NSInteger)vibrationIndex {
    NSInteger value = [self.dataModel.motorIntensity integerValue];
    if (value <= 0) {
        return 0;
    }
    if (value <= 10) {
        return 1;
    }
    if (value < 80) {
        return 2;
    }
    return 3;
}

- (NSString *)vibrationValueWithIndex:(NSInteger)index {
    NSArray *valueList = @[@"0",@"10",@"50",@"80"];
    if (index < 0 || index >= valueList.count) {
        return @"50";
    }
    return valueList[index];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"Alert Alarm Settings";
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-SB", @"MKSBManDownController", @"sb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.equalTo(self.view).offset(kTopBarHeight);
        make.bottom.equalTo(self.view).offset(-kSafeAreaHeight);
    }];
}

#pragma mark - getter
- (MKBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[MKBaseTableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.backgroundColor = RGBCOLOR(242, 242, 242);
        _tableView.delegate = self;
        _tableView.dataSource = self;
    }
    return _tableView;
}

- (NSMutableArray *)section0List {
    if (!_section0List) {
        _section0List = [NSMutableArray array];
    }
    return _section0List;
}

- (NSMutableArray *)section1List {
    if (!_section1List) {
        _section1List = [NSMutableArray array];
    }
    return _section1List;
}

- (NSMutableArray *)section2List {
    if (!_section2List) {
        _section2List = [NSMutableArray array];
    }
    return _section2List;
}

- (NSMutableArray *)section3List {
    if (!_section3List) {
        _section3List = [NSMutableArray array];
    }
    return _section3List;
}

- (NSMutableArray *)section4List {
    if (!_section4List) {
        _section4List = [NSMutableArray array];
    }
    return _section4List;
}

- (NSMutableArray *)section5List {
    if (!_section5List) {
        _section5List = [NSMutableArray array];
    }
    return _section5List;
}

- (NSMutableArray *)section6List {
    if (!_section6List) {
        _section6List = [NSMutableArray array];
    }
    return _section6List;
}

- (NSMutableArray *)section7List {
    if (!_section7List) {
        _section7List = [NSMutableArray array];
    }
    return _section7List;
}

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKSBAlertAlarmSettingsV2Model *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKSBAlertAlarmSettingsV2Model alloc] init];
    }
    return _dataModel;
}

@end
