

#import "EmployeeOB2ViewController.h"
#import "EmployeeOB3ViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "RegisterAPI.h"
#import <QuartzCore/QuartzCore.h>


@interface EmployeeOB2ViewController ()
{
    UISegmentedControl *closeButton ,*cancelButton;
    NSMutableArray *autoCompleteArray;
    NSArray *autoCompleteFilterArray;
    NSMutableArray *arrayOfStats,*arrayOfTags;
    NSMutableArray *arrcats;
    NSString *pickerVal,*pickerId;
}
@end

@implementation EmployeeOB2ViewController
@synthesize colLabels;


- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadServicesFromDatabase];
    // Do any additional setup after loading the view.
    
    arrayOfStats = [[NSMutableArray alloc]init];
    
    tblTags.hidden = TRUE;
    //vinay here-
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    if ([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"]) {
        [self updateUserProfile];
    }
}

-(void)updateUserProfile
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    NSMutableDictionary *employeeProfileDict= [userDefaults valueForKey:@"employeeDict"];
    
    txtNotes.text = [employeeProfileDict valueForKey:@"achievements"];
    NSArray *arrayOfWords  = [[employeeProfileDict valueForKey:@"keywords"] componentsSeparatedByString:@","];
    [lblTitle setHidden:YES];
    
    for(int i=0;i<arrayOfWords.count;i++)
    {
        [arrayOfStats addObject:arrayOfWords[i]];
    }
    
    [self.colLabels reloadData];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    if (![textField.text isEqualToString:@""])
    {
        if(pickerId > 0)
        {
        
            //vinay here-
//            [arrayOfStats addObject:textField.text];
//
//            textField.text = @"";
//
//            tblTags.hidden = TRUE;
        }
        else
        {
            [CommonFunctions AlertWithMsg:@"Please choose category"];
        }
    }
    
    [colLabels reloadData];
    
    return [textField resignFirstResponder];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:     (NSInteger)section{
    return arrayOfStats.count;
}

//- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
//    
//    return [(NSString*)[arrayOfStats objectAtIndex:indexPath.row] sizeWithAttributes:NULL];
//}
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    
    return 1;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *) [collectionView dequeueReusableCellWithReuseIdentifier:@"keywordcell" forIndexPath:indexPath];
    
    for (UIButton *lbl in cell.contentView.subviews)
    {
        if ([lbl isKindOfClass:[UIButton class]])
        {
            [lbl removeFromSuperview];
        }
    }
    
    UIButton* btntitle = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    
    [btntitle setFrame:CGRectMake(0, 0, cell.bounds.size.width, 30)];
    
    [btntitle.titleLabel setFont:[UIFont fontWithName:@"Poppins-Regular" size:14]];
    
    [btntitle setTitle:(NSString *)[arrayOfStats objectAtIndex:indexPath.item] forState:UIControlStateNormal] ;
    
