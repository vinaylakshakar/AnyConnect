

#import "OpenJobsListViewController.h"
#import "OpenJobTableViewCell.h"
#import "JobDetailViewController.h"
#import "ApplicantListingViewController.h"
#import "JobAPI.h"
#import "InitialSlidingViewController.h"
#import "EmpyRatingViewController.h"

@interface OpenJobsListViewController ()
{
    NSMutableArray *dataArray,*filteredJobBind;
    NSArray *filterdJobArray,*searchJobArray;
    
    UISegmentedControl *closeButton ,*cancelButton;
    NSString *pickerVal;
    BOOL isSearching;
}
@end

@implementation OpenJobsListViewController
NSMutableArray *jobsData;


- (void)viewDidLoad {
    [super viewDidLoad];
   
    //[ProgressHUD show:nil Interaction:NO];
    
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, tblView.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    tblView.tableHeaderView = searchBar;

    dataArray = [[NSMutableArray alloc] init];
    [dataArray addObject: @"Open Jobs"];
    [dataArray addObject: @"Current Jobs"];
    [dataArray addObject: @"Completed Jobs"];
    
    //vinay here-
    //[self loadDataFromServer];
}

-(void)viewWillAppear:(BOOL)animated
{
  navTitle.text = @"Open Jobs";
  [self loadDataFromServer];
}

-(void)loadDataFromServer
{
    //vinay here-
    [ProgressHUD show:nil Interaction:NO];
    
    [[JobAPI sharedJobAPI] makeListJobRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
          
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
                            
                            jobsData = dic[@"jobs"];
                            
                            pickerVal=@"Open Jobs";
                            
                            [self filterJobs];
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
    
    static NSString *AutoCompleteRowIdentifier = @"OpenTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[OpenJobTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    //vinay here-
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    NSDictionary *dicData = [filteredJobBind objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = dicData[@"title"];
    cell.lblJobAddress.text = [NSString stringWithFormat:@"%@ %@, %@, %@",dicData[@"address"],dicData[@"city"],dicData[@"state"],dicData[@"country"]];
    
    
   // cell.lblJobDesc.text = dicData[@"desc"];
    
    NSString *myNewLineStr = @"\n";
    
    NSString *myLabelText = [dicData[@"desc"] stringByReplacingOccurrencesOfString:@"\\n" withString:myNewLineStr];
    
    cell.lblJobTextDesc.text  = myLabelText;
    
    cell.lblJobExpDate.text =[NSString stringWithFormat:@"Expiry Date: %@",dicData[@"expirydate"]];
    
    cell.btnApply.tag = indexPath.row + 1;
    //vinay here-
    if (![[dicData valueForKey:@"status"] isEqualToString:@"completed"]) {
        [cell.rateApplicantBtn setHidden:YES];
        [cell.ratingView setHidden:YES];
        
    }else
    {
        [cell.rateApplicantBtn setHidden:NO];
        
        
        if ([[dicData valueForKey:@"rating"] isEqualToString:@""]) {
            [cell.ratingView setHidden:YES];
        }else
        {
            
            [cell.ratingView setHidden:NO];
            [cell.rateApplicantBtn setHidden:YES];
            
            if ([[dicData valueForKey:@"rating"] integerValue]>=1) {
                [cell.firstRatingBtn setSelected:YES];
                cell.firstRatingBtn.tag = indexPath.row;
            }else
            {
                
                 [cell.firstRatingBtn setSelected:NO];
            }
            if ([[dicData valueForKey:@"rating"] integerValue]>=2) {
                [cell.secondRatingBtn setSelected:YES];
                cell.secondRatingBtn.tag = indexPath.row;
            }else
            {
                
                [cell.secondRatingBtn setSelected:NO];
            }
            if ([[dicData valueForKey:@"rating"] integerValue]>=3) {
                [cell.thirdRatingBtn setSelected:YES];
                cell.thirdRatingBtn.tag = indexPath.row;
            }else
            {
                
                [cell.thirdRatingBtn setSelected:NO];
            }
            if ([[dicData valueForKey:@"rating"] integerValue]>=4) {
                [cell.fourthRatingBtn setSelected:YES];
                cell.fourthRatingBtn.tag = indexPath.row;
            }else
            {
                
                [cell.fourthRatingBtn setSelected:NO];
            }
            if ([[dicData valueForKey:@"rating"] integerValue]>=5) {
                [cell.fifthRatingBtn setSelected:YES];
                cell.fifthRatingBtn.tag = indexPath.row;
            }else
            {
                
                [cell.fifthRatingBtn setSelected:NO];
            }
            
            
        }
        
//        [cell.firstRatingBtn setSelected:YES];
//        [cell.secondRatingBtn setSelected:YES];
//        [cell.thirdRatingBtn setSelected:YES];
    }
    
    cell.rateApplicantBtn.tag = indexPath.row;
    [cell.rateApplicantBtn addTarget:self
               action:@selector(rateApplicant:)
     forControlEvents:UIControlEventTouchUpInside];
    
    if([dicData[@"status"] isEqualToString:@"completed"])
    {
        [cell.imgComplete setHidden:NO];
    }
    else
    {
         [cell.imgComplete setHidden:YES];
    }
    
    return cell;
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
        NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];
        
//      if([dictForCell[@"status"] isEqualToString:@"opened"])
//      {
//        
//        UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Complete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
//                                        {
//                                            [self ChangeJobStatus:[dictForCell objectForKey:@"jobid"] :@"completed" : indexPath];
//                                        }];
//        button.backgroundColor = [UIColor colorWithRed:28/255.0f green:185/255.0f  blue:252/255.0f  alpha:1.0];
//        
//        UITableViewRowAction *button1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Delete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
//                                         {
//                                             [self ChangeJobStatus:[dictForCell objectForKey:@"jobid"] :@"delete" :indexPath];
//                                         }];
//        return @[button1,button];
//      }
//      else
      //vinay here-
      if([dictForCell[@"status"] isEqualToString:@"assigned"])
      {
          UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Complete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                          {
                                              [self ChangeJobStatus:[dictForCell objectForKey:@"jobid"] :@"completed" : indexPath];
                                          }];
          button.backgroundColor = [UIColor colorWithRed:28/255.0f green:185/255.0f  blue:252/255.0f  alpha:1.0];
          
            return @[button];

      }
      else
      {
        
          
         UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Delete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                           {
                                               [self ChangeJobStatus:[dictForCell objectForKey:@"jobid"] :@"delete" :indexPath];
                                           }];
          return @[button];

      }
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    

    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:indexPath.row];
    
    JobDetailViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"JobDetailVC"];
    
    jobdetailVC.dicJob = dictForCell;
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];
    
}
- (IBAction)backtapped:(id)sender {
    
   if(self.navigationController.viewControllers.count>5)
   {
        InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
    
       [self.navigationController pushViewController:DealDetailVC animated:YES];
   
   }
   else
   {
       [self.navigationController popViewControllerAnimated:YES];
   }
}
- (IBAction)ApplicantsTappped:(id)sender {
    
    UIButton *btn = (UIButton *)sender;
    
    jobID =  [[filteredJobBind objectAtIndex:btn.tag-1] objectForKey:@"jobid"];
    
    ApplicantListingViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplicantListingVC"];
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];

}
//vinay here-
-(void)rateApplicant:(UIButton*)sender
{
    
    NSDictionary *dictForCell =  [filteredJobBind objectAtIndex:sender.tag];
    EmpyRatingViewController *EmpyRatingView = [self.storyboard instantiateViewControllerWithIdentifier:@"EmpyRatingViewController"];
    EmpyRatingView.dicJob = dictForCell;
    
    [self.navigationController pushViewController:EmpyRatingView animated:YES];

    
}

