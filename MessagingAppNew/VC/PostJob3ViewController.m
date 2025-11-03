

#import "PostJob3ViewController.h"
#import "JobAPI.h"
#import "OpenJobsListViewController.h"

@interface PostJob3ViewController ()

@end

@implementation PostJob3ViewController
UISegmentedControl *closeButton ,*cancelButton;
int clicktype=0;
NSDate *StartDate, *EndDate;
NSString *selVal,*strTime,*strJobType,*strPriceOpt,*strPriceBy;
NSString *pickerVal1,*pickerVal2,*pickerVal3 ;
NSMutableArray *dataArray;
NSString *strJobTrial,*strSepReq,*strVP;


- (void)viewDidLoad {
    [super viewDidLoad];
    
    strJobTrial = @"yes";
    //strSepReq = @"yes";
    //strVP = @"yes";
    //vinay here-
     strVP = @"no";
    strSepReq = @"no";
    _spclReqTxtFieldHeight.constant = 0;
    _underLIneHeight.constant = 0;
    // Do any additional setup after loading the view.
    
    [CommonFunctions AssignFloatingText :txtStartDate :@"When do want this project or job to start?"];
    [CommonFunctions AssignFloatingText :_txtEndDate :@"When do you want the project or job listing to close?"];
    [CommonFunctions AssignFloatingText :txtTime :@"What time on the day above to close?"];
    [CommonFunctions AssignFloatingText :txtJobType :@"What kind of project or job is it?"];
    [CommonFunctions AssignFloatingText :txtPriceOpt :@"Price range options"];
    [CommonFunctions AssignFloatingText :txtPriceBy :@"How do you want to pay for resource?"];
    [CommonFunctions AssignFloatingText :txtPrice :@"How much do you want to pay for above?"];
    [CommonFunctions AssignFloatingText :txtSepReq :@"My special requirements are."];
    
    //vinay here-
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Done" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    txtPrice.inputAccessoryView = numberToolbar;
    
   
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
    
    [dateFormatter setDateFormat:@"dd-MMM-yyyy"];
    
    txtStartDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate: [NSDate date]]];
    
    _txtEndDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate: [[NSDate date] dateByAddingTimeInterval:24*60*60*7]]];
    
    txtTime.text = @"12:00 PM";
}

-(void)doneWithNumberPad{
    [txtPrice  resignFirstResponder];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
- (IBAction)btnStartDateTapped:(id)sender {
    
    UIButton *btndate = (UIButton *)sender;
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckDate = [[UIDatePicker alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 250)];

    
    if(btndate.tag == 11)
    {
        pckDate.datePickerMode = UIDatePickerModeDate;
        
        pckDate.minimumDate = [NSDate date];
        
        clicktype =0;
    }
    else if(btndate.tag == 12)
    {
        pckDate.datePickerMode = UIDatePickerModeDate;
        
        NSDateComponents *comps = [[NSDateComponents alloc] init];
        [comps setDay:30];

        NSCalendar *calendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];

        NSDate *maxDate = [calendar dateByAddingComponents:comps toDate:StartDate options:0];
        if(clicktype ==0)
        {
        pckDate.maximumDate = maxDate;
        }
        pckDate.minimumDate = StartDate;
        
        clicktype =1;
    }
    else
    {
         pckDate.datePickerMode = UIDatePickerModeTime;
        clicktype =2;
    }
    
    pckDate.hidden = NO;
    [pckDate setMinimumDate: [NSDate date]];
    [pckDate addTarget:self action:@selector(LabelChange:) forControlEvents:UIControlEventValueChanged];
    
    [viewForDatePicker addSubview:pckDate];
    
    [popOverForDatePicker.view addSubview:viewForDatePicker];
    
    closeButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    closeButton.momentary = YES;
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, yaxis+10, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(AddStartDate:) forControlEvents:UIControlEventValueChanged];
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
-(void)LabelChange:(id)sender
{
    NSDateFormatter *df = [[NSDateFormatter alloc]init];
    df.dateStyle = NSDateFormatterMediumStyle;
    
   // StartDate = pckDate.date;
}