//    btntitle.backgroundColor = [UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0];
//
//    [btntitle setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    
    btntitle.layer.borderWidth = 2.0f;
    btntitle.layer.borderColor = [UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0].CGColor;
    
    btntitle.backgroundColor = [UIColor clearColor];
    
    [btntitle setTitleColor:[UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0] forState:UIControlStateNormal];
    
    btntitle.titleLabel.textAlignment = NSTextAlignmentCenter;
    
    btntitle.tag = indexPath.row;
    
    btntitle.layer.cornerRadius = 15; // this value vary as per your desire
    btntitle.clipsToBounds = YES;
    
    [btntitle addTarget:self action:@selector(buttontapped:) forControlEvents:UIControlEventTouchUpInside];
    
    [cell.contentView addSubview:btntitle];
    
   // [cell layoutIfNeeded];
    
    return cell;
}
-(IBAction)buttontapped:(id)sender
{
    if(arrayOfStats.count>0)
    {
        [arrayOfStats removeObjectAtIndex:((UIButton *)sender).tag];
        [colLabels reloadData];
    }

}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
   
    CGSize size = CGSizeMake([(NSString *)[arrayOfStats objectAtIndex:indexPath.item] length]*10, CGFLOAT_MAX);
    
    size.height= 30;
    
    return size;
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumInteritemSpacingForSectionAtIndex:(NSInteger)section {
    return 2.0;
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumLineSpacingForSectionAtIndex:(NSInteger)section {
    return 2.0;
}

-(IBAction)PushKeywordData:(id)sender
{
  
    if ([self validateForm]) {
        
//        [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
//
//
//
//        }];
       [ProgressHUD show:nil Interaction:NO];
        
        NSString *strval  = [arrayOfStats componentsJoinedByString:@", "];
        
        [[RegisterAPI sharedRegisterAPI] makeEmployeeOnboardStep2:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :strval:txtNotes.text:pickerId completion:^(NSString *result, NSError *err) {
            
            if (![NSThread isMainThread]) {
                
                dispatch_sync(dispatch_get_main_queue(), ^{
                    if (!err && result)
                    {
                        
                        SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                        
                        NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                        
                        if (dic)
                        {
                            
                            // play with dic : server response
                            if ([dic[@"status"] integerValue] == 1)
                            {
                                //vinay here-
                                if([pickerVal isEqualToString:@""] || pickerVal == nil)
                                {
                                    arrcats =  [[NSUserDefaults standardUserDefaults] objectForKey:@"categories"];
                                    pickerVal = ((NSString *) [arrcats objectAtIndex: 0][@"category_name"]);
                                    
                                }
                                
                                  NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];

                                    if ([txtNotes.text isEqualToString:@""])
                                    {
                                        [userDefaults setObject:@"no" forKey:@"CheckStepSecond"];
                                    }else
                                    {
                                        [userDefaults removeObjectForKey:@"CheckStepSecond"];
                                    }
                                    [userDefaults synchronize];

                                
                                
                                [dic setObject:pickerVal forKey:@"Service_Type"];
                                [[NSUserDefaults standardUserDefaults] setObject:dic forKey:@"Service_Provider"];
                                [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                   
                                EmployeeOB3ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"EmpOB3VC"];
                                
                                    [ProgressHUD dismiss];
                                    
                                [self.navigationController pushViewController:otpVC animated:YES];
                               }];
                            }
                            else
                            {
                                [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                            }
                        }
                    }
                    else{
                        [ProgressHUD dismiss];
                        [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                    }
                });
            }
            
        }];
    }
}
- (BOOL)validateForm {
    
    //vinay here-
//    if ([Validate isNull:txtNotes.text])
//    {
//        [CommonFunctions AlertWithMsg:@"Please enter my achievements."];
//        return false;
//    }
//    else  if ([txtNotes.text length]>50)
//    {
//        [CommonFunctions AlertWithMsg:@"Max character length is 50."];
//        return false;
//    }
//    else
    if (arrayOfStats.count==0)
    {
        [CommonFunctions AlertWithMsg:@"Please enter some keywords."];
        return false;
    }
    return true;
}
- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    return textView.text.length + (text.length - range.length) <= 50;
    
}

