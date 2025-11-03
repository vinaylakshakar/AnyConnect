

#import "DashboardViewController.h"
#import "JPSThumbnailAnnotation.h"
#import "JobAPI.h"
#import "ApplyJobAPI.h"
#import "NavigationController.h"
#import "CallingManager.h"
#import "ChatView.h"
#import "OpenJobsListViewController.h"
#import "PostJob1ViewController.h"
#import "EmployerOBViewController.h"
#import "UserProfileViewController.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface DashboardViewController (){
    CLLocationManager *locationManager;
    CLLocation        *currentLocation;
    MKCoordinateRegion region;
    int count;
    int loccount;
    NSMutableArray *annotations;
    BOOL shouldAdjustZoom;
    NSArray *locArray;
    NSMutableArray *jobsData;
    int selecteduser;
    BOOL isSearching;
    NSMutableArray *dataArray,*filteredJobBind;
    NSArray *filterdJobArray,*searchJobArray;
    NSMutableArray *arrDetails;
}
@end

@implementation DashboardViewController
@synthesize arrVal,page,mapView,searchEmpy;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    
    //init
//    userProfileVC = [[UserProfileViewController alloc]init];
//    userProfileVC.dictUserDetails = [[NSMutableDictionary alloc]init];
    arrDetails = [[NSMutableArray alloc]init];
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissKeyboard)];
    
    [self.view addGestureRecognizer:tap];
    
    [self.navigationController setNavigationBarHidden:YES];
    
//    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
//        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
//    }
//    
//    [self.view addGestureRecognizer:self.slidingViewController.panGesture];
//    
     [ProgressHUD show:nil Interaction:NO];
    
    shouldAdjustZoom = YES;
    
    mapView.delegate = self;
    annotations = [NSMutableArray new];
    [mapView setZoomEnabled:YES];
    
    filterdJobArray = [[NSMutableArray alloc]init];
   
    locationManager = [[CLLocationManager alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyKilometer;
    
    [locationManager startUpdatingLocation];
    
    searchEmpy.layer.borderWidth = 1;
    [searchEmpy.layer setBorderColor:[UIColor colorWithRed:244/255.0 green:245/255.0 blue:245/255.0 alpha:1.0].CGColor];
   
    //[self loadMapData];
    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
-(void)viewWillAppear:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:YES];
}
- (IBAction)revealMenu:(id)sender
{
    [self.slidingViewController anchorTopViewTo:ECRight];
}
-(void)getAnnottion{
    
   // [mapView removeAnnotations:mapView.annotations];
    
   // [mapView removeAnnotations:mapView.annotations];
    
   
    
    if(filterdJobArray.count>0)
    {
        [self removeAllAnnotations];
        
        [mapView removeAnnotations:annotations];
         [annotations removeAllObjects];
        [mapView addAnnotations:[self annotations]];
    }
    else
    {
      
        [self removeAllAnnotations];
//        
//         [mapView reloadInputViews];
    }
    [ProgressHUD dismiss];
    
}

