

#import "ApplyJob3ViewController.h"
#import "ApplyJobAPI.h"
#import "InitialSlidingViewController.h"
#import "ApplicantTableViewCell.h"

@interface ApplyJob3ViewController ()

@end

@implementation ApplyJob3ViewController
NSMutableArray *arrayOfJobRefs;
int nextjobcnt,tblRefs;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    arrayOfJobRefs = [[NSMutableArray alloc]init];

    [btnNext setHidden:true];
    
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Done" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    txtPhoneNo.inputAccessoryView = numberToolbar;
    
    heightContrant.constant = 20;
    [vwRef setHidden:YES];
    
    
    [CommonFunctions AssignFloatingText :txtFName :@"First name"];
    [CommonFunctions AssignFloatingText :txtLName :@"Last name"];
    [CommonFunctions AssignFloatingText :txtPhoneNo :@"Phone number / Email address"];
    [CommonFunctions AssignFloatingText :txtDesignation :@"Designation"];
    
}
-(void)doneWithNumberPad{
    [txtPhoneNo resignFirstResponder];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#define ACCEPTABLE_CHARACTERS @" ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string  {
    
    if (textField!=txtPhoneNo)
    {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:ACCEPTABLE_CHARACTERS] invertedSet];
        
        NSString *filtered = [[string componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];
        
        return [string isEqualToString:filtered];
    }
    
    return YES;

}

-(void)animateTextField:(UITextField*)textField up:(BOOL)up
{
    const int movementDistance = -(textField.frame.origin.y-170); // tweak as needed
    const float movementDuration = 0.3f; // tweak as needed
    
    int movement = (up ? movementDistance : -movementDistance);
    
    [UIView beginAnimations: @"animateTextField" context: nil];
    [UIView setAnimationBeginsFromCurrentState: YES];
    [UIView setAnimationDuration: movementDuration];
    self.view.frame = CGRectOffset(self.view.frame, 0, movement);
    [UIView commitAnimations];
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    return [textField resignFirstResponder];
}

-(void)textFieldDidBeginEditing:(UITextField *)textField
{
    [self animateTextField:textField up:YES];
}

- (void)textFieldDidEndEditing:(UITextField *)textField
{
    [self animateTextField:textField up:NO];
}