#pragma mark - UITableView Delegate
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return [autoCompleteFilterArray count];
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    static NSString *AutoCompleteRowIdentifier = @"tagcell";
     UITableViewCell *Cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (Cell ==nil) {
        Cell = [[UITableViewCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    }
    
    Cell.textLabel.text = [NSString stringWithFormat:@"%@",[autoCompleteFilterArray objectAtIndex:indexPath.row]];
    Cell.contentView.backgroundColor = [UIColor whiteColor];
    Cell.backgroundColor = [UIColor clearColor];
    
    UIView* separatorLineView = [[UIView alloc] initWithFrame:CGRectMake(0, 40, 320, 20)];/// change size as you need.
    separatorLineView.backgroundColor = [UIColor clearColor];// you can also put image here
    [Cell.contentView addSubview:separatorLineView];
    
    
    
    return Cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *Cell = [tableView cellForRowAtIndexPath:indexPath];
    txtKeywords.text = Cell.textLabel.text;
    txtKeywords.textColor = [UIColor blackColor];
    
    //vinay here-
                [arrayOfStats addObject:txtKeywords.text];
                txtKeywords.text = @"";
                tblTags.hidden = TRUE;
                [colLabels reloadData];
    
}
#pragma mark - UITextField Delegate
-(BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string{
    
    NSString *passcode = [textField.text stringByReplacingCharactersInRange:range withString:string];
    
   // NSLog(@"%@",passcode);
    
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:
                              @"SELF CONTAINS[c] %@",passcode];
    // NSPredicate *predicate = [NSPredicate predicateWithFormat:@"ANY SELF = %@", passcode];
    
    autoCompleteFilterArray = [arrayOfTags filteredArrayUsingPredicate:predicate];
    //NSLog(@"%@", autoCompleteFilterArray);
    
    if ([autoCompleteFilterArray count]==0) {
        tblTags.hidden = TRUE;
    }else{
        tblTags.hidden = FALSE;
    }
    
    [tblTags reloadData];
    
    
    return TRUE;
    
}
-(IBAction)ChooseCategory:(id)sender
{
    [self.view endEditing:YES];
    if (arrayOfStats.count>0)
    {
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Selecting the second Category will remove the previous ones."
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
//                                        [arrayOfStats removeAllObjects];
//                                        [colLabels reloadData];
                                        [self chooseCategory];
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
    } else
    {
        [self chooseCategory];
    }
    
    
    
    
}

-(void)chooseCategory
{
    
    arrcats =  [[NSUserDefaults standardUserDefaults] objectForKey:@"categories"];
    
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckView = [[UIPickerView alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 250)];
    
    
    [pckView setDataSource: self];
    [pckView setDelegate: self];
    
    [pckView selectRow:0 inComponent:0 animated:YES];
    
    
    [viewForDatePicker addSubview:pckView];
    
    [popOverForDatePicker.view addSubview:viewForDatePicker];
    
    closeButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    closeButton.momentary = YES;
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, yaxis+10, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(ChoosePicker:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:closeButton];
    
    cancelButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancelButton.momentary = YES;
    cancelButton.frame = CGRectMake(10, yaxis+10, 50.0f, 30.0f);
    cancelButton.tintColor = [UIColor blackColor];
    [cancelButton addTarget:self action:@selector(dismissActionSheet:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:cancelButton];
    
    [self presentSemiViewController:popOverForDatePicker withOptions:@{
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
    return [arrcats count];
}

// Display each row's data.
-(NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component{
    return [arrcats objectAtIndex: row][@"category_name"];
}

// Do something with the selected row.
-(void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component{
    //  NSLog(@"You selected this: %@", [dataArray objectAtIndex: row]);
    pickerVal = ((NSString *) [arrcats objectAtIndex: row][@"category_name"]);
    pickerId = ((NSString *) [arrcats objectAtIndex: row][@"category_id"]);
    
}
-(void)ChoosePicker:(id)sender
{
    //vinay here-
    [arrayOfStats removeAllObjects];
    [colLabels reloadData];
    
    [popOverForDatePicker dismissSemiModalView];
    
    if([pickerVal isEqualToString:@""] || pickerVal == nil)
    {
        pickerVal = ((NSString *) [arrcats objectAtIndex: 0][@"category_name"]);
        pickerId = ((NSString *) [arrcats objectAtIndex: 0][@"category_id"]);
        
    }
    [btnCategory setTitle:pickerVal forState:UIControlStateNormal];
    
    [ProgressHUD show:nil Interaction:NO];
    
    [self loadtagsfromserver];
    
}
-(void)dismissActionSheet:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
}
-(void)loadtagsfromserver
{
    [[RegisterAPI sharedRegisterAPI] makeTagsRequestByCatId:pickerId completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                  //  dic = dic[@"data"];
                    
                    [ProgressHUD dismiss];
                    if (dic)
                    {
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
//                            arrayOfTags = dic[@"messages"];
                            //vinay here-
                            arrayOfTags = dic[@"msg"];
                            
                        }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to load tags, Please try again later."];
                        }
                    }
                }
            });
        }
        
    }];
    
}

-(void)loadServicesFromDatabase
{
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
                          NSMutableArray *jobsempData = [[NSMutableArray alloc] init];
                            
                            jobsempData = dic[@"categories"];
                            
                            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                            [userDefaults setObject:dic[@"categories"] forKey:@"categories"];
                            [userDefaults synchronize];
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
