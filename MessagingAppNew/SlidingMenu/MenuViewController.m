

#import "MenuViewController.h"
#import "ApplyJobAPI.h"


@interface MenuViewController()
{
    NSInteger currentIndexpath;
}
@property (nonatomic, strong) NSArray *menuItems,*menuImages,*menuPages;
@end

@implementation MenuViewController
@synthesize menuItems,tblSlide;
NSString *usertype;
NSIndexPath *currentIndex;
- (void)awakeFromNib
{
    
    [super awakeFromNib];
    [self bindmenuicons];
    
    [self BindMenuImagewithtitle];
}
- (void)viewWillAppear:(BOOL)animated
{
    [self.view endEditing:YES];
    
    [self bindmenuicons];
    
    [self BindMenuImagewithtitle];
}
- (void)viewDidLoad
{
    [super viewDidLoad];
    
    [self.slidingViewController setAnchorRightRevealAmount:231.0f];
    self.slidingViewController.underLeftWidthLayout = ECFullWidth;
    
    
    //   [tblSlide setSeparatorStyle:UITableViewCellSeparatorStyleNone];
    [tblSlide setBackgroundColor:nil];
    // [tblSlide setBackgroundView:[[UIImageView alloc] initWithImage:[UIImage imageNamed:@"menu-bg.png"]] ];
    
    [self.view setNeedsLayout];
    
    [self.view layoutIfNeeded];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(BindMenuImagewithtitle) name:@"bindMenuTitle" object:nil];
    
    [self BindMenuImagewithtitle];
    
}
- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    cell.backgroundColor = nil;
    cell.accessoryType = UITableViewCellAccessoryNone;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)sectionIndex
{
    return self.menuItems.count;
}
-(CGFloat)tableView: (UITableView*)tableView heightForRowAtIndexPath: (NSIndexPath*) indexPath{
    return 50.0;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSString *cellIdentifier = @"MenuItemCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    if (cell == nil) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:cellIdentifier];
    }
    
    
    for (UILabel *lbl in cell.contentView.subviews)
    {
        if ([lbl isKindOfClass:[UILabel class]])
        {
            [lbl removeFromSuperview];
        }
    }
    
    UILabel *ttitle = [[UILabel alloc] initWithFrame:CGRectMake(45, 5,  320, 40)];
    ttitle.tag = indexPath.row+25;
    ttitle.text = [self.menuItems objectAtIndex:indexPath.row];
    if(indexPath.row == self.menuItems.count-1)
    {
        UIFont * sansfont =[UIFont fontWithName:@"Poppins-Regular" size:15.0f];
        ttitle.font=sansfont;
        ttitle.backgroundColor = [UIColor clearColor];
        ttitle.textColor = [UIColor colorWithRed:83/255.0f green:196/255.0f blue:243/255.0f alpha:1.0f];
    }
    else
    {
        UIFont * sansfont =[UIFont fontWithName:@"Poppins-SemiBold" size:15.0f];
        ttitle.font=sansfont;
        ttitle.backgroundColor = [UIColor clearColor];
        ttitle.textColor = [UIColor darkGrayColor];
    }
    
    
    
    // cell.backgroundView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"menu.png"]];
    cell.imageView.image = [UIImage imageNamed:[self.menuImages objectAtIndex:indexPath.row]];
    
    cell.imageView.contentMode = UIViewContentModeScaleAspectFit;
    
    [cell.contentView addSubview:ttitle];
    
    cell.accessoryType = UITableViewCellAccessoryNone;
    //Release
    return cell;
}



- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if(currentIndex ==nil)
    {
        currentIndex = indexPath;
    }
    
    currentIndex = indexPath;
    
    NSString *identifier = [NSString stringWithFormat:@"%@", [self.menuPages objectAtIndex:indexPath.row]];
    
    if(![identifier isEqualToString:@""])
    {
        if([identifier isEqualToString:@"SignupVC"])
        {
            // [CommonFunctions userLogout];
            
            UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"MessagingApp"
                                                            message:@"Do you want to Logout?"
                                                           delegate:self
                                                  cancelButtonTitle:@"No"
                                                  otherButtonTitles:@"Yes", nil];
            
            [alert show];
        }
        else{
            
            UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:identifier];
            
            [self.slidingViewController anchorTopViewOffScreenTo:ECRight animations:nil onComplete:^{
                CGRect frame = self.slidingViewController.topViewController.view.frame;
                self.slidingViewController.topViewController = newTopViewController;
                self.slidingViewController.topViewController.view.frame = frame;
                [self.slidingViewController resetTopView];
            }];
        }
    }
}
-(IBAction)menuInfoClick:(id)sender
{
    //    ProfileViewController *eventDetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ProfileVC"];
    //
    //    [self.navigationController pushViewController:eventDetailVC animated:YES];
    
    
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    
    if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"] || [[userDefaults objectForKey:@"userType"] isEqualToString:@"employer"])
    {
        
        if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"])
        {
            UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"EmpyProfileVC"];
            
            [self.slidingViewController anchorTopViewOffScreenTo:ECRight animations:nil onComplete:^{
                CGRect frame = self.slidingViewController.topViewController.view.frame;
                self.slidingViewController.topViewController = newTopViewController;
                self.slidingViewController.topViewController.view.frame = frame;
                [self.slidingViewController resetTopView];
            }];
            
        }
        else
        {
            UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"EmpProfileVC"];
            
            [self.slidingViewController anchorTopViewOffScreenTo:ECRight animations:nil onComplete:^{
                CGRect frame = self.slidingViewController.topViewController.view.frame;
                self.slidingViewController.topViewController = newTopViewController;
                self.slidingViewController.topViewController.view.frame = frame;
                [self.slidingViewController resetTopView];
            }];
            
        }
        
        
    }
    else
    {
        UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"EmpProfileVC"];
        
        [self.slidingViewController anchorTopViewOffScreenTo:ECRight animations:nil onComplete:^{
            CGRect frame = self.slidingViewController.topViewController.view.frame;
            self.slidingViewController.topViewController = newTopViewController;
            self.slidingViewController.topViewController.view.frame = frame;
            [self.slidingViewController resetTopView];
        }];
        
    }
    
}
- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    switch(buttonIndex) {
        case 0: //"No" pressed
            
            break;
        case 1: //"Yes" pressed
            
            //[CommonFunctions resetDefaults];
        {
//            UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"SignupVC"];

            //vinay here-
            //LogoutUser(DEL_ACCOUNT_ALL);
            
            //vinay here-
            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
            NSString *UserID = [userDefaults objectForKey:@"userID"];
            [self deletedevicetoken:UserID :appDeviceToken];
            
//            [self.slidingViewController anchorTopViewOffScreenTo:ECRight animations:nil onComplete:^{
//                CGRect frame = self.slidingViewController.topViewController.view.frame;
//                self.slidingViewController.topViewController = newTopViewController;
//                self.slidingViewController.topViewController.view.frame = frame;
//                [self.slidingViewController resetTopView];
//
//            }];
//
            
            
        }
         
           
            break;
    }
}

