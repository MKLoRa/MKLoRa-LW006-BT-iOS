//
//  MKSBDatabaseManager.m
//

#import "MKSBDatabaseManager.h"

@implementation MKSBDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
