

#import <Foundation/Foundation.h>

@interface Utility : NSObject
+(void)showAlertMessage:(NSString *)title message :(NSString *)message;

+(void)showAlertMessage:(NSString *)title message :(NSString *)message viewCOntroller:(UIViewController *)controler;

+(BOOL)emailValidation:(NSString *)emailText;
@end