//vinay here-
-(void)deletedevicetoken:(NSString *)userid :(NSString *)devicetoken
{
    [[ApplyJobAPI sharedApplyJobAPI] deletedevicetoken:userid :devicetoken completion:^(NSString *result, NSError *err) {
        
        //    [ApplyJobAPI makeListApplicantRequest:@"9" : @"34" : @"5" completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        //vinay here-
                        LogoutUser(DEL_ACCOUNT_ALL);
                        [CommonFunctions resetDefaults];
                        // play with dic : server response
                        UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"SignupVC"];
                        [self.slidingViewController anchorTopViewOffScreenTo:ECRight animations:nil onComplete:^{
                            CGRect frame = self.slidingViewController.topViewController.view.frame;
                            self.slidingViewController.topViewController = newTopViewController;
                            self.slidingViewController.topViewController.view.frame = frame;
                            [self.slidingViewController resetTopView];
                            
                        }];
                        
                        
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            
                        }
                        else
                        {
//                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
    
}
//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)BindMenuImagewithtitle
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    
    NSArray *viewsToRemove = [self.view subviews];
    for (UILabel *v in viewsToRemove) {
        
        if(v.tag == 111 || v.tag == 112 || v.tag == 113)
        {
            [v removeFromSuperview];
        }
    }
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId == %@", [FUser currentId]];
    
    DBUser *dbuser = [[DBUser objectsWithPredicate:predicate] firstObject];
    
    NSLog(@"user info first time %@",dbuser);
    
    if(dbuser)
    {
        UIImageView *imgprofilepic = [[UIImageView alloc] initWithFrame:CGRectMake(60, 40,  120, 120)];
        
        [imgprofilepic setImage:[UIImage imageNamed:@"profile_blank.png"]];
        imgprofilepic.tag = 111;
        
        imgprofilepic.layer.cornerRadius = imgprofilepic.frame.size.width/2;
        imgprofilepic.layer.masksToBounds = YES;
        
        //---------------------------------------------------------------------------------------------------------------------------------------------
        [DownloadManager image:dbuser.picture completion:^(NSString *path, NSError *error, BOOL network)
         {
             if (error == nil)
             {
                 imgprofilepic.image = [[UIImage alloc] initWithContentsOfFile:path];
                 
                 
                 
             }
         }];
        //---------------------------------------------------------------------------------------------------------------------------------------------
        
        
        UILabel *nameuser = [[UILabel alloc] initWithFrame:CGRectMake(0,  imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height+10,  225, 40)];
        nameuser.text =  [[NSString stringWithFormat:@"%@",dbuser.fullname] capitalizedString] ;
        
        UIFont * sansfont =[UIFont fontWithName:@"Poppins-SemiBold" size:15.0f];
        nameuser.font=sansfont;
        nameuser.backgroundColor = [UIColor clearColor];
        nameuser.textColor = [UIColor blackColor];
        nameuser.textAlignment = NSTextAlignmentCenter;
        nameuser.tag=112;
        
        
        
        UILabel *ttitle = [[UILabel alloc] initWithFrame:CGRectMake(0, imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height+30,  225, 40)];
        ttitle.text = dbuser.status;
        UIFont * sansfont1 =[UIFont fontWithName:@"Poppins-Regular" size:12.0f];
        ttitle.font=sansfont1;
        ttitle.backgroundColor = [UIColor clearColor];
        ttitle.textColor = [UIColor blackColor];
        ttitle.textAlignment = NSTextAlignmentCenter;
        ttitle.tag=113;
        
        
        
        [self.view addSubview:nameuser];
        [self.view addSubview:ttitle];
        [self.view addSubview:imgprofilepic];
    }
    else
    {
        
        FUser *user = [FUser currentUser];
        
        if(user)
        {
            
            UIImageView *imgprofilepic = [[UIImageView alloc] initWithFrame:CGRectMake(60, 30,  100, 100)];
            
            [imgprofilepic setImage:[UIImage imageNamed:@"profile_blank.png"]];
            imgprofilepic.tag = 111;
            
            imgprofilepic.layer.cornerRadius = imgprofilepic.frame.size.width/2;
            imgprofilepic.layer.masksToBounds = YES;
            //---------------------------------------------------------------------------------------------------------------------------------------------
            [DownloadManager image:user[FUSER_PICTURE] completion:^(NSString *path, NSError *error, BOOL network)
             {
                 if (error == nil)
                 {
                     imgprofilepic.image = [[UIImage alloc] initWithContentsOfFile:path];
                     
                     
                     
                 }
             }];
            //---------------------------------------------------------------------------------------------------------------------------------------------
            
            
            
            
            UILabel *nameuser = [[UILabel alloc] initWithFrame:CGRectMake(0,  imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height,  225, 40)];
            nameuser.text =  [[NSString stringWithFormat:@"%@ %@",user[FUSER_FIRSTNAME],user[FUSER_LASTNAME]] capitalizedString] ;
            
            UIFont * sansfont =[UIFont fontWithName:@"Poppins-Regular" size:15.0f];
            nameuser.font=sansfont;
            nameuser.backgroundColor = [UIColor clearColor];
            nameuser.textColor = [UIColor blackColor];
            nameuser.textAlignment = NSTextAlignmentCenter;
            nameuser.tag=112;
            
            
            
            
            UILabel *ttitle = [[UILabel alloc] initWithFrame:CGRectMake(0, imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height+20,  225, 40)];
            ttitle.text =  user[FUSER_STATUS];
            UIFont * sansfont1 =[UIFont fontWithName:@"Poppins-Regular-Light" size:13.0f];
            ttitle.font=sansfont1;
            ttitle.backgroundColor = [UIColor clearColor];
            ttitle.textColor = [UIColor blackColor];
            ttitle.textAlignment = NSTextAlignmentCenter;
            ttitle.tag=113;
            
            
            
            [self.view addSubview:nameuser];
            [self.view addSubview:ttitle];
            [self.view addSubview:imgprofilepic];
        }
        else
        {
            UIImageView *imgprofilepic = [[UIImageView alloc] initWithFrame:CGRectMake(60, 40,  100, 100)];
            
            [imgprofilepic setImage:[UIImage imageNamed:@"profile_blank.png"]];
            imgprofilepic.tag = 111;
            
            imgprofilepic.layer.cornerRadius = imgprofilepic.frame.size.width/2;
            imgprofilepic.layer.masksToBounds = YES;
            
            UILabel *nameuser = [[UILabel alloc] initWithFrame:CGRectMake(0,  imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height-10,  225, 40)];
            nameuser.text =  @"" ;
            
            UIFont * sansfont =[UIFont fontWithName:@"Poppins-Regular" size:15.0f];
            nameuser.font=sansfont;
            nameuser.backgroundColor = [UIColor clearColor];
            nameuser.textColor = [UIColor blackColor];
            nameuser.textAlignment = NSTextAlignmentCenter;
            nameuser.tag=112;
            
            
            
            
            UILabel *ttitle = [[UILabel alloc] initWithFrame:CGRectMake(0, imgprofilepic.frame.origin.y-10 + imgprofilepic.frame.size.height+10,  225, 40)];
            ttitle.text =  @"";
            UIFont * sansfont1 =[UIFont fontWithName:@"Poppins-Regular-Light" size:13.0f];
            ttitle.font=sansfont1;
            ttitle.backgroundColor = [UIColor clearColor];
            ttitle.textColor = [UIColor blackColor];
            ttitle.textAlignment = NSTextAlignmentCenter;
            ttitle.tag=113;
            
            
            
            [self.view addSubview:nameuser];
            [self.view addSubview:ttitle];
            [self.view addSubview:imgprofilepic];
        }
    }
    
}

