
#import "EmployerProfileViewController.h"
#import "RegisterAPI.h"
#import "TutorialViewController.h"
#import "NavigationController.h"
#import "EditProfileView.h"
#import "SettingsView.h"
#import "EmployeeOB1ViewController.h"
#import "EmployerOBViewController.h"

@interface EmployerProfileViewController ()
{
    UIView *popup;
    UITextField *popUpEmail,*popUpFName, *popUpLName;

}
@end

@implementation EmployerProfileViewController
NSMutableArray *userData;


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    //[ProgressHUD show:nil Interaction:NO];;
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    if([userDefaults boolForKey:@"isChatAccess"] == YES)
    {
        btnSettings.tag = 12;
        
        [btnSettings setImage:[UIImage imageNamed:@"button_on.png"] forState:UIControlStateNormal];
    }
    else
    {
        btnSettings.tag = 11;
        
        [btnSettings setImage:[UIImage imageNamed:@"button_off.png"] forState:UIControlStateNormal];
    }
    
    [self.navigationController setNavigationBarHidden:YES];
    
    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
    }
    
    [self.view addGestureRecognizer:self.slidingViewController.panGesture];
    
    [[RegisterAPI sharedRegisterAPI] makeUserRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            userData = [[NSMutableArray alloc] init];
                            NSMutableDictionary *data = [[dic[@"Data"] objectAtIndex:0] mutableCopy];
                        
                            if ([data[@"mobile"] rangeOfString:@"+"].location == NSNotFound) {
                            
                                email.text = [NSString stringWithFormat:@"+%@",data[@"mobile"]];
                                
                                  oldnumber.text = [NSString stringWithFormat:@"+%@",data[@"mobile"]];                          }
                            else
                            {
                                email.text = data[@"mobile"];
                                
                                oldnumber.text = data[@"mobile"];
                            }
                            
                            //vinay here-
//                            busninessname.text =[NSString stringWithFormat:@"%@ %@",data[@"fname"], data[@"lname"]];
                            
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to get details, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
    
}

