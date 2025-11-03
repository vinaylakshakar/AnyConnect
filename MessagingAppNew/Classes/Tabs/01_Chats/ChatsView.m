

#import "ChatsView.h"
#import "ChatsCell.h"
#import "ChatView.h"
#import "SelectSingleView.h"
#import "SelectMultipleView.h"
#import "NavigationController.h"
#import "GroupsView.h"
#import "InitialSlidingViewController.h"
#import "DashboardViewController.h"
#import "EmpyDashboardViewController.h"
#import "UserTaskViewController.h"

//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface ChatsView()
{
	RLMResults *dbrecents;
	SWTableViewCell *lastCell;
}

@property (strong, nonatomic) IBOutlet UISearchBar *searchBar;
@property (strong, nonatomic) IBOutlet UITableView *tableView;

@end
//-------------------------------------------------------------------------------------------------------------------------------------------------

@implementation ChatsView

@synthesize searchBar;

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
	{
		[self.tabBarItem setImage:[UIImage imageNamed:@"tab_chats"]];
		self.tabBarItem.title = @"Chats";
		//-----------------------------------------------------------------------------------------------------------------------------------------
		[NotificationCenter addObserver:self selector:@selector(actionCleanup) name:NOTIFICATION_USER_LOGGED_OUT];
		[NotificationCenter addObserver:self selector:@selector(refreshTableView) name:NOTIFICATION_REFRESH_RECENTS];
	}
	return self;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewDidLoad
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewDidLoad];
    
    //[self.navigationController setNavigationBarHidden:NO];
    
    [[UINavigationBar appearance] setBackgroundImage:[[UIImage alloc] init]
                                      forBarPosition:UIBarPositionAny
                                          barMetrics:UIBarMetricsDefault];
    
    [[UINavigationBar appearance] setShadowImage:[[UIImage alloc] init]];
    
    [[UINavigationBar appearance] setBarTintColor:[CommonFunctions colorWithHexString:@"F4F5F5"]];
    
    [[UINavigationBar appearance] setTranslucent:NO];
    
//    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
//        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
//    }
//    
//    [self.view addGestureRecognizer:self.slidingViewController.panGesture];
//    
	self.title = @"Home";
    
    
    
    NSDictionary *size = [NSDictionary dictionaryWithObjectsAndKeys:[UIFont fontWithName:@"Poppins-Regular" size:17.0],NSFontAttributeName, nil];
    
    self.navigationController.navigationBar.titleTextAttributes = size;
    
   // [self.navigationController.navigationBar setTitleTextAttributes:
   //  @{NSForegroundColorAttributeName:[UIColor lightGrayColor]}];
    
