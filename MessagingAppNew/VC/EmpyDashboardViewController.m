
#import "EmpyDashboardViewController.h"
#import "ApplyJobAPI.h"
#import "OpenJobTableViewCell.h"
#import "ApplyJob1ViewController.h"
#import "JobDetailViewController.h"
#import "EmployeeMapViewController.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface EmpyDashboardViewController ()
{
    CLLocationManager *locationManager;
    CLGeocoder *geocoder;
    CLPlacemark *placemark;
    UISearchBar *searchBar;
    BOOL isSearching;
    NSMutableArray *dataArray,*filteredJobBind;
    NSArray *filterdJobArray,*searchJobArray;
    
    UISegmentedControl *closeButton ,*cancelButton;
    NSString *pickerVal;
     int loccount;

}
@end

@implementation EmpyDashboardViewController
NSMutableArray *jobsempData;
- (void)viewDidLoad {
    [super viewDidLoad];
 [ProgressHUD show:nil Interaction:NO];

    arrApplyPics = [[NSMutableArray alloc]init];
    
    // Do any additional setup after loading the view.
    locationManager = [[CLLocationManager alloc] init];
    geocoder = [[CLGeocoder alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];
    
    [self.navigationController setNavigationBarHidden:YES];
    
    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
    }
    
    [self.view addGestureRecognizer:self.slidingViewController.panGesture];
    
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, tblView.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    tblView.tableHeaderView = searchBar;
    
    dataArray = [[NSMutableArray alloc] init];
    [dataArray addObject: @"All Jobs"];
    [dataArray addObject: @"Open Jobs"];
    [dataArray addObject: @"Inprogress Jobs"];
    [dataArray addObject: @"Completed Jobs"];

    lblTitle.text = @"All Jobs";
    
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Cancel" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    searchBar.inputAccessoryView = numberToolbar;
}
-(void)doneWithNumberPad{
    [self.view endEditing:YES];
}

- (IBAction)revealMenu:(id)sender
{
    [self.slidingViewController anchorTopViewTo:ECRight];
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

//+ (void)makeListEMpJobRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang completion:(void (^)(NSString *, NSError *))completion;


#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return filteredJobBind.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    OpenJobTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"OpenTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[OpenJobTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    NSDictionary *dicData = [filteredJobBind objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = dicData[@"title"];
    
    cell.lblJobAddress.text = [NSString stringWithFormat:@"%@ %@, %@, %@",dicData[@"address"],dicData[@"city"],dicData[@"state"],dicData[@"country"]];
    
    cell.lblJobDesc.text = dicData[@"desc"];
   
    cell.lblJobExpDate.text =[NSString stringWithFormat:@"Last Date: %@",dicData[@"expirydate"]];
    
    cell.lblDistance.text = [NSString stringWithFormat:@"%@ Km",dicData[@"distance"]];
    
    cell.btnApply.tag = indexPath.row + 1;
    
    if([dicData[@"appstatus"] isEqualToString:@""] )
    {
        [cell.btnApply setImage:[UIImage imageNamed:@"apply_btn.png"] forState:UIControlStateNormal];
        [cell.btnApply setUserInteractionEnabled:YES];
    }
    else
    {
        [cell.btnApply setImage:[UIImage imageNamed:@"done_icon01"] forState:UIControlStateNormal];
        [cell.btnApply setUserInteractionEnabled:NO];
        

    }
    
    return cell;
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Complete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                    {
                                        NSLog(@"complete");
                                    }];
    button.backgroundColor = [UIColor colorWithRed:28/255.0f green:185/255.0f  blue:252/255.0f  alpha:1.0];
    
    UITableViewRowAction *button1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Delete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                     {
                                         NSLog(@"Delete");
                                     }];
    // button1.backgroundColor = [CommonFunctions colorWithHexString:@"DB4437"];
    
    return @[button1,button];
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
     //vinay here-
    //return YES;
    return NO;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    
    // [CommonFunctions AlertTitle:@"check" withMsg:@"in"];
    
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];
    
    JobDetailViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"JobDetailVC"];
    
    jobdetailVC.dicJob = dictForCell;
    
    if([dictForCell[@"appstatus"] isEqualToString:@""])
    {
        jobdetailVC.isApplied = @"no";
    }
    else
    {
          jobdetailVC.isApplied = @"yes";
    }
    
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];
    
}