-(void)viewWillAppear:(BOOL)animated
{
        [self loadUser];
}
#pragma mark - Realm methods

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)loadUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId == %@", [FUser currentId]];
    
    DBUser *dbuser = [[DBUser objectsWithPredicate:predicate] firstObject];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    name.text =  [dbuser status];
    
    busninessname.text = dbuser.fullname;
    
    NSLog(@"%@, %@",name.text,busninessname.text);
    
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [DownloadManager image:dbuser.picture completion:^(NSString *path, NSError *error, BOOL network)
     {
         if (error == nil)
         {
             imgProfile.image = [[UIImage alloc] initWithContentsOfFile:path];
             
             imgProfile.layer.cornerRadius = imgProfile.frame.size.width/2;
             imgProfile.layer.masksToBounds = YES;

         }
     }];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //name.text = dbuser.fullname;
    
   
}
- (IBAction)revealMenu:(id)sender
{
    [self.slidingViewController anchorTopViewTo:ECRight];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
-(IBAction)popupClick:(id)sender
{
 // [self showPopUp];

    EditProfileView *editProfileView = [[EditProfileView alloc] initWith:NO];
    NavigationController *navController = [[NavigationController alloc] initWithRootViewController:editProfileView];
    
    [self presentViewController:navController animated:YES completion:nil];

}

- (void)showPopUp {
    
    //--- create view for popup
    popup = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height)];
    [popup setBackgroundColor:[UIColor clearColor]];
    
    // for light black background
    UIView *popupTempView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width,  self.view.frame.size.height)];
    popupTempView.alpha = 0.5f;
    [popupTempView setBackgroundColor:[UIColor blackColor]];
    [popup addSubview:popupTempView];
    
    //--- add on popup view
    UILabel *popUpLnght = [[UILabel alloc] initWithFrame:CGRectMake(45, 135,  self.view.frame.size.width-90, 180)];
    [popUpLnght setBackgroundColor:UIColorFromRGB(0xEEEEEE)];
    popUpLnght.layer.cornerRadius = 4.0f;
    popUpLnght.clipsToBounds = YES;
    [popup addSubview:popUpLnght];
    
    
    UILabel *popUpTitle = [[UILabel alloc] initWithFrame:CGRectMake(80, 150, self.view.frame.size.width-140, 20)];
    [popUpTitle setTextColor:UIColorFromRGB(0x405568)];
    //[popUpTitle setFont:UIFontSourceSansProRegularSize(17.0f)];
    [popUpTitle setText:@"Edit Information"];
    [popUpTitle setTextAlignment:NSTextAlignmentCenter];
    UIFont * sansfont =[UIFont fontWithName:@"AvenirNext-DemiBold" size:19.0f];
    popUpTitle.font = sansfont;
    [popup addSubview:popUpTitle];
    
    popUpFName = [[UITextField alloc] initWithFrame:CGRectMake(58, 180, self.view.frame.size.width-120, 25)];
    [popUpFName setTextColor:UIColorFromRGB(0x405568)];
    //[popUpDiscription setFont:[]];
    [popUpFName setPlaceholder:@"Business Name"];
    //popUpFName.text = [arrinfo objectForKey:@"first_name"];
    [popUpFName setTextAlignment:NSTextAlignmentCenter];
    [popUpFName setBorderStyle:UITextBorderStyleNone];
    [popUpFName becomeFirstResponder];
    [popup addSubview:popUpFName];
    
    popUpLName = [[UITextField alloc] initWithFrame:CGRectMake(58, 210, self.view.frame.size.width-120, 25)];
    [popUpLName setTextColor:UIColorFromRGB(0x405568)];
    //[popUpDiscription setFont:[]];
    [popUpLName setPlaceholder:@"Name"];
    //popUpLName.text = [arrinfo objectForKey:@"last_name"];
    [popUpLName setTextAlignment:NSTextAlignmentCenter];
    [popUpLName setBorderStyle:UITextBorderStyleNone];
    [popUpLName becomeFirstResponder];
    [popup addSubview:popUpLName];
    
    
    popUpEmail = [[UITextField alloc] initWithFrame:CGRectMake(58, 240, self.view.frame.size.width-120, 25)];
    [popUpEmail setTextColor:UIColorFromRGB(0x405568)];
    //[popUpDiscription setFont:[]];
    [popUpEmail setPlaceholder:@"E-mail"];
    //popUpEmail.text = lblEmail.text;
    [popUpEmail setTextAlignment:NSTextAlignmentCenter];
    [popUpEmail setBorderStyle:UITextBorderStyleNone];
    [popUpEmail becomeFirstResponder];
    [popup addSubview:popUpEmail];
    
    
    //--- ok buttons
    UIButton *btnOk = [[UIButton alloc] initWithFrame:CGRectMake(popupTempView.frame.size.width-208, 270, 95, 30)];
    // [btnOk setBackgroundColor:UIColorFromRGB(0x405568)];
    [btnOk setBackgroundColor:UIColorFromRedGreenBlue(28, 186, 252)];
    [btnOk setTitle:@"Accept" forState:UIControlStateNormal];
    //[btnOk.titleLabel setFont:UIFontSourceSansProRegularSize(17.0f)];
    [btnOk setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [btnOk addTarget:self
              action:@selector(btnOKPopUpPressed:)
    forControlEvents:UIControlEventTouchUpInside];
    btnOk.userInteractionEnabled = YES;
    btnOk.layer.cornerRadius = 4;
    btnOk.clipsToBounds = YES;
    [popup addSubview:btnOk];
    
    UIButton *btnCancel = [[UIButton alloc] initWithFrame:CGRectMake(popupTempView.frame.size.width-70, 130, 33, 33)];
    [btnCancel setImage:[UIImage imageNamed:@"close_icon.png"] forState:UIControlStateNormal];
    [btnCancel addTarget:self
                  action:@selector(btnCancelPopUpPressed:)
        forControlEvents:UIControlEventTouchUpInside];
    [popup addSubview:btnCancel];
    
    [mainWindow addSubview:popup];
}
- (IBAction)btnOKPopUpPressed:(UIButton*)sender
{
    
    [popup removeFromSuperview];
    popup = nil;
    
    //[self performSelector:@selector(updatedataforemail) withObject:nil afterDelay:0.1];
    
}

- (IBAction)btnCancelPopUpPressed:(UIButton*)sender
{
    [popup removeFromSuperview];
    popup = nil;
    
}
- (IBAction)btnSettingsPressed:(UIButton*)sender
{
    if(btnSettings.tag == 11)
    {
        btnSettings.tag = 12;
        
        NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
        
         [userDefaults setBool:YES forKey:@"isChatAccess"];
        
        if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"] || [[userDefaults objectForKey:@"userType"] isEqualToString:@"employer"])
        {
           
            [btnSettings setImage:[UIImage imageNamed:@"button_on.png"] forState:UIControlStateNormal];
        }
        else
        {

                UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Proceed"
                                message:@"In order to continue please register yourself as a service provider or a consumer."
                               delegate:self
                      cancelButtonTitle:@"Consumer"
                      otherButtonTitles:@"Service provider", nil];
                [alert show];

        }
    }
    else
    {
        btnSettings.tag = 11;
        
        NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
        
        [userDefaults setBool:NO forKey:@"isChatAccess"];
        
         [btnSettings setImage:[UIImage imageNamed:@"button_off.png"] forState:UIControlStateNormal];

    }
}
- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    switch(buttonIndex) {
        case 0: //"No" pressed
        {
            
            EmployerOBViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"EOBVC"];
            
            [self.navigationController pushViewController:DealDetailVC animated:YES];
            
            
            break;
        }
        case 1:
        {
            EmployeeOB1ViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"EOB1VC"];
            
            [self.navigationController pushViewController:DealDetailVC animated:YES];
            
            break;
        }
    }
}

@end
