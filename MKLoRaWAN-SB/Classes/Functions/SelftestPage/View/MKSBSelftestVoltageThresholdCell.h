//
//  MKSBSelftestVoltageThresholdCell.h
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2026/12/30.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKBaseCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBSelftestVoltageThresholdCellModel : NSObject

/// 当前cell所在的index
@property (nonatomic, assign)NSInteger index;

/// 左侧显示的msg
@property (nonatomic, copy)NSString *msg;

/// 当前选中的电压值在列表中的index
@property (nonatomic, assign)NSInteger threshold;

@end

@protocol MKSBSelftestVoltageThresholdCellDelegate <NSObject>

/// 电压值选择回调
/// @param index 当前cell所在index
/// @param threshold 选中的电压值在列表中的index
- (void)sb_selftestVoltageThresholdCell_thresholdChanged:(NSInteger)index threshold:(NSInteger)threshold;

@end

@interface MKSBSelftestVoltageThresholdCell : MKBaseCell

@property (nonatomic, strong)MKSBSelftestVoltageThresholdCellModel *dataModel;

@property (nonatomic, weak)id <MKSBSelftestVoltageThresholdCellDelegate>delegate;

+ (MKSBSelftestVoltageThresholdCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