//      UIBarButtonItem *btnNew = [[UIBarButtonItem alloc] initWithImage:[[UIImage imageNamed:@"search_icon.png"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] style:UIBarButtonItemStylePlain target:self action:@selector(showhideSearchBar)];
    
    //vinay here-
     UIBarButtonItem *btnNew = [[UIBarButtonItem alloc] initWithImage:[[UIImage imageNamed:@"reminders_icon.png"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] style:UIBarButtonItemStylePlain target:self action:@selector(addTaskAction)];
    
     UIBarButtonItem *btnCompose = [[UIBarButtonItem alloc] initWithImage:[[UIImage imageNamed:@"grey_chat_icon.png"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] style:UIBarButtonItemStylePlain target:self action:@selector(actionCompose)];
    
    
    
	//---------------------------------------------------------------------------------------------------------------------------------------------
	  [self.navigationItem setRightBarButtonItems:[NSArray arrayWithObjects: btnNew,btnCompose, nil]];
    
   // self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAdd target:self
                                                                                //action:@selector(actionGroups)];
    
    
   // UIBarButtonItem *btnAdd = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAdd target:self
                                                                            //action:@selector(actionGroups)];
    
    UIBarButtonItem *btnAdd = [[UIBarButtonItem alloc] initWithImage:[[UIImage imageNamed:@"group_icon.png"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] style:UIBarButtonItemStylePlain target:self action:@selector(actionGroups)];
    
    UIBarButtonItem *btnMenu = [[UIBarButtonItem alloc] initWithImage:[[UIImage imageNamed:@"menu_icon.png"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] style:UIBarButtonItemStylePlain target:self action:@selector(menuclick)];
    
   // UIBarButtonItem *btnMenu = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemReply target:self action:@selector(refresh)];
    
    [self.navigationItem setLeftBarButtonItems:[NSArray arrayWithObjects: btnMenu,btnAdd, nil]];
    
//     self.peopleView = [[PeopleView alloc] initWithNibName:@"PeopleView" bundle:nil];
//    
//    	self.tabBarController = [[UITabBarController alloc] init];
//    
//        NavigationController *navController2 = [[NavigationController alloc] initWithRootViewController:self.peopleView];
//    
//    
//    	self.tabBarController.viewControllers = @[self.navigationController.presentedViewController,navController2];
//    
//    	self.tabBarController.tabBar.translucent = NO;
//    
//    	self.tabBarController.selectedIndex = DEFAULT_TAB;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self.tableView registerNib:[UINib nibWithNibName:@"ChatsCell" bundle:nil] forCellReuseIdentifier:@"ChatsCell"];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	self.tableView.tableFooterView = [[UIView alloc] init];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self loadRecents];
    
    
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, _tableView.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    _tableView.tableHeaderView = searchBar;
    
  //  [self presentViewController:self.tabBarController animated:YES completion:nil];
    
    [self showhideSearchBar];
}

-(void)viewWillAppear:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:NO];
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
                                        
                                        UIViewController *newTopViewController = [[UIStoryboard storyboardWithName:@"Main" bundle:nil] instantiateViewControllerWithIdentifier:@"EOB1VC"];
                                        [self.navigationController setNavigationBarHidden:YES];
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


//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewDidAppear:(BOOL)animated
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewDidAppear:animated];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if ([FUser currentId] != nil)
	{
		if ([FUser isOnboardOk])
		{
			
		}
		else OnboardUser(self);
	}
    else LoginUser(self);
//    {
//        LoginEmailView *loginEmailView = [[LoginEmailView alloc] init];
//        loginEmailView.delegate = self;
//        [self presentViewController:loginEmailView animated:YES completion:nil];
//    }
    
    
        
}

#pragma mark - Realm methods

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)loadRecents
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	NSString *text = searchBar.text;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	NSPredicate *predicate = [NSPredicate predicateWithFormat:@"isArchived == NO AND isDeleted == NO AND description CONTAINS[c] %@", text];
	dbrecents = [[DBRecent objectsWithPredicate:predicate] sortedResultsUsingProperty:FRECENT_LASTMESSAGEDATE ascending:NO];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self refreshTableView];
}
//---------------------
-(void)menuclick
{
  //  [self.navigationController popToRootViewControllerAnimated:YES];
    
    
    //DashboardViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
    
//    NavigationController *navController1 = [[NavigationController alloc] initWithRootViewController:DealDetailVC];
    
//    UINavigationController *navigationController = (UINavigationController *)[UIApplication.sharedApplication.keyWindow rootViewController];
//    
 //   [navController1 initWithRootViewController:DealDetailVC];
    
//     [mainWindow setRootViewController:navController1];
    
    // [self.slidingViewController setUnderRightViewController:navController1];
    
    
    
    
//    UIStoryboard *storyboard = [UIStoryboard storyboardWithName:@"Main" bundle: nil];
//    
//    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
//    
//    if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"])
//    {
//
//        EmpyDashboardViewController *DealDetailVC1= [storyboard instantiateViewControllerWithIdentifier:@"EmpyDashboardVC"];
//    
//        [self.navigationController pushViewController:DealDetailVC1 animated:YES];
//    }
//    else
//    {
//        DashboardViewController *DealDetailVC1= [storyboard instantiateViewControllerWithIdentifier:@"homeVC"];
//        
//        [self.navigationController pushViewController:DealDetailVC1 animated:YES];
//
//    }

   //  [self.slidingViewController anchorTopViewTo:DealDetailVC1];
    
     [[NSNotificationCenter defaultCenter] postNotificationName:@"loadMenuback" object:nil];
    
     [self dismissViewControllerAnimated:NO completion:nil];
    
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)archiveRecent:(DBRecent *)dbrecent
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	RLMRealm *realm = [RLMRealm defaultRealm];
	[realm beginWriteTransaction];
	dbrecent.isArchived = YES;
	[realm commitWriteTransaction];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)deleteRecent:(DBRecent *)dbrecent
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	RLMRealm *realm = [RLMRealm defaultRealm];
	[realm beginWriteTransaction];
	dbrecent.isDeleted = YES;
	[realm commitWriteTransaction];
}

