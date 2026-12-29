//
//  MKSBGatewayPayloadContentV2Model.m
//  MKLoRaWAN-SB
//
//  LW006协议v2.0.3(CMD占2字节)蓝牙网关上报内容(Payload Contents)选择数据源
//

#import "MKSBGatewayPayloadContentV2Model.h"

#import "MKLoRaBeaconContentController.h"
#import "MKLoRaUIDContentController.h"
#import "MKLoRaURLContentController.h"
#import "MKLoRaTLMContentController.h"
#import "MKLoRaBXPBeaconContentController.h"
#import "MKLoRaBXPInfoContentController.h"
#import "MKLoRaBXPAccContentController.h"
#import "MKLoRaBXPTHContentController.h"
#import "MKLoRaBXPButtonContentController.h"
#import "MKLoRaBXPTagContentController.h"
#import "MKLoRaOtherTypeContentController.h"
#import "MKLoRaTofContentController.h"
#import "MKLoRaPirContentController.h"
#import "MKLoRaNanoBeaconContentController.h"

#import "MKSBGatewayBeaconContentV2Model.h"
#import "MKSBGatewayUIDContentV2Model.h"
#import "MKSBGatewayURLContentV2Model.h"
#import "MKSBGatewayTLMContentV2Model.h"
#import "MKSBGatewayBXPBeaconContentV2Model.h"
#import "MKSBGatewayBXPInfoContentV2Model.h"
#import "MKSBGatewayBXPAccContentV2Model.h"
#import "MKSBGatewayBXPTHContentV2Model.h"
#import "MKSBGatewayBXPButtonContentV2Model.h"
#import "MKSBGatewayBXPTagContentV2Model.h"
#import "MKSBGatewayOtherContentV2Model.h"
#import "MKSBGatewayTofContentV2Model.h"
#import "MKSBGatewayPirContentV2Model.h"
#import "MKSBGatewayNanoBeaconContentV2Model.h"

@implementation MKSBGatewayPayloadContentV2Model

- (UIViewController *)beaconContentViewController {
    MKLoRaBeaconContentController *vc = [[MKLoRaBeaconContentController alloc] init];
    vc.protocol = [[MKSBGatewayBeaconContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)uidContentViewController {
    MKLoRaUIDContentController *vc = [[MKLoRaUIDContentController alloc] init];
    vc.protocol = [[MKSBGatewayUIDContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)urlContentViewController {
    MKLoRaURLContentController *vc = [[MKLoRaURLContentController alloc] init];
    vc.protocol = [[MKSBGatewayURLContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)tlmContentViewController {
    MKLoRaTLMContentController *vc = [[MKLoRaTLMContentController alloc] init];
    vc.protocol = [[MKSBGatewayTLMContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpBeaconContentViewController {
    MKLoRaBXPBeaconContentController *vc = [[MKLoRaBXPBeaconContentController alloc] init];
    vc.protocol = [[MKSBGatewayBXPBeaconContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpInfoContentViewController {
    MKLoRaBXPInfoContentController *vc = [[MKLoRaBXPInfoContentController alloc] init];
    vc.protocol = [[MKSBGatewayBXPInfoContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpAccContentViewController {
    MKLoRaBXPAccContentController *vc = [[MKLoRaBXPAccContentController alloc] init];
    vc.protocol = [[MKSBGatewayBXPAccContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpTHContentViewController {
    MKLoRaBXPTHContentController *vc = [[MKLoRaBXPTHContentController alloc] init];
    vc.protocol = [[MKSBGatewayBXPTHContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpButtonContentViewController {
    MKLoRaBXPButtonContentController *vc = [[MKLoRaBXPButtonContentController alloc] init];
    vc.protocol = [[MKSBGatewayBXPButtonContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpTagContentViewController {
    MKLoRaBXPTagContentController *vc = [[MKLoRaBXPTagContentController alloc] init];
    vc.protocol = [[MKSBGatewayBXPTagContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)otherContentViewController {
    MKLoRaOtherTypeContentController *vc = [[MKLoRaOtherTypeContentController alloc] init];
    vc.protocol = [[MKSBGatewayOtherContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)tofContentViewController {
    MKLoRaTofContentController *vc = [[MKLoRaTofContentController alloc] init];
    vc.protocol = [[MKSBGatewayTofContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)pirContentViewController {
    MKLoRaPirContentController *vc = [[MKLoRaPirContentController alloc] init];
    vc.protocol = [[MKSBGatewayPirContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)nanoBeaconContentViewController {
    MKLoRaNanoBeaconContentController *vc = [[MKLoRaNanoBeaconContentController alloc] init];
    vc.protocol = [[MKSBGatewayNanoBeaconContentV2Model alloc] init];
    return vc;
}

#pragma mark - MKLoRaPayloadContentPageProtocol optional
- (BOOL)payloadContentPageShowNanoBeacon {
    return YES;
}

@end
