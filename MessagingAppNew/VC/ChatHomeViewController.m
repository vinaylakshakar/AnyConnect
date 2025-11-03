

#import "ChatHomeViewController.h"
#import "OpenJobTableViewCell.h"
#import "ChatViewController.h"
#import "FirebaseDatabase/FirebaseDatabase.h"
#import "FirebaseAuth/FIRAuth.h"
#import "NavigationController.h"
#import "UserTaskViewController.h"

@interface ChatHomeViewController ()
{
    BOOL isSearching;
    NSMutableArray *arrFilteredContacts;
    FIRUser *userObj;
    RLMResults *dbusers;
}
@end

@implementation ChatHomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
   [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(loadBack) name:@"loadMenuback" object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(loadContacts) name:@"loadContacts" object:nil];
 
    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
    }
    
    self.chatsView = [[ChatsView alloc] initWithNibName:@"ChatsView" bundle:nil];
    
    NavigationController *navController1 = [[NavigationController alloc] initWithRootViewController:self.chatsView];
    
    //[self.navigationController pushViewController:navController1 animated:YES];

     //[btnmenu setUserInteractionEnabled:NO];
    [self presentViewController:navController1 animated:NO completion:nil];
    
  //  [self bindcontactwithfirebase];
    
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, tblView.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    tblView.tableHeaderView = searchBar;
   //vinay here-
     NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    if ([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"]) {
            [self getApplicanrProfile];
    }

}
//vinay here-
-(void)getApplicanrProfile
{
    
    [self getApplicantDetail:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
        
        //            [self getApplicantDetail: @"39"  completion:^(NSString *result, NSError *err) {
        
//        dispatch_sync(dispatch_get_main_queue(), ^);
//
        if (![NSThread isMainThread])
        {
            if (!err && result)
            {
                [ProgressHUD dismiss];
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                if (dic)
                {
                    
                    [ProgressHUD dismiss];
                    
                    // play with dic : server response
                    if ([dic[@"status"] integerValue] == 1)
                    {
                        NSLog(@"this is employee getApplicantDetail");
                        
                        NSMutableArray *applicantData = [[NSMutableArray alloc]init];
                        
                        applicantData = dic[@"info"];
                        
                       NSDictionary* dictForCell =  [applicantData objectAtIndex:0];
                        
                        NSLog(@"employee profile info %@",dictForCell);
                        
                        NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                        [userDefaults setObject:dictForCell forKey:@"employeeDict"];
                        [userDefaults synchronize];
                        
                       NSMutableArray* arrayUpdateJobImages = [dictForCell[@"photo"] mutableCopy];
                       NSMutableArray* arraySqimages = [dictForCell[@"splqualification"] mutableCopy];
                       NSMutableArray* arrayEximages = [dictForCell[@"experience"] mutableCopy];
                       NSMutableArray* arrayjobref = [dictForCell[@"jobref"] mutableCopy];
                       NSMutableArray* arraylastjob = [dictForCell[@"jobref"] mutableCopy];
                       NSString* achievementsStr = [dictForCell[@"achievements"] mutableCopy];
                        //for update Profile-
                                                    NSURL *movieURL = [NSURL URLWithString:dictForCell[@"video"]];
                                                    NSString *jobImageStr = [NSString stringWithFormat:@"%@",[arrayUpdateJobImages objectAtIndex:0]];
                        
                                                    NSString *extension = [movieURL pathExtension];
                        
                        //for Step 1-
                                                    if ([extension containsString:@"png"]||[jobImageStr containsString:@"/image.png"]||[jobImageStr isEqualToString:@"http://silapptest.info/messaginguk"])
                                                    {
                                                        // Do something with it
                                                        [userDefaults setObject:@"no" forKey:@"CheckStepFirst"];
                                                        [userDefaults synchronize];
                                                    }else
                                                    {
                                                        [userDefaults removeObjectForKey:@"CheckStepFirst"];

                                                    }
                        //for Step 2-
                        if ([achievementsStr isEqualToString:@""])
                        {
                            [userDefaults setObject:@"no" forKey:@"CheckStepSecond"];
                        } else
                        {
                            [userDefaults removeObjectForKey:@"CheckStepSecond"];
                        }
                        
                        //for Step 3-
                        NSString *jobExStr = [NSString stringWithFormat:@"%@",[arrayEximages objectAtIndex:0]];
                        
                        if ([jobExStr containsString:@"/image.png"]||[jobExStr isEqualToString:@"http://silapptest.info/messaginguk"]||arraySqimages.count==0)
                        {
                            [userDefaults setObject:@"no" forKey:@"CheckStepThird"];
                        }
                        else
                        {
                            [userDefaults removeObjectForKey:@"CheckStepThird"];
                        }
                        
                       // [self pushToCompleteProfile];
                        //[self.chatsView pushToCompleteProfile];
                    }
                    else
                    {
                        [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                    }
                }
            }
        }
    }];
    
    
}
-(void)pushToCompleteProfile
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    if ([userDefaults valueForKey:@"CheckStepThird"]||[userDefaults valueForKey:@"CheckStepFirst"]||[userDefaults valueForKey:@"CheckStepSecond"])
    {
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect!"
                                     message:@"Your Profile is incomplete. Please Complete you Profile detail."
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        
                                        UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"EOB1VC"];
                                        [self.navigationController pushViewController:newTopViewController animated:YES];
                                        //                                        UINavigationController *empProfileNav =[[UINavigationController alloc]initWithRootViewController:newTopViewController];
                                        //
                                        //                                        [self presentViewController:empProfileNav animated:YES completion:nil];
                                    }];
        UIAlertAction* CncelButton = [UIAlertAction
                                      actionWithTitle:@"Cancel"
                                      style:UIAlertActionStyleDefault
                                      handler:^(UIAlertAction * action) {
                                          //Handle your yes please button action here
                                          //[self pushTojobApplyVC];
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
    }
}

