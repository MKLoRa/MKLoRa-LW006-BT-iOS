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
#import "MKNormalSliderCell.h"
#import "MKSettingTextCell.h"
#import "MKTableSectionLineHeader.h"
#import "MKCustomUIAdopter.h"

#import "MKFilterRelationshipCell.h"

#import "MKFilterByMacController.h"
#import "MKFilterByAdvNameController.h"
#import "MKFilterByRawDataController.h"

#import "MKSBGatewayFilterV2Model.h"
#import "MKSBFilterByMacV2Model.h"
#import "MKSBFilterByAdvNameV2Model.h"
#import "MKSBFilterByRawDataV2Model.h"

@interface MKSBGatewayFilterV2Controller ()<UITableViewDelegate,
UITableViewDataSource,
MKNormalSliderCellDelegate,
MKFilterRelationshipCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

///RSSI Filter
@property (nonatomic, strong)NSMutableArray *section0List;

///Filter Relationship
@property (nonatomic, strong)NSMutableArray *section1List;

///Filter by MAC、Filter by ADV Name、Filter by Raw Data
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
        //RSSI Filter，包含标题、滑竿和底部说明
        return 90.f;
    }
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    if (section == 0) {
        return 10.f;
    }
    return 0.f;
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
        //RSSI Filter
        MKNormalSliderCell *cell = [MKNormalSliderCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 1) {
        //Filter Relationship
        MKFilterRelationshipCell *cell = [MKFilterRelationshipCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    //Filter by MAC、Filter by ADV Name、Filter by Raw Data
    MKSettingTextCell *cell = [MKSettingTextCell initCellWithTableView:tableView];
    cell.dataModel = self.section2List[indexPath.row];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section != 2) {
        return;
    }
    if (indexPath.row == 0) {
        //Filter by MAC
        MKFilterByMacController *vc = [[MKFilterByMacController alloc] init];
        MKSBFilterByMacV2Model *model = [[MKSBFilterByMacV2Model alloc] init];
        model.pageTitle = @"Filter by MAC";
        vc.protocol = model;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.row == 1) {
        //Filter by ADV Name
        MKFilterByAdvNameController *vc = [[MKFilterByAdvNameController alloc] init];
        MKSBFilterByAdvNameV2Model *model = [[MKSBFilterByAdvNameV2Model alloc] init];
        model.pageTitle = @"Filter by ADV Name";
        vc.protocol = model;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    //Filter by Raw Data
    MKSBFilterByRawDataV2Model *model = [[MKSBFilterByRawDataV2Model alloc] init];
    model.pageTitle = @"Filter by Raw Data";
    MKFilterByRawDataController *vc = [[MKFilterByRawDataController alloc] initWithProtocol:model];
    [self.navigationController pushViewController:vc animated:YES];
}

#pragma mark - MKNormalSliderCellDelegate
- (void)mk_normalSliderValueChanged:(NSInteger)value index:(NSInteger)index {
    //RSSI Filter
    self.dataModel.rssi = value;
}

#pragma mark - MKFilterRelationshipCellDelegate
- (void)mk_filterRelationshipCell:(MKFilterRelationshipCell *)cell
              relationshipChanged:(NSInteger)index
                     dataListIndex:(NSInteger)dataListIndex {
    //Filter Relationship
    self.dataModel.relationship = dataListIndex;
    MKFilterRelationshipCellModel *cellModel = self.section1List[0];
    cellModel.dataListIndex = dataListIndex;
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
    
    NSArray *titles = @[@"",@"",@""];
    for (NSString *title in titles) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        headerModel.text = title;
        headerModel.msgTextFont = MKFont(13.f);
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKNormalSliderCellModel *cellModel = [[MKNormalSliderCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = [MKCustomUIAdopter attributedString:@[@"RSSI Filter", @"   (-127dBm ~ 0dBm)"]
                                                  fonts:@[MKFont(15.f), MKFont(13.f)]
                                                 colors:@[DEFAULT_TEXT_COLOR, RGBCOLOR(223, 223, 223)]];
    cellModel.sliderMinValue = -127;
    cellModel.sliderMaxValue = 0;
    cellModel.sliderValue = self.dataModel.rssi;
    cellModel.changed = YES;
    cellModel.noteMsgColor = RGBCOLOR(223, 223, 223);
    cellModel.leftNoteMsg = @"*The device will uplink valid ADV data with RSSI no less than";
    cellModel.rightNoteMsg = @".";
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKFilterRelationshipCellModel *cellModel = [[MKFilterRelationshipCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Filter Relationship";
    cellModel.dataList = [self relationshipDataList];
    cellModel.dataListIndex = self.dataModel.relationship;
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    NSArray *titles = @[@"Filter by MAC", @"Filter by ADV Name", @"Filter by Raw Data"];
    for (NSString *title in titles) {
        MKSettingTextCellModel *cellModel = [[MKSettingTextCellModel alloc] init];
        cellModel.leftMsg = title;
        [self.section2List addObject:cellModel];
    }
}

#pragma mark - Filter Relationship
- (NSArray<NSString *> *)relationshipDataList {
    return @[@"Null",@"Only MAC",@"Only ADV Name",@"Only Raw Data",
             @"ADV Name & Raw Data",@"MAC & ADV Name & Raw Data",@"ADV Name | Raw Data"];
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
