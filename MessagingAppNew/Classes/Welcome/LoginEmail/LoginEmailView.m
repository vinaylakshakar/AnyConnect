//
// Copyright (c) 2016 Related Code - http://relatedcode.com
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
// THE SOFTWARE.

#import "LoginEmailView.h"

//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface LoginEmailView()

@property (strong, nonatomic) IBOutlet UITextField *fieldEmail;
@property (strong, nonatomic) IBOutlet UITextField *fieldPassword;

@end
//-------------------------------------------------------------------------------------------------------------------------------------------------

@implementation LoginEmailView

@synthesize delegate;
@synthesize fieldEmail, fieldPassword;

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewDidLoad
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewDidLoad];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	UITapGestureRecognizer *gestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissKeyboard)];
	[self.view addGestureRecognizer:gestureRecognizer];
	gestureRecognizer.cancelsTouchesInView = NO;
    
    
    [self actionLogin:nil];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewWillDisappear:(BOOL)animated
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewWillDisappear:animated];
	[self dismissKeyboard];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)dismissKeyboard
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self.view endEditing:YES];
}

#pragma mark - User actions

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (IBAction)actionLogin:(id)sender
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    //[userDefaults  objectForKey:@"userPhone"];
    
    NSString *email = [NSString stringWithFormat:@"%@@silstonegroup.com",[userDefaults  objectForKey:@"userPhone"]];
    NSString *password = [userDefaults  objectForKey:@"userPhone"];
    
	
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if ([email length] == 0)	{ [ProgressHUD showError:@"Please enter your email."]; return; }
	if ([password length] == 0)	{ [ProgressHUD showError:@"Please enter your password."]; return; }
	//---------------------------------------------------------------------------------------------------------------------------------------------
	LogoutUser(DEL_ACCOUNT_NONE);
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[ProgressHUD show:nil Interaction:NO];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[FUser signInWithEmail:email password:password completion:^(FUser *user, NSError *error)
	{
		if (error == nil)
		{
            [ProgressHUD dismiss];
			[Account add:email password:password];
//			[self dismissViewControllerAnimated:YES completion:^{
//				
//			}];
             [self actionDismiss:nil];
            if (delegate != nil) [delegate didLoginUser];
           
		}
		//else
        else if([[error description] isEqualToString:@"There is no user record corresponding to this identifier. The user may have been deleted."])
        {
            
            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
            
            //[userDefaults  objectForKey:@"userPhone"];
            
            NSString *email = [NSString stringWithFormat:@"%@@silstonegroup.com",[userDefaults  objectForKey:@"userPhone"]];
            NSString *password = [userDefaults  objectForKey:@"userPhone"];
            //---------------------------------------------------------------------------------------------------------------------------------------------
            if ([email length] == 0)	{ [ProgressHUD showError:@"Please enter your email."]; return; }
            if ([password length] == 0)	{ [ProgressHUD showError:@"Please enter your password."]; return; }
            //---------------------------------------------------------------------------------------------------------------------------------------------
            LogoutUser(DEL_ACCOUNT_NONE);
            //---------------------------------------------------------------------------------------------------------------------------------------------
            [ProgressHUD show:nil Interaction:NO];
            //---------------------------------------------------------------------------------------------------------------------------------------------
            [FUser createUserWithEmail:email password:password completion:^(FUser *user, NSError *error)
             {
                 if (error == nil)
                 {
                     [Account add:email password:password];
                     [self dismissViewControllerAnimated:YES completion:^{
                         if (delegate != nil) [delegate didLoginUser];
                     }];
                     
                       [self actionDismiss:nil];
                 }
                 else [ProgressHUD showError:[error description]];
             }];

        }
        else
        {
            [self actionDismiss:nil];

            [ProgressHUD showError:[error description]];
            
            
        }
            
	}];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (IBAction)actionDismiss:(id)sender
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark - UITextField delegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (BOOL)textFieldShouldReturn:(UITextField *)textField
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if (textField == fieldEmail) [fieldPassword becomeFirstResponder];
	if (textField == fieldPassword) [self actionLogin:nil];
	return YES;
}
@end