#pragma mark - Refresh methods

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)refreshTableView
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    //vinay here-
    if ([dbrecents count]>0)
    {
            [self.tableView setHidden:NO];
            [self.tableView reloadData];
    } else {
            [self.tableView setHidden:YES];
    }
    

	[self refreshTabCounter];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)refreshTabCounter
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	NSInteger total = 0;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	for (DBRecent *dbrecent in dbrecents)
		total += dbrecent.counter;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	UITabBarItem *item = self.tabBarController.tabBar.items[0];
	item.badgeValue = (total != 0) ? [NSString stringWithFormat:@"%ld", (long) total] : nil;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	UIUserNotificationSettings *currentUserNotificationSettings = [[UIApplication sharedApplication] currentUserNotificationSettings];
	if (currentUserNotificationSettings.types & UIUserNotificationTypeBadge)
		[UIApplication sharedApplication].applicationIconBadgeNumber = total;
}

#pragma mark - User actions

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionChat:(NSDictionary *)dictionary
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	ChatView *chatView = [[ChatView alloc] initWith:dictionary];
	chatView.hidesBottomBarWhenPushed = YES;
	[self.navigationController pushViewController:chatView animated:YES];
}

- (void)actionNew
{
    PeopleView *groupView = [[PeopleView alloc] initWithNibName:@"PeopleView" bundle:nil];
    
    NavigationController *navController4 = [[NavigationController alloc] initWithRootViewController:groupView];
    
    [self presentViewController:navController4 animated:YES completion:nil];

}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionCompose
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:nil preferredStyle:UIAlertControllerStyleActionSheet];

	UIAlertAction *action1 = [UIAlertAction actionWithTitle:@"New Chat" style:UIAlertActionStyleDefault
													handler:^(UIAlertAction *action) { [self actionSelectSingle]; }];
	UIAlertAction *action2 = [UIAlertAction actionWithTitle:@"Broadcast" style:UIAlertActionStyleDefault
													handler:^(UIAlertAction *action) { [self actionSelectMultiple]; }];
	UIAlertAction *action3 = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil];

	[alert addAction:action1]; [alert addAction:action2]; [alert addAction:action3];
	[self presentViewController:alert animated:YES completion:nil];
}

- (void)actionGroups
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    GroupsView *groupView = [[GroupsView alloc] initWithNibName:@"GroupsView" bundle:nil];
   
    NavigationController *navController4 = [[NavigationController alloc] initWithRootViewController:groupView];
   
    [self presentViewController:navController4 animated:YES completion:nil];

}
//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionSelectSingle
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	SelectSingleView *selectSingleView = [[SelectSingleView alloc] init];
	selectSingleView.delegate = self;
	NavigationController *navController = [[NavigationController alloc] initWithRootViewController:selectSingleView];
	[self presentViewController:navController animated:YES completion:nil];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionSelectMultiple
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	SelectMultipleView *selectMultipleView = [[SelectMultipleView alloc] init];
	selectMultipleView.delegate = self;
	NavigationController *navController = [[NavigationController alloc] initWithRootViewController:selectMultipleView];
	[self presentViewController:navController animated:YES completion:nil];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionArchive:(NSInteger)index
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	DBRecent *dbrecent = dbrecents[index];
	NSString *recentId = dbrecent.objectId;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self archiveRecent:dbrecent];
	[self refreshTabCounter];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self.tableView deleteRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:index inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self performSelector:@selector(delayedArchive:) withObject:recentId afterDelay:0.25];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)delayedArchive:(NSString *)recentId
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self.tableView reloadData];
	[Recent archiveItem:recentId];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionDelete:(NSInteger)index
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	DBRecent *dbrecent = dbrecents[index];
	NSString *recentId = dbrecent.objectId;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self deleteRecent:dbrecent];
	[self refreshTabCounter];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self.tableView deleteRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:index inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self performSelector:@selector(delayedDelete:) withObject:recentId afterDelay:0.25];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)delayedDelete:(NSString *)recentId
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self.tableView reloadData];
	[Recent deleteItem:recentId];
}

#pragma mark - SelectSingleDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)didSelectSingleUser:(DBUser *)dbuser2
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	NSDictionary *dictionary = StartPrivateChat(dbuser2);
	[self actionChat:dictionary];
}

