//
// Copyright (c) 2016 Related Code - http://relatedcode.com
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
// THE SOFTWARE.

#import "StatusView.h"
#import "CustomStatusView.h"
#import "NavigationController.h"

//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface StatusView()
{
	RLMResults *dbuserstatuses;
}

@property (strong, nonatomic) IBOutlet UITableViewCell *cellStatus;
@property (strong, nonatomic) IBOutlet UITableViewCell *cellClear;

@end
//-------------------------------------------------------------------------------------------------------------------------------------------------

@implementation StatusView

@synthesize cellStatus, cellClear;

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewDidLoad
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewDidLoad];
	self.title = @"Status";
    
    NSDictionary *size = [NSDictionary dictionaryWithObjectsAndKeys:[UIFont fontWithName:@"Poppins-Regular" size:17],NSFontAttributeName, nil];
    
    self.navigationController.navigationBar.titleTextAttributes = size;

	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self loadStatuses];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewWillAppear:(BOOL)animated
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewWillAppear:animated];
	[self loadUser];
}

#pragma mark - Backend actions

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)loadStatuses
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	dbuserstatuses = [[DBUserStatus allObjects] sortedResultsUsingProperty:FUSERSTATUS_CREATEDAT ascending:YES];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self.tableView reloadData];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)loadUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{

    cellStatus.textLabel.text = [FUser status];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)saveUser:(NSString *)status
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	cellStatus.textLabel.text = status;
    
	[self.tableView reloadRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:0 inSection:0]] withRowAnimation:UITableViewRowAnimationNone];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	FUser *user = [FUser currentUser];
    
	user[FUSER_STATUS] = status;
	
    [ProgressHUD show:nil Interaction:NO];
    
    [user saveInBackground:^(NSError *error)
	{
		if (error != nil)
        {
            [ProgressHUD showError:@"Network error."];
        }
        else
        {
            [ProgressHUD dismiss];
        }
	}];
}

#pragma mark - Table view data source

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return ([dbuserstatuses count] == 0) ? 1 : 3;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if (section == 0) return 1;
	if (section == 1) return [dbuserstatuses count];
	if (section == 2) return 1;
	return 0;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if (section == 0) return @"Your current status is";
	if (section == 1) return @"Select your new status";
	return nil;
}

//vinay here-
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
   
    
    UIView *headerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.frame.size.width, 30)];
    UILabel *myLabel = [[UILabel alloc] init];
    
    myLabel.frame = CGRectMake(10, 0, tableView.frame.size.width, 30);
    
    myLabel.font = [UIFont fontWithName:@"poppins-SemiBold" size:12];
    myLabel.textColor = [UIColor colorWithRed:0.17 green:0.73 blue:0.98 alpha:1.0];

    myLabel.text = [self tableView:tableView titleForHeaderInSection:section];
    
    
    [headerView addSubview:myLabel];
    return headerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 30;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if ((indexPath.section == 0) && (indexPath.row == 0)) return cellStatus;
	if (indexPath.section == 1)
	{
		return [self tableView:tableView cellForRowAtIndexPath1:indexPath];
	}
	if ((indexPath.section == 2) && (indexPath.row == 0)) return cellClear;
	return nil;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath1:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell"];
	if (cell == nil) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"cell"];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	DBUserStatus *dbuserstatus = dbuserstatuses[indexPath.row];
	cell.textLabel.text = dbuserstatus.name;
    cell.textLabel.font =[UIFont fontWithName:@"Poppins-Regular" size:16];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	return cell;
}

#pragma mark - Table view delegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[tableView deselectRowAtIndexPath:indexPath animated:YES];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if (indexPath.section == 0)
	{
		CustomStatusView *customStatusView = [[CustomStatusView alloc] init];
		NavigationController *navController = [[NavigationController alloc] initWithRootViewController:customStatusView];
		[self presentViewController:navController animated:YES completion:nil];
	}
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if (indexPath.section == 1)
	{
		DBUserStatus *dbuserstatus = dbuserstatuses[indexPath.row];
		[self saveUser:dbuserstatus.name];
	}
	//---------------------------------------------------------------------------------------------------------------------------------------------
	if (indexPath.section == 2)
	{
		[self saveUser:@""];
	}
}

@end

