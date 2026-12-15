//
//  MKSBTimeSegmentedV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)定时+定期模式数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaTimeSegmentedPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBTimeSegmentedV2Model : NSObject <MKLoRaTimeSegmentedPageProtocol>

@property (nonatomic, copy)NSArray<NSString *> *strategyDataList;

@property (nonatomic, copy)NSString *pageTitle;

/// 最大可添加的时间段个数，协议最多支持3组
@property (nonatomic, assign)NSInteger maxPointList;

@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, strong)NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*pointList;

@end

NS_ASSUME_NONNULL_END
