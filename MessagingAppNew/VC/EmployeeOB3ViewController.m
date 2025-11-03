

#import "EmployeeOB3ViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "RegisterAPI.h"
#import "InitialSlidingViewController.h"
#import "PictureView.h"
#import "ApplicantTableViewCell.h"

@interface EmployeeOB3ViewController ()

@end

@implementation EmployeeOB3ViewController
@synthesize colJobImages, colJobscImages;
NSMutableArray *arrayOfRefs, *arrExpPics , *arrscPics,*arrayOflastjobRef;
UISegmentedControl *close3Button ,*cancel3Button;
int nextcnt;
int imageType;
int checkCounter;
//vinay here-
BOOL isEditImages;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    
    //Rajat Here
    self.adReferenceHeight.constant = 0;
    self.heightNameTxtFieldAdRef.constant = 0;
    
    self.lineImgHeightAdRef.constant = 0;
    
    self.lastJobRefViewHeight.constant = 0;
    self.nameLblLastJobRefHeight.constant = 0;
    self.lineImgLastJobRefHeight.constant = 0;
    self.addBtnAdRef.hidden = YES;
    self.cencelBtnAdRef.hidden = YES;
    
    self.addBtnLastJobRef.hidden = YES;
    self.cencelBtnLastJobRef.hidden = YES;
    
    
    //vinay here-
    self.view.translatesAutoresizingMaskIntoConstraints =YES;
    [self.scrollview setContentSize:CGSizeMake(self.view.frame.size.width, self.scrollview.frame.size.height*self.scrollview.frame.size.height/4)];
    
    arrayOflastjobRef = [[NSMutableArray alloc]init];
    
    arrayOfRefs = [[NSMutableArray alloc]init];
    
    arrExpPics = [[NSMutableArray alloc]init];
    
    arrscPics = [[NSMutableArray alloc]init];
    
    [btnNext setHidden:true];
    
    [btnPre  setHidden:true];
    
    
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Done" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    txtPhoneNo.inputAccessoryView = numberToolbar;
    //vinay here-
    txtJobPhoneNo.inputAccessoryView = numberToolbar;
    
    heightContrant.constant = 20;
    [vwRef setHidden:YES];
    
    
    [CommonFunctions AssignFloatingText :txtName :@"Name"];
    [CommonFunctions AssignFloatingText :txtPhoneNo :@"Phone number"];
    [CommonFunctions AssignFloatingText :txtDesignation :@"Designation"];
    
    //vinay here-
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    if ([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"]) {
        [self updateUserProfile];
        [lblTitle setHidden:YES];
    }
}

-(void)updateUserProfile
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    NSMutableDictionary *employeeProfileDict= [userDefaults valueForKey:@"employeeDict"];
    
      [vwRef setHidden:NO];
    @try{
        
        NSString *arrExpStr = [NSString stringWithFormat:@"%@",[employeeProfileDict[@"experience"] objectAtIndex:0]];
         NSString *arrscStr = [NSString stringWithFormat:@"%@",[employeeProfileDict[@"splqualification"] objectAtIndex:0]];
        
        if (![arrExpStr isEqualToString:@"http://silapptest.info/messaginguk"]) {
             arrExpPics = [employeeProfileDict[@"experience"] mutableCopy];
              [colJobImages reloadData];
        }
        if (![arrscStr isEqualToString:@"http://silapptest.info/messaginguk"]) {
             arrscPics = [employeeProfileDict[@"splqualification"] mutableCopy];
            [colJobscImages reloadData];
        }

       
        
    }
    @catch(NSException *ex)
    {
        
    }
    
    arrayOfRefs = [employeeProfileDict[@"jobref"] mutableCopy];
    
    //vinay here-
    arrayOflastjobRef = [employeeProfileDict[@"lastjob"] mutableCopy];
    [tblRefs reloadData];
    [tblJobRefs reloadData];
}
-(void)doneWithNumberPad{
    [txtPhoneNo resignFirstResponder];
    //vinay here-
    [txtJobPhoneNo resignFirstResponder];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#define ACCEPTABLE_CHARACTERS @" ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string  {
    
    if (textField==txtName||textField==txtDesignation||textField==txtjobName||textField==txtJobDesignation) {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:ACCEPTABLE_CHARACTERS] invertedSet];
        
        NSString *filtered = [[string componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];
        
        return [string isEqualToString:filtered];
    }
    
    return YES;
}


