//
//  AppProtecttKeyGenerator.h//
//  Created by Jyoti
//

#include <Foundation/Foundation.h>

@interface AppProtecttKeyGenerator : NSObject

+ (NSString *)hexStringFromData:(NSData *)data;
/* Random String of Length 32 */
+ (NSString *)generateRandomEncryptionKey;
//+(NSString *)generateUUID:(NSString *)packageName;
+ (NSString *)generateUUID;
/* Random String of Length 27 */
+ (NSString *)generateRandomStringWithLength:(int)length;
//+ (NSDictionary *)getAllKeyChainValues;
 
@end

