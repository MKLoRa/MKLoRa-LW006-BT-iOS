//
//  MKSBMessageTypeV2Controller.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Message Type Settings页面
//

#import "MKSBMessageTypeV2Controller.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"
#import "UITableView+MKAdd.h"

#import "MKHudManager.h"
#import "MKTextButtonCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKSBMessageTypeV2Model.h"

@interface MKSBMessageTypeV2Controller ()<UITableViewDelegate,
UITableViewDataSource,
MKTextButtonCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKSBMessageTypeV2Model *dataModel;

@end

@implementation MKSBMessageTypeV2Controller

- (void)dealloc {
    NSLog(@"MKSBMessageTypeV2Controller销毁");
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
    MKTextButtonCellModel *cellModel = [self cellModelWithIndexPath:indexPath];
    return [cellModel cellHeightWithContentWidth:kViewWidth];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 10.f;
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
    MKSBMessageTypeV2ItemModel *item = self.dataModel.dataList[section];
    //只有确认帧时才显示最大重传次数
    return (item.type == 1 ? 2 : 1);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MKTextButtonCell *cell = [MKTextButtonCell initCellWithTableView:tableView];
    cell.dataModel = [self cellModelWithIndexPath:indexPath];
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
    NSInteger section = index / 2;
    NSInteger row = index % 2;
    if (section >= self.dataModel.dataList.count) {
        return;
    }
    MKSBMessageTypeV2ItemModel *item = self.dataModel.dataList[section];
    if (row == 0) {
        //Payload Type
        item.type = dataListIndex;
        [self.tableView mk_reloadSection:section withRowAnimation:UITableViewRowAnimationNone];
        return;
    }
    //Max Retransmission Times
    item.maxTimes = dataListIndex;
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
    [self.headerList removeAllObjects];
    for (NSInteger i = 0; i < self.dataModel.dataList.count; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }
    [self.tableView reloadData];
}

- (MKTextButtonCellModel *)cellModelWithIndexPath:(NSIndexPath *)indexPath {
    MKSBMessageTypeV2ItemModel *item = self.dataModel.dataList[indexPath.section];
    MKTextButtonCellModel *cellModel = [[MKTextButtonCellModel alloc] init];
    cellModel.index = indexPath.section * 2 + indexPath.row;
    if (indexPath.row == 0) {
        cellModel.msg = [NSString stringWithFormat:@"%@ Type",item.title];
        cellModel.dataList = @[@"Unconfirmed",@"Confirmed"];
        cellModel.dataListIndex = item.type;
        return cellModel;
    }
    cellModel.msg = @"Max Retransmission Times";
    cellModel.dataList = @[@"0",@"1",@"2",@"3"];
    cellModel.dataListIndex = item.maxTimes;
    return cellModel;
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"Message Type Settings";
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-SB", @"MKSBMessageTypeController", @"sb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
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

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKSBMessageTypeV2Model *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKSBMessageTypeV2Model alloc] init];
    }
    return _dataModel;
}

@end
