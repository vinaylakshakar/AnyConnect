

#import "SignUPViewController.h"
#import "RegisterAPI.h"
#import "ConfirmOTPViewController.h"
#import "InitialSlidingViewController.h"
#import "SetServiceViewController.h"

@interface SignUPViewController ()

@end

@implementation SignUPViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self.navigationController setNavigationBarHidden:YES];
    
    dispatch_queue_t queue = dispatch_get_global_queue
    (DISPATCH_QUEUE_PRIORITY_DEFAULT, 0ul);
    dispatch_async(queue, ^{
        dispatch_sync(dispatch_get_main_queue(), ^{
            
            [CommonFunctions loadallcontacts];
            
        });
    });
    
 
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Done" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    txtPhoneNumber.inputAccessoryView = numberToolbar;
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    if([userDefaults objectForKey:@"logged_in"])
    {
    
            InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
            
            [self.navigationController pushViewController:DealDetailVC animated:YES];
    }
    else
    {
    
        NSString *countryIdentifier = [[NSLocale currentLocale] objectForKey: NSLocaleCountryCode];
    
        lblCntryCode.text =[NSString stringWithFormat:@"+%@",[[CommonFunctions getCountryCodeDictionary] objectForKey:countryIdentifier]];
        //lblCntryCode.text =@"+91";
        
        //vinay here-
        exampleLabel.text = [NSString stringWithFormat:@"eg: +%@XXX-XXX-XXXX",[[CommonFunctions getCountryCodeDictionary] objectForKey:countryIdentifier]];
    }
    
    [CommonFunctions AssignFloatingText:txtPhoneNumber:@"Please enter your phone number"];
    
    
}

-(void)doneWithNumberPad{
    [txtPhoneNumber resignFirstResponder];
}
//vinay here-
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    
    if(range.length + range.location > textField.text.length)
    {
        return NO;
    }
    
    NSUInteger newLength = [textField.text length] + [string length] - range.length;
    return newLength <= 11;
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
- (IBAction)VerifYButtonTapped:(id)sender {
    
    if ([self validateForm]) {

        [ProgressHUD show:nil Interaction:NO];;
        
        [self sendUserDataToServer];
    }
}
- (BOOL)validateForm {
    if ([Validate isNull:txtPhoneNumber.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter Phone Number"];
        return false;
    }
    //vinay here-
    if (txtPhoneNumber.text.length<10) {
        
        [CommonFunctions AlertWithMsg:@"Please enter Valid Phone number"];
        return false;
    }
    return true;
}
- (void)sendUserDataToServer{
    
    NSString *fullPhone = [NSString stringWithFormat:@"%@%@",lblCntryCode.text,txtPhoneNumber.text];
    //vinay here-
    //NSString *fullPhone = [NSString stringWithFormat:@"%@%@",@"+91",txtPhoneNumber.text];
    
    NSString *phoneno = [fullPhone stringByReplacingOccurrencesOfString:@"+" withString:@""];
    
    RegisterAPI *api = [RegisterAPI sharedRegisterAPI];
    [api makeRegisterRequest:phoneno :appDeviceToken completion:^(NSString *result, NSError *err) {
        
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                   [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        NSLog(@"%@",dic);
                        NSLog(@"%@",dic[@"status"]);
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            [CommonFunctions AlertWithMsg:@"We have sent a one time password (OTP) to your provided number. Please enter the OTP to confirm your phone number."];
                            
                            NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];
                            
                            [defaults setObject:dic[@"id"] forKey:@"userID"];
                            
                            [defaults setObject:dic[@"mobile"] forKey:@"mobile"];
                            
                            [defaults synchronize];

                            
                            ConfirmOTPViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ConfirmOTPVC"];
                            
                            otpVC.UserId = [NSString stringWithFormat:@"%@",dic[@"id"]];
                            
                            otpVC.UserPhone = phoneno;
                            
                            //vinay here-
                            otpVC.otpStr =dic[@"otp"];
                            
                            [self.navigationController pushViewController:otpVC animated:YES];
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to send OTP, Please try again later."];
                        }
                    }
                }
            });
        
    }];
}
@end