-(IBAction)AddJobRefs:(id)sender
{
    if (![txtName.text isEqualToString:@""] && ![txtPhoneNo.text isEqualToString:@""] && ![txtDesignation.text isEqualToString:@""]) {
        
        [arrayOfRefs addObject:[NSString stringWithFormat:@"%@|%@|%@",txtName.text,txtDesignation.text,txtPhoneNo.text]];
        
        txtName.text = @"";
        txtDesignation.text = @"";
        txtPhoneNo.text = @"";
        
        [self.view endEditing:true];
        
        nextcnt = [arrayOfRefs count]-1;
        
        if(nextcnt >0)
        {
            [btnNext setHidden:false];
        }
        else
        {
             [btnNext setHidden:true];
        }
        
        if (nextcnt == [arrayOfRefs count]-1) {
            [btnPre setHidden:true];
        }
        else{
            [btnPre setHidden:false];
        }
   
         [self bindrefview];
        
    }

}
- (IBAction)addlastJobRef:(id)sender
{
    if (![txtjobName.text isEqualToString:@""] && ![txtJobPhoneNo.text isEqualToString:@""] && ![txtJobDesignation.text isEqualToString:@""]) {
        
        [arrayOflastjobRef addObject:[NSString stringWithFormat:@"%@|%@|%@",txtjobName.text,txtJobDesignation.text,txtJobPhoneNo.text]];
        
        txtjobName.text = @"";
        txtJobDesignation.text = @"";
        txtJobPhoneNo.text = @"";
        
        [self.view endEditing:true];
        
        nextcnt = [arrayOflastjobRef count]-1;
        
        if(nextcnt >0)
        {
            [btnNext setHidden:false];
        }
        else
        {
            [btnNext setHidden:true];
        }
        
        if (nextcnt == [arrayOflastjobRef count]-1) {
            [btnPre setHidden:true];
        }
        else{
            [btnPre setHidden:false];
        }
        
        [self bindlastJobrefview];
        
    }
    
}

-(void)bindrefview
{
  
    lblName.text = [[arrayOfRefs lastObject]componentsSeparatedByString:@"|"][0];
    
     lblDesignation.text = [[arrayOfRefs lastObject]componentsSeparatedByString:@"|"][1];
    
    lblPhoneNo.text = [[arrayOfRefs lastObject]componentsSeparatedByString:@"|"][2];
    
    heightContrant.constant = 141;
    
    [vwRef setHidden:NO];
    
     [tblRefs reloadData];
}

//vinay here-
-(void)bindlastJobrefview
{
    
//    lblName.text = [[arrayOfRefs lastObject]componentsSeparatedByString:@"|"][0];
//
//    lblDesignation.text = [[arrayOfRefs lastObject]componentsSeparatedByString:@"|"][1];
//
//    lblPhoneNo.text = [[arrayOfRefs lastObject]componentsSeparatedByString:@"|"][2];
//
//    heightContrant.constant = 141;
    
    [self.addRefView setHidden:NO];
    
    [tblJobRefs reloadData];
}