-(IBAction)AddJobRefs:(id)sender
{
    if (![txtFName.text isEqualToString:@""] && ![txtPhoneNo.text isEqualToString:@""] && ![txtDesignation.text isEqualToString:@""] && ![txtLName.text isEqualToString:@""])
    {
        
        [arrayOfJobRefs addObject:[NSString stringWithFormat:@"%@|%@|%@|%@",txtFName.text,txtLName.text,txtDesignation.text,txtPhoneNo.text]];
        
        txtFName.text = @"";
        txtLName.text = @"";
        txtDesignation.text = @"";
        txtPhoneNo.text = @"";
        
        [self.view endEditing:true];
        
        nextjobcnt = [arrayOfJobRefs count]-1;
        
        if(nextjobcnt >0)
        {
            [btnNext setHidden:false];
        }
        else
        {
            [btnNext setHidden:true];
        }
        
        if (nextjobcnt == [arrayOfJobRefs count]-1) {
            [btnPre setHidden:true];
        }
        else{
            [btnPre setHidden:false];
        }

         // [self bindrefview];
        
        [tblRefs reloadData];
    }
}
-(void)bindrefview
{
    lblName.text = [NSString stringWithFormat:@"%@ %@",[[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][0],[[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][1]];
    
    lblDesignation.text = [[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][2];
    
    lblPhoneNo.text = [[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][3];
    
    heightContrant.constant = 129;
   
}
-(IBAction)NextRefs:(id)sender
{
    lblName.text = [NSString stringWithFormat:@"%@ %@",[[arrayOfJobRefs objectAtIndex:nextjobcnt-1] componentsSeparatedByString:@"|"][0],[[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][1]];
    
    lblDesignation.text = [[arrayOfJobRefs objectAtIndex:nextjobcnt-1]componentsSeparatedByString:@"|"][2];
    
    lblPhoneNo.text = [[arrayOfJobRefs objectAtIndex:nextjobcnt-1]componentsSeparatedByString:@"|"][3];
    
    nextjobcnt = nextjobcnt-1;
    
    if(nextjobcnt >0)
    {
        [btnNext setHidden:false];
    }
    else
    {
        [btnNext setHidden:true];
    }
    if (nextjobcnt == [arrayOfJobRefs count]-1) {
        [btnPre setHidden:true];
    }
    else{
        [btnPre setHidden:false];
    }

    
}
-(IBAction)PreRefs:(id)sender
{
    lblName.text = [[arrayOfJobRefs objectAtIndex:nextjobcnt]componentsSeparatedByString:@"|"][0];
    
    lblDesignation.text = [[arrayOfJobRefs objectAtIndex:nextjobcnt]componentsSeparatedByString:@"|"][1];
    
    lblPhoneNo.text = [[arrayOfJobRefs objectAtIndex:nextjobcnt]componentsSeparatedByString:@"|"][2];
    
    nextjobcnt = nextjobcnt+1;
    
    if (nextjobcnt == [arrayOfJobRefs count]) {
        [btnPre setHidden:true];
    }
    else{
        [btnPre setHidden:false];
    }
    if(nextjobcnt >0)
    {
        [btnNext setHidden:false];
        
    }
    else
    {
        [btnNext setHidden:true];
    }
    
}

-(IBAction)ApplyJobStep2:(id)sender
{
    if ([self validateForm])
    {
        ///issue to apply
//        if([arrayOfJobRefs count]>0)
        {
        
            [ProgressHUD show:nil Interaction:NO];
          
            [self makeApplyJob3Request:jobID :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :arrayOfJobRefs completion:^(NSString *result, NSError *err) {
                
                if (!err && result)
                {
                    [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        if ([dic[@"status"] integerValue] == 1)
                        {
                             [CommonFunctions AlertWithMsg:@"Applied to job successfully."];
                            
                            dispatch_async(dispatch_get_main_queue(), ^{
                                InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                                
                                DealDetailVC.screenname =@"EmpyDashboardVC";
                                
                                [self.navigationController pushViewController:DealDetailVC animated:YES];
                            });
                           
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                }
                else
                {
                     [ProgressHUD dismiss];
                }
                
                
            }];
        }
//        else
//        {
            // Rajat fix // need to ask customer what has been fixed.
            
//            dispatch_async(dispatch_get_main_queue(), ^{
//
//                 [CommonFunctions AlertWithMsg:@"Your application for the project has been submitted."];
//
//                InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
//
//                DealDetailVC.screenname = @"EmpyDashboardVC";
//
//                [self.navigationController pushViewController:DealDetailVC animated:YES];
//            });
            
//            [CommonFunctions AlertWithMsg:@"Need to add atleast one reference."];
//
//
//        }
    }
    
}
- (BOOL)validateForm {
  //  if(arrayOfJobRefs.count==0)
  //  {
  //      [CommonFunctions AlertWithMsg:@"Please enter job references."];
  //      return false;
  //  }
    return true;
}
- (void)makeApplyJob3Request :(NSString *)jobid :(NSString *)emyid :(NSMutableArray *)JobrefData completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    
    NSString *dataforref = [JobrefData componentsJoinedByString:@","];
    
    NSString *stringData = [NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/applyjobstep3.php?jobid=%@&emyid=%@&vouch=%@",jobid,emyid,dataforref];
    
    NSString *newString = [stringData stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];

    
    NSURL *url = [NSURL URLWithString:urlString];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setHTTPMethod:@"GET"];
    
     NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompData, nil);
        
    }] resume];
    
    
   
}

#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return arrayOfJobRefs.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    ApplicantTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"JobRefTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[ApplicantTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
   // NSDictionary *dicData = [arrayOfJobRefs objectAtIndex:indexPath.row];
    
    //vinay here-
  //  cell.lblJobTitle.text =  [NSString stringWithFormat:@"%@ %@",[[arrayOfJobRefs objectAtIndex:indexPath.row] componentsSeparatedByString:@"|"][0],[[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][1]];
    
  cell.lblJobTitle.text =  [NSString stringWithFormat:@"%@ %@",[[arrayOfJobRefs objectAtIndex:indexPath.row] componentsSeparatedByString:@"|"][0],[[arrayOfJobRefs objectAtIndex:indexPath.row] componentsSeparatedByString:@"|"][1]];
    
    cell.lblJobDesc.text = [[arrayOfJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][2];
    
    cell.lblDistance.text = [[arrayOfJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][3];
    
    return cell;
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Remove" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                    {
                                       [arrayOfJobRefs removeObjectAtIndex:indexPath.row];
                                        [tblRefs reloadData];
                                    }];
    
       button.backgroundColor = [CommonFunctions colorWithHexString:@"CECECE"];
    
   
    return @[button];
    
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}



@end