- (NSArray *)annotations {
    
    
    for (int valcount=0;valcount<filterdJobArray.count;valcount++)
    {
        
            CLLocationCoordinate2D zoomLocation;
            zoomLocation.latitude = [[filterdJobArray[valcount] objectForKey:@"lat"] doubleValue];
        
            //  NSLog(@"%f",zoomLocation.latitude);
            zoomLocation.longitude = [[filterdJobArray[valcount] objectForKey:@"lang"] doubleValue];

            //  NSLog(@"%f",zoomLocation.longitude);
        
                //MKCoordinateRegion viewRegion = MKCoordinateRegionMakeWithDistance(zoomLocation, 50000, 50000);
        //vinay here-
                MKCoordinateRegion viewRegion = MKCoordinateRegionMakeWithDistance(zoomLocation, 1000000, 1000000);
                MKCoordinateRegion adjustedRegion = [mapView regionThatFits:viewRegion];
                [mapView setRegion:adjustedRegion animated:YES];
                [mapView setShowsUserLocation:NO];
        
            
            
            if(zoomLocation.latitude != 0 && zoomLocation.longitude != 0)
            {
                // Empire State Building
                JPSThumbnail *empire = [[JPSThumbnail alloc] init];
               
//                NSString *fileURL = [NSString stringWithFormat:@"%@", [filterdJobArray[valcount] objectForKey:@"profilepic"]];
//
//                NSString* urlTextEscaped = [fileURL stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];

                //NSURL *imageURL =[filterdJobArray[valcount] objectForKey:@"profilepic"];
                NSURL *imageURL = [NSURL URLWithString:[filterdJobArray[valcount] objectForKey:@"profilepic"]];
                
                
                empire.imgMapURL = imageURL;
                empire.title = [NSString stringWithFormat:@"%@ %@",[filterdJobArray[valcount] objectForKey:@"fname"],[filterdJobArray[valcount] objectForKey:@"lname"]];
                
                empire.subtitle = [NSString stringWithFormat:@"%@ away",[filterdJobArray[valcount] objectForKey:@"distance"]];
                
                empire.coordinate = CLLocationCoordinate2DMake(zoomLocation.latitude, zoomLocation.longitude);
                empire.disclosureBlock = ^{
                    
                    if([self isuseronboard])
                    {
                        [self openDetail:valcount];
                    }
                    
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
        if(loccount == 0)
        {
            [self loadMapData];
            loccount = 1;
        }
        
        
    } else {
        // Keep the current span
        MKCoordinateRegion mapRegion = mapView.region;  // To get the current span
        mapRegion.center = newLocation.coordinate;
        mapView.region = mapRegion;
        
        
    }
    
}
-(void)loadMapData
{
    
    [self makeListEmployeesRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : [NSString stringWithFormat:@"%f",region.center.latitude]  :[NSString stringWithFormat:@"%f",region.center.longitude] :cat_id completion:^(NSString *result, NSError *err) {
         
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        NSLog(@"%@",dic[@"status"]);
    
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            jobsData = [[NSMutableArray alloc] init];
                            
                            jobsData = dic[@"jobs"];
                            
                            arrDetails = dic[@"jobs"];
                            
                            filterdJobArray = [jobsData copy];
                            
                             [self getAnnottion];
                           
                        }
                        else
                        {
                             [ProgressHUD dismiss];
                            
                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                    else
                    {
                         [ProgressHUD dismiss];
                    }
                    
                }
            });
         
    }];

}
-(void)openDetail:(int)tagval {
    
    NSString *actionSheetTitle = @"Choose an Options "; //Action Sheet Title
    NSString *fromCall = @"Call User";
    NSString *fromMessage = @"Message User";
    NSString *viewProfile = @"View Profile";
    

    NSString *cancelTitle = @"Cancel";
    
    selecteduser = tagval;
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromCall,fromMessage,viewProfile,nil];
    
    [actionSheet showInView:self.view];
    
}
- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSString *buttonTitle = [actionSheet buttonTitleAtIndex:buttonIndex];
    
    [[NSUserDefaults standardUserDefaults]setObject:[filterdJobArray objectAtIndex:selecteduser][@"employeeid"] forKey:@"selectedUserID"];
    
    callingphone =  [filterdJobArray objectAtIndex:selecteduser][@"phone"];
    
    NSString *recierverID = [filterdJobArray objectAtIndex:selecteduser][@"employeeid"];
    
    if(callingphone==nil||!callingphone||[callingphone isEqualToString:@""])
    {
        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"AnyConnect"
                                                        message:@"you can not call or message this user for now!"
                                                       delegate:nil
                                              cancelButtonTitle:@"YES"
                                              otherButtonTitles:nil, nil];
        [alert show];
    }else{
        if([buttonTitle isEqualToString:@"Call User"])
        {
            isFromCall = YES;
            
            [[CallingManager sharedManager] callUser:callingphone :self.navigationController];
            //vinay here-
            [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :recierverID :@"call"];
        }
    }
    
    if([buttonTitle isEqualToString:@"Message User"])
    {
         [self selectUserfromDB:callingphone];
        //vinay here-
//        [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :recierverID :@"message"];
        
    }
    else if([buttonTitle isEqualToString:@"View Profile"])
    {
        [self viewProfile];
    }
    else {
        NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
    
    
    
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

-(void)viewProfile{
    
    // display profile View
    
    UIStoryboard* storyboard = [UIStoryboard storyboardWithName:@"Main"
                                                         bundle:nil];
    UserProfileViewController *userProfile =
    [storyboard instantiateViewControllerWithIdentifier:@"UserProfileVC"];
    
    userProfile.arrUserDetails = [arrDetails mutableCopy];
    
//    UIViewController *controller = [self.storyboard instantiateViewControllerWithIdentifier:@"DestinationController"];
    [self.navigationController pushViewController:userProfile animated:YES];
    
    
}
-(void)selectUserfromDB:(NSString *)phoneno
{
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], [NSString stringWithFormat:@"%@@silstonegroup.com",phoneno]];
    
    // NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], @"918872271175@silstonegroup.com"];
    
    RLMResults *dbuser2 = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
    
    DBUser *dbuser = dbuser2[0];
    
    NSDictionary *dictionary = StartPrivateChat(dbuser);
    
    ChatView *chatView = [[ChatView alloc] initWith:dictionary];
    chatView.hidesBottomBarWhenPushed = YES;
    
    [chatView.navigationController.navigationBar setHidden:NO];
    [self.navigationController pushViewController:chatView animated:YES];
}

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    isSearching = YES;
    
    // navTitle.text = @"Dashboard";
}

