#include <AppProtecttXC/FDNullOrEmpty.h>
#include <Foundation/Foundation.h>

#pragma mark Enumerations

typedef NS_ENUM(NSInteger, AppProtecttFDKeychainAccessibility)
{
    FDKeychainAccessibleWhenUnlocked,
    FDKeychainAccessibleAfterFirstUnlock,
    FDKeychainAccessibleWhenUnlockedThisDeviceOnly,
    FDKeychainAccessibleWhenPasscodeSetThisDeviceOnly,
};

#pragma mark - Class Interface

@interface AppProtecttFDKeychain : NSObject
//+ (NSMutableDictionary *)sharedItemKeyValueDict;
//+ (void)addOrUpdateItemWithKey:(NSString *)key value:(id)value;

#pragma mark - Static Methods

+ (NSData *)rawDataForKey: (NSString *)key
    forService: (NSString *)service
    inAccessGroup: (NSString *)accessGroup
    error: (NSError **)error;
+ (NSData *)rawDataForKey: (NSString *)key
    forService: (NSString *)service
    error: (NSError **)error;

+ (id)itemForKey: (NSString *)key
    forService: (NSString *)service
    inAccessGroup: (NSString *)accessGroup
    error: (NSError **)error;
+ (id)itemForKey: (NSString *)key
    forService: (NSString *)service
    error: (NSError **)error;

+ (void)saveItem: (id<NSCoding>)item
    forKey: (NSString *)key
    forService: (NSString *)service
    inAccessGroup: (NSString *)accessGroup
    withAccessibility: (AppProtecttFDKeychainAccessibility)accessibility
    error: (NSError **)error;
+ (void)saveItem: (id<NSCoding>)item
    forKey: (NSString *)key
    forService: (NSString *)service
    error: (NSError **)error;

+ (void)deleteItemForKey: (NSString *)key
    forService: (NSString *)service
    inAccessGroup: (NSString *)accessGroup
    error: (NSError **)error;
+ (void)deleteItemForKey: (NSString *)key
    forService: (NSString *)service
    error: (NSError **)error;
//+ (void)listKeychainItemsInAccessGroup:(NSString *)accessGroup;
 

@end
