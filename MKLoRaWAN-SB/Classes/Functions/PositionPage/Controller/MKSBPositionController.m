//
//  MKSBPositionController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBPositionController.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"

#import "MKHudManager.h"
#import "MKNormalTextCell.h"
#import "MKTextSwitchCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKSBConnectModel.h"

#import "MKSBPositionPageModel.h"
#import "MKSBPositionV2Model.h"

#import "MKSBWifiFixController.h"
#import "MKFilterBleFixController.h"
#import "MKSBBleFixDataModel.h"
#import "MKSBBleFixV2Model.h"
#import "MKLoRaLCGpsFixController.h"
#import "MKSBLCGpsFixModel.h"
#import "MKSBLCGpsFixV2Model.h"
#import "MKSBLCGpsFixV2Controller.h"
#import "MKSBLRGpsFixController.h"
#import "MKLoRaOutdoorFixController.h"
#import "MKSBOutdoorFixModel.h"
#import "MKSBOutdoorFixV2Model.h"

@interface MKSBPositionController ()<UITableViewDelegate,
UITableViewDataSource,
mk_textSwitchCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *section2List;

@property (nonatomic, strong)NSMutableArray *section3List;

@property (nonatomic, strong)NSMutableArray *section4List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKSBPositionPageModel *dataModel;

@end

@implementation MKSBPositionController

- (void)dealloc {
    NSLog(@"MKSBPositionController销毁");
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self readDatasFromDevice];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self loadSectionDatas];
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_sb_popToRootViewControllerNotification" object:nil];
}

- (void)loadSection3Datas {
    MKTextSwitchCellModel *cellModel = [[MKTextSwitchCellModel alloc] init];
    cellModel.index = 1;
    cellModel.msg = @"GPS Extreme Mode";
    [self.section3List addObject:cellModel];
}

- (void)loadSection4Datas {
    MKTextSwitchCellModel *cellModel = [[MKTextSwitchCellModel alloc] init];
    cellModel.index = 2;
    cellModel.msg = @"Beacon Voltage Report in Bluetooth Fix";
    [self.section4List addObject:cellModel];
}

- (BOOL)isV2Protocol {
    return [self.dataModel isKindOfClass:[MKSBPositionV2Model class]];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1) {
        MKTextSwitchCellModel *cellModel = self.section1List[0];
        return [cellModel cellHeightWithContentWidth:kViewWidth];
    }
    if (indexPath.section == 3) {
        MKTextSwitchCellModel *cellModel = self.section3List[0];
        return [cellModel cellHeightWithContentWidth:kViewWidth];
    }
    if (indexPath.section == 4) {
        MKTextSwitchCellModel *cellModel = self.section4List[0];
        return [cellModel cellHeightWithContentWidth:kViewWidth];
    }
    return 44.f;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0 && indexPath.row == 0) {
        //WIFI Fix
        MKSBWifiFixController *vc = [[MKSBWifiFixController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 0 && indexPath.row == 1) {
        //Bluetooth Fix
        MKSBBleFixDataModel *model = nil;
        if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
            model = [[MKSBBleFixV2Model alloc] init];
        }else {
            model = [[MKSBBleFixDataModel alloc] init];
        }
        MKFilterBleFixController *vc = [[MKFilterBleFixController alloc] initWithProtocol:model];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 0 && indexPath.row == 2) {
        //GPS Fix
        if ([[MKSBConnectModel shared].deviceType isEqualToString:@"00"]) {
            //L76C
            if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
                MKSBLCGpsFixV2Controller *vc = [[MKSBLCGpsFixV2Controller alloc] init];
                [self.navigationController pushViewController:vc animated:YES];
                return;
            }
            MKLoRaLCGpsFixController *vc = [[MKLoRaLCGpsFixController alloc] init];
            vc.protocol = [[MKSBLCGpsFixModel alloc] init];
            [self.navigationController pushViewController:vc animated:YES];
            return;
        }
        //LR1110
        MKSBLRGpsFixController *vc = [[MKSBLRGpsFixController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 2 && indexPath.row == 0) {
        MKLoRaOutdoorFixController *vc = [[MKLoRaOutdoorFixController alloc] init];
        if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
            vc.protocol = [[MKSBOutdoorFixV2Model alloc] init];
        }else {
            vc.protocol = [[MKSBOutdoorFixModel alloc] init];
        }
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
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
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 1) {
        MKTextSwitchCell *cell = [MKTextSwitchCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 2) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section2List[indexPath.row];
        return cell;
    }
    MKTextSwitchCell *cell = [MKTextSwitchCell initCellWithTableView:tableView];
    if (indexPath.section == 3) {
        cell.dataModel = self.section3List[indexPath.row];
    }else {
        cell.dataModel = self.section4List[indexPath.row];
    }
    cell.delegate = self;
    return cell;
}

