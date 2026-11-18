#import "MKSBUpdateModel.h"

#import "MKSBCentralManager.h"

@implementation MKSBUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKSBCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_sb_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKSBCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKSBCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_sb_centralDeallocNotification" object:nil];
}

@end
