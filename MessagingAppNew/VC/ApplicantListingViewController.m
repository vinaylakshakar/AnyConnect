

#import "ApplicantListingViewController.h"
#import "ApplyJobAPI.h"
#import "ApplicantTableViewCell.h"
#import "ApplicantDetailViewController.h"
#import "JobAPI.h"
#import "JPSThumbnailAnnotation.h"
#import "CallingManager.h"
#import "ChatView.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface ApplicantListingViewController ()
{
    NSMutableArray *dataArray,*filteredApplicantBind;
    NSArray *filterdJobArray,*searchJobArray;
    
    CLLocationManager *locationManager;
    CLLocation        *currentLocation;
    MKCoordinateRegion region;
    int count;
    NSMutableArray *annotations;
    BOOL shouldAdjustZoom;
    UIButton *btnfortagval;
    NSString *filterType;
    int newCount;
}
@end

@implementation ApplicantListingViewController
NSMutableArray *jobsappData;
@synthesize mapView;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    newCount =4;

    
    shouldAdjustZoom = YES;
    
    mapView.delegate = self;
    annotations = [NSMutableArray new];
    [mapView setZoomEnabled:YES];
    
    
    
    locationManager = [[CLLocationManager alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];
    
    filterType = @"applicant";
    
    [tblView setHidden:NO];
    
    [mapView setHidden:YES];
    
    //[ProgressHUD show:nil Interaction:NO];
    
    //vinay here-
    //[self loadDataFromServer];

}
-(void)viewWillAppear:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:YES];
    //vinay here-
    [self loadDataFromServer];
}
-(void)loadDataFromServer
{
    [ProgressHUD show:nil Interaction:NO];
    
    filteredApplicantBind = [[NSMutableArray alloc]init];
    
    [[ApplyJobAPI sharedApplyJobAPI] makeListApplicantRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :jobID : @"0" completion:^(NSString *result, NSError *err) {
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
                        
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            jobsappData = [[NSMutableArray alloc] init];
                            
                            jobsappData = dic[@"jobs"];
                            
                            //vinay here-
                             NSMutableArray* jobsappDataFilterArray = [[NSMutableArray alloc] init];
                            for (NSMutableDictionary *dict in jobsappData) {
                                
                                NSString *status = [dict valueForKey:@"emystatus"];
                                if (![status isEqualToString:@"rejected"]) {
                                    [jobsappDataFilterArray addObject:dict];
                                }
                            }
                            
                            jobsappData =[[NSMutableArray alloc] initWithArray:jobsappDataFilterArray];
;
                            //[tblView reloadData];
                            //vinay here-
                            
                            if (jobsappData.count>0)
                            {
//                                if ([[[jobsappData objectAtIndex:0] valueForKey:@"emystatus"] isEqualToString:@"shortlisted"]|| [[[jobsappData objectAtIndex:0] valueForKey:@"emystatus"] isEqualToString:@"selected"]) {
//                                    [self btnShortListNav:nil];
//                                } else if ([[[jobsappData objectAtIndex:0] valueForKey:@"emystatus"] isEqualToString:@"new"])
//                                {
//                                    [self btnApplicantNav:nil];
//                                }
                                
                                if ([filterType isEqualToString:@"shortlist"]) {
                                    [self btnShortListNav:nil];
                                } else {
                                    [self btnApplicantNav:nil];
                                }
                                
                               
                            }else
                            {
                                
                                [CommonFunctions AlertWithMsg:@"No job Applicants."];
                            }
                            
                             [tblView reloadData];
//                            else if ([[[jobsappData objectAtIndex:0] valueForKey:@"emystatus"] isEqualToString:@"rejected"])
//                            {
//                                [tblView setHidden:YES];
//                                [mapView setHidden:YES];
//                                [btnViewType setEnabled:NO];
//                            }

                            //[self btnApplicantNav:nil];
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return filteredApplicantBind.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    ApplicantTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"ApplicantTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[ApplicantTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    //vinay here-
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    NSDictionary *dicData = [filteredApplicantBind objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = [NSString stringWithFormat:@"%@ %@",dicData[@"fname"],dicData[@"lname"]];
    
 
    cell.lblJobDesc.text = dicData[@"achievements"];
 
    cell.lblDistance.text = [NSString stringWithFormat:@"%@ Km",dicData[@"distance"]];
    
    cell.btnCall.tag = indexPath.row + 1;
    
    cell.btnMessage.tag =indexPath.row + 1;
    
    cell.btnVideoPlay.tag = indexPath.row + 1;
    
    cell.btnShortList.tag = indexPath.row + 1;
    
    if([dicData[@"emystatus"] isEqualToString:@"new"])
    {
          [cell.btnShortList setTitle:@"  Shortlist" forState:UIControlStateNormal];
        
        [cell.btnShortList setImage:[UIImage imageNamed:@"waiting_icon.png"] forState:UIControlStateNormal];
        
        [cell.btnReject setHidden:NO];
    }
    else if([dicData[@"emystatus"] isEqualToString:@"shortlisted"])
    {
        [cell.btnShortList setTitle:@"  Hire Now" forState:UIControlStateNormal];
        
         [cell.btnShortList setImage:[UIImage imageNamed:@"hire_now_icon.png"] forState:UIControlStateNormal];
        
        [cell.btnReject setHidden:NO];
    }
    else
    {
        [cell.btnShortList setTitle:@"  Hired Already" forState:UIControlStateNormal];
        
        [cell.btnShortList setImage:[UIImage imageNamed:@"done_icon.png"] forState:UIControlStateNormal];
        
        //vinay here-
        [cell.btnShortList sizeToFit];
        
        [cell.btnReject setHidden:YES];
    }
    
    cell.btnReject.tag = indexPath.row + 1;
    //////////// please check///////////////////////
    //NSString *imgpath = [dicData[@"photo"] componentsSeparatedByString:@","][0];
    //vinay here-
    NSString *imgpath = [dicData[@"photo"] objectAtIndex:0];
    
    cell.imgApplicant.imageURL = [NSURL URLWithString:imgpath];
    
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    
        NSDictionary *dictForCell =  [filteredApplicantBind objectAtIndex:indexPath.row];
    
//        ApplicantDetailViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplicantDetailVC"];
//    
//        jobdetailVC.dicApplicant = dictForCell;
//    
//        [self.navigationController pushViewController:jobdetailVC animated:YES];

       [ProgressHUD show:nil Interaction:NO];
    
        [self loadApplicantFromServer:dictForCell[@"employeeid"]];
    
}

-(void)loadApplicantFromServer:(NSString *)ApplicantId
{
    [[ApplyJobAPI sharedApplyJobAPI] getApplicantJobDetail:ApplicantId :jobID completion:^(NSString *result, NSError *err) {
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

                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            NSMutableArray *applicantData = [[NSMutableArray alloc]init];
                            
                            applicantData = dic[@"info"];
                            
                            NSDictionary *dictForCell =  [applicantData objectAtIndex:0];
                            
                            ApplicantDetailViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplicantDetailVC"];
                            
                            jobdetailVC.dicApplicant = dictForCell;
                            
                            //vinay here-
                            
                            if ([[dictForCell valueForKey:@"fav"] intValue]==1)
                            {
                                jobdetailVC.strpagename = @"favourite";
                            }
                           // jobdetailVC.strpagename = @"favourite";
                            
                            [self.navigationController pushViewController:jobdetailVC animated:YES];
                            
                            
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
    
}
-(IBAction)btnPlayVideo:(id)sender
{
    UIButton *btndata = (UIButton *)sender;
    
    //rajat here
    
    NSMutableArray *vid = [filteredApplicantBind[btndata.tag-1][@"video"] mutableCopy];
    NSURL *movieURL = [NSURL URLWithString:[vid objectAtIndex:0]];
  //  NSURL *movieURL = [NSURL URLWithString:filteredApplicantBind[btndata.tag-1][@"video"]];
    
    movieController = [[MPMoviePlayerViewController alloc] initWithContentURL:movieURL];
    
    [movieController.view setFrame:self.view.frame];
    
    [movieController.moviePlayer play];
    
    [self presentMoviePlayerViewControllerAnimated:movieController];

}
-(void)filterJobs :(NSString *)status
{
    NSPredicate *predicate;
    if([status isEqualToString:@"shortlisted"])
    {
        predicate =[NSPredicate predicateWithFormat:@"emystatus != %@",@"new"];
    }
    else
    {
   predicate = [NSPredicate predicateWithFormat:@"emystatus == %@",status];
    }
    
    //you need case sensitive search avoid '[c]' in the predicate
    
    filterdJobArray = [jobsappData filteredArrayUsingPredicate:predicate];
    //vinay here-
   // filteredApplicantBind = [filterdJobArray mutableCopy];
    
    NSLog(@"newCount %d",newCount);
    
    if ([status isEqualToString:@"shortlisted"])
    {
        //vinay here-
         filteredApplicantBind = [filterdJobArray mutableCopy];
    } else
    {
        if (filterdJobArray.count>5)
        {
            [filteredApplicantBind removeAllObjects];
            
            if (newCount<0)
            {
                newCount = 4;
                for (int index =0; index<=newCount; index++) {
                    [filteredApplicantBind addObject:[filterdJobArray objectAtIndex:index]];
                }
                
            } else
            {
                for (int index =0; index<=newCount; index++) {
                    [filteredApplicantBind addObject:[filterdJobArray objectAtIndex:index]];
                }
            }
            
            
            
        } else {
            filteredApplicantBind = [filterdJobArray mutableCopy];
        }
        
        
        NSLog(@"%@",filteredApplicantBind);
    }
    

    
    [tblView reloadData];
    
    [self performSelector:@selector(getAnnottion) withObject:nil afterDelay:0.1];
}
-(IBAction)btnHireNow:(id)sender
{
    UIButton *btn = (UIButton *)sender;
    
    NSString *jobid = filteredApplicantBind[btn.tag-1][@"jobid"];
    
    NSString *empyid = filteredApplicantBind[btn.tag-1][@"employeeid"];
    
    [self ChangeApplicantStatus:empyid:jobid:@"hired":btn.tag-1];
}
-(IBAction)btnReject:(id)sender
{
    UIButton *btn = (UIButton *)sender;
    
    NSString *jobid = filteredApplicantBind[btn.tag-1][@"jobid"];
    
    NSString *empyid = filteredApplicantBind[btn.tag-1][@"employeeid"];
    
    //[self ChangeApplicantStatus:empyid:jobid:@"rejected":btn.tag-1];
    //vinay here-
    UIAlertController * alert = [UIAlertController
                                 alertControllerWithTitle:@"Any Connect"
                                 message:@"Are you sure to Reject this employee?"
                                 preferredStyle:UIAlertControllerStyleAlert];
    
    //Add Buttons
    UIAlertAction* yesButton = [UIAlertAction
                                actionWithTitle:@"OK"
                                style:UIAlertActionStyleDefault
                                handler:^(UIAlertAction * action) {
                                    //Handle your yes please button action here
                                    [self ChangeApplicantStatus:empyid:jobid:@"rejected":btn.tag-1];
                                }];
    UIAlertAction* CncelButton = [UIAlertAction
                                  actionWithTitle:@"Cancel"
                                  style:UIAlertActionStyleDefault
                                  handler:^(UIAlertAction * action) {
                                      //Handle your yes please button action here
                                      
                                  }];
    
    
    [alert addAction:yesButton];
    [alert addAction:CncelButton];
    
    [self presentViewController:alert animated:YES completion:nil];
}
//for ActionSheet-
-(void)shortlistActionSheet:(int)indexValue
{
     //vinay here-
        NSString *jobid = [[jobsappData objectAtIndex:indexValue] valueForKey:@"jobid"];
    
        NSString *empyid = [[jobsappData objectAtIndex:indexValue] valueForKey:@"employeeid"];


     if ([[[jobsappData objectAtIndex:indexValue] valueForKey:@"emystatus"] isEqualToString:@"shortlisted"])
    {
        //        NSString *jobid = filteredApplicantBind[btn.tag-1][@"jobid"];
        //
        //        NSString *empyid = filteredApplicantBind[btn.tag-1][@"employeeid"];
        
        // [self ChangeApplicantStatus:empyid :jobid :@"selected": btn.tag-1];
        //vinay here-
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Are you sure to Hire this employee?"
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        [self ChangeApplicantStatus:empyid :jobid :@"selected": indexValue-1];
                                    }];
        UIAlertAction* CncelButton = [UIAlertAction
                                      actionWithTitle:@"Cancel"
                                      style:UIAlertActionStyleDefault
                                      handler:^(UIAlertAction * action) {
                                          //Handle your yes please button action here
                                          
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
    }
        else if ([[[jobsappData objectAtIndex:indexValue] valueForKey:@"emystatus"] isEqualToString:@"new"])
    {
     
        //vinay here-
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Are you sure to Shortlist this employee?"
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        [self ChangeApplicantStatus:empyid :jobid :@"shortlisted": indexValue-1];
                                    }];
        UIAlertAction* CncelButton = [UIAlertAction
                                      actionWithTitle:@"Cancel"
                                      style:UIAlertActionStyleDefault
                                      handler:^(UIAlertAction * action) {
                                          //Handle your yes please button action here
                                          
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
        
    }
}

-(void)rejectActionSheet:(int)indexValue
{
    
    NSString *jobid = jobsappData[indexValue][@"jobid"];
    
    NSString *empyid = jobsappData[indexValue][@"employeeid"];
    
    //[self ChangeApplicantStatus:empyid:jobid:@"rejected":btn.tag-1];
    //vinay here-
    UIAlertController * alert = [UIAlertController
                                 alertControllerWithTitle:@"Any Connect"
                                 message:@"Are you sure to Reject this employee?"
                                 preferredStyle:UIAlertControllerStyleAlert];
    
    //Add Buttons
    UIAlertAction* yesButton = [UIAlertAction
                                actionWithTitle:@"OK"
                                style:UIAlertActionStyleDefault
                                handler:^(UIAlertAction * action) {
                                    //Handle your yes please button action here
                                    [self ChangeApplicantStatus:empyid:jobid:@"rejected":indexValue-1];
                                }];
    UIAlertAction* CncelButton = [UIAlertAction
                                  actionWithTitle:@"Cancel"
                                  style:UIAlertActionStyleDefault
                                  handler:^(UIAlertAction * action) {
                                      //Handle your yes please button action here
                                      
                                  }];
    
    
    [alert addAction:yesButton];
    [alert addAction:CncelButton];
    
    [self presentViewController:alert animated:YES completion:nil];
}
-(void)messageActionSheet:(int)indexValue
{
    
    callingphone = jobsappData[indexValue][@"phone"];
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], [NSString stringWithFormat:@"%@@silstonegroup.com",callingphone]];
    
    // NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], @"918872271175@silstonegroup.com"];
    
    RLMResults *dbuser2 = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
    
    DBUser *dbuser = dbuser2[0];
    
    NSDictionary *dictionary = StartPrivateChat(dbuser);
    
    ChatView *chatView = [[ChatView alloc] initWith:dictionary];
    chatView.hidesBottomBarWhenPushed = YES;
    
    [chatView.navigationController.navigationBar setHidden:NO];
    [self.navigationController pushViewController:chatView animated:YES];
    
    
}

-(void)callActionSheet:(int)indexValue
{
    
    isFromCall = YES;
    
    callingphone = jobsappData[indexValue][@"phone"];
    
    [[CallingManager sharedManager] callUser:callingphone :self.navigationController];
}


-(IBAction)btnShortList:(id)sender
{
    UIButton *btn = (UIButton *)sender;
    
    //vinay here-
//    NSString *jobid = [[jobsappData objectAtIndex:btn.tag] valueForKey:@"jobid"];
//
//    NSString *empyid = [[jobsappData objectAtIndex:btn.tag] valueForKey:@"employeeid"];
    
            NSString *jobid = filteredApplicantBind[btn.tag-1][@"jobid"];
    
            NSString *empyid = filteredApplicantBind[btn.tag-1][@"employeeid"];
    
    if ([btn.titleLabel.text rangeOfString:@"Hire Now"].location != NSNotFound)
    // if ([[[jobsappData objectAtIndex:btn.tag] valueForKey:@"emystatus"] isEqualToString:@"shortlisted"])
    {
//        NSString *jobid = filteredApplicantBind[btn.tag-1][@"jobid"];
//
//        NSString *empyid = filteredApplicantBind[btn.tag-1][@"employeeid"];
        
       // [self ChangeApplicantStatus:empyid :jobid :@"selected": btn.tag-1];
        //vinay here-
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Are you sure to Hire this employee?"
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                       [self ChangeApplicantStatus:empyid :jobid :@"selected": btn.tag-1];
                                    }];
        UIAlertAction* CncelButton = [UIAlertAction
                                      actionWithTitle:@"Cancel"
                                      style:UIAlertActionStyleDefault
                                      handler:^(UIAlertAction * action) {
                                          //Handle your yes please button action here
                                          
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
    }
    else if ([btn.titleLabel.text rangeOfString:@"Shortlist"].location != NSNotFound)
    //else if ([[[jobsappData objectAtIndex:btn.tag] valueForKey:@"emystatus"] isEqualToString:@"new"])
    {
//        NSString *jobid = filteredApplicantBind[btn.tag-1][@"jobid"];
//
//        NSString *empyid = filteredApplicantBind[btn.tag-1][@"employeeid"];
        
        //[self ChangeApplicantStatus:empyid :jobid :@"shortlisted": btn.tag-1];
        //vinay here-
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Are you sure to Shortlist this employee?"
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        [self ChangeApplicantStatus:empyid :jobid :@"shortlisted": btn.tag-1];
                                    }];
        UIAlertAction* CncelButton = [UIAlertAction
                                      actionWithTitle:@"Cancel"
                                      style:UIAlertActionStyleDefault
                                      handler:^(UIAlertAction * action) {
                                          //Handle your yes please button action here
                                          
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
        
    }
}

-(IBAction)btnCallUser:(id)sender
{
    UIButton *btn = (UIButton *)sender;
    
    isFromCall = YES;
    
    callingphone = filteredApplicantBind[btn.tag-1][@"phone"];
    
    [[CallingManager sharedManager] callUser:callingphone :self.navigationController];
    
    //vinay here-
    [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :filteredApplicantBind[btn.tag-1][@"employeeid"] :@"call"];
}
-(IBAction)btnMessageUser:(id)sender
{
    UIButton *btn = (UIButton *)sender;
    
      callingphone = filteredApplicantBind[btn.tag-1][@"phone"];
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], [NSString stringWithFormat:@"%@@silstonegroup.com",callingphone]];
    
    // NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], @"918872271175@silstonegroup.com"];
    
    RLMResults *dbuser2 = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
    
    DBUser *dbuser = dbuser2[0];
    
    NSDictionary *dictionary = StartPrivateChat(dbuser);
    
    ChatView *chatView = [[ChatView alloc] initWith:dictionary];
    chatView.hidesBottomBarWhenPushed = YES;
    
    [chatView.navigationController.navigationBar setHidden:NO];
    [self.navigationController pushViewController:chatView animated:YES];

    //vinay here-
//    [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :filteredApplicantBind[btn.tag-1][@"employeeid"] :@"message"];
}
-(IBAction)btnShortListNav:(id)sender
{
    
    [btnShortListNave setTitleColor:[CommonFunctions colorWithHexString:@"42C4FB"] forState:UIControlStateNormal];
    
    [btnApplicantNav setTitleColor:[CommonFunctions colorWithHexString:@"7F0000"] forState:UIControlStateNormal];
    
    [imgShortListNave setBackgroundColor:[CommonFunctions colorWithHexString:@"42C4FB"]];
    
    [imgApplicantNav setBackgroundColor:[UIColor clearColor]];
    
    filterType = @"shortlist";
    
    [self filterJobs:@"shortlisted"];

}

-(IBAction)btnApplicantNav:(id)sender
{
    [btnShortListNave setTitleColor:[CommonFunctions colorWithHexString:@"7F0000"] forState:UIControlStateNormal];
    
    [btnApplicantNav setTitleColor:[CommonFunctions colorWithHexString:@"42C4FB"] forState:UIControlStateNormal];
    
    [imgShortListNave setBackgroundColor:[UIColor clearColor]];
    
    [imgApplicantNav setBackgroundColor:[CommonFunctions colorWithHexString:@"42C4FB"]];

    filterType = @"applicant";
    
    [self filterJobs:@"new"];
}
-(void)ChangeApplicantStatus:(NSString *)empyid :(NSString *)jobid :(NSString *)status :(int )idpath
{
    
    [[JobAPI sharedJobAPI] ChangeApplicantStatus :empyid :jobid :status completion:^(NSString *result, NSError *err) {
        
        if (!err && result)
        {
            [self loadDataFromServer];
        }
    }];
    
    //vinay here-
    //[filteredApplicantBind removeObjectAtIndex:idpath];
    if ([status isEqualToString:@"shortlisted"]||[status isEqualToString:@"rejected"])
    {
        if ([filterType isEqualToString:@"applicant"]) {
            newCount = newCount-1;
        }
        
    }

    
    [tblView reloadData];
   
}

//vinay here-
-(void)sendNotification:(NSString *)senderID :(NSString *)recieverID :(NSString *)notificationType
{
    [[ApplyJobAPI sharedApplyJobAPI] sendNotification:senderID :recieverID :notificationType completion:^(NSString *result, NSError *err) {
        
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
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
    
}
-(IBAction)btnViewTypeTapped:(id)sender
{
    UIButton *btn = ((UIButton *)sender);
    
    if(btn.tag == 11)
    {
        btn.tag = 12;
        
        [tblView setHidden:YES];
        
        [mapView setHidden:NO];
        
        [btnViewType setImage:[UIImage imageNamed:@"listing_icon.png"] forState:UIControlStateNormal];
    }
    else
    {
        btn.tag = 11;
        
        [tblView setHidden:NO];
        
        [mapView setHidden:YES];
        
        [btnViewType setImage:[UIImage imageNamed:@"map_view_icon.png"] forState:UIControlStateNormal];
    }
}
-(void)getAnnottion{
    
    [mapView removeAnnotations:annotations];
    
    [mapView addAnnotations:[self annotations]];
    
}
- (NSArray *)annotations {
    
    //vinay here-
    // for (int valcount=0;valcount<jobsappData.count;valcount++)
    
    [annotations removeAllObjects];
    
   for (int valcount=0;valcount<jobsappData.count;valcount++)
    {
        
        CLLocationCoordinate2D zoomLocation;
        zoomLocation.latitude = [[jobsappData[valcount] objectForKey:@"lat"] doubleValue];
        zoomLocation.longitude = [[jobsappData[valcount] objectForKey:@"lang"] doubleValue];
        
        //vinay here-
//        CLLocationCoordinate2D zoomLocation;
//        zoomLocation.latitude = [[jobsappData[valcount] objectForKey:@"lat"] doubleValue];
//        zoomLocation.longitude = [[jobsappData[valcount] objectForKey:@"lang"] doubleValue];
        
        
        MKCoordinateRegion viewRegion = MKCoordinateRegionMakeWithDistance(zoomLocation, 5000, 5000);
        MKCoordinateRegion adjustedRegion = [mapView regionThatFits:viewRegion];
        [mapView setRegion:adjustedRegion animated:YES];
        [mapView setShowsUserLocation:NO];
        
        
        
        if(zoomLocation.latitude != 0 && zoomLocation.longitude != 0)
        {
            // Empire State Building
            JPSThumbnail *empire = [[JPSThumbnail alloc] init];
            
           // NSURL *imageURL = [NSURL URLWithString:[filteredApplicantBind[valcount] objectForKey:@"photo"]];
            //vinay here-
           NSURL *imageURL = [NSURL URLWithString:[[jobsappData[valcount] objectForKey:@"photo"] objectAtIndex:0]];

            empire.imgMapURL = imageURL;

            empire.title = [NSString stringWithFormat:@"%@ %@",[jobsappData[valcount] objectForKey:@"fname"],[jobsappData[valcount] objectForKey:@"lname"]];

            empire.subtitle = [NSString stringWithFormat:@"%@ away",[jobsappData[valcount] objectForKey:@"distance"]];

            empire.coordinate = CLLocationCoordinate2DMake(zoomLocation.latitude, zoomLocation.longitude);
            
            empire.myTag = valcount;
            empire.disclosureBlock = ^{
                
                [self openDetail:(int)empire.myTag];
               // [self showDetails:rightButton];
                
            };
            
            [annotations addObject:[JPSThumbnailAnnotation annotationWithThumbnail:empire]];
        }
    }
    return [annotations mutableCopy];
    
}

#pragma mark - MKMapViewDelegate

- (void)mapView:(MKMapView *)mapView2 didSelectAnnotationView:(MKAnnotationView *)view {
    if ([view conformsToProtocol:@protocol(JPSThumbnailAnnotationViewProtocol)]) {
        [((NSObject<JPSThumbnailAnnotationViewProtocol> *)view) didSelectAnnotationViewInMap:mapView];
    }
}

- (void)mapView:(MKMapView *)mapView2 didDeselectAnnotationView:(MKAnnotationView *)view {
    if ([view conformsToProtocol:@protocol(JPSThumbnailAnnotationViewProtocol)]) {
        [((NSObject<JPSThumbnailAnnotationViewProtocol> *)view) didDeselectAnnotationViewInMap:mapView];
    }
}

- (MKAnnotationView *)mapView:(MKMapView *)mapView2 viewForAnnotation:(id<MKAnnotation>)annotation {
    if ([annotation conformsToProtocol:@protocol(JPSThumbnailAnnotationProtocol)]) {
        
        return [((NSObject<JPSThumbnailAnnotationProtocol> *)annotation) annotationViewInMap:mapView];
    }
    return nil;


}

-(void)showDetails:(id)sender
{
 
    NSLog(@"show details %lid",[sender tag]);
}
- (void)mapView:(MKMapView *)mapView1 didUpdateUserLocation:(MKUserLocation *)userLocation {
    
    if (shouldAdjustZoom) {
        shouldAdjustZoom =NO;
        MKCoordinateRegion mapRegion;
        mapRegion.center = mapView.userLocation.coordinate;
        mapRegion.span = MKCoordinateSpanMake(0.01, 0.01 );
        [mapView setRegion:mapRegion animated: YES];
    }
}

- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation {
    
    if (shouldAdjustZoom) {
        // Use the manually defined span
        region.span.longitudeDelta  *= 0.1;
        region.span.latitudeDelta  *= 0.1;
        region.center.latitude = newLocation.coordinate.latitude;
        region.center.longitude = newLocation.coordinate.longitude;
        [mapView setRegion:region animated:YES];
        [locationManager stopUpdatingLocation];
        
        
    } else {
        // Keep the current span
        MKCoordinateRegion mapRegion = mapView.region;  // To get the current span
        mapRegion.center = newLocation.coordinate;
        mapView.region = mapRegion;
        
    }
    
}

// Annotation clicked
-(void)openDetail:(int)tagval {
    
    btnfortagval = [[UIButton alloc]init];
    
    btnfortagval.tag = tagval;

    NSString *actionSheetTitle = @"Choose Applicant Options "; //Action Sheet Title
    NSString *fromCall = @"Call Applicant";
    NSString *fromMessage = @"Message Applicant";
   
    NSString *fromhire;
    
       if([filterType isEqualToString:@"applicant"])
       {
           fromhire = @"Shortlist Applicant";
       }
       else
       {
           fromhire = @"Hire Applicant";
       }
   
    NSString *fromshortlist = @"Reject Applicant";
    
    NSString *cancelTitle = @"Cancel";

    UIActionSheet *actionSheet;
    if ([[[jobsappData objectAtIndex:tagval] valueForKey:@"emystatus"] isEqualToString:@"selected"])
    {
        actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromCall,fromMessage,nil];
    }
    else if ([[[jobsappData objectAtIndex:tagval] valueForKey:@"emystatus"] isEqualToString:@"shortlisted"])
    {
        fromhire = @"Hire Applicant";
        actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromCall,fromMessage, fromhire,fromshortlist,nil];
    }
    else
    {
        fromhire = @"Shortlist Applicant";
        actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromCall,fromMessage, fromhire,fromshortlist,nil];
    }
//    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromCall,fromMessage, fromhire,fromshortlist,nil];

    [actionSheet showInView:self.view];

}
- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    
    
    NSString *buttonTitle = [actionSheet buttonTitleAtIndex:buttonIndex];
    
    if([buttonTitle isEqualToString:@"Shortlist Applicant"])
    {
        //[self btnShortList:btnfortagval];
        //vinay here-
        [self shortlistActionSheet:btnfortagval.tag];
    }
    else if([buttonTitle isEqualToString:@"Hire Applicant"])
    {
       // [self btnHireNow:btnfortagval];
        //vinay here-
         [self shortlistActionSheet:btnfortagval.tag];
    }
    else if([buttonTitle isEqualToString:@"Reject Applicant"])
    {
        //[self btnReject:btnfortagval];
        [self rejectActionSheet:btnfortagval.tag];
    }
    //vinay here-
    else if([buttonTitle isEqualToString:@"Call Applicant"])
    {
        NSLog(@"call pressed --> Call Applicant");
        //[self btnCallUser:btnfortagval];
        //vinay here-
        [self callActionSheet:btnfortagval.tag];
    }
    else if([buttonTitle isEqualToString:@"Message Applicant"])
    {
        NSLog(@"Message Applicant --> Message Applicant");
         //[self btnMessageUser:btnfortagval];
        //vinay here-
        [self messageActionSheet:btnfortagval.tag];
    }
   else {
        NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }

}

- (IBAction)backBtnAction:(id)sender {
    
    [self.navigationController popViewControllerAnimated:YES];
}
@end
