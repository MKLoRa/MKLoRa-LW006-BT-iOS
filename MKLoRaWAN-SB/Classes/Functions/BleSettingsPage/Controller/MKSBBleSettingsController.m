//
//  MKSBBleSettingsController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2022/6/11.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKSBBleSettingsController.h"

#import "MKSBBleSettingsModel.h"

@interface MKLoRaBleSettingsController (MKSuperCall)
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section;
@end

@implementation MKSBBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKSBBleSettingsModel *model = [[MKSBBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 2) {
        //本模块不支持 Beacon Mode
        return 0;
    }
    return [super tableView:tableView numberOfRowsInSection:section];
}

@end