- (void)searchBar:(UISearchBar *)sBar textDidChange:(NSString *)searchText {
    
    
    if([searchText length] != 0) {
        isSearching = YES;
       // [self searchTableList:searchText];
    }
    else {
        isSearching = NO;
        
        filterdJobArray = [jobsData mutableCopy];
        
        [self getAnnottion];
    }
    // [self.tblContentList reloadData];
}



- (void)searchBarSearchButtonClicked:(UISearchBar *)sBar {
    NSLog(@"Search Clicked");
    [searchEmpy resignFirstResponder];
    [self searchTableList:sBar.text];
}
-(void)searchTableList:(NSString *)searchtext
{
    if(isSearching)
    {
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"fname CONTAINS[cd] %@ OR keywords CONTAINS[cd] %@ OR bname CONTAINS[cd] %@",searchtext,searchtext,searchtext];
        
        searchJobArray = [jobsData filteredArrayUsingPredicate:predicate];
        
        filterdJobArray = [searchJobArray mutableCopy];
        
      
        
        [self getAnnottion];
    }
    else
    {
         filterdJobArray = [jobsData mutableCopy];
        
         [self getAnnottion];
    }
    
    
    
}

-(void)dismissKeyboard
{
    [searchEmpy resignFirstResponder];
}
-(void)removeAllAnnotations
{
    for (int i =0; i < [mapView.annotations count]; i++)
    {
        if ([[mapView.annotations objectAtIndex:i] isKindOfClass:[JPSThumbnailAnnotation class]])
        {
            JPSThumbnailAnnotation *obj = (JPSThumbnailAnnotation *)[mapView.annotations objectAtIndex:i];
           
                [mapView removeAnnotation:obj];
        } 
    }
    
    
}
-(bool)isuseronboard
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    
    if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employer"])
    {
        return true;
    }
    else
    {
       // [CommonFunctions AlertWithMsg:@""];
        
        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"AnyConnect"
                                                        message:@"You need to onboard as consumer to access these features. Proceed to onboad ?"
                                                       delegate:self
                                              cancelButtonTitle:@"YES"
                                              otherButtonTitles:@"NO", nil];
        [alert show];

        
        return false;
    }
    

}
-(IBAction)btnMyJobs:(id)sender
{
    if([self isuseronboard])
    {
        OpenJobsListViewController *openjobVC = [self.storyboard instantiateViewControllerWithIdentifier:@"JobListVC"];
        
        [self.navigationController pushViewController:openjobVC animated:YES];
    }

}
-(IBAction)btnPostJobs:(id)sender
{
    if([self isuseronboard])
    {
        PostJob1ViewController *PostJobVC = [self.storyboard instantiateViewControllerWithIdentifier:@"PostJob1VC"];
        
        [self.navigationController pushViewController:PostJobVC animated:YES];
    }

}
-(IBAction)btnBack:(id)sender
{
     [self.navigationController popViewControllerAnimated:YES];
}

- (void)makeListEmployeesRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang :(NSString *)catid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompNewData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"empmapdashboard.php?empid=%@&lat=%@&lang=%@&cat_id=%@",empid,lat,lang,catid]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompNewData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompNewData, nil);
        
    }] resume];
}
- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    switch(buttonIndex) {
        case 0: //"No" pressed
        {
            //            InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
            //
            //            [self.navigationController pushViewController:DealDetailVC animated:YES];
            
            EmployerOBViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"EOBVC"];
            
            [self.navigationController pushViewController:DealDetailVC animated:YES];
            
            
            break;
        }
        case 1:
        {
            break;
        }
    }
}

@end