-(IBAction)NextRefs:(id)sender
{
    lblName.text = [[arrayOfRefs objectAtIndex:nextcnt-1]componentsSeparatedByString:@"|"][0];
    
    lblDesignation.text = [[arrayOfRefs objectAtIndex:nextcnt-1]componentsSeparatedByString:@"|"][1];
    
    lblPhoneNo.text = [[arrayOfRefs objectAtIndex:nextcnt-1]componentsSeparatedByString:@"|"][2];
    
    nextcnt = nextcnt-1;
    
    if(nextcnt >0)
    {
        [btnNext setHidden:false];
       
    }
    else
    {
        [btnNext setHidden:true];
    }
    
    if (nextcnt == [arrayOfRefs count]-1) {
         [btnPre setHidden:true];
    }
    else{
     [btnPre setHidden:false];
    }

}
-(IBAction)PreRefs:(id)sender
{
    lblName.text = [[arrayOfRefs objectAtIndex:nextcnt]componentsSeparatedByString:@"|"][0];
    
    lblDesignation.text = [[arrayOfRefs objectAtIndex:nextcnt]componentsSeparatedByString:@"|"][1];
    
    lblPhoneNo.text = [[arrayOfRefs objectAtIndex:nextcnt]componentsSeparatedByString:@"|"][2];
    
    nextcnt = nextcnt+1;
    
    if (nextcnt == [arrayOfRefs count]) {
        [btnPre setHidden:true];
    }
    else{
        [btnPre setHidden:false];
    }
    if(nextcnt >0)
    {
        [btnNext setHidden:false];
        
    }
    else
    {
        [btnNext setHidden:true];
    }
    
}
-(IBAction)btnimageClick:(id)sender
{
    UIButton *btntype = (UIButton *)sender;
    
    if(btntype.tag==11)
    {
        imageType = 0;
    }
    else
    {
        imageType = 1;
    }
    [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Picture"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Photo";
    NSString *fromCamera = @"Take Photo";
    NSString *cancelTitle = @"Cancel Button";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromGallary,fromCamera, nil];
    
    [actionSheet showInView:self.view];

}
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSString *buttonTitle = [actionSheet buttonTitleAtIndex:buttonIndex];
    
    if  ([buttonTitle isEqualToString:@"Destructive Button"]) {
        //NSLog(@"Destructive pressed --> Delete Something");
        
    }
    if ([buttonTitle isEqualToString:@"Take Photo"]) {
        //NSLog(@"Camera Click");
        if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
            UIAlertView *myAlertView = [[UIAlertView alloc] initWithTitle:@"Error"message:@"Device has no camera"delegate:nil cancelButtonTitle:@"OK"otherButtonTitles: nil];
            [myAlertView show];
        }
        
        else{
            UIImagePickerController *picker = [[UIImagePickerController alloc] init];
            picker.delegate = self;
            picker.allowsEditing = YES;
            picker.sourceType = UIImagePickerControllerSourceTypeCamera;
            
            [self presentViewController:picker animated:YES completion:NULL];
        }
        
    }
    if ([buttonTitle isEqualToString:@"Choose Existing Photo"]) {
        //NSLog(@"Choose Existing");
        UIImagePickerController *picker = [[UIImagePickerController alloc] init];
        picker.delegate = self;
        picker.allowsEditing = YES;
        picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
        [self presentViewController:picker animated:YES completion:NULL];
        
    }
    if ([buttonTitle isEqualToString:@"Cancel Button"]) {
        //NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
}
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    
    NSLog(@"didFinishPickingMediaWithInfo");
    UIImage *selectedImage = info[UIImagePickerControllerEditedImage];
    //vinay here-
    isEditImages =YES;
    
    if(imageType==0)
    {
        [arrExpPics addObject:selectedImage];
        
        [colJobImages reloadData];
    }
    else
    {
        [arrscPics addObject:selectedImage];
        
        [colJobscImages reloadData];
    }
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
}

- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
    //vinay here-
    //if(imageType==0)
    if(view==colJobImages)
    {
        if(arrExpPics.count==0)
        {
            [imgNoDataEx setHidden:NO];
        }
        else
        {
            [imgNoDataEx setHidden:YES];
        }

         return arrExpPics.count;
    }
    else
    {
        if(arrscPics.count==0)
        {
            [imgNoDataSc setHidden:NO];
        }
        else
        {
            [imgNoDataSc setHidden:YES];
        }

        return arrscPics.count;
    }
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    //vinay here-
    //if(imageType ==0)
    if(cv==colJobImages)
    {
    
        static NSString *identifier = @"applicationexcell";
        
        ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
        [cell.imgMain setFrame:CGRectMake(0, 0, cell.frame.size.width, cell.frame.size.height)];
        
        cell.imgMain.contentMode = UIViewContentModeScaleAspectFit;
        
        [cell.btnDeleteImg setHidden:YES];
        if([arrExpPics[indexPath.row] isKindOfClass:[UIImage class]])
        {
            cell.imgMain.image = arrExpPics[indexPath.row];
            [cell.btnDeleteImg setHidden:NO];
            
        }else
        {
            
            dispatch_async(dispatch_get_global_queue(0,0), ^{
                NSData * data = [[NSData alloc] initWithContentsOfURL: [NSURL URLWithString:[NSString
                                                                                             stringWithFormat:@"%@",arrExpPics[indexPath.row]]]];
                if ( data == nil )
                    return;
                dispatch_async(dispatch_get_main_queue(), ^{
                    // WARNING: is the cell still using the same data by this point??
                    cell.imgMain.image = [UIImage imageWithData:data];
                    [arrExpPics replaceObjectAtIndex:indexPath.row withObject:cell.imgMain.image];
                     NSLog(@"%@",arrExpPics);
                    [cell.btnDeleteImg setHidden:NO];
                });

            });
        }

        
        cell.btnDeleteImg.tag = indexPath.row;
        
        [cell layoutIfNeeded];
        
        return cell;
    }
    else 
    {
        static NSString *identifier = @"applicationcscell";
        
        ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
        [cell.imgMain setFrame:CGRectMake(0, 0, cell.frame.size.width, cell.frame.size.height)];
        
        cell.imgMain.contentMode = UIViewContentModeScaleAspectFit;
        
//        cell.imgMain.image = arrscPics[indexPath.row];
        [cell.btnDeleteImg setHidden:YES];
        if([arrscPics[indexPath.row] isKindOfClass:[UIImage class]])
        {
             cell.imgMain.image = arrscPics[indexPath.row];
            [cell.btnDeleteImg setHidden:NO];
            
        }else
        {
            
            dispatch_async(dispatch_get_global_queue(0,0), ^{
                NSData * data = [[NSData alloc] initWithContentsOfURL: [NSURL URLWithString:[NSString
                                                                                             stringWithFormat:@"%@",arrscPics[indexPath.row]]]];
                if ( data == nil )
                    return;
                dispatch_async(dispatch_get_main_queue(), ^{
                    // WARNING: is the cell still using the same data by this point??
                    cell.imgMain.image = [UIImage imageWithData:data];
                    [arrscPics replaceObjectAtIndex:indexPath.row withObject:cell.imgMain.image];
                    NSLog(@"exp %@",arrscPics);
                    [cell.btnDeleteImg setHidden:NO];
                });
                
            });
        }
        
        cell.btnDeleteImg.tag = indexPath.row;
        
        [cell layoutIfNeeded];
        
        return cell;
    }
    
}
//- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
//{
//
//    if([ [ UIScreen mainScreen ] bounds ].size.height > 568)
//    {
//        return CGSizeMake(160,160);
//    }
//    else
//    {
//         return CGSizeMake(130,130);
//    }
//}

//vinay here-
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    return CGSizeMake((collectionView.frame.size.width/2)-10, (collectionView.frame.size.width/2)-10);
}