- (void)getApplicantDetail:(NSString *)employeeid  completion:(void (^)(NSString *, NSError *))completion;
{
    __block NSString *respCompNewData = nil;
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/empapplicantdetail.php?empid=%@",employeeid]];
    
    NSLog(@"profile %@",url);
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompNewData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompNewData, nil);
        
    }] resume];
    
}
-(void)loadBack
{
    [self revealMenu:nil];
    //[btnmenu setUserInteractionEnabled:NO];
    
}
- (IBAction)revealMenu:(id)sender
{
    [self.slidingViewController anchorTopViewTo:ECRight];
    
    [self dismissViewControllerAnimated:YES completion:nil];
}
-(void)loadContacts
{
    dispatch_queue_t queue = dispatch_get_global_queue
    (DISPATCH_QUEUE_PRIORITY_DEFAULT, 0ul);
    dispatch_async(queue, ^{
        dispatch_sync(dispatch_get_main_queue(), ^{
            
            
          arrFilteredContacts = [arrcontacts mutableCopy];
            
          [tblView reloadData];
            
            [self showhideSearchBar];

        });
    });
    
    
}
-(void)viewWillAppear:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:YES];
    
    [self loadContacts];
}
- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return arrFilteredContacts.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    OpenJobTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"ContactCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[OpenJobTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    NSDictionary *dicData = [arrFilteredContacts objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = dicData[@"name"];

    NSString *actnumber = [[dicData[@"phone"] componentsSeparatedByCharactersInSet:
                            [[NSCharacterSet decimalDigitCharacterSet] invertedSet]]
                           componentsJoinedByString:@""];
    
   // dbusers objectsWhere:<#(nonnull NSString *), ...#>
    
     NSPredicate *predicate = [NSPredicate predicateWithFormat:@"email == %@", [NSString stringWithFormat:@"%@@silstonegroup.com",actnumber]];
    
    RLMResults *innerdbusers = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
    
    if(innerdbusers.count>0)
    {
        if([innerdbusers[0][@"status"] isEqualToString:@""])
        {
            cell.lblJobAddress.text = @"No Status";
        }
        else
        {
            cell.lblJobAddress.text = innerdbusers[0][@"status"];
        }
        cell.lblJobAddress.textColor = [UIColor lightGrayColor];
        
            cell.lblDistance.text = actnumber;
        
        //vinay here-
        NSLog(@"%@",cell.lblDistance.text);
    }
    else
    {
        cell.lblJobAddress.text = dicData[@"phone"];
        NSLog(@"%@",dicData[@"phone"]);
        
         cell.lblJobAddress.textColor = [UIColor lightGrayColor];
        cell.lblDistance.text=@"";
    }
    
       cell.imgComplete.image = [UIImage imageWithData:dicData[@"image"]];
    
    cell.imgComplete.layer.cornerRadius = cell.imgComplete.frame.size.width / 2;
    cell.imgComplete.clipsToBounds = true;

    
    return cell;
}
 //[self selectUserfromDB:dictForCell[@"phone"]];

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
//     UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
//     UILabel *customLabel = [cell viewWithTag:10];

    NSDictionary *dicData = [arrFilteredContacts objectAtIndex:indexPath.row];
    NSString *actnumber = [[dicData[@"phone"] componentsSeparatedByCharactersInSet:
                            [[NSCharacterSet decimalDigitCharacterSet] invertedSet]]
                           componentsJoinedByString:@""];
    
    if(![actnumber isEqualToString:@""])
    {
        [self selectUserfromDB:actnumber];
    }
    else
    
    {
        [self shareButton];
    }
}
-(IBAction)searchbarTapped:(id)sender
{
    
    [self performSelector:@selector(showhideSearchBar) withObject:nil afterDelay:0.0f];
}
-(void)showhideSearchBar
{
    
    if(tblView.contentOffset.y ==tblView.tableHeaderView.frame.size.height)
    {
        [tblView setContentOffset:CGPointMake(0, 0) animated:YES];
        [searchBar endEditing:NO];
    }
    else
    {
        [tblView setContentOffset:CGPointMake(0.0, tblView.tableHeaderView.frame.size.height) animated:YES];
        
        [searchBar resignFirstResponder];
    }
    
    [tblView layoutIfNeeded];
    
    
    
}
- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    isSearching = YES;
}

