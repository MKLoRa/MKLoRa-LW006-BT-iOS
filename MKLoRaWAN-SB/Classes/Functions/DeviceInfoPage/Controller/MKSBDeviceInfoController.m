//
//  MKSBDeviceInfoController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBDeviceInfoController.h"

#import "MKSBDeviceInfoModel.h"
#import "MKSBDeviceInfoV2Model.h"

#import "MKSBCentralManager.h"
#import "MKSBConnectModel.h"

#import "MKLoRaUpdateController.h"
#import "MKSBUpdateModel.h"
#import "MKSBSelftestController.h"
#import "MKSBSelftestV2Controller.h"
#import "MKLoRaDebuggerController.h"
#import "MKSBDebuggerModel.h"
#import "MKSBBatteryConsumptionController.h"

@interface MKSBDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKSBDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
            //V2协议设备
            self.protocol = [[MKSBDeviceInfoV2Model alloc] init];
        }else {
            self.protocol = [[MKSBDeviceInfoModel alloc] init];
            self.hideBatteryConsumption = YES;
        }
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
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKSBBatteryConsumptionController *vc = [[MKSBBatteryConsumptionController alloc] init];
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
    if ([MKSBConnectModel shared].protocolVersion == mk_sb_protocolVersion_v2) {
        //V2协议设备
        MKSBSelftestV2Controller *vc = [[MKSBSelftestV2Controller alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    MKSBSelftestController *vc = [[MKSBSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