- (void)collectionView:(UICollectionView *)collectionView
didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if(collectionView == colJobImages)
    {
        PictureView *pictureView = [[PictureView alloc] initWith:arrExpPics[indexPath.row]];
        
        [self presentViewController:pictureView animated:YES completion:nil];
     }
    else
    {
        PictureView *pictureView = [[PictureView alloc] initWith:arrscPics[indexPath.row]];
        
        [self presentViewController:pictureView animated:YES completion:nil];
    }
    
}
- (IBAction)btnDateTapped:(id)sender {
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckDate = [[UIDatePicker alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 300)];
    
    pckDate.datePickerMode = UIDatePickerModeDate;
    
    [pckDate setMinimumDate: [NSDate date]];
    
   // [pckDate addTarget:self action:@selector(LabelChange:) forControlEvents:UIControlEventValueChanged];
    
    [viewForDatePicker addSubview:pckDate];
    
    [popOverForDatePicker.view addSubview:viewForDatePicker];
    
    close3Button = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    close3Button.momentary = YES;
    close3Button.frame = CGRectMake(self.view.frame.size.width-60, yaxis+10, 50.0f, 30.0f);
    
    [close3Button addTarget:self action:@selector(AddStartDate:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:close3Button];
    
    cancel3Button = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancel3Button.momentary = YES;
    cancel3Button.frame = CGRectMake(10, yaxis+10, 50.0f, 30.0f);
    cancel3Button.tintColor = [UIColor blackColor];
    [cancel3Button addTarget:self action:@selector(dismissActionSheet:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:cancel3Button];
    
    [self presentSemiViewController:popOverForDatePicker withOptions:@{
                                                                       KNSemiModalOptionKeys.pushParentBack    : @(NO),
                                                                       KNSemiModalOptionKeys.animationDuration : @(0.5),
                                                                       KNSemiModalOptionKeys.shadowOpacity     : @(0.3),
                                                                       }];
    
    
}
-(void)AddStartDate:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
    
    [dateFormatter setDateFormat:@"dd-MMM-yyyy"];
    
    txtDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate:pckDate.date]];    
}
-(void)dismissActionSheet:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
}
-(IBAction)PostJob3Data:(id)sender
{

        if ([self validateForm]) {
            
            //vinay here-
            [ProgressHUD show:nil Interaction:NO];
//            [[RegisterAPI sharedRegisterAPI] makeEmployeeOnboardStep3:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : txtDate.text : arrayOflastjobRef : arrayOfRefs completion:^(NSString *result, NSError *err)
                         [[RegisterAPI sharedRegisterAPI] updateEmployeejobRef:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : txtDate.text : arrayOflastjobRef : arrayOfRefs completion:^(NSString *result, NSError *err)
             {
                 
                 if (![NSThread isMainThread]) {
                     
                     dispatch_sync(dispatch_get_main_queue(), ^{
                         if (!err && result)
                         {
                             
                             SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                             
                             NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                             
                             if (dic)
                             {
                                 //NSLog(@"%@",dic[@"status"]);
                                 
                                 
                                 // play with dic : server response
                                 if ([dic[@"status"] integerValue] == 1)
                                 {
                                     NSString *jobId = dic[@"jobid"];
                                     
                                     jobID = jobId;
                                     
                                     
                                     //vinay here-
                                     NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                                     if (arrExpPics.count==0||arrscPics.count==0)
                                     {
                                         [userDefaults setObject:@"no" forKey:@"CheckStepThird"];
                                     } else {
                                         
                                         [userDefaults removeObjectForKey:@"CheckStepThird"];
                                     }
                                     
                                     [userDefaults synchronize];
                                     
                                     
                                     //                                for(int i=0;i<arrExpPics.count;i++)
                                     //                                {
                                     //                                    UIImage * image = [CommonFunctions imageWithImage:arrExpPics[i] scaledToSize:CGSizeMake(200, 200)];
                                     //
                                     //
                                     //                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
                                     //
                                     //
                                     //                                    [[RegisterAPI sharedRegisterAPI] makePostPic3Request:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"experience" completion:^(NSString *result, NSError *err) {
                                     //
                                     //                                        if (!err && result)
                                     //                                        {
                                     //
                                     //                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                                     //
                                     //                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                                     //
                                     //                                            if (dic)
                                     //                                            {
                                     //
                                     //                                            }
                                     //                                        }
                                     //
                                     //
                                     //                                    }];
                                     //                                }
                                     
                                     //                                for(int i=0;i<arrscPics.count;i++)
                                     //                                {
                                     //                                    UIImage * image = [CommonFunctions imageWithImage:arrscPics[i] scaledToSize:CGSizeMake(200, 200)];
                                     //
                                     //
                                     //                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
                                     //
                                     //
                                     //                                    [[RegisterAPI sharedRegisterAPI] makePostPic3Request:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"splqualification" completion:^(NSString *result, NSError *err) {
                                     //
                                     //                                        if (!err && result)
                                     //                                        {
                                     //
                                     //                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                                     //
                                     //                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                                     //
                                     //                                            NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];
                                     //
                                     //                                            [defaults setObject:@"employee" forKey:@"userType"];
                                     //
                                     //                                            [defaults synchronize];
                                     //
                                     //
                                     //
                                     //
                                     //                                            if (dic)
                                     //                                            {
                                     //                                                [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                     //
                                     //
                                     //                                                //
                                     //                                                InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                                     //
                                     //                                                    [ProgressHUD dismiss];
                                     //
                                     //                                                [self.navigationController pushViewController:DealDetailVC animated:YES];
                                     //                                                }];
                                     //                                            }
                                     //                                        }
                                     //
                                     //
                                     //                                    }];
                                     //                                }
                                     
                                     //vinay here-
                                     if (arrscPics.count == 0 && arrExpPics.count==0)
                                     {
                                         [self pushToInitialVc];
                                     }else
                                     {
                                         checkCounter  = 0 ;
                                         if (isEditImages)
                                         {
                                             if (arrExpPics.count>0)
                                             {
                                                 [self updateExpImages];
                                             }else
                                             {
                                                 [self updateQualificationImages];
                                             }
                                             
                                         } else
                                         {
                                             [self pushToInitialVc];
                                         }
                                         
                                         
                                         
                                     }
                                     
                                     
                                 }
                                 else
                                 {
                                     [ProgressHUD dismiss];
                                     [CommonFunctions AlertWithMsg:dic[@"msg"]];
                                 }
                             }
                         }
                         else
                         {
                             [ProgressHUD dismiss];
                             [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                         }
                     });
                 }
                 
             }];
        }

    

}

-(void)updateJobRef
{
    //vinay here-
    if ([self validateForm])
    {
    [ProgressHUD show:nil Interaction:NO];
    [[RegisterAPI sharedRegisterAPI] updateEmployeejobRef:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : txtDate.text : arrayOflastjobRef : arrayOfRefs completion:^(NSString *result, NSError *err)
     
     {
         
         if (![NSThread isMainThread]) {
             
             dispatch_sync(dispatch_get_main_queue(), ^{
                 if (!err && result)
                 {
                     
                     SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                     
                     NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                     
                     if (dic)
                     {
                         //NSLog(@"%@",dic[@"status"]);
                         
                         
                         // play with dic : server response
                         if ([dic[@"status"] integerValue] == 1)
                         {
                             NSString *jobId = dic[@"jobid"];
                             
                             jobID = jobId;
                             
                             
                             //vinay here-
                             NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                             if (arrExpPics.count==0||arrscPics.count==0)
                             {
                                 [userDefaults setObject:@"no" forKey:@"CheckStepThird"];
                             } else {
                                 
                                 [userDefaults removeObjectForKey:@"CheckStepThird"];
                             }
                             
                             [userDefaults synchronize];
                             
                             
                             //                                for(int i=0;i<arrExpPics.count;i++)
                             //                                {
                             //                                    UIImage * image = [CommonFunctions imageWithImage:arrExpPics[i] scaledToSize:CGSizeMake(200, 200)];
                             //
                             //
                             //                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
                             //
                             //
                             //                                    [[RegisterAPI sharedRegisterAPI] makePostPic3Request:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"experience" completion:^(NSString *result, NSError *err) {
                             //
                             //                                        if (!err && result)
                             //                                        {
                             //
                             //                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                             //
                             //                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                             //
                             //                                            if (dic)
                             //                                            {
                             //
                             //                                            }
                             //                                        }
                             //
                             //
                             //                                    }];
                             //                                }
                             
                             //                                for(int i=0;i<arrscPics.count;i++)
                             //                                {
                             //                                    UIImage * image = [CommonFunctions imageWithImage:arrscPics[i] scaledToSize:CGSizeMake(200, 200)];
                             //
                             //
                             //                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
                             //
                             //
                             //                                    [[RegisterAPI sharedRegisterAPI] makePostPic3Request:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"splqualification" completion:^(NSString *result, NSError *err) {
                             //
                             //                                        if (!err && result)
                             //                                        {
                             //
                             //                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                             //
                             //                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                             //
                             //                                            NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];
                             //
                             //                                            [defaults setObject:@"employee" forKey:@"userType"];
                             //
                             //                                            [defaults synchronize];
                             //
                             //
                             //
                             //
                             //                                            if (dic)
                             //                                            {
                             //                                                [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                             //
                             //
                             //                                                //
                             //                                                InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                             //
                             //                                                    [ProgressHUD dismiss];
                             //
                             //                                                [self.navigationController pushViewController:DealDetailVC animated:YES];
                             //                                                }];
                             //                                            }
                             //                                        }
                             //
                             //
                             //                                    }];
                             //                                }
                             
                             //vinay here-
                             if (arrscPics.count == 0 && arrExpPics.count==0)
                             {
                                 [self pushToInitialVc];
                             }else
                             {
                                 checkCounter  = 0 ;
                                 if (isEditImages)
                                 {
                                     if (arrExpPics.count>0)
                                     {
                                         [self updateExpImages];
                                     }else
                                     {
                                         [self updateQualificationImages];
                                     }
                                     
                                 } else
                                 {
                                     [self pushToInitialVc];
                                 }
                                 
                                 
                                 
                             }
                             
                             
                         }
                         else
                         {
                             [ProgressHUD dismiss];
                             [CommonFunctions AlertWithMsg:dic[@"msg"]];
                         }
                     }
                 }
                 else
                 {
                     [ProgressHUD dismiss];
                     [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                 }
             });
         }
         
     }];
        
    }
}

-(void)updateExpImages
{
//    for(int i=0;i<arrExpPics.count;i++)
//    {
        UIImage * image = [CommonFunctions imageWithImage:arrExpPics[checkCounter] scaledToSize:CGSizeMake(200, 200)];

        NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
    
    NSString* isfirst_jobImage;
    if (checkCounter==0) {
        isfirst_jobImage =@"1";
    } else {
        isfirst_jobImage =@"0";
    }
        
    [[RegisterAPI sharedRegisterAPI] makePostPic3Request:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"experience" :isfirst_jobImage :@"isfirst_expImage"  completion:^(NSString *result, NSError *err) {
            
            if (!err && result)
            {
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                if (dic)
                {
                    if ([dic[@"status"] integerValue] == 1)
                    {
                        checkCounter = checkCounter+1;
                        if(checkCounter>= arrExpPics.count)
                        {
//                            [CommonFunctions AlertWithMsg:@"Updated successfully."];

                            checkCounter  = 0 ;
                            if (arrscPics.count>0) {
                                [self updateQualificationImages];
                            } else {
                               [ProgressHUD dismiss];
                                [self pushToInitialVc];
                            }
                            
                        }
                        else{
                            [self updateExpImages];
                        }
                    }
                }
            }
            
            
        }];
//    }
//
}

-(void)updateQualificationImages
{
//    for(int i=0;i<arrscPics.count;i++)
//    {
        UIImage * image = [CommonFunctions imageWithImage:arrscPics[checkCounter] scaledToSize:CGSizeMake(200, 200)];
        
        
        NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
    
    NSString* isfirst_jobImage;
    if (checkCounter==0) {
        isfirst_jobImage =@"1";
    } else {
        isfirst_jobImage =@"0";
    }
        
        [[RegisterAPI sharedRegisterAPI] makePostPic3Request:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"splqualification" :isfirst_jobImage :@"isfirst_splImage" completion:^(NSString *result, NSError *err) {
            
            if (!err && result)
            {
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
//                NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];
//
//                [defaults setObject:@"employee" forKey:@"userType"];
//
//                [defaults synchronize];
                
                
                
                
                if (dic)
                {
                    
                    if ([dic[@"status"] integerValue] == 1)
                    {
                        checkCounter = checkCounter+1;
                        if(checkCounter>= arrscPics.count)
                        {
//                                                        [CommonFunctions AlertWithMsg:@"Updated successfully."];
                                                        [ProgressHUD dismiss];
                                                        [self pushToInitialVc];
                        }
                        else{
                            [self updateQualificationImages];
                        }
                    }

                }else
                {
                                                                            [CommonFunctions AlertWithMsg:@"Not Updated successfully."];
                }
            }
            
            
        }];
//    }
//
}

-(void)pushToInitialVc
{
    NSUserDefaults *defaults=[NSUserDefaults standardUserDefaults];
    
    [defaults setObject:@"employee" forKey:@"userType"];
    
    [defaults synchronize];
    
    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
        
        
        //
        InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
        
        [ProgressHUD dismiss];
        
        [self.navigationController pushViewController:DealDetailVC animated:YES];
    }];
    
}


