

#import "ChooseServicesViewController.h"
#import "RegisterAPI.h"
#import "ApplicantTableViewCell.h"
#import "DashboardViewController.h"

@interface ChooseServicesViewController ()
{
    NSMutableArray *jobsempData;
}
@end

@implementation ChooseServicesViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self loadServicesFromDatabase];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


- (IBAction)revealMenu:(id)sender
{
    [self.slidingViewController anchorTopViewTo:ECRight];
}


#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return jobsempData.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    ApplicantTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"ServiceCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[ApplicantTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    NSDictionary *dicData = [jobsempData objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = dicData[@"category_name"];
    
    NSURL *url = [NSURL URLWithString:[dicData[@"category_image"] stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLFragmentAllowedCharacterSet]]];

    cell.imgApplicant.imageURL = url;
    
    
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    NSDictionary *dictForCell =  [jobsempData objectAtIndex:indexPath.row];
    
    cat_id = dictForCell[@"category_id"];
    
    DashboardViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"homeVC"];
    
    [self.navigationController pushViewController:DealDetailVC animated:YES];
    
}
-(void)loadServicesFromDatabase
{
    [ProgressHUD show:nil Interaction:NO];;;
    
    [[RegisterAPI sharedRegisterAPI] makeServicesRequest:^(NSString *result, NSError *err) {
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    dic = dic[@"data"];
                    
                    if (dic)
                    {
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            jobsempData = [[NSMutableArray alloc] init];
                            
                            jobsempData = dic[@"categories"];
                            
                            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                            [userDefaults setObject:dic[@"categories"] forKey:@"categories"];
                            [userDefaults synchronize];

                            
                            [tblServices reloadData];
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
@end
