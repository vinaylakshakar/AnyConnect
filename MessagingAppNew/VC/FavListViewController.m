

#import "FavListViewController.h"
#import "ApplicantTableViewCell.h"
#import "ApplyJobAPI.h"
#import "Callingmanager.h"
#import "ChatView.h"
#import "ApplicantDetailViewController.h"

@interface FavListViewController ()
{
    NSMutableArray *jobsData;
    NSMutableArray *applicantData;
    NSMutableArray *dataArray,*filteredJobBind;
    NSArray *filterdJobArray,*searchJobArray;
    BOOL isSearching;
    int clicktype;
}
@end

@implementation FavListViewController
@synthesize tblFavs;
- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    [self.navigationController setNavigationBarHidden:YES];
    
//        if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
//           self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
//        }
//    
//        [self.view addGestureRecognizer:self.slidingViewController.panGesture];
    
    
    [ProgressHUD show:@"Loading.." Interaction:NO];
    
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, tblFavs.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    tblFavs.tableHeaderView = searchBar;
    
    [self loadDataFromServer];

}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

-(void)loadDataFromServer
{
    [[ApplyJobAPI sharedApplyJobAPI] markFavApplicantList:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
        
        dispatch_sync(dispatch_get_main_queue(), ^{
            if (!err && result)
            {
                [self performSelector:@selector(showhideSearchBar) withObject:nil afterDelay:0.0f];
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                [ProgressHUD dismiss];
                
                if (dic)
                {
                    NSLog(@"%@",dic[@"status"]);
                    
                    
                    // play with dic : server response
                    if ([dic[@"status"] integerValue] == 1)
                    {
                        jobsData = [[NSMutableArray alloc] init];
                        
                        filteredJobBind = [[NSMutableArray alloc] init];
                        
                        searchJobArray =  [[NSMutableArray alloc] init];
                        
                        jobsData = dic[@"favlist"];
                        
                        filteredJobBind = [jobsData mutableCopy];
                        
                        // [tblTasks reloadData];
                        
                        isSearching = NO;
                        
                        [self searchTableList:@""];
                    }
                    else
                    {
                        [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                    }
                }
            }
        });
    }];
    
}

#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return filteredJobBind.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    ApplicantTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"FavTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[ApplicantTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    NSDictionary *dicData = [filteredJobBind objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = [NSString stringWithFormat:@"%@ %@",dicData[@"fname"],dicData[@"lname"]];
    
    cell.lblJobDesc.text = dicData[@"email"];
    
    cell.lblDistance.text = dicData[@"phone"];
    
    //vinay here-
    //cell.imgApplicant.imageURL = [NSURL URLWithString:[NSString stringWithFormat:@"%@",dicData[@"photo"]]];
     cell.imgApplicant.imageURL = [NSURL URLWithString:[NSString stringWithFormat:@"%@",dicData[@"profilepic"]]];
    
    if([dicData[@"roll"] isEqualToString:@"employee"])
    {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        
    }
    else
    {
         cell.accessoryType = UITableViewCellAccessoryNone;
    }
    
    return cell;
}

-(IBAction)searchbarTapped:(id)sender
{
    
    [self performSelector:@selector(showhideSearchBar) withObject:nil afterDelay:0.0f];
}
-(void)showhideSearchBar
{
    
    if(tblFavs.contentOffset.y == tblFavs.tableHeaderView.frame.size.height)
    {
        [tblFavs setContentOffset:CGPointMake(0, 0) animated:YES];
        [searchBar endEditing:NO];
    }
    else
    {
        [tblFavs setContentOffset:CGPointMake(0.0, tblFavs.tableHeaderView.frame.size.height) animated:YES];
        
        [searchBar resignFirstResponder];
    }
    
    [tblFavs layoutIfNeeded];
    
    
    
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
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"fname CONTAINS[cd] %@ OR lname CONTAINS[cd] %@ ",searchtext,searchtext];
        
        searchJobArray = [jobsData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [searchJobArray mutableCopy];
        
        [tblFavs reloadData];
    }
    else
    {
        filteredJobBind = [jobsData mutableCopy];
        
        [tblFavs reloadData];
    }
    
    
    
}
- (IBAction)revealMenu:(id)sender
{
    //vinay here-
    [self.view endEditing:YES];
    
    [self.slidingViewController anchorTopViewTo:ECRight];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];

    if([dictForCell[@"roll"] isEqualToString:@"employee"])
    {
       [ProgressHUD show:@"Loading.." Interaction:NO];
        
        [self loadApplicantFromServer:dictForCell[@"id"]];
    }
   
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];
    
    UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Remove" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                  {
                      [ProgressHUD show:@"Loading.." Interaction:NO];
                     
                      [[ApplyJobAPI sharedApplyJobAPI] markFavUserStatus:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : dictForCell[@"phone"] :@"0" completion:^(NSString *result, NSError *err) {
                          
                            dispatch_sync(dispatch_get_main_queue(), ^{
                              if (!err && result)
                              {
                                  [self loadDataFromServer];
                              }
                          });
                      }];
                      
                  }];
    
    UITableViewRowAction *button1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"Call User" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                     {
            isFromCall = YES;
                                         
             callingphone = dictForCell[@"phone"];
             
          [[CallingManager sharedManager] callUser:callingphone :self.navigationController];    

                                     }];
    button1.backgroundColor = [CommonFunctions colorWithHexString:@"CECECE"];
    
    UITableViewRowAction *button2 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"Message" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                     {
                                         [self selectUserfromDB:dictForCell[@"phone"]];
                                     }];
    button2.backgroundColor = [CommonFunctions colorWithHexString:@"1CBAFC"];
    
          return @[button,button1,button2];

}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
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
-(void)viewWillAppear:(BOOL)animated
{
      [self.navigationController setNavigationBarHidden:YES];
}
-(void)loadApplicantFromServer:(NSString *)ApplicantId
{
    [[ApplyJobAPI sharedApplyJobAPI] getApplicantDetail:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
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
                        NSLog(@"%@",dic[@"status"]);
                        
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            applicantData = [[NSMutableArray alloc]init];
                            
                            NSPredicate *predicate = [NSPredicate predicateWithFormat:@"id == %@", ApplicantId];
//
//                            DBUser *dbuser = [[DBUser objectsWithPredicate:predicate] firstObject];
                            
                            applicantData = dic[@"favlist"];
                            NSArray * arrFillter = [applicantData mutableCopy];
                            NSArray * filter = [arrFillter filteredArrayUsingPredicate:predicate];
                            
                            // applicantData = [[dic[@"favlist"] objectAtIndex:0] mutableCopy];
                           // applicantData =
                            NSMutableDictionary *dictForCell = [filter objectAtIndex:0];
                        
                            //NSDictionary *dictForCell =  [applicantData objectAtIndex:0];
                            
                            ApplicantDetailViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplicantDetailVC"];
                            
                            jobdetailVC.dicApplicant = dictForCell;
                            
                            jobdetailVC.strpagename = @"favourite";
                            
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
@end