- (BOOL)validateForm {
//    if (arrayOfRefs.count == 0)
//    {
//        [CommonFunctions AlertWithMsg:@"Please add job reference."];
//        return false;
//    }
//    else
    if (arrExpPics.count == 0)
    {
        [CommonFunctions AlertWithMsg:@"Please add images to show your experience."];
        return false;
    }
    else  if (arrscPics.count == 0)
    {
        [CommonFunctions AlertWithMsg:@"Please add images to show your special qualifications."];
        return false;
    }
    else
    if([txtDate.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter date."];
        return false;
    }
    //vinay here-
//    else if(arrayOflastjobRef.count == 0)
//    {
//        [CommonFunctions AlertWithMsg:@"Please add last job reference."];
//        return false;
//    }
    return true;
}
-(IBAction)btnDelete:(id)sender
{
    isEditImages = YES;
    [arrscPics removeObjectAtIndex:((UIButton *)sender).tag];
    
    [colJobscImages reloadData];
}
-(IBAction)btnDeleteEx:(id)sender
{
    isEditImages = YES;
    [arrExpPics removeObjectAtIndex:((UIButton *)sender).tag];
    [colJobImages reloadData];
}

#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    if (tableView==tblJobRefs) {
        return arrayOflastjobRef.count;
    }
    return arrayOfRefs.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    ApplicantTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"EmpRefTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[ApplicantTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    // NSDictionary *dicData = [arrayOfJobRefs objectAtIndex:indexPath.row];
    
    //vinay here-
    if (tableView==tblJobRefs) {
        
        cell.lbllastJobTitle.text =  [NSString stringWithFormat:@"%@",[[arrayOflastjobRef objectAtIndex:indexPath.row] componentsSeparatedByString:@"|"][0]];
        
        
        cell.lblastJobDesc.text = [[arrayOflastjobRef objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][1];
        
        cell.lbllastDistance.text = [[arrayOflastjobRef objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][2];
        
    }else
    {
        
        cell.lblJobTitle.text =  [NSString stringWithFormat:@"%@",[[arrayOfRefs objectAtIndex:indexPath.row] componentsSeparatedByString:@"|"][0]];
        
        
        cell.lblJobDesc.text = [[arrayOfRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][1];
        
        cell.lblDistance.text = [[arrayOfRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][2];
        
    }

    return cell;
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewRowAction *button;
    
    if (tableView==tblJobRefs)
    {
        button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Remove" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                  {
                      [arrayOflastjobRef removeObjectAtIndex:indexPath.row];
                      [tblJobRefs reloadData];
                  }];
        
        button.backgroundColor = [CommonFunctions colorWithHexString:@"CECECE"];
    }else
    {
        button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Remove" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                        {
                                            [arrayOfRefs removeObjectAtIndex:indexPath.row];
                                            [tblRefs reloadData];
                                        }];
        
        button.backgroundColor = [CommonFunctions colorWithHexString:@"CECECE"];
        
    }
    
    return @[button];
    
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}

