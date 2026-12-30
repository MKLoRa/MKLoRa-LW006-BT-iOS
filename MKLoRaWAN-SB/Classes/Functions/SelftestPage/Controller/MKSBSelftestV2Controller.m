//
//  MKSBSelftestV2Controller.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKSBSelftestV2Controller.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"
#import "UITableView+MKAdd.h"

#import "MKHudManager.h"
#import "MKTextButtonCell.h"
#import "MKButtonMsgCell.h"
#import "MKNormalTextCell.h"
#import "MKTextFieldCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKSBV2Interface+MKSBConfig.h"

#import "MKSBSelftestV2Model.h"

#import "MKLoRaDeviceInfoCell.h"

#import "MKSBSelftestCell.h"
#import "MKSBPCBAStatusCell.h"
#import "MKSBSelftestVoltageThresholdCell.h"

@interface MKSBSelftestV2Controller ()<UITableViewDelegate,
UITableViewDataSource,
MKTextButtonCellDelegate,
MKButtonMsgCellDelegate,
MKTextFieldCellDelegate,
MKSBSelftestVoltageThresholdCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *section2List;

@property (nonatomic, strong)NSMutableArray *section3List;

@property (nonatomic, strong)NSMutableArray *section4List;

@property (nonatomic, strong)NSMutableArray *section5List;

@property (nonatomic, strong)NSMutableArray *section6List;

@property (nonatomic, strong)NSMutableArray *section7List;

@property (nonatomic, strong)NSMutableArray *section8List;

@property (nonatomic, strong)NSMutableArray *section9List;

@property (nonatomic, strong)NSMutableArray *section10List;

@property (nonatomic, strong)NSMutableArray *section11List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKSBSelftestV2Model *dataModel;

@end

@implementation MKSBSelftestV2Controller

- (void)dealloc {
    NSLog(@"MKSBSelftestV2Controller销毁");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self readDataFromDevice];
}

#pragma mark - super method
- (void)rightButtonMethod {
    [self saveDataToDevice];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        return 60.f;
    }
    if (indexPath.section == 4) {
        MKButtonMsgCellModel *cellModel = self.section4List[indexPath.row];
        return [cellModel cellHeightWithContentWidth:kViewWidth];
    }
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    //section4、section7、section8、section10、section11与上一个section同属一个分组
    if (section == 4 || section == 7 || section == 8 || section == 10 || section == 11) {
        return 0.f;
    }
    return 10.f;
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
    if (section == 7) {
        return self.section7List.count;
    }
    if (section == 8) {
        return self.section8List.count;
    }
    if (section == 9) {
        return self.section9List.count;
    }
    if (section == 10) {
        return self.section10List.count;
    }
    if (section == 11) {
        return self.section11List.count;
    }
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        MKSBSelftestCell *cell = [MKSBSelftestCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 1) {
        MKSBPCBAStatusCell *cell = [MKSBPCBAStatusCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 2) {
        MKTextButtonCell *cell = [MKTextButtonCell initCellWithTableView:tableView];
        cell.dataModel = self.section2List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 3) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section3List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 4) {
        MKButtonMsgCell *cell = [MKButtonMsgCell initCellWithTableView:tableView];
        cell.dataModel = self.section4List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 5) {
        MKLoRaDeviceInfoCell *cell = [MKLoRaDeviceInfoCell initCellWithTableView:tableView];
        cell.dataModel = self.section5List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 6) {
        MKSBSelftestVoltageThresholdCell *cell = [MKSBSelftestVoltageThresholdCell initCellWithTableView:tableView];
        cell.dataModel = self.section6List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 7) {
        MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section7List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 8) {
        MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section8List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 9) {
        MKSBSelftestVoltageThresholdCell *cell = [MKSBSelftestVoltageThresholdCell initCellWithTableView:tableView];
        cell.dataModel = self.section9List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 10) {
        MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section10List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
    cell.dataModel = self.section11List[indexPath.row];
    cell.delegate = self;
    return cell;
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
        //GPS Positioning
        [self configGPSPositioning:dataListIndex];
        return;
    }
}

#pragma mark - MKButtonMsgCellDelegate
/// 右侧按钮点击事件
/// @param index 当前cell所在index
- (void)mk_buttonMsgCellButtonPressed:(NSInteger)index {
    if (index == 0) {
        //Reset Motor State
        [self resetMotorState];
        return;
    }
}

