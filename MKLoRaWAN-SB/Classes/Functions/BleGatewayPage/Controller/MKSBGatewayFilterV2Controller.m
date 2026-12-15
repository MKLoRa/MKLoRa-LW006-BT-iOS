//
//  MKSBGatewayFilterV2Controller.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关扫描过滤设置页面
//

#import "MKSBGatewayFilterV2Controller.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"

#import "MKHudManager.h"
#import "MKTextSwitchCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKLoRaFilterNormalTextFieldCell.h"
#import "MKLoRaFilterRelationshipCell.h"

#import "MKSBGatewayFilterV2Model.h"

@interface MKSBGatewayFilterV2Controller ()<UITableViewDelegate,
UITableViewDataSource,
mk_textSwitchCellDelegate,
MKLoRaFilterNormalTextFieldCellDelegate,
MKLoRaFilterRelationshipCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *section2List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKSBGatewayFilterV2Model *dataModel;

@end

@implementation MKSBGatewayFilterV2Controller

- (void)dealloc {
    NSLog(@"MKSBGatewayFilterV2Controller销毁");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self readDatasFromDevice];
}

#pragma mark - super method
- (void)rightButtonMethod {
    [self saveDataToDevice];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        //RSSI输入框所在cell，包含标题和输入框
        return 60.f;
    }
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 30.f;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    MKTableSectionLineHeader *header = [MKTableSectionLineHeader initHeaderViewWithTableView:tableView];
    header.headerModel = self.headerList[section];
    return header;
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
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        //RSSI Filter Rule
        MKLoRaFilterNormalTextFieldCell *cell = [MKLoRaFilterNormalTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 1) {
        //ADV Content Filter Logic
        MKLoRaFilterRelationshipCell *cell = [MKLoRaFilterRelationshipCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    //Device Type Filter
    MKTextSwitchCell *cell = [MKTextSwitchCell initCellWithTableView:tableView];
    cell.dataModel = self.section2List[indexPath.row];
    cell.delegate = self;
    return cell;
}

#pragma mark - MKLoRaFilterNormalTextFieldCellDelegate
- (void)mk_lora_filterNormalTextFieldValueChanged:(NSString *)text index:(NSInteger)index {
    //RSSI Filter Rule
    self.dataModel.rssi = SafeStr(text);
}

#pragma mark - MKLoRaFilterRelationshipCellDelegate
- (void)mk_loraFilterRelationshipChanged:(NSInteger)index dataListIndex:(NSInteger)dataListIndex {
    //ADV Content Filter Logic
    self.dataModel.relationship = dataListIndex;
    MKLoRaFilterRelationshipCellModel *cellModel = self.section1List[0];
    cellModel.dataListIndex = dataListIndex;
}

#pragma mark - mk_textSwitchCellDelegate
/// 开关状态发生改变了
/// @param isOn 当前开关状态
/// @param index 当前cell所在的index
- (void)mk_textSwitchCellStatusChanged:(BOOL)isOn index:(NSInteger)index {
    if (index < 0 || index >= self.dataModel.deviceTypeList.count) {
        return;
    }
    self.dataModel.deviceTypeList[index] = @(isOn);
}

#pragma mark - interface
- (void)readDatasFromDevice {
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

#pragma mark - loadSections
- (void)loadSectionDatas {
    [self.section0List removeAllObjects];
    [self.section1List removeAllObjects];
    [self.section2List removeAllObjects];
    [self.headerList removeAllObjects];
    
    [self loadSection0Datas];
    [self loadSection1Datas];
    [self loadSection2Datas];
    
    NSArray *titles = @[@"RSSI Filter Rule",@"ADV Content Filter Logic",@"Device Type Filter"];
    for (NSString *title in titles) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        headerModel.text = title;
        headerModel.msgTextFont = MKFont(13.f);
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKLoRaFilterNormalTextFieldCellModel *cellModel = [[MKLoRaFilterNormalTextFieldCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"RSSI Filter Rule";
    cellModel.textFieldValue = SafeStr(self.dataModel.rssi);
    cellModel.textPlaceholder = @"-127 ~ 0";
    //RSSI为有符号数，需要使用默认输入类型才能输入"-"
    cellModel.textFieldType = mk_normal;
    cellModel.maxLength = 4;
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKLoRaFilterRelationshipCellModel *cellModel = [[MKLoRaFilterRelationshipCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"ADV Content Filter Logic";
    cellModel.dataList = @[@"None",@"MAC",@"ADV Name",@"RAW DATA",@"ADV name&Raw data",
                           @"MAC&ADV name&Raw data",@"ADV name | Raw data"];
    cellModel.dataListIndex = self.dataModel.relationship;
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    NSArray *titleList = @[@"Other",@"iBeacon",@"EddyStone-UID",@"EddyStone-URL",@"EddyStone-TLM",
                           @"BXP-ACC",@"BXP-T&H",@"BXP-T&S",@"BXP-DeviceInfo",@"BXP-Button",
                           @"BXP-PIR",@"BXP-TOF",@"BXP-iBeacon",@"NanoBeacon"];
    for (NSInteger i = 0; i < titleList.count; i ++) {
        MKTextSwitchCellModel *cellModel = [[MKTextSwitchCellModel alloc] init];
        cellModel.index = i;
        cellModel.msg = titleList[i];
        if (i < self.dataModel.deviceTypeList.count) {
            cellModel.isOn = [self.dataModel.deviceTypeList[i] boolValue];
        }
        [self.section2List addObject:cellModel];
    }
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"Bluetooth Filter Settings";
    [self setNavTitleFont:MKFont(15.f)];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-SB", @"MKSBGatewayFilterV2Controller", @"sb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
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

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKSBGatewayFilterV2Model *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKSBGatewayFilterV2Model alloc] init];
    }
    return _dataModel;
}

@end
