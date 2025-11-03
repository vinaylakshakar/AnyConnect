

#import "ConfirmOTPViewController.h"
#import "RegisterAPI.h"
#import "TutorialViewController.h"
#import "InitialSlidingViewController.h"
#import "RegisterEmailView.h"

@interface ConfirmOTPViewController ()

@end

@implementation ConfirmOTPViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //vinay here-
    //self.otpLabel.text = self.otpStr;
    txtOTP.text = self.otpStr;
    
    
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithTitle:@"Cancel" style:UIBarButtonItemStyleDone target:self action:@selector(cancelWithNumberPad)],
                            [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Next" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    
    txtOTP.inputAccessoryView = numberToolbar;
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
-(void)doneWithNumberPad{
    [txtOTP resignFirstResponder];
    
              [ProgressHUD show:nil Interaction:NO];;
    
            [self VerifyAPIFromServer];

}
-(void)cancelWithNumberPad{
    [txtOTP resignFirstResponder];
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{ 
    return [textField resignFirstResponder];
}

-(void)animateTextField:(UITextField*)textField up:(BOOL)up
{
    const int movementDistance = -(textField.frame.origin.y-200); // tweak as needed
    const float movementDuration = 0.3f; // tweak as needed
    
    int movement = (up ? movementDistance : -movementDistance);
    
    [UIView beginAnimations: @"animateTextField" context: nil];
    [UIView setAnimationBeginsFromCurrentState: YES];
    [UIView setAnimationDuration: movementDuration];
    self.view.frame = CGRectOffset(self.view.frame, 0, movement);
    [UIView commitAnimations];
}
//- (BOOL)textFieldShouldReturn:(UITextField *)textField
//{
//    return [textField resignFirstResponder];
//}

-(void)textFieldDidBeginEditing:(UITextField *)textField
{
    [self animateTextField:textField up:YES];
}

- (void)textFieldDidEndEditing:(UITextField *)textField
{
    [self animateTextField:textField up:NO];
}


- (BOOL)validateForm {
    if ([Validate isNull:txtOTP.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter OTP"];
        return false;
    }
    return true;
}
- (IBAction)VerifYButtonTapped:(id)sender {
    //vinay here-
    //[self sendUserDataToServer];
    [self doneWithNumberPad];
    
}
-(void)VerifyAPIFromServer
{
    
    [[RegisterAPI sharedRegisterAPI] makeVerifyOTPRequest:_UserId :self.otpStr completion:^(NSString *result, NSError *err)
    {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                     [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        
                        NSLog(@"%@",dic);
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            
                            [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"logged_in"];
                            
                              NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                            
                            [userDefaults setObject:[dic[@"Data"] objectForKey:@"detail"]  forKey:@"userDict"];
                            
                            [userDefaults setObject:_UserPhone forKey:@"userPhone"];
                            
                            
                            if([dic[@"roll"] isEqualToString:@"employee"])
                            {
                               [userDefaults setObject:@"employee" forKey:@"userType"];
                                
                                [userDefaults setBool:YES forKey:@"isChatAccess"];
                                
                                 [userDefaults synchronize];
                                
                                InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                                
                                [self.navigationController pushViewController:DealDetailVC animated:YES];
                            }
                            else if([dic[@"roll"] isEqualToString:@"employer"])
                            {
                                NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                                
                                [userDefaults setObject:@"employer" forKey:@"userType"];
                                
                                 [userDefaults setBool:YES forKey:@"isChatAccess"];
                                
                                [userDefaults synchronize];
                                
                                InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                                
                                [self.navigationController pushViewController:DealDetailVC animated:YES];
                            }
                            else
                            {
                                 [userDefaults setBool:NO forKey:@"isChatAccess"];
                                
                                 [userDefaults synchronize];
                                
                                RegisterEmailView *registerEmailView = [[RegisterEmailView alloc] init];
                                
                                registerEmailView.delegate = self;
                                
                                registerEmailView.UserPhone = _UserPhone;
                               
                                [self presentViewController:registerEmailView animated:YES completion:nil];
//                                 
                                TutorialViewController *tutorialVC = [self.storyboard instantiateViewControllerWithIdentifier:@"TutorialVC"];
                                
                                [self.navigationController pushViewController:tutorialVC animated:YES];

       
                            }
                        }
                        else
                        {
                             [CommonFunctions AlertWithMsg:dic[@"msg"]];
                        }
                    }
                }
            });
        }
        
    }];

}
- (void)sendUserDataToServer{
    [[RegisterAPI sharedRegisterAPI] makeRegisterRequest:_UserPhone :appDeviceToken completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {

                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            [CommonFunctions AlertWithMsg:@"OTP has been sent to your mobile."];
                        
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to send OTP, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
}
#pragma mark - RegisterEmailDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)didRegisterUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    [self dismissViewControllerAnimated:YES completion:^{
        UserLoggedIn(LOGIN_EMAIL);
    }];
}
- (IBAction)BackButtonTapped:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}
@end
