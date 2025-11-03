

#import "ChooseKeywordsViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "RegisterAPI.h"

@interface ChooseKeywordsViewController ()
{
    NSMutableArray *arrayOfStats;
    //vinay here-
    NSMutableArray *arrcats,*arrayOfTags;
    UIPickerView *pckView;
    UISegmentedControl *closeButton ,*cancelButton;
    NSString *pickerVal,*pickerId;
    NSArray *autoCompleteFilterArray;
}
@end

@implementation ChooseKeywordsViewController
@synthesize colLabels;


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
     arrayOfStats = [[NSMutableArray alloc]init];
    //vinay here-
    arrcats = [[NSMutableArray alloc]init];
    [self.updateBtn.layer setCornerRadius:15.0f];
    self.updateBtn.clipsToBounds = true;
    [self loadServicesFromDatabase];
    
    pickerVal = self.categoryName;
    [btnCategory setTitle:pickerVal forState:UIControlStateNormal];
   
    NSArray *arrayOfWords  = [_addedKeywords componentsSeparatedByString:@","];

    for(int i=0;i<arrayOfWords.count;i++)
    {
        if (![arrayOfWords[i] isEqualToString:@""])
        {
            [arrayOfStats addObject:arrayOfWords[i]];
        }
  
    }
}
//vinay here-
-(void)loadServicesFromDatabase
{
    [ProgressHUD show:nil Interaction:NO];;;
    
    [[RegisterAPI sharedRegisterAPI] makeServicesRequest:^(NSString *result, NSError *err) {
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    //[ProgressHUD dismiss];
                    if (self.categoryID)
                    {
                        pickerId = self.categoryID;
                        [self loadtagsfromserver];
                    }else
                    {
                        [ProgressHUD dismiss];
                    }
                    
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    dic = dic[@"data"];
                    
                    if (dic)
                    {
                        NSLog(@"%@",dic[@"status"]);
                        
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            NSMutableArray *jobsempData = [[NSMutableArray alloc] init];
                            
                            jobsempData = dic[@"categories"];
                            
                            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                            [userDefaults setObject:dic[@"categories"] forKey:@"categories"];
                            [userDefaults synchronize];
                            
                            
//                            [tblServices reloadData];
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

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    if (![textField.text isEqualToString:@""]) {
        
//        [arrayOfStats addObject:textField.text];
//
//        textField.text = @"";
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
    
    ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *) [collectionView dequeueReusableCellWithReuseIdentifier:@"keywordeditcell" forIndexPath:indexPath];
    
    for (UIButton *lbl in cell.contentView.subviews)
    {
        if ([lbl isKindOfClass:[UIButton class]])
        {
            [lbl removeFromSuperview];
        }
    }
    
//    UIButton* title = [UIButton buttonWithType:UIButtonTypeRoundedRect];
//
//    [title setFrame:CGRectMake(0, 0, cell.bounds.size.width, 30)];
//
//    [title.titleLabel setFont:[UIFont systemFontOfSize:16]];
//
//    [title setTitle:(NSString *)[arrayOfStats objectAtIndex:indexPath.item] forState:UIControlStateNormal] ;
//
//    title.titleLabel.textAlignment = NSTextAlignmentCenter;
//
//    [title addTarget:self action:@selector(buttontapped:) forControlEvents:UIControlEventTouchUpInside];
//
//    [cell.contentView addSubview:title];
    
    UIButton* btntitle = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    
    [btntitle setFrame:CGRectMake(0, 0, cell.bounds.size.width-10, 30)];
    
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
- (IBAction)backtapped:(id)sender {
    jobkeywords  = [arrayOfStats componentsJoinedByString:@"|"];
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)chooseKeywords:(id)sender
{
    if ([btnCategory.titleLabel.text isEqualToString:@"Choose Area of Specilization"])
    {
        [CommonFunctions AlertWithMsg:@"Please Choose Area of Specilization!"];
    } else {
        jobkeywords  = [arrayOfStats componentsJoinedByString:@"|"];
        [self.navigationController popViewControllerAnimated:YES];
    }
    

    

}

-(NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView{
    return 1;
}

- (NSInteger)selectedRowInComponent:(NSInteger)component{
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
    pickerVal = ((NSString *) [arrcats objectAtIndex: row][@"category_name"]);
    pickerId = ((NSString *) [arrcats objectAtIndex: row][@"category_id"]);
    
}

#pragma mark - UITableView Delegate


-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return [autoCompleteFilterArray count];
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    static NSString *AutoCompleteRowIdentifier = @"keywordcell";
    UITableViewCell *Cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (Cell ==nil) {
        Cell = [[UITableViewCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    }
    
    Cell.textLabel.text = [NSString stringWithFormat:@"%@",[autoCompleteFilterArray objectAtIndex:indexPath.row]];
    //vinay here-
    Cell.textLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:14];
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
    NSString *keyword = txtKeywords.text;
    [arrayOfStats addObject:keyword];
    //  if (arrayOfStats.count>0){
    txtKeywords.text = @"";
    //  }
    tblKeywords.hidden = TRUE;
    [colLabels reloadData];
    
    
    //    [lblKeyword setTextColor:[UIColor blackColor]];
    //
    //    [lblKeyword setFont:[UIFont systemFontOfSize:15.0]];
    //
    //    UITableViewCell *Cell = [tableView cellForRowAtIndexPath:indexPath];
    //
    //    if([lblKeyword.text isEqualToString:@"eg. marketing, Snapchat, infuencer etc"])
    //    {
    //        lblKeyword.text = [NSString stringWithFormat:
    //                           @"%@",Cell.textLabel.text];
    //    }
    //    else
    //    {
    //        lblKeyword.text = [NSString stringWithFormat:
    //                           @"%@, %@",lblKeyword.text,Cell.textLabel.text];
    //    }
    //
    //    txtKeyword.text = @"";
    //    tblKeywords.hidden = TRUE;
    //     [tblKeywords reloadData];
}

#pragma mark - UITextField Delegate
-(BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string{
    
    if(textField == txtKeywords)
    {
        //[scrlView setContentOffset:CGPointMake(0, 200) animated:YES];
        
        NSPredicate *predicate = [NSPredicate predicateWithFormat:
                                  @"SELF CONTAINS[c] %@",txtKeywords.text];
        // NSPredicate *predicate = [NSPredicate predicateWithFormat:@"ANY SELF = %@", passcode];
        
        autoCompleteFilterArray = [arrayOfTags filteredArrayUsingPredicate:predicate];
        
        if ([autoCompleteFilterArray count]==0) {
            tblKeywords.hidden = TRUE;
        }else{
            tblKeywords.hidden = FALSE;
        }
        
        if([string isEqualToString:@""])
        {
            tblKeywords.hidden = TRUE;
            
        }
        [tblKeywords reloadData];
        
    }
    return TRUE;
    
}

- (IBAction)ChooseCategory:(id)sender
{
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
    [self.view endEditing:YES];
    
    arrcats =  [[NSUserDefaults standardUserDefaults] objectForKey:@"categories"];
    
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckView = [[UIPickerView alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 250)];
    
    
    [pckView setDataSource: self];
    [pckView setDelegate: self];
    
    
    
    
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
    
    
    //[btnCategory setTitle:pickerVal forState:UIControlStateNormal];
    
    [self presentSemiViewController:popOverForDatePicker withOptions:@{
                                                                       KNSemiModalOptionKeys.pushParentBack    : @(NO),
                                                                       KNSemiModalOptionKeys.animationDuration : @(0.5),
                                                                       KNSemiModalOptionKeys.shadowOpacity     : @(0.3),
                                                                       }];
    
    
}

//vinay here-
- (IBAction)updateKeyword:(id)sender {
    
    if (arrayOfStats.count==0)
    {
        [CommonFunctions AlertWithMsg:@"Please select atleast one Keyword."];
    }else
    {

    
    [ProgressHUD show:nil Interaction:NO];
    
    NSLog(@"%@, %@",[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"],arrayOfStats);
    
//    NSString *keywords = [jobKeywords.text stringByReplacingOccurrencesOfString:@","
//                                                                     withString:@", "];
    NSString *keywordsStr = [arrayOfStats componentsJoinedByString:@", "];
    
//    [[RegisterAPI sharedRegisterAPI] makeEmployeeUpdateRequest: [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]: keywordsStr: self.availableStr completion:^(NSString *result, NSError *err)
     [[RegisterAPI sharedRegisterAPI] makeEmployeeUpdateRequest: [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]: keywordsStr: self.availableStr : pickerId: pickerVal completion:^(NSString *result, NSError *err)
        {
        dispatch_sync(dispatch_get_main_queue(), ^{
            if (!err && result)
            {
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                if (dic)
                {
                    [ProgressHUD dismiss];
                    // play with dic : server response
                    if ([dic[@"status"] integerValue] == 1)
                    {
                      [CommonFunctions AlertWithMsg:@"keywords updated!"];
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
    
}

-(void)ChoosePicker:(id)sender
{
    //vinay here-
    [arrayOfStats removeAllObjects];
    [colLabels reloadData];
    
    [popOverForDatePicker dismissSemiModalView];
    
    if([pickerVal isEqualToString:@""]||pickerVal == nil)
    {
        //[pckView selectedRowInComponent:0];
        pickerVal = ((NSString *) [arrcats objectAtIndex: 0][@"category_name"]);
        pickerId = ((NSString *) [arrcats objectAtIndex: 0][@"category_id"]);
        
    }
    
    [btnCategory setTitle:pickerVal forState:UIControlStateNormal];
    
    [ProgressHUD show:@"Loading Keywords"];
    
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
                    
                    [ProgressHUD dismiss];
                    if (dic)
                    {
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            arrayOfTags = dic[@"msg"];
                            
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
