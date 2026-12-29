//
//  MKSBPayloadContentV2Model.m
//  MKLoRaWAN-AL
//

#import "MKSBPayloadContentV2Model.h"

#import "MKLoRaPayloadContentPageProtocol.h"

#import "MKLoRaBeaconContentController.h"
#import "MKLoRaBXPAccContentController.h"
#import "MKLoRaBXPBeaconContentController.h"
#import "MKLoRaBXPButtonContentController.h"
#import "MKLoRaBXPInfoContentController.h"
#import "MKLoRaBXPTagContentController.h"
#import "MKLoRaBXPTHContentController.h"
#import "MKLoRaPirContentController.h"
#import "MKLoRaTofContentController.h"
#import "MKLoRaNanoBeaconContentController.h"
#import "MKLoRaOtherTypeContentController.h"
#import "MKLoRaTLMContentController.h"
#import "MKLoRaUIDContentController.h"
#import "MKLoRaURLContentController.h"

#import "MKSBBeaconContentV2Model.h"
#import "MKSBBXPAccContentV2Model.h"
#import "MKSBBXPBeaconContentV2Model.h"
#import "MKSBBXPButtonContentV2Model.h"
#import "MKSBBXPInfoContentV2Model.h"
#import "MKSBBXPTagContentV2Model.h"
#import "MKSBBXPTHContentV2Model.h"
#import "MKSBPirContentV2Model.h"
#import "MKSBTofContentV2Model.h"
#import "MKSBNanoBeaconContentV2Model.h"
#import "MKSBOtherTypeContentV2Model.h"
#import "MKSBTLMContentV2Model.h"
#import "MKSBUIDContentV2Model.h"
#import "MKSBURLContentV2Model.h"

@implementation MKSBPayloadContentV2Model

- (UIViewController *)beaconContentViewController {
    MKLoRaBeaconContentController *vc = [[MKLoRaBeaconContentController alloc] init];
    vc.protocol = [[MKSBBeaconContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpAccContentViewController {
    MKLoRaBXPAccContentController *vc = [[MKLoRaBXPAccContentController alloc] init];
    vc.protocol = [[MKSBBXPAccContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpBeaconContentViewController {
    MKLoRaBXPBeaconContentController *vc = [[MKLoRaBXPBeaconContentController alloc] init];
    vc.protocol = [[MKSBBXPBeaconContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpButtonContentViewController {
    MKLoRaBXPButtonContentController *vc = [[MKLoRaBXPButtonContentController alloc] init];
    vc.protocol = [[MKSBBXPButtonContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpInfoContentViewController {
    MKLoRaBXPInfoContentController *vc = [[MKLoRaBXPInfoContentController alloc] init];
    vc.protocol = [[MKSBBXPInfoContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpTagContentViewController {
    MKLoRaBXPTagContentController *vc = [[MKLoRaBXPTagContentController alloc] init];
    vc.protocol = [[MKSBBXPTagContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)bxpTHContentViewController {
    MKLoRaBXPTHContentController *vc = [[MKLoRaBXPTHContentController alloc] init];
    vc.protocol = [[MKSBBXPTHContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)pirContentViewController {
    MKLoRaPirContentController *vc = [[MKLoRaPirContentController alloc] init];
    vc.protocol = [[MKSBPirContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)tofContentViewController {
    MKLoRaTofContentController *vc = [[MKLoRaTofContentController alloc] init];
    vc.protocol = [[MKSBTofContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)nanoBeaconContentViewController {
    MKLoRaNanoBeaconContentController *vc = [[MKLoRaNanoBeaconContentController alloc] init];
    vc.protocol = [[MKSBNanoBeaconContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)otherContentViewController {
    MKLoRaOtherTypeContentController *vc = [[MKLoRaOtherTypeContentController alloc] init];
    vc.protocol = [[MKSBOtherTypeContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)tlmContentViewController {
    MKLoRaTLMContentController *vc = [[MKLoRaTLMContentController alloc] init];
    vc.protocol = [[MKSBTLMContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)uidContentViewController {
    MKLoRaUIDContentController *vc = [[MKLoRaUIDContentController alloc] init];
    vc.protocol = [[MKSBUIDContentV2Model alloc] init];
    return vc;
}

- (UIViewController *)urlContentViewController {
    MKLoRaURLContentController *vc = [[MKLoRaURLContentController alloc] init];
    vc.protocol = [[MKSBURLContentV2Model alloc] init];
    return vc;
}

@end