-(IBAction)btnDropdownSelect:(id)sender
{
    
        [searchBar endEditing:YES];
    
    // selVal = [dataArray objectAtIndex:setRecnt];
   popOverForDataPicker = [[UIViewController alloc]init];
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDataPicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDataPicker setBackgroundColor:[UIColor whiteColor]];
    
    pckView = [[UIPickerView alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 250)];
    [pckView setDataSource: self];
    [pckView setDelegate: self];
    
   
    
    if(![pickerVal isEqualToString:@""])
    {
         if([pickerVal isEqualToString:@"Completed Jobs"])
        {
             [pckView selectRow:2 inComponent:0 animated:YES];
        }
        else if([pickerVal isEqualToString:@"Current Jobs"])
        {
            [pckView selectRow:1 inComponent:0 animated:YES];
        }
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
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, yaxis+10, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(ChoosePicker:) forControlEvents:UIControlEventValueChanged];
    [popOverForDataPicker.view addSubview:closeButton];
    
    cancelButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancelButton.momentary = YES;
    cancelButton.frame = CGRectMake(10, yaxis+10, 50.0f, 30.0f);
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
    
    navTitle.text = pickerVal;
    
    [self filterJobs];
}
-(void)dismissActionSheet:(id)sender
{
    pickerVal=@"Open Jobs";
    
    [self filterJobs];
    
    [popOverForDataPicker dismissSemiModalView];
}
-(void)filterJobs
{
    NSString *prediateval ;
    
    if([pickerVal isEqualToString:@"Open Jobs"])
    {
        prediateval = @"opened";
    }
    else if([pickerVal isEqualToString:@"Completed Jobs"])
    {
        prediateval = @"completed";
    }
    else if([pickerVal isEqualToString:@"Current Jobs"])
    {
        prediateval = @"assigned";
    }
    else
    {
        prediateval = @"opened";
    }
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"status == %@",prediateval]; // if you need case sensitive search avoid '[c]' in the predicate
    
    filterdJobArray = [jobsData filteredArrayUsingPredicate:predicate];
    
    filteredJobBind = [filterdJobArray mutableCopy];
    
    //vinay here-
    if (filteredJobBind.count==0) {
        [tblView setHidden:YES];
    }
    else{
        [tblView setHidden:NO];
    }
    
    [tblView reloadData];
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
        
        pickerVal=@"Open Jobs";
        
        [self filterJobs];
    }
    
    [tblView layoutIfNeeded];
    
   
    
}
- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    isSearching = YES;
    
    navTitle.text = @"All Jobs";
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
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"title CONTAINS[cd] %@ OR keyword CONTAINS[cd] %@ ",searchtext,searchtext];
    
        searchJobArray = [jobsData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [searchJobArray mutableCopy];
        
         [tblView reloadData];
    }
    else
    {
         pickerVal=@"Open Jobs";
        
         navTitle.text = @"Open Jobs";
        
         [self filterJobs];
    }
    
    
   
}
#pragma like offers
-(void)ChangeJobStatus:(NSString *)jobid :(NSString *)status :(NSIndexPath *)idpath
{
    //vinay here-
    [ProgressHUD show:nil Interaction:NO];
    
        [[JobAPI sharedJobAPI] ChangeJobStatus :jobid :status completion:^(NSString *result, NSError *err) {
            
            if (!err && result)
            {
                [self loadDataFromServer];
               // [tblView reloadData];
            }
        }];
    
    [filteredJobBind removeObjectAtIndex:idpath.row];
    
     [tblView reloadData];
    
    //[tblView deleteRowsAtIndexPaths:@[idpath] withRowAnimation:UITableViewRowAnimationLeft];
}

@end
