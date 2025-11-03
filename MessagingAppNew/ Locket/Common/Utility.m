

#import <UIKit/UIKit.h>
#import "Utility.h"
#import "AppDelegate.h"
@implementation Utility


+(void)showAlertMessage:(NSString *)title message :(NSString *)message
{
    UIAlertController * alert=[UIAlertController alertControllerWithTitle:title message:message  preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction* ok = [UIAlertAction
                         actionWithTitle:@"OK"
                         style:UIAlertActionStyleDefault
                         handler:^(UIAlertAction * action)
                         {
                             [alert dismissViewControllerAnimated:YES completion:nil];
                         }];
    [alert addAction:ok];
//     [controler presentViewController:alert animated:YES completion:nil];
    AppDelegate *del = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [del.window.rootViewController
     presentViewController:alert animated:YES completion:nil];
}

+(void)showAlertMessage:(NSString *)title message :(NSString *)message viewCOntroller:(UIViewController *)controler
{
    UIAlertController * alert=[UIAlertController alertControllerWithTitle:title message:message  preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction* ok = [UIAlertAction
                         actionWithTitle:@"OK"
                         style:UIAlertActionStyleDefault
                         handler:^(UIAlertAction * action)
                         {
                             [alert dismissViewControllerAnimated:YES completion:nil];
                         }];
    [alert addAction:ok];
         [controler presentViewController:alert animated:YES completion:nil];
}
+(BOOL)emailValidation:(NSString *)emailText
{
 NSString *emailRegEx = @"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
 NSPredicate *emailTest = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", emailRegEx];
 return [emailTest evaluateWithObject:emailText];
}

@end
