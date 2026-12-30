// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-SB",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-SBSDK", targets: ["MKLoRaWAN-SBSDK"]),
        .library(name: "MKLoRaWAN-SB", targets: ["MKLoRaWAN-SB"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/ccgus/fmdb.git", from: "2.7.0"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.22"),
        .package(url: "git@120.27.8.241:MokoTest/MKIoTDM_iOS.git", from: "0.1.9"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKFilterPagesModule.git", from: "0.0.19"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/LoRaCommonModule.git", from: "0.1.90"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-SBSDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-SB/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-SB",
            dependencies: [
                "MKLoRaWAN-SBSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "FMDB", package: "fmdb"),
                .product(name: "MKIotDMApp", package: "mkiotdm_ios"),
                "MKFilterPagesModule",
                .product(name: "MKLoRaCommonModule", package: "LoRaCommonModule"),
            ],
            path: "MKLoRaWAN-SB",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/AlertAlarmSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/AlertAlarmSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Controller"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/View"),
                .headerSearchPath("Classes/Functions/BleGatewayPage/Controller"),
                .headerSearchPath("Classes/Functions/BleGatewayPage/Model"),
                .headerSearchPath("Classes/Functions/BleGatewayPage/Model/Content"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Model"),
                .headerSearchPath("Classes/Functions/GeneralPage/Controller"),
                .headerSearchPath("Classes/Functions/GeneralPage/Model/V1"),
                .headerSearchPath("Classes/Functions/GeneralPage/Model/V2"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/LRGpsFixPage/Controller"),
                .headerSearchPath("Classes/Functions/LRGpsFixPage/Model"),
                .headerSearchPath("Classes/Functions/LRGpsFixPage/View"),
                .headerSearchPath("Classes/Functions/ManDownPage/Controller"),
                .headerSearchPath("Classes/Functions/ManDownPage/Model"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Controller"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Model"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/PositionPage/Controller"),
                .headerSearchPath("Classes/Functions/PositionPage/Model/V1"),
                .headerSearchPath("Classes/Functions/PositionPage/Model/V2"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SelftestPage/Controller"),
                .headerSearchPath("Classes/Functions/SelftestPage/Model"),
                .headerSearchPath("Classes/Functions/SelftestPage/View"),
                .headerSearchPath("Classes/Functions/SosAlarmSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/SosAlarmSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/TabBarPage/Model"),
                .headerSearchPath("Classes/Functions/WifiFixPage/Controller"),
                .headerSearchPath("Classes/Functions/WifiFixPage/Model"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