//
//-(void)BindMenuImagewithtitle
//{
//    NSArray *viewsToRemove = [self.view subviews];
//    for (UILabel *v in viewsToRemove) {
//
//        if(v.tag == 111 || v.tag == 112 || v.tag == 113)
//        {
//            [v removeFromSuperview];
//        }
//    }
//
//    UIImageView *imgprofilepic = [[UIImageView alloc] initWithFrame:CGRectMake(60, 40,  100, 100)];
//    [imgprofilepic setImage:[UIImage imageNamed:@"profile_dummy_img.png"]];
//    imgprofilepic.tag = 111;
//
//
//    UILabel *nameuser = [[UILabel alloc] initWithFrame:CGRectMake(0,  imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height+10,  225, 40)];
//    nameuser.text =  [[NSString stringWithFormat:@"%@ %@",@"Thomas",@"Gates"] uppercaseString] ;
//
//    UIFont * sansfont =[UIFont fontWithName:@"Poppins-Regular-Bold" size:15.0f];
//    nameuser.font=sansfont;
//    nameuser.backgroundColor = [UIColor clearColor];
//    nameuser.textColor = [UIColor blackColor];
//    nameuser.textAlignment = NSTextAlignmentCenter;
//    nameuser.tag=112;
//
//
//
//
//    UILabel *ttitle = [[UILabel alloc] initWithFrame:CGRectMake(0, imgprofilepic.frame.origin.y + imgprofilepic.frame.size.height+30,  225, 40)];
//    ttitle.text = @"thomas.gates@yahoo.com";
//    UIFont * sansfont1 =[UIFont fontWithName:@"Helvetica Neue" size:13.0f];
//    ttitle.font=sansfont1;
//    ttitle.backgroundColor = [UIColor clearColor];
//    ttitle.textColor = [UIColor blackColor];
//    ttitle.textAlignment = NSTextAlignmentCenter;
//    ttitle.tag=113;
//
//
//
//    [self.view addSubview:nameuser];
//    [self.view addSubview:ttitle];
//    [self.view addSubview:imgprofilepic];
//
//}
-(void)bindmenuicons
{
    //vinay here-
    [self.view endEditing:YES];
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    
    if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"] || [[userDefaults objectForKey:@"userType"] isEqualToString:@"employer"])
    {
        //if([userDefaults boolForKey:@"isChatAccess"] == YES)
        {
            
            if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"])
            {
//                self.menuItems = [NSArray arrayWithObjects:@"Chat", @"Search Jobs", @"Tasks",@"Favorites", @"Saved Messages",@"", nil];
//
//                self.menuImages = [NSArray arrayWithObjects:@"chat_icon.png",@"find_work_icon.png",@"reminders_icon.png",@"favorites_icon.png",@"saved_messages_icon.png",@"",@"logout_icon.png", nil];
//
//                self.menuPages = [NSArray arrayWithObjects:@"homeChatVC", @"EmpyDashboardVC", @"UserTaskVC", @"FavListVC",@"SavemessageVC",@"",@"SignupVC", nil];
                
                //vinay here-
                self.menuItems = [NSArray arrayWithObjects:@"Chat", @"Search Jobs", @"Tasks", @"Saved Messages",@"Logout", nil];
                
                self.menuImages = [NSArray arrayWithObjects:@"chat_icon.png",@"find_work_icon.png",@"reminders_icon.png",@"saved_messages_icon.png",@"logout_icon.png",@"", nil];
                
                self.menuPages = [NSArray arrayWithObjects:@"homeChatVC", @"EmpyDashboardVC", @"UserTaskVC", @"SavemessageVC",@"SignupVC",@"", nil];
                
                [tblSlide reloadData];
            }
            else  if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employer"])
            {
                self.menuItems = [NSArray arrayWithObjects:@"Chat", @"Find Services", @"Tasks",@"Favorites", @"Saved Messages",@"Logout", nil];
                
                self.menuImages = [NSArray arrayWithObjects:@"chat_icon.png",@"find_work_icon.png",@"reminders_icon.png",@"favorites_icon.png",@"saved_messages_icon.png",@"logout_icon.png",@"", nil];
                
                // self.menuPages = [NSArray arrayWithObjects:@"homeChatVC", @"homeVC", @"UserTaskVC", @"FavListVC",@"SavemessageVC",@"",@"SignupVC", nil];
                
                self.menuPages = [NSArray arrayWithObjects:@"homeChatVC", @"ChooseServiceVC", @"UserTaskVC", @"FavListVC",@"SavemessageVC",@"SignupVC",@"", nil];
                
                [tblSlide reloadData];
            }
        }
        //        else
        //        {
        //
        //            self.menuItems = [NSArray arrayWithObjects:@"Chat", @"Tasks",@"Favorites",@"Saved Messages",@"", nil];
        //
        //            self.menuImages = [NSArray arrayWithObjects:@"chat_icon.png",@"reminders_icon.png",@"favorites_icon.png",@"saved_messages_icon.png",@"",@"logout_icon.png", nil];
        //
        //            self.menuPages = [NSArray arrayWithObjects:@"homeChatVC", @"UserTaskVC", @"FavListVC",@"SavemessageVC",@"",@"SignupVC", nil];
        //
        //            [tblSlide reloadData];
        //        }
    }
    else
    {
        
        self.menuItems = [NSArray arrayWithObjects:@"Chat",@"Find Services", @"Tasks",@"Favorites",@"Saved Messages",@"Logout",@"Service Provider?", nil];
        
        self.menuImages = [NSArray arrayWithObjects:@"chat_icon.png",@"find_work_icon.png",@"reminders_icon.png",@"favorites_icon.png",@"saved_messages_icon.png",@"logout_icon.png",@"logout_icon.png", nil];
        
        self.menuPages = [NSArray arrayWithObjects:@"homeChatVC",@"ChooseServiceVC", @"UserTaskVC", @"FavListVC",@"SavemessageVC",@"SignupVC",@"EOB1VC", nil];
        
        [tblSlide reloadData];
    }
    
}
@end

