//
//  RSA.h
//  DBSIndiaLoader
//
//  Created by Jyoti on 14/05/18.
//  Copyright © 2018 Mind Gate Solutions pvt ltd. All rights reserved.
//

/*
 @author: ideawu
 @link: https://github.com/ideawu/Objective-C-RSA
 */

#import <Foundation/Foundation.h>

@interface AppProtecttRSA : NSObject

// return base64 encoded string
- (NSString *)encryptString:(NSString *)str publicKey:(NSString *)pubKey;
// return raw data
- (NSData *)encryptData:(NSData *)data publicKey:(NSString *)pubKey;
// return base64 encoded string
- (NSString *)encryptString:(NSString *)str privateKey:(NSString *)privKey;
// return raw data
- (NSData *)encryptData:(NSData *)data privateKey:(NSString *)privKey;
// return HexString
- (NSString *)encryptStringHex:(NSString *)str publicKey:(NSString *)pubKey;

// decrypt base64 encoded string, convert result to string(not base64 encoded)
- (NSString *)decryptString:(NSString *)str publicKey:(NSString *)pubKey;
- (NSData *)decryptData:(NSData *)data publicKey:(NSString *)pubKey;
- (NSString *)decryptString:(NSString *)str privateKey:(NSString *)privKey;
- (NSData *)decryptData:(NSData *)data privateKey:(NSString *)privKey;


-(NSString *)encryptRandomKey:(NSString *)randomKey withPubKey:(NSString *)publicKey;
-(id)decryptMessage:(NSString *)message withPrivateKey:(NSString *)privateKey;
-(NSData *)dataFromHexString:(NSString *)string;
- (NSString *)hexStringFromData:(NSData *)data;


@end
