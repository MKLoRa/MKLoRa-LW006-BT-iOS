//
//  MKSBMessageTypeV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)Message Type Settings页面数据源
//

#import <Foundation/Foundation.h>

#import "MKSBOperationID.h"

NS_ASSUME_NONNULL_BEGIN

/// 各类载荷上行配置元素，页面按照该数组顺序渲染section
@interface MKSBMessageTypeV2ItemModel : NSObject

/// section标题，例如 Device Info Payload
@property (nonatomic, copy)NSString *title;

/// 该载荷对应的命令码，例如 0550
@property (nonatomic, copy)NSString *cmd;

@property (nonatomic, assign)mk_sb_taskOperationID readOperationID;

@property (nonatomic, assign)mk_sb_taskOperationID configOperationID;

/// 0:Unconfirmed(非确认帧)，1:Confirmed(确认帧)
@property (nonatomic, assign)NSInteger type;

/// 0~3，页面显示值，下发时+1
@property (nonatomic, assign)NSInteger maxTimes;

@end

@interface MKSBMessageTypeV2Model : NSObject

@property (nonatomic, strong, readonly)NSArray <MKSBMessageTypeV2ItemModel *>*dataList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
