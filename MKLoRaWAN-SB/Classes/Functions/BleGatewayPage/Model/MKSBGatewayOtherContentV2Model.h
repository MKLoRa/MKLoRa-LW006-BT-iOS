//
//  MKSBGatewayOtherContentV2Model.h
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关Other Type上报内容数据源
//

#import <Foundation/Foundation.h>

#import "MKLoRaOtherTypeContentPageProtocol.h"
#import "MKSBSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKSBGatewayOtherBlockOptionV2Model : NSObject <MKLoRaOtherBlockOptionModelProtocol, mk_sb_otherTypeBlockDataProtocol>

@property (nonatomic, copy)NSString *dataType;

@property (nonatomic, assign)NSInteger minIndex;

@property (nonatomic, assign)NSInteger maxIndex;

- (BOOL)validParams;

@end

@interface MKSBGatewayOtherContentV2Model : NSObject <MKLoRaOtherTypeContentPageProtocol>

@property (nonatomic, assign)BOOL macAddress;

@property (nonatomic, assign)BOOL rssi;

@property (nonatomic, assign)BOOL timestamp;

@property (nonatomic, assign)BOOL advertising;

@property (nonatomic, assign)BOOL response;

@property (nonatomic, strong)NSMutableArray *blockList;

@end

NS_ASSUME_NONNULL_END
