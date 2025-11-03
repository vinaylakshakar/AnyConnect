

#import "ViewController.h"
#import "RegisterEmailView.h"

@interface ConfirmOTPViewController : ViewController<RegisterEmailDelegate>
{
    IBOutlet UITextField *txtOTP;
}
@property (nonatomic, retain) NSString *UserId,*UserPhone;
//vinay here-
@property (strong, nonatomic) IBOutlet UILabel *otpLabel;
@property (strong, nonatomic)  NSString *otpStr;

@end