-(void)dismissActionSheet:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    return [textField resignFirstResponder];
}
-(void)AddStartDate:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
        NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
        
        [dateFormatter setDateFormat:@"dd-MMM-yyyy"];
    
    if(clicktype ==0)
    {
        txtStartDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate:pckDate.date]];
        
        StartDate = pckDate.date;
    }
    else if(clicktype ==1)
    {
//        _txtEndDate.text= @"hello";
        _txtEndDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate:pckDate.date]];
        
        EndDate = pckDate.date;

    }
    else
    {
        NSDateFormatter *dateFormatter1 = [[NSDateFormatter alloc]init];
        
        [dateFormatter1 setDateFormat:@"hh:mm a"];
        
        txtTime.text  = [NSString stringWithFormat:@"%@", [dateFormatter1 stringFromDate:pckDate.date]];
    }
    
}

-(IBAction)btnDropdownSelect:(id)sender
{
     UIButton *btndate = (UIButton *)sender;
    
    selVal = [NSString stringWithFormat:@"%ld",(long)btndate.tag];
    
    if(btndate.tag==21)
    {
         dataArray = [[NSMutableArray alloc] init];
        [dataArray addObject: @"One Time"];
        [dataArray addObject: @"Full Time"];
        [dataArray addObject: @"Part Time"];
        [dataArray addObject: @"Other"];
    }
    else if (btndate.tag ==22)
    {
         dataArray = [[NSMutableArray alloc] init];
        [dataArray addObject: @"Lower Limit"];
        [dataArray addObject: @"Upper Limit"];
        [dataArray addObject: @"Fixed Price"];
        [dataArray addObject: @"Negotiable Price"];
        [dataArray addObject: @"Other"];
    }
    else if (btndate.tag ==23)
    {
        dataArray = [[NSMutableArray alloc] init];
        [dataArray addObject: @"Hourly"];
        [dataArray addObject: @"Daily"];
        [dataArray addObject: @"Weekly"];
        [dataArray addObject: @"Monthly"];
        [dataArray addObject: @"Yearly"];
        [dataArray addObject: @"Fixed Price"];
        [dataArray addObject: @"Negotiable Price"];
        [dataArray addObject: @"Other"];
    }
    
   // selVal = [dataArray objectAtIndex:setRecnt];
    
    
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
    return [dataArray count];
}