#pragma mark - mk_textSwitchCellDelegate
/// 开关状态发生改变了
/// @param isOn 当前开关状态
/// @param index 当前cell所在的index
- (void)mk_textSwitchCellStatusChanged:(BOOL)isOn index:(NSInteger)index {
    if (index == 0) {
        //Offline Fix
        [self saveDataToDevice:isOn];
        return;
    }
    if (index == 1) {
        //GPS Extreme Mode
        [self saveGpsExtremeModeToDevice:isOn];
        return;
    }
    if (index == 2) {
        //Beacon Voltage Report in Bluetooth Fix
        [self saveBeaconVoltageToDevice:isOn];
        return;
    }
}

#pragma mark - interface
- (void)readDatasFromDevice {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        MKTextSwitchCellModel *cellModel = self.section1List[0];
        cellModel.isOn = self.dataModel.offline;
        if ([self isV2Protocol]) {
            MKTextSwitchCellModel *extremeCellModel = self.section3List[0];
            extremeCellModel.isOn = [(MKSBPositionV2Model *)self.dataModel gpsExtremeMode];
            MKTextSwitchCellModel *voltageCellModel = self.section4List[0];
            voltageCellModel.isOn = [(MKSBPositionV2Model *)self.dataModel beaconVoltage];
        }
        [self.tableView reloadData];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)saveDataToDevice:(BOOL)offline {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel configOffline:offline sucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
        
        self.dataModel.offline = offline;
        MKTextSwitchCellModel *cellModel = self.section1List[0];
        cellModel.isOn = offline;
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
        [self.tableView reloadData];
    }];
}

- (void)saveGpsExtremeModeToDevice:(BOOL)isOn {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [(MKSBPositionV2Model *)self.dataModel configGpsExtremeMode:isOn sucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
        
        [(MKSBPositionV2Model *)self.dataModel setGpsExtremeMode:isOn];
        MKTextSwitchCellModel *cellModel = self.section3List[0];
        cellModel.isOn = isOn;
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
        [self.tableView reloadData];
    }];
}

- (void)saveBeaconVoltageToDevice:(BOOL)isOn {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [(MKSBPositionV2Model *)self.dataModel configBeaconVoltage:isOn sucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
        
        [(MKSBPositionV2Model *)self.dataModel setBeaconVoltage:isOn];
        MKTextSwitchCellModel *cellModel = self.section4List[0];
        cellModel.isOn = isOn;
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
        [self.tableView reloadData];
    }];
}

#pragma mark - loadSections
- (void)loadSectionDatas {
    [self loadSection0Datas];
    [self loadSection1Datas];
    [self loadSection2Datas];
    NSInteger sectionNum = 3;
    if ([self isV2Protocol]) {
        //GPS极限上传模式、蓝牙Beacon电压上报仅在V2版本展示
        [self loadSection3Datas];
        [self loadSection4Datas];
        sectionNum = 5;
    }
    
    for (NSInteger i = 0; i < sectionNum; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKNormalTextCellModel *cellModel1 = [[MKNormalTextCellModel alloc] init];
    cellModel1.showRightIcon = YES;
    cellModel1.leftMsg = @"WIFI Fix";
    [self.section0List addObject:cellModel1];
    
    MKNormalTextCellModel *cellModel2 = [[MKNormalTextCellModel alloc] init];
    cellModel2.showRightIcon = YES;
    cellModel2.leftMsg = @"Bluetooth Fix";
    [self.section0List addObject:cellModel2];
    
    MKNormalTextCellModel *cellModel3 = [[MKNormalTextCellModel alloc] init];
    cellModel3.showRightIcon = YES;
    cellModel3.leftMsg = @"GPS Fix";
    [self.section0List addObject:cellModel3];
}

- (void)loadSection1Datas {
    MKTextSwitchCellModel *cellModel = [[MKTextSwitchCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Offline Fix";
    cellModel.noteMsg = @"* Whether to enable positioning when the device fails to connect to the Lorawan network";
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    MKNormalTextCellModel *cellModel1 = [[MKNormalTextCellModel alloc] init];
    cellModel1.showRightIcon = YES;
    cellModel1.leftMsg = @"BLE&GPS";
    [self.section2List addObject:cellModel1];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"Positioning Strategy";
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.equalTo(self.view).offset(kTopBarHeight);
        make.bottom.equalTo(self.view).offset(-(kSafeAreaHeight + 49));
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

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKSBPositionPageModel *)dataModel {
    if (!_dataModel) {
        if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
            _dataModel = [[MKSBPositionV2Model alloc] init];
        }else {
            _dataModel = [[MKSBPositionPageModel alloc] init];
        }
    }
    return _dataModel;
}

@end