// Location Update
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation
{
    //    NSLog(@"didUpdateToLocation: %@", newLocation);
    CLLocation *currentLocation = newLocation;
    
   
    
    // Stop Location Manager
    [locationManager stopUpdatingLocation];
    
    if(loccount==0)
    {
    [self makeListEMpJobRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :  [NSString stringWithFormat:@"%f",currentLocation.coordinate.latitude]: [NSString stringWithFormat:@"%f",currentLocation.coordinate.longitude] completion:^(NSString *result, NSError *err) {
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                     [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        NSLog(@"%@",dic[@"status"]);
                        
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            jobsempData = [[NSMutableArray alloc] init];
                            
                            jobsempData = dic[@"jobs"];
                            
                            NSLog(@"%@",jobsempData);
                            
                            [self filterJobs];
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
        loccount=1;
    }
}
-(IBAction)ApplyJobClick:(id)sender
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    int tagval = ((UIButton *)sender).tag;
    
//    if (![userDefaults valueForKey:@"CheckStepThird"]||[userDefaults valueForKey:@"CheckStepFirst"]||[userDefaults valueForKey:@"CheckStepSecond"])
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
                                          [self pushToJobDetail:tagval];
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
    } else
    {
        [self pushToJobDetail:tagval];
    }
    
    
    
    
//    int tagval = ((UIButton *)sender).tag;

//        NSDictionary *dictForCell =  [jobsempData objectAtIndex:tagval-1];
//
//        ApplyJob1ViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplyJob1VC"];
//
//        jobID = [dictForCell objectForKey:@"jobid"];
//
//        [self.navigationController pushViewController:jobdetailVC animated:YES];
}

-(void)pushToJobDetail:(int)tagvalVal
{
   
             //vinay here-
            //NSDictionary *dictForCell =  [jobsempData objectAtIndex:tagvalVal-1];
    //filteredJobBind
           NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:tagvalVal-1];
            ApplyJob1ViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplyJob1VC"];
    
            jobID = [dictForCell objectForKey:@"jobid"];
    NSLog(@"Apply job clicked job id %@",jobID);
    
            [self.navigationController pushViewController:jobdetailVC animated:YES];
    
}


