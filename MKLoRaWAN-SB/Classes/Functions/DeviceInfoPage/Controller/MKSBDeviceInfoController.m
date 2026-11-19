//
//  MKSBDeviceInfoController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBDeviceInfoController.h"

#import "MKSBDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKSBUpdateModel.h"
#import "MKSBSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKSBDebuggerModel.h"

@interface MKSBDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKSBDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKSBDeviceInfoModel alloc] init];
        self.hideBatteryConsumption = YES;
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKSBUpdateModel *updateModel = [[MKSBUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKSBDebuggerModel *debuggerModel = [[MKSBDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKSBSelftestController *vc = [[MKSBSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