- (IBAction)cancelRefAction:(id)sender {
    
    self.adReferenceHeight.constant = 0;
    self.heightNameTxtFieldAdRef.constant = 0;
    self.addBtnAdRef.hidden = YES;
    self.cencelBtnAdRef.hidden = YES;
    self.lineImgHeightAdRef.constant = 0;
}
- (IBAction)cancelJobRefAction:(UIButton *)sender {
    
    self.lastJobRefViewHeight.constant = 0;
    self.nameLblLastJobRefHeight.constant = 0;
    self.lineImgLastJobRefHeight.constant = 0;
    self.addBtnLastJobRef.hidden = YES;
    self.cencelBtnLastJobRef.hidden = YES;
    
}
- (IBAction)showJobRefAction:(UIButton *)sender {
    
    self.lastJobRefViewHeight.constant = 225;
    self.nameLblLastJobRefHeight.constant = 40;
    self.lineImgLastJobRefHeight.constant = 1;
    self.addBtnLastJobRef.hidden = NO;
    self.cencelBtnLastJobRef.hidden = NO;
    //self.cancelBtnLastJobRefHeight.constant = 38;
}

- (IBAction)showrefView:(id)sender {
    
    self.adReferenceHeight.constant = 225;
    self.heightNameTxtFieldAdRef.constant = 40;
    
    self.addBtnAdRef.hidden = NO;
    self.cencelBtnAdRef.hidden = NO;
    
    self.lineImgHeightAdRef.constant = 1;
}
- (IBAction)btnCapVideoAction:(id)sender {
}
@end