-(IBAction)MapJobClick:(id)sender
{
    EmployeeMapViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"EmployeeMapVC"];
    
    jobdetailVC.EmpAllJobs = jobsempData;
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];
}
- (void)makeListEMpJobRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompNewData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/emydashboard.php?emyid=%@&lat=%@&lang=%@",empid,lat,lang]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompNewData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompNewData, nil);
        
    }] resume];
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
        
        pickerVal=@"";
        
        [self filterJobs];
    }
    
    [tblView layoutIfNeeded];
    
    
    
}

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    isSearching = YES;
    
   // navTitle.text = @"Dashboard";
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
    [self.view endEditing:YES];
    //vinay here-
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
                                          [self.view endEditing:YES];
                                          [self searchTableList:sBar.text];
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
    } else
    {
       [self searchTableList:sBar.text];
    }
    //[self searchTableList:sBar.text];
}
-(void)searchTableList:(NSString *)searchtext
{
    if(isSearching)
    {
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"title CONTAINS[cd] %@ OR keyword CONTAINS[cd] %@ OR desc CONTAINS[cd] %@",searchtext,searchtext,searchtext];
        
        searchJobArray = [jobsempData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [searchJobArray mutableCopy];
        
        [tblView reloadData];
    }
    else
    {
        pickerVal=@"Dashboard";
        
        [self filterJobs];
    }
    
    
    
}
-(void)filterJobs
{
    NSString *prediateval ;
    
    if([pickerVal isEqualToString:@"New Jobs"])
    {
        prediateval = @"new";
    }
    else if([pickerVal isEqualToString:@"Open Jobs"])
    {
        prediateval = @"opened";
    }
    else if([pickerVal isEqualToString:@"Completed Jobs"])
    {
        prediateval = @"completed";
    }
    else if([pickerVal isEqualToString:@"Inprogress Jobs"])
    {
        prediateval = @"assigned";
    }
    else
    {
        prediateval = @"";
    }
    
    if(![prediateval isEqualToString:@""])
    {
        //application-status
        
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"status == %@",prediateval]; // if you need case sensitive search avoid '[c]' in the predicate
        filterdJobArray = [jobsempData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [filterdJobArray mutableCopy];
        
        [tblView reloadData];
        
        lblTitle.text = prediateval;
    }
    else
    {
        filteredJobBind = [jobsempData mutableCopy];
        
        [tblView reloadData];
        
        lblTitle.text = @"All Jobs";
    }
    
    //vinay here-
    if (filteredJobBind.count==0) {
        [tblView setHidden:YES];
    }
    else{
        [tblView setHidden:NO];
    }
  
}
-(IBAction)btnDropdownSelect:(id)sender
{
    
    [searchBar endEditing:YES];
    
    
    // selVal = [dataArray objectAtIndex:setRecnt];
    
    
    
    popOverForDataPicker = [[UIViewController alloc]init];
    
    
    UIView *viewForDataPicker = [[UIView alloc]initWithFrame:CGRectMake(00, 300, self.view.frame.size.width, 500)];
    
    [viewForDataPicker setBackgroundColor:[UIColor whiteColor]];
    
    pckView = [[UIPickerView alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 300)];
    [pckView setDataSource: self];
    [pckView setDelegate: self];
    
    
    if(![pickerVal isEqualToString:@""])
    {
        if([pickerVal isEqualToString:@"Complete Jobs"])
        {
            [pckView selectRow:3 inComponent:0 animated:YES];
        }
        else if([pickerVal isEqualToString:@"Inprogress Jobs"])
        {
            [pckView selectRow:2 inComponent:0 animated:YES];
        }
        else if([pickerVal isEqualToString:@"Open Jobs"])
        {
            [pckView selectRow:1 inComponent:0 animated:YES];
        }
//        else if([pickerVal isEqualToString:@"New Jobs"])
//        {
//            [pckView selectRow:1 inComponent:0 animated:YES];
//        }

        else
        {
            [pckView selectRow:0 inComponent:0 animated:YES];
        }
        
    }
    else
    {
        [pckView selectRow:0 inComponent:0 animated:YES];
    }
    
    
    [viewForDataPicker addSubview:pckView];
    
    [popOverForDataPicker.view addSubview:viewForDataPicker];
    
    closeButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    closeButton.momentary = YES;
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, 305.0f, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(ChoosePicker:) forControlEvents:UIControlEventValueChanged];
    [popOverForDataPicker.view addSubview:closeButton];
    
    cancelButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancelButton.momentary = YES;
    cancelButton.frame = CGRectMake(10, 305.0f, 50.0f, 30.0f);
    cancelButton.tintColor = [UIColor blackColor];
    [cancelButton addTarget:self action:@selector(dismissActionSheet:) forControlEvents:UIControlEventValueChanged];
    [popOverForDataPicker.view addSubview:cancelButton];
    
    [self presentSemiViewController:popOverForDataPicker withOptions:@{
                                                                       KNSemiModalOptionKeys.pushParentBack    : @(NO),
                                                                       KNSemiModalOptionKeys.animationDuration : @(0.5),
                                                                       KNSemiModalOptionKeys.shadowOpacity     : @(0.3),
                                                                       }];
    
    
}
-(NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView{
    return 1;
}

// Total rows in our component.
-(NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component{
    return [dataArray count];
}

// Display each row's data.
-(NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component{
    return [dataArray objectAtIndex: row];
}

// Do something with the selected row.
-(void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component{
    //  NSLog(@"You selected this: %@", [dataArray objectAtIndex: row]);
    pickerVal = ((NSString *) [dataArray objectAtIndex: row]);
    
}
-(void)ChoosePicker:(id)sender
{
    [popOverForDataPicker dismissSemiModalView];
    
    [self filterJobs];
}
-(void)dismissActionSheet:(id)sender
{
    pickerVal=@"";
    
    [self filterJobs];
    
    [popOverForDataPicker dismissSemiModalView];
}

@end