#pragma mark - SelectMultipleDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)didSelectMultipleUsers:(NSArray *)userIds
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	NSDictionary *dictionary = StartMultipleChat(userIds);
	[self actionChat:dictionary];
}

#pragma mark - Cleanup methods

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionCleanup
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self refreshTableView];
}

#pragma mark - UIScrollViewDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self.view endEditing:YES];
}

#pragma mark - Table view data source

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return 1;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return [dbrecents count];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	ChatsCell *cell = [tableView dequeueReusableCellWithIdentifier:@"ChatsCell" forIndexPath:indexPath];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	cell.leftUtilityButtons = nil;
	cell.rightUtilityButtons = [self rightButtons];
	cell.delegate = self;
	cell.tag = indexPath.row;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[cell bindData:dbrecents[indexPath.row]];
	[cell loadImage:dbrecents[indexPath.row] TableView:tableView IndexPath:indexPath];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	return cell;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSArray *)rightButtons
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	NSMutableArray *rightUtilityButtons = [NSMutableArray new];
	//[rightUtilityButtons sw_addUtilityButtonWithColor:HEXCOLOR(0x3E70A7FF) title:@"Archive"];
	[rightUtilityButtons sw_addUtilityButtonWithColor:[UIColor redColor] title:@"Delete"];
	return rightUtilityButtons;
}

#pragma mark - SWTableViewCellDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)swipeableTableViewCell:(SWTableViewCell *)cell didTriggerRightUtilityButtonWithIndex:(NSInteger)index
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[cell hideUtilityButtonsAnimated:YES];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if (index == 0) [self actionArchive:cell.tag];
	if (index == 1) [self actionDelete:cell.tag];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)swipeableTableViewCell:(SWTableViewCell *)cell scrollingToState:(SWCellState)state
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if (state == kCellStateRight) lastCell = cell;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (BOOL)swipeableTableViewCellShouldHideUtilityButtonsOnSwipe:(SWTableViewCell *)cell
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return YES;
    
    
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (BOOL)swipeableTableViewCell:(SWTableViewCell *)cell canSwipeToState:(SWCellState)state
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return YES;
}

#pragma mark - Table view delegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[tableView deselectRowAtIndexPath:indexPath animated:YES];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if ((lastCell == nil) || [lastCell isUtilityButtonsHidden])
	{
		DBRecent *dbrecent = dbrecents[indexPath.row];
		NSDictionary *dictionary = RestartRecentChat(dbrecent);
		[self actionChat:dictionary];
	}
	else [lastCell hideUtilityButtonsAnimated:YES];
}

#pragma mark - UISearchBarDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self loadRecents];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar_
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[searchBar setShowsCancelButton:YES animated:YES];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)searchBarTextDidEndEditing:(UISearchBar *)searchBar_
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[searchBar setShowsCancelButton:NO animated:YES];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar_
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	searchBar.text = @"";
	[searchBar resignFirstResponder];
	[self loadRecents];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar_
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[searchBar resignFirstResponder];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)didLoginUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    UserLoggedIn(LOGIN_EMAIL);
        
        [self loadRecents];
   
}
-(IBAction)ChatBtnTapper:(id)sender
{
   [self dismissViewControllerAnimated:NO completion:nil];
}
//vinay here-
-(void)addTaskAction
{
    
    NSUserDefaults *defaults  =[NSUserDefaults standardUserDefaults];
    [defaults setObject:@"isFromChat" forKey:@"isFromChat"];
    
     UIViewController *newTopViewController = [[UIStoryboard storyboardWithName:@"Main" bundle:nil] instantiateViewControllerWithIdentifier:@"UserTaskVC"];
//    UserTaskViewController *UserTaskVC =[[UserTaskViewController alloc]init];
    NavigationController *navController = [[NavigationController alloc] initWithRootViewController:newTopViewController];
    
    [self presentViewController:navController animated:YES completion:nil];
}

-(void)showhideSearchBar
{
    
    if(_tableView.contentOffset.y == _tableView.tableHeaderView.frame.size.height)
    {
        [_tableView setContentOffset:CGPointMake(0, 0) animated:YES];
        [searchBar endEditing:NO];
    }
    else
    {
        [_tableView setContentOffset:CGPointMake(10.0, _tableView.tableHeaderView.frame.size.height) animated:YES];
        
        [searchBar resignFirstResponder];
    }
    
    [_tableView layoutIfNeeded];
    
}

@end