#pragma mark - MKTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// @param index 当前cell所在的index
/// @param value 当前textField的值
- (void)mk_deviceTextCellValueChanged:(NSInteger)index textValue:(NSString *)value {
    if (index == 0) {
        //Condition 1 Min. Sample Interval
        self.dataModel.sampleInterval1 = value;
        MKTextFieldCellModel *cellModel = self.section7List[0];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 1) {
        //Condition 1 Sample Times
        self.dataModel.sampleTimes1 = value;
        MKTextFieldCellModel *cellModel = self.section8List[0];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 2) {
        //Condition 2 Min. Sample Interval
        self.dataModel.sampleInterval2 = value;
        MKTextFieldCellModel *cellModel = self.section10List[0];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 3) {
        //Condition 2 Sample Times
        self.dataModel.sampleTimes2 = value;
        MKTextFieldCellModel *cellModel = self.section11List[0];
        cellModel.textFieldValue = value;
        return;
    }
}

#pragma mark - MKSBSelftestVoltageThresholdCellDelegate
- (void)sb_selftestVoltageThresholdCell_thresholdChanged:(NSInteger)index threshold:(NSInteger)threshold {
    if (index == 0) {
        //Condition 1 Voltage Threshold
        self.dataModel.voltageThreshold1 = threshold;
        MKSBSelftestVoltageThresholdCellModel *cellModel = self.section6List[0];
        cellModel.threshold = threshold;
        return;
    }
    if (index == 1) {
        //Condition 2 Voltage Threshold
        self.dataModel.voltageThreshold2 = threshold;
        MKSBSelftestVoltageThresholdCellModel *cellModel = self.section9List[0];
        cellModel.threshold = threshold;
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

- (void)saveDataToDevice {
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

- (void)resetMotorState {
    [[MKHudManager share] showHUDWithTitle:@"Setting..."
                                     inView:self.view
                              isPenetration:NO];
    @weakify(self);
    [MKSBV2Interface sb_v2_clearMotorStatusWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self reloadMotoState];
    } failedBlock:^(NSError * _Nonnull error) {
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)configGPSPositioning:(NSInteger)index {
    [[MKHudManager share] showHUDWithTitle:@"Setting..."
                                     inView:self.view
                              isPenetration:NO];
    @weakify(self);
    [MKSBV2Interface sb_v2_configGPSPositioning:index sucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        MKTextButtonCellModel *cellModel = self.section2List[0];
        cellModel.dataListIndex = index;
        self.dataModel.gpsPositioning = index;
        [self.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)reloadMotoState {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        MKNormalTextCellModel *cellModel = self.section3List[0];
        cellModel.rightMsg = (self.dataModel.motorState == 0 ? @"Normal" : @"Fault");
        
        [self.tableView mk_reloadSection:3 withRowAnimation:UITableViewRowAnimationNone];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - loadSections
- (void)loadSectionDatas {
    [self loadSection0Datas];
    [self loadSection1Datas];
    [self loadSection2Datas];
    [self loadSection3Datas];
    [self loadSection4Datas];
    [self loadSection5Datas];
    [self loadSection6Datas];
    [self loadSection7Datas];
    [self loadSection8Datas];
    [self loadSection9Datas];
    [self loadSection10Datas];
    [self loadSection11Datas];
    
    for (NSInteger i = 0; i < 12; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKSBSelftestCellModel *cellModel = [[MKSBSelftestCellModel alloc] init];
    if ([self.dataModel.gpsFault integerValue] == 0
        && [self.dataModel.axisFault integerValue] == 0
        && [self.dataModel.flashFault integerValue] == 0) {
        cellModel.value0 = @"0";
    }
    cellModel.value1 = ([self.dataModel.gpsFault integerValue] == 1 ? @"1" : @"");
    cellModel.value2 = ([self.dataModel.axisFault integerValue] == 1 ? @"2" : @"");
    cellModel.value3 = ([self.dataModel.flashFault integerValue] == 1 ? @"3" : @"");
    
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKSBPCBAStatusCellModel *cellModel = [[MKSBPCBAStatusCellModel alloc] init];
    cellModel.value0 = (([self.dataModel.pcbaStatus integerValue] == 0) ? @"0" : @"");
    cellModel.value1 = (([self.dataModel.pcbaStatus integerValue] == 1) ? @"1" : @"");
    cellModel.value2 = (([self.dataModel.pcbaStatus integerValue] == 2) ? @"2" : @"");
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    MKTextButtonCellModel *cellModel = [[MKTextButtonCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"GPS Positioning";
    cellModel.dataList = @[@"Traditional GPS module",@"LoRa Cloud"];
    cellModel.buttonLabelFont = MKFont(11.f);
    cellModel.dataListIndex = self.dataModel.gpsPositioning;
    [self.section2List addObject:cellModel];
}

- (void)loadSection3Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.leftMsg = @"Motor State";
    cellModel.rightMsg = (self.dataModel.motorState == 0 ? @"Normal" : @"Fault");
    [self.section3List addObject:cellModel];
}

- (void)loadSection4Datas {
    MKButtonMsgCellModel *cellModel = [[MKButtonMsgCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Reset Motor State";
    cellModel.buttonTitle = @"Reset";
    [self.section4List addObject:cellModel];
}

- (void)loadSection5Datas {
    MKLoRaDeviceInfoCellModel *cellModel = [[MKLoRaDeviceInfoCellModel alloc] init];
    cellModel.leftMsg = @"HW Version";
    cellModel.rightMsg = (self.dataModel.hwVersion == 1 ? @"Traditional GPS module Supported" : @"No");
    [self.section5List addObject:cellModel];
}

- (void)loadSection6Datas {
    MKSBSelftestVoltageThresholdCellModel *cellModel = [[MKSBSelftestVoltageThresholdCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Condition 1 Voltage Threshold";
    cellModel.threshold = self.dataModel.voltageThreshold1;
    [self.section6List addObject:cellModel];
}

- (void)loadSection7Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Min. Sample Interval";
    cellModel.textPlaceholder = @"1~14400";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 5;
    cellModel.unit = @"Mins";
    cellModel.textFieldValue = self.dataModel.sampleInterval1;
    [self.section7List addObject:cellModel];
}

- (void)loadSection8Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 1;
    cellModel.msg = @"Sample Times";
    cellModel.textPlaceholder = @"1~100";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 3;
    cellModel.unit = @"Times";
    cellModel.textFieldValue = self.dataModel.sampleTimes1;
    [self.section8List addObject:cellModel];
}

- (void)loadSection9Datas {
    MKSBSelftestVoltageThresholdCellModel *cellModel = [[MKSBSelftestVoltageThresholdCellModel alloc] init];
    cellModel.index = 1;
    cellModel.msg = @"Condition 2 Voltage Threshold";
    cellModel.threshold = self.dataModel.voltageThreshold2;
    [self.section9List addObject:cellModel];
}

- (void)loadSection10Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 2;
    cellModel.msg = @"Min. Sample Interval";
    cellModel.textPlaceholder = @"1~14400";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 5;
    cellModel.unit = @"Mins";
    cellModel.textFieldValue = self.dataModel.sampleInterval2;
    [self.section10List addObject:cellModel];
}

- (void)loadSection11Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 3;
    cellModel.msg = @"Sample Times";
    cellModel.textPlaceholder = @"1~100";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 3;
    cellModel.unit = @"Times";
    cellModel.textFieldValue = self.dataModel.sampleTimes2;
    [self.section11List addObject:cellModel];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"Selftest Interface";
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-SB", @"MKSBSelftestV2Controller", @"sb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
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

- (NSMutableArray *)section8List {
    if (!_section8List) {
        _section8List = [NSMutableArray array];
    }
    return _section8List;
}

- (NSMutableArray *)section9List {
    if (!_section9List) {
        _section9List = [NSMutableArray array];
    }
    return _section9List;
}

- (NSMutableArray *)section10List {
    if (!_section10List) {
        _section10List = [NSMutableArray array];
    }
    return _section10List;
}

- (NSMutableArray *)section11List {
    if (!_section11List) {
        _section11List = [NSMutableArray array];
    }
    return _section11List;
}

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKSBSelftestV2Model *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKSBSelftestV2Model alloc] init];
    }
    return _dataModel;
}

@end
