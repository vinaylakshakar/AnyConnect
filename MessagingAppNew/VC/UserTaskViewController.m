

#import "UserTaskViewController.h"
#import "ChatAPI.h"
#import "OpenJobTableViewCell.h"
#import "ViewTaskViewController.h"
#import "GTaskView.h"
#import "NavigationController.h"
#import "SetRemindersViewController.h"


@interface UserTaskViewController ()
{
    NSMutableArray *jobsData;
    NSMutableArray *dataArray,*filteredJobBind;
    NSArray *filterdJobArray,*searchJobArray;
    BOOL isSearching;
    int clicktype;
   
}
@end

@implementation UserTaskViewController
@synthesize tblTasks;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self.navigationController setNavigationBarHidden:YES];
    
      [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(loadDataFromTaskServer) name:@"loadTasks" object:nil];
    
    [ProgressHUD show:nil Interaction:NO];
    
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, tblTasks.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    tblTasks.tableHeaderView = searchBar;
    
    //vinay here-
    NSUserDefaults *defaults  =[NSUserDefaults standardUserDefaults];
    if ([defaults objectForKey:@"isFromChat"]) {
        [self.revealBtn setImage:[UIImage imageNamed:@"back_icon.png"] forState:UIControlStateNormal];
        [defaults removeObjectForKey:@"isFromChat"];
    }
    
    [self loadDataFromTaskServer];
    
}

-(void)loadDataFromTaskServer
{
    [[ChatAPI sharedChatAPI] makeViewTasksRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
 //    [ChatAPI makeViewTasksRequest:@"37" completion:^(NSString *result, NSError *err) {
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
                        jobsData = [[NSMutableArray alloc] init];
                        
                        filteredJobBind = [[NSMutableArray alloc] init];
                        
                        searchJobArray =  [[NSMutableArray alloc] init];
                        
                        jobsData = dic[@"task"];
                        
                        filteredJobBind = [jobsData mutableCopy];
                        
                        
                       // [tblTasks reloadData];
                        
                        [self filtertable];
                        
                        
                    }
                    else
                    {
                        [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                    }
                }
                
                [self showhideSearchBar];
            }
        });
        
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
    return filteredJobBind.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    OpenJobTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"TaskTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[OpenJobTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    NSDictionary *dicData = [filteredJobBind objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = [NSString stringWithFormat:@"%@",dicData[@"title"]];
    
    if([dicData[@"status"] isEqualToString:@"completed"])
    {
        [cell.lblJobTitle setTextColor:[UIColor darkGrayColor]];
        
        [cell.lblJobDesc setTextColor:[UIColor darkGrayColor]];
        
        [cell.btnApply setImage:[UIImage imageNamed:@"radio_button_select_gray.png"] forState:UIControlStateNormal];
    }
    else
    {
         [cell.lblJobDesc setTextColor:[CommonFunctions colorWithHexString:@"1CBAFC"]];
        
         [cell.lblJobTitle setTextColor:[UIColor darkGrayColor]];
        
          [cell.btnApply setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
    }
    
    
    cell.lblJobDesc.text = [NSString stringWithFormat:@"%@ %@",dicData[@"date"],dicData[@"time"]];;
    
    NSArray* withidsArray = [dicData[@"withids"]  componentsSeparatedByString:@","];
    
    if (withidsArray.count==2)
    {
        if([dicData[@"status"] isEqualToString:@"completed"])
        {
            [cell.imgComplete setImage:[UIImage imageNamed:@"group_icon02_grey.png"]];
        }
        else
        {
            [cell.imgComplete setImage:[UIImage imageNamed:@"group_icon02.png"]];
        }
    }
    else
    {
        if([dicData[@"withids"] rangeOfString:@","].location == NSNotFound)
        {
            if([dicData[@"status"] isEqualToString:@"completed"])
            {
                [cell.imgComplete setImage:[UIImage imageNamed:@"group_icon02_grey.png"]];
            }
            else
            {
                [cell.imgComplete setImage:[UIImage imageNamed:@"group_icon02.png"]];
            }
        }
        else
        {
            
            if([dicData[@"status"] isEqualToString:@"completed"])
            {
                [cell.imgComplete setImage:[UIImage imageNamed:@"group_icon.png"]];
            }
            else
            {
                [cell.imgComplete setImage:[UIImage imageNamed:@"group_icon01.png"]];
            }
            
            
        }
    }
    

    
     cell.btnApply.tag = indexPath.row;
    
    return cell;
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];
    
    UITableViewRowAction *button;
    
    bool insideact = NO;
    
    if([dictForCell[@"id"] isEqualToString:[NSString stringWithFormat:@"%@",[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]]])
       {
//    [NSUserDefaults setValue:<#(nullable id)#> forKey:<#(nonnull NSString *)#>]
          // [NSUserDefaults standardUserDefaults]setObject:<#(nullable id)#> forKey:<#(nonnull NSString *)#>
           insideact = YES;
           
           button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Delete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
            {
                [ProgressHUD show:nil Interaction:NO];
                
                [[ChatAPI sharedChatAPI] makDeleteTasksRequest:dictForCell[@"taskid"] completion:^(NSString *result, NSError *err) {
                    
                    dispatch_sync(dispatch_get_main_queue(), ^{
                        if (!err && result)
                        {
                             [self loadDataFromTaskServer];
                        }
                    });
                }];
                                            
            }];
       }
    
    UITableViewRowAction *button1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"More" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                    {
                                        SetRemindersViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"SetReminderVC"];
                                        
                                        DealDetailVC.dicData = dictForCell;
                                        
                                        [self.navigationController pushViewController:DealDetailVC animated:YES];

                                    }];
      button1.backgroundColor = [CommonFunctions colorWithHexString:@"CECECE"];
    
    UITableViewRowAction *button2 ;
    
    if([dictForCell[@"status"] isEqualToString:@"New"])
    {
    button2 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"Complete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
         {
             [ProgressHUD show:nil Interaction:NO];
             
             [[ChatAPI sharedChatAPI] makeCompleteTasksRequest:dictForCell[@"taskid"] :@"completed" completion:^(NSString *result, NSError *err) {
                 
                 dispatch_sync(dispatch_get_main_queue(), ^{
                     if (!err && result)
                     {
                         [self loadDataFromTaskServer];
                     }
                 });
             }];
             
         }];
    button2.backgroundColor = [CommonFunctions colorWithHexString:@"1CBAFC"];
    }
    else
    {
        button2 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"UnComplete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                   {
                       [ProgressHUD show:nil Interaction:NO];
                       
                       [[ChatAPI sharedChatAPI] makeCompleteTasksRequest:dictForCell[@"taskid"] :@"New" completion:^(NSString *result, NSError *err) {
                           
                           dispatch_sync(dispatch_get_main_queue(), ^{
                               if (!err && result)
                               {
                                   [self loadDataFromTaskServer];
                               }
                           });
                       }];
                       
                   }];
        button2.backgroundColor = [CommonFunctions colorWithHexString:@"1CBAFC"];
    }
    if(insideact)
    {
        return @[button,button1];
    }
    else
    {
        return @[button1];
    }
    
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}