- (void)searchBar:(UISearchBar *)sBar textDidChange:(NSString *)searchText {
    
    
    if([searchText length] != 0) {
        isSearching = YES;
        [self searchTableList:searchText];
    }
    else {
        isSearching = NO;
        
        [self searchTableList:@""];
    }
    // [self.tblContentList reloadData];
}



- (void)searchBarSearchButtonClicked:(UISearchBar *)sBar {
    NSLog(@"Search Clicked");
    [self searchTableList:sBar.text];
}
-(void)searchTableList:(NSString *)searchtext
{
    if(isSearching)
    {
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"name CONTAINS[cd] %@",searchtext,searchtext];
        
         NSArray *arrFilteredContacts2;
        
        arrFilteredContacts2 = [arrcontacts filteredArrayUsingPredicate:predicate];
        
        arrFilteredContacts = [arrFilteredContacts2 mutableCopy];
        
        [tblView reloadData];
    }
    else
    {
      arrFilteredContacts = [arrcontacts mutableCopy];
    
         [tblView reloadData];
    }
}
-(IBAction)Chatbtntapped:(id)sender
{
    self.chatsView = [[ChatsView alloc] initWithNibName:@"ChatsView" bundle:nil];
    
    NavigationController *navController1 = [[NavigationController alloc] initWithRootViewController:self.chatsView];
    
    //[self.navigationController pushViewController:navController1 animated:YES];
    
    //[btnmenu setUserInteractionEnabled:NO];
    [self presentViewController:navController1 animated:NO completion:nil];

}
-(void)bindcontactwithfirebase
{
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND fullname CONTAINS[c] %@", [FUser currentId], @""];
    
     dbusers = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
}
-(IBAction)btnAddContact:(id)sender
{
    ABNewPersonViewController *picker = [[ABNewPersonViewController alloc]init];
    picker.newPersonViewDelegate=self;
    
    UINavigationController *navigation = [[UINavigationController alloc] initWithRootViewController:picker];
    
    [self presentModalViewController:navigation animated:YES];

}
- (void)newPersonViewController:(ABNewPersonViewController *)newPersonViewController didCompleteWithNewPerson:(ABRecordRef)person {
    
    dispatch_queue_t queue = dispatch_get_global_queue
    (DISPATCH_QUEUE_PRIORITY_DEFAULT, 0ul);
    dispatch_async(queue, ^{
        dispatch_sync(dispatch_get_main_queue(), ^{
            
            [CommonFunctions loadallcontacts];
            
        });
    });

    [self dismissModalViewControllerAnimated:YES];
    
}
-(void)selectUserfromDB:(NSString *)phoneno
{
    //phoneno =@"918888888889";
  //  phoneno =@"919782154117";
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], [NSString stringWithFormat:@"%@@silstonegroup.com",phoneno]];
    
    
    RLMResults *dbuser2 = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingKeyPath:FUSER_FULLNAME ascending:YES];
    
    if(dbuser2.count>0)
    {
        DBUser *dbuser = dbuser2[0];
       
        NSDictionary *dictionary = StartPrivateChat(dbuser);
        
       
        ChatView *chatView = [[ChatView alloc] initWith:dictionary];
        chatView.hidesBottomBarWhenPushed = YES;

        [self.navigationController setNavigationBarHidden:NO];
        
        [self.navigationController pushViewController:chatView animated:YES];
    }
    else
    {
        NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];
        if ([[defaults valueForKey:@"mobile"] isEqualToString:phoneno])
        {
            [ProgressHUD showError:@"This is you!"];
        } else
        {
            //[self shareButton];
            [self showActivityController];
        }
        //[ProgressHUD showError:@"User not registered with anyconnect!"];
       // [self shareButton];
    }
}
-(void)showActivityController
{
    
    NSString *textToShare = @"You are invited from friend!!";
    NSURL *myWebsite = [NSURL URLWithString:@"http://www.messagingapp.com/"];
    
    NSArray *objectsToShare = @[textToShare, myWebsite];
    
    UIActivityViewController *activityVC = [[UIActivityViewController alloc] initWithActivityItems:objectsToShare applicationActivities:nil];
    
//    NSArray *excludeActivities = @[UIActivityTypeAirDrop,
//                                   UIActivityTypePrint,
//                                   UIActivityTypeAssignToContact,
//                                   UIActivityTypeSaveToCameraRoll,
//                                   UIActivityTypeAddToReadingList,
//                                   UIActivityTypePostToFlickr,
//                                   UIActivityTypePostToVimeo];
    
    //activityVC.excludedActivityTypes = excludeActivities;
    
    [self presentViewController:activityVC animated:YES completion:nil];
    
}
- (void)shareButton
{
    NSString *textToShare = @"You are invited from friend!";
    NSURL *myWebsite = [NSURL URLWithString:@"http://www.messagingapp.com/"];
    
    NSString *actionSheetTitle = @"Choose invite Options "; //Action Sheet Title
    NSString *fromCall = @"Message User";
    NSString *fromMessage = @"Email User";
    
    NSString *cancelTitle = @"Cancel";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromCall,fromMessage,nil];
    
    [actionSheet showInView:self.view];
    
}
- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSString *buttonTitle = [actionSheet buttonTitleAtIndex:buttonIndex];
    
    if([buttonTitle isEqualToString:@"Message User"])
    {
        [self showSMS];
    }
    else if([buttonTitle isEqualToString:@"Email User"])
    {
        [self showEmail];
    }
    else {
        NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
}
- (void)showSMS {
    
    if(![MFMessageComposeViewController canSendText]) {
        UIAlertView *warningAlert = [[UIAlertView alloc] initWithTitle:@"Error" message:@"Your device doesn't support SMS!" delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
        [warningAlert show];
        return;
    }
    
   // NSArray *recipents = @[@"12345678", @"72345524"];
    NSString *message = [NSString stringWithFormat:@"You are invited from friend! Please Check http://www.messagingapp.co.uk"];
    
    MFMessageComposeViewController *messageController = [[MFMessageComposeViewController alloc] init];
    messageController.messageComposeDelegate = self;
   // [messageController setRecipients:recipents];
    [messageController setBody:message];
    
    // Present message view controller on screen
    [self presentViewController:messageController animated:YES completion:nil];
}
- (IBAction)showEmail {
    
    if(![MFMailComposeViewController canSendMail]) {
        UIAlertView *warningAlert = [[UIAlertView alloc] initWithTitle:@"Error" message:@"Your device doesn't support Email!" delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
        [warningAlert show];
        return;
    }
    
    // Email Subject
    NSString *emailTitle = @"You are invited from friend";
    // Email Content
    NSString *messageBody = @"You are invited from friend! Please Check http://www.messagingapp.co.uk";
    // To address
    NSArray *toRecipents = [NSArray arrayWithObject:@"support@messagingapp.com"];
    
    MFMailComposeViewController *mc = [[MFMailComposeViewController alloc] init];
    mc.mailComposeDelegate = self;
    [mc setSubject:emailTitle];
    [mc setMessageBody:messageBody isHTML:NO];
    [mc setToRecipients:toRecipents];
    
    // Present mail view controller on screen
    [self presentViewController:mc animated:YES completion:NULL];
    
}

- (void) mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error
{
    switch (result)
    {
        case MFMailComposeResultCancelled:
            NSLog(@"Mail cancelled");
            break;
        case MFMailComposeResultSaved:
            NSLog(@"Mail saved");
            break;
        case MFMailComposeResultSent:
            NSLog(@"Mail sent");
            break;
        case MFMailComposeResultFailed:
            NSLog(@"Mail sent failure: %@", [error localizedDescription]);
            break;
        default:
            break;
    }
    
    // Close the Mail Interface
    [self dismissViewControllerAnimated:YES completion:NULL];
}
- (void)messageComposeViewController:(MFMessageComposeViewController *)controller didFinishWithResult:(MessageComposeResult)result {
    
    if (result == MessageComposeResultCancelled) {
        
        NSLog(@"Message cancelled");
        
    } else if (result == MessageComposeResultSent) {
        
        NSLog(@"Message sent");
    }
    [self dismissViewControllerAnimated:YES completion:NULL];
}
- (IBAction)addTaskBtn:(id)sender {
    
    NSUserDefaults *defaults  =[NSUserDefaults standardUserDefaults];
    [defaults setObject:@"isFromChat" forKey:@"isFromChat"];
    
    UserTaskViewController *addTaskView =[self.storyboard instantiateViewControllerWithIdentifier:@"UserTaskVC"];
    NavigationController *navController1 = [[NavigationController alloc] initWithRootViewController:addTaskView];

    [self presentViewController:navController1 animated:YES completion:nil];
}
@end