// Display each row's data.
-(NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component{
    return [dataArray objectAtIndex: row];
}

// Do something with the selected row.
-(void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component{
    //  NSLog(@"You selected this: %@", [dataArray objectAtIndex: row]);
    if([selVal isEqualToString:@"21"])
    {
        pickerVal1 = ((NSString *) [dataArray objectAtIndex: row]);
    }
    else if([selVal isEqualToString:@"22"])
    {
        pickerVal2 = ((NSString *) [dataArray objectAtIndex: row]);
    }
    else if([selVal isEqualToString:@"23"])
    {
        pickerVal3 = ((NSString *) [dataArray objectAtIndex: row]);

    }
    
    
}
-(void)ChoosePicker:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
    if([selVal isEqualToString:@"21"])
    {
        txtJobType.text = pickerVal1;
    
        if([txtJobType.text isEqualToString:@""])
        {
//            txtJobType.text = @"Full Time";
            //vinay here-
            txtJobType.text = @"One Time";
        }
    }
    else if([selVal isEqualToString:@"22"])
    {
        txtPriceOpt.text =  pickerVal2;
        
        if([txtPriceOpt.text isEqualToString:@""])
        {
            txtPriceOpt.text = @"Lower Limit";
        }
    }
    else if([selVal isEqualToString:@"23"])
    {
        txtPriceBy.text =  pickerVal3;
        
        if([txtPriceBy.text isEqualToString:@""])
        {
            txtPriceBy.text = @"Hourly";
        }
    }

}

//vinay here-
-(void)setPaymentField
{
    if ([strVP isEqualToString:@"yes"])
    {
        [txtPrice setEnabled:NO];
        txtPrice.text =@"0";
    } else {
        [txtPrice setEnabled:YES];
    }
    
}

-(IBAction)btnJobTrialSelect:(id)sender
{
    UIButton *btndate = (UIButton *)sender;
    
    if(btndate.tag==31)
    {
        [btnJobTrialYes setImage:[UIImage imageNamed:@"radio_button_select.png"] forState:UIControlStateNormal];
        
         [btnJobTrialNo setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
        
        strJobTrial = @"yes";
    }
    else if(btndate.tag==32)
    {
        [btnJobTrialYes setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
        
        [btnJobTrialNo setImage:[UIImage imageNamed:@"radio_button_select.png"] forState:UIControlStateNormal];
        
        strJobTrial = @"no";
    }
    else if(btndate.tag==33)
    {
        [btnVPYes setImage:[UIImage imageNamed:@"radio_button_select.png"] forState:UIControlStateNormal];
        
        [btnVPNo setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
        
        strVP = @"yes";
        [self setPaymentField];
    }
    else if(btndate.tag==34)
    {
        [btnVPYes setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
        
        [btnVPNo setImage:[UIImage imageNamed:@"radio_button_select.png"] forState:UIControlStateNormal];
        
         strVP = @"no";
        [self setPaymentField];
    }
    else if(btndate.tag==35)
    {
        [btnSepReqYes setImage:[UIImage imageNamed:@"radio_button_select.png"] forState:UIControlStateNormal];
        
        [btnSepReqNo setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
        
         strSepReq = @"yes";
        
        _spclReqTxtFieldHeight.constant = 40;
        _underLIneHeight.constant = 1;
        
    }
    else if(btndate.tag==36)
    {
        [btnSepReqYes setImage:[UIImage imageNamed:@"radio_button_deselect.png"] forState:UIControlStateNormal];
        
        [btnSepReqNo setImage:[UIImage imageNamed:@"radio_button_select.png"] forState:UIControlStateNormal];
        
         strSepReq = @"no";
        
        _spclReqTxtFieldHeight.constant = 0;
        _underLIneHeight.constant = 0;
        
        
    }
}
-(IBAction)btnPostJob:(id)sender
{

    
    if ([self validateForm]) {
        
        //vinay here-
        [ProgressHUD show:nil Interaction:NO];
        
      //  [NSString stringWithFormat:@"jobid=%@&startdate=%@&expirydate=%@&expirytime=%@&jobtype=%@&priceoption=%@&priceby=%@&pricerange=%@&jobtrial=%@&voluntary=%@&splreq=%@&spldesc=%@",jobid,startdate,expirydate,expirytime,jobtype,priceoption,priceby,pricerange,jobtrial,voluntary,specialreq,specialdesc];
        
        [[JobAPI sharedJobAPI] makePostJob3Request:jobID :txtStartDate.text :_txtEndDate.text :@"12:00 PM" :txtJobType.text :txtPriceOpt.text :txtPriceBy.text :txtPrice.text :strJobTrial :strVP :strSepReq :txtSepReq.text completion:^(NSString *result, NSError *err) {
            
            if (![NSThread isMainThread]) {
                
                dispatch_sync(dispatch_get_main_queue(), ^{
                    if (!err && result)
                    {
                       [ProgressHUD dismiss];
                        
                        SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                        
                        NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                        
                        if (dic)
                        {
                           // NSLog(@"%@",dic[@"status"]);
                            
                            
                            // play with dic : server response
                            if ([dic[@"status"] integerValue] == 1)
                            {
                                [CommonFunctions AlertWithMsg:@"Posted the job successfully."];
                                
                                [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                    
                                OpenJobsListViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"JobListVC"];
                                    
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
                });
            }
            
        }];
    }


}
- (BOOL)validateForm {
//    if ([Validate isNull:txtStartDate.text])
//    {
//        [CommonFunctions AlertWithMsg:@"Please enter Plan Start Date."];
//        return false;
//    }
//    else  if ([Validate isNull:txtEndDate.text])
//    {
//        [CommonFunctions AlertWithMsg:@"Please enter Expiry Date."];
//        return false;
//    }
    if( [StartDate timeIntervalSinceDate:EndDate] > 0 )
    {
        [CommonFunctions AlertWithMsg:@"Please enter Correct Dates."];
        return false;
    }

//    else  if ([Validate isNull:txtTime.text])
//    {
//        [CommonFunctions AlertWithMsg:@"Please enter Expiry Time."];
//        return false;
//    }
/*    else  if ([Validate isNull:txtJobType.text])
    {
        [CommonFunctions AlertWithMsg:@"Please select Job Type."];
        return false;
    }
//    else  if ([Validate isNull:txtPriceOpt.text])
//    {
//        [CommonFunctions AlertWithMsg:@"Please select Price Range Options."];
//        return false;
//    }
    else  if ([Validate isNull:txtPriceBy.text])
    {
        [CommonFunctions AlertWithMsg:@"Please select Price Range By."];
        return false;
    }
    else  if ([Validate isNull:txtPrice.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter Price Range."];
        return false;
    }*/
   else if ([Validate isNull:txtSepReq.text] && [strSepReq isEqualToString:@"yes"])
    {
        [CommonFunctions AlertWithMsg:@"Please enter Special Requirements notes."];
        return false;
    }
        return true;
}
- (IBAction)backtapped:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