-(IBAction)searchbarTapped:(id)sender
{
    
    [self performSelector:@selector(showhideSearchBar) withObject:nil afterDelay:0.0f];
}
-(void)showhideSearchBar
{
    
    if(tblTasks.contentOffset.y == tblTasks.tableHeaderView.frame.size.height)
    {
        [tblTasks setContentOffset:CGPointMake(0, 0) animated:YES];
        [searchBar endEditing:NO];
    }
    else
    {
        [tblTasks setContentOffset:CGPointMake(0.0, tblTasks.tableHeaderView.frame.size.height) animated:YES];
        
        [searchBar resignFirstResponder];
    }
    
    [tblTasks layoutIfNeeded];
    
    
    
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
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"title CONTAINS[cd] %@ OR tag CONTAINS[cd] %@ ",searchtext,searchtext];
        
        searchJobArray = [jobsData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [searchJobArray mutableCopy];
        
        [tblTasks reloadData];
    }
    else
    {
       [self filtertable];
    }
    
    
    
}
- (IBAction)revealMenu:(id)sender
{
    //vinay here-
    [self.view endEditing:YES];
    
    [self.slidingViewController anchorTopViewTo:ECRight];
    
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];
//    
//    ViewTaskViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"ViewTaskVC"];
//    
//    DealDetailVC.dicData = dictForCell;
//    
//    [self.navigationController pushViewController:DealDetailVC animated:YES];

    
    GTaskView *gtaskView = [[GTaskView alloc] init];
    
    NavigationController *navController = [[NavigationController alloc] initWithRootViewController:gtaskView];
    
    gtaskView.taskdicdata = dictForCell;
    
    [self presentViewController:navController animated:YES completion:nil];

}
- (IBAction)btnFilter_Tapped:(id)sender
{
    if(clicktype==1)
    {
       // [btnFilter setImage:[UIImage imageNamed:@"filter_icon.png"] forState:UIControlStateNormal];
        
        [btnFilter setTitle:@"Show Completed" forState:UIControlStateNormal];
        
        clicktype=0;
        
        [self filtertable];
    }
    else
    {
        
       // [btnFilter setImage:[UIImage imageNamed:@"filter_icon_green.png"] forState:UIControlStateNormal];
        
        [btnFilter setTitle:@"Hide Completed" forState:UIControlStateNormal];
        
         clicktype=1;
        
        [self filtertable];
    }
}
-(void)filtertable
{
    
    NSString *prediateval ;
    
    if(clicktype==1)
    {
        filteredJobBind = [jobsData mutableCopy];
    }
    else
    {
         prediateval = @"New";
        
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"status == %@",prediateval]; // if you need case sensitive search avoid '[c]' in the predicate
        
        filterdJobArray = [jobsData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [filterdJobArray mutableCopy];
    }
    

    
    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
        
        [tblTasks reloadData];
        
    }];
    
    
    

}
-(IBAction)cretateTaskTapped:(id)sender
{
    GTaskView *gtaskView = [[GTaskView alloc] init];
    
    NavigationController *navController = [[NavigationController alloc] initWithRootViewController:gtaskView];
    
    [self presentViewController:navController animated:YES completion:nil];

}
-(IBAction)tappedtocomplete:(id)sender
{
    [ProgressHUD show:nil Interaction:NO];
 
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:((UIButton *)sender).tag];
    
    if([dictForCell[@"status"] isEqualToString:@"New"])
    {
        [[ChatAPI sharedChatAPI] makeCompleteTasksRequest:dictForCell[@"taskid"] :@"completed" completion:^(NSString *result, NSError *err) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [self loadDataFromTaskServer];
                }
            });
        }];
    }
    else
    {
        [[ChatAPI sharedChatAPI] makeCompleteTasksRequest:dictForCell[@"taskid"] :@"New" completion:^(NSString *result, NSError *err) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [self loadDataFromTaskServer];
                }
            });
        }];
    }
    
   

}

@end
