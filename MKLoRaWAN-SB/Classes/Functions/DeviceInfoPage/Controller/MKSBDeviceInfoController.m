//
//  MKSBDeviceInfoController.m
//  MKLoRaWAN-SB_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKSBDeviceInfoController.h"

#import <MessageUI/MessageUI.h>

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKHudManager.h"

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

@interface MKSBDeviceInfoController ()<UITableViewDelegate, MFMailComposeViewControllerDelegate>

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
    if (indexPath.section == 7 && indexPath.row == 0) {
        //Decoder Export
        [self exportDecoder];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - MFMailComposeViewControllerDelegate
- (void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error{
    switch (result) {
        case MFMailComposeResultCancelled:  //取消
            break;
        case MFMailComposeResultSaved:      //用户保存
            break;
        case MFMailComposeResultSent:       //用户点击发送
            [self.view showCentralToast:@"send success"];
            break;
        case MFMailComposeResultFailed: //用户尝试保存或发送邮件失败
            break;
        default:
            break;
    }
    [self dismissViewControllerAnimated:YES completion:nil];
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

#pragma mark - export decoder
- (void)exportDecoder {
    [[MKHudManager share] showHUDWithTitle:@"Loading..." inView:self.view isPenetration:NO];
    NSString *configContent = [self generateFullJSTXT];
    NSString *txtFilePath = [self saveConfigTXT:configContent];
    [[MKHudManager share] hide];
    [self sendConfigFileByEmail:txtFilePath];
}

- (NSString *)generateFullJSTXT {
    // 1. 读取原始JS文件全部内容
    NSString *jsPath = [self loadJsPath];
    if (!ValidStr(jsPath)) {
        NSLog(@"[MKSBDeviceInfoController] loadJsPath returned nil, bundle not found");
        return @"";
    }
    
    // 2. 读取原始JS内容
    NSMutableString *jsContent = [NSMutableString stringWithContentsOfFile:jsPath
                                                                encoding:NSUTF8StringEncoding
                                                                   error:nil];
    if (!jsContent) {
        NSLog(@"[MKSBDeviceInfoController] Failed to read JS file at: %@", jsPath);
        return @"";
    }
    
    // 3. 添加生成标记
    [jsContent insertString:[NSString stringWithFormat:@"// Config generated on %@\n", [NSDate date]]
                    atIndex:0];
    
    return jsContent;
}

#pragma mark - 文件操作
- (NSString *)saveConfigTXT:(NSString *)content {
    NSString *fileName = @"LW006 decoder.txt";
    NSString *filePath = [[NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES)lastObject] stringByAppendingPathComponent:fileName];
    
    [content writeToFile:filePath
              atomically:YES
                encoding:NSUTF8StringEncoding
                   error:nil];
    
    return filePath;
}

#pragma mark - 邮件发送
- (void)sendConfigFileByEmail:(NSString *)filePath {
    if (![MFMailComposeViewController canSendMail]) {
        //如果是未绑定有效的邮箱，则跳转到系统自带的邮箱去处理
        [[UIApplication sharedApplication]openURL:[NSURL URLWithString:@"MESSAGE://"]
                                          options:@{}
                                completionHandler:nil];
        return;
    }
    
    MFMailComposeViewController *mailer = [MFMailComposeViewController new];
    mailer.mailComposeDelegate = self;
    [mailer setSubject:@"LW006-decoder"];
    [mailer setMessageBody:@"LW006 decoder" isHTML:NO];
    [mailer addAttachmentData:[NSData dataWithContentsOfFile:filePath]
                     mimeType:@"text/plain"
                     fileName:[filePath lastPathComponent]];
    
    [self presentViewController:mailer animated:YES completion:nil];
}

- (NSString *)loadJsPath {
    NSString *jsName = @"LW006";
    NSString *jsExt = @"js";
    
    // SPM 自动生成资源 bundle 的命名格式为 <Target>_<Module>.bundle，
    // 例如 MKLoRaWAN-SB_MKLoRaWAN-SB.bundle；旧工程可能是 MKLoRaWAN-SB.bundle。
    NSArray<NSString *> *bundleNames = @[
        @"MKLoRaWAN-SB_MKLoRaWAN-SB",
        @"MKLoRaWAN-SB",
    ];
    NSArray<NSBundle *> *candidates = @[
        [NSBundle mainBundle],
        [NSBundle bundleForClass:[self class]],
        [NSBundle bundleForClass:NSClassFromString(@"MKSBDeviceInfoController")],
    ];
    for (NSBundle *bundle in candidates) {
        if (!bundle) continue;
        // 1. 尝试直接在该 bundle 里找 JS
        NSString *direct = [bundle pathForResource:jsName ofType:jsExt];
        if (ValidStr(direct)) return direct;
        // 2. 尝试在该 bundle 里找各命名的 .bundle 再取 JS
        for (NSString *bn in bundleNames) {
            NSString *bundlePath = [bundle pathForResource:bn ofType:@"bundle"];
            if (!ValidStr(bundlePath)) continue;
            NSString *jsPath = [[NSBundle bundleWithPath:bundlePath] pathForResource:jsName ofType:jsExt];
            if (ValidStr(jsPath)) return jsPath;
        }
    }
    NSLog(@"[MKSBDeviceInfoController] %@.%@ not found in any candidate bundle", jsName, jsExt);
    return nil;
}

@end
