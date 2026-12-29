//
//  MKSBLCGpsFixV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)GPS Fix(L76K)数据源
//

#import "MKSBLCGpsFixModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBLCGpsFixV2Model : MKSBLCGpsFixModel

/// GPS定位成功时上报卫星信号强度开关
@property (nonatomic, assign)BOOL gnss;

/// 上报海拔高度数据开关
@property (nonatomic, assign)BOOL altitude;

/// 精定位超时时长，单位s
@property (nonatomic, copy)NSString *fineTimeout;

@end

NS_ASSUME_NONNULL_END
