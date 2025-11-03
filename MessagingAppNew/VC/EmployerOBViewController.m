

#import "EmployerOBViewController.h"
#import "RegisterAPI.h"
#import "DashboardViewController.h"
#import "InitialSlidingViewController.h"
#import "TermsandConditionsViewController.h"

@interface EmployerOBViewController ()

@end

@implementation EmployerOBViewController
NSString *btype,*gtype;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self.navigationController setNavigationBarHidden:YES];
   
    
    btype = @"business";
    gtype = @"male";
    // Do any additional setup after loading the view.
    
    
    
    [CommonFunctions AssignFloatingText:txtBName:@"Business name"];
    [CommonFunctions AssignFloatingText:txtFName:@"First name"];
    [CommonFunctions AssignFloatingText:txtEmail:@"Your email address"];
    [CommonFunctions AssignFloatingText:txtLName:@"Last name"];
   
    //rajat here-
    txtFName.text = [[NSUserDefaults standardUserDefaults]objectForKey: @"userFName"];
    txtLName.text = [[NSUserDefaults standardUserDefaults]objectForKey: @"userLName"];
    if(txtLName.text == NULL || [txtLName.text isEqualToString:@""]){
        txtLName.userInteractionEnabled = YES;
    }
    else{
        txtLName.userInteractionEnabled = NO;
    }
    if(txtFName.text == NULL || [txtFName.text isEqualToString:@""]){
        txtFName.userInteractionEnabled = YES;
    }
    else{
        txtFName.userInteractionEnabled = NO;
    }

    

}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

//vinay here-
//text Field input validation delegate-

#define ACCEPTABLE_CHARACTERS @" ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string  {
    
    if (textField==txtBName||textField==txtFName||textField==txtLName) {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:ACCEPTABLE_CHARACTERS] invertedSet];
        
        NSString *filtered = [[string componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];
        
        return [string isEqualToString:filtered];
    }
    
    return YES;
}
-(void)textFieldDidBeginEditing:(UITextField *)textField
{
     // [self animateTextField:textField up:YES];
}

- (void)textFieldDidEndEditing:(UITextField *)textField
{
    
    // [self animateTextField:textField up:NO];
    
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



- (IBAction)backtapped:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}
- (IBAction)savetapped:(id)sender {
 if ([self validateForm]) {
     
      [ProgressHUD show:nil Interaction:NO];
     
     [self VerifyAPIFromServer];
 }
    
}
- (BOOL)validateForm {
    if ([Validate isNull:txtBName.text] ) {
        [CommonFunctions AlertWithMsg:@"Please Enter Business Name."];
    }
    else if ([Validate isNull:txtFName.text]) {
        [CommonFunctions AlertWithMsg:@"Please Enter First Name."];
    }
    else if ([Validate isNull:txtLName.text]) {
        [CommonFunctions AlertWithMsg:@"Please Enter Last Name."];
    }
    else if (![Validate isValidEmailId:txtEmail.text]) {
        [CommonFunctions AlertWithMsg:@"Please Enter an Valid Email."];
    }
    else if (btnCheckBox.tag == 111) {
        [CommonFunctions AlertWithMsg:@"Please choose terms and services."];
    }
    else{
        return YES;
    }
    return NO;
}

- (IBAction)BTypeTapped:(id)sender
{
    [btnBusiness setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    [btnIndividual setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    UIButton *btnType = (UIButton *)sender;
    
    [btnType setImage:[UIImage imageNamed:@"radio_button_select"] forState:UIControlStateNormal];
    
    if(btnType.tag==11)
    {
        btype = @"business";
        
        txtBName.text = @"";
        txtBName.enabled = true;

    }
    else
    {
        btype = @"individual";
        
        txtBName.text = @"Not Applicable";
        txtBName.enabled = false;
    }
}
- (IBAction)GTypeTapped:(id)sender
{
    [btnMale setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    [btnFeMale setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    [btnSecert setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    UIButton *btnType = (UIButton *)sender;
    
    [btnType setImage:[UIImage imageNamed:@"radio_button_select"] forState:UIControlStateNormal];
    
    if(btnType.tag==13)
    {
        gtype = @"male";
    }
    else if(btnType.tag==14)
    {
        gtype = @"female";
    }
    else
    {
        gtype = @"na";
    }
}
- (IBAction)TermsTapped:(id)sender
{
    
    
    if(btnCheckBox.tag==111)
    {
        [btnCheckBox setImage:[UIImage imageNamed:@"checkbox_select"] forState:UIControlStateNormal];
        
        btnCheckBox.tag = 112;
    }
    else
    {
        [btnCheckBox setImage:[UIImage imageNamed:@"checkbox_deselect"] forState:UIControlStateNormal];
        
         btnCheckBox.tag = 111;
    }


}

- (IBAction)termsAndCondition:(id)sender {
    
    TermsandConditionsViewController *terms=[self.storyboard instantiateViewControllerWithIdentifier:@"TnCView"];
    [self presentViewController:terms animated:YES completion:nil];
}

- (IBAction)backBtnAction:(id)sender {
    
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)VerifyAPIFromServer
{

    [[RegisterAPI sharedRegisterAPI] makeOnboardRequest: [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :@"employer" :btype :txtBName.text :txtFName.text :txtLName.text :txtEmail.text :gtype completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                   [ProgressHUD dismiss];
                    
                    NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];

                    [defaults setObject:@"employer" forKey:@"userType"];

                    [defaults synchronize];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            
                            InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                            
                            [self.navigationController pushViewController:DealDetailVC animated:YES];
                            
                        }
                        else
                        {
                             [CommonFunctions AlertTitle:@"MessagingApp" withMsg:dic[@"msg"]];
                        }
                    }
                }
            });
        }
        
    }];
    
}


@end
