

#import "EmployeeProfileViewController.h"
#import "ApplyJobAPI.h"
#import "TutorialViewController.h"
#import "NavigationController.h"
#import "EditProfileView.h"
#import "SettingsView.h"
#import "EmployeeOB1ViewController.h"
#import "EmployerOBViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "ChooseKeywordsViewController.h"
#import "RegisterAPI.h"
#import "ApplicantTableViewCell.h"
#import "PictureView.h"

@interface EmployeeProfileViewController ()
{
    NSMutableArray *arrPics,*arrayUpdateJobImages;
    NSMutableArray *arrayOfJobRefs,*arrayOfLastJobRefs;
    UISegmentedControl *close3Button ,*cancel3Button;
    NSDictionary *dictForCell;
    int nextcnt1;
    //vinay here-
    BOOL isEditJobImages;
}
@end

@implementation EmployeeProfileViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
     [ProgressHUD show:nil Interaction:NO];
    
    arrayOfJobRefs = [[NSMutableArray alloc]init];
    //vinay here-
    arrayOfLastJobRefs = [[NSMutableArray alloc]init];
    arrayUpdateJobImages = [[NSMutableArray alloc]init];
    isEditJobImages = NO;
    
    arrPics = [[NSMutableArray alloc]init];
    
    // Do any additional setup after loading the view.
}
-(void)viewWillAppear:(BOOL)animated
{
    [self loadUser];
    
    //vinay here-
//    [self getEmployeeProfile];
    
    if (![jobkeywords isEqualToString:@""])
    {
        jobKeywords.text = [jobkeywords stringByReplacingOccurrencesOfString:@"|"
                                                                  withString:@","];
    }
    

}

-(void)getEmployeeProfile
{
    [self getApplicantDetail:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
        
        //            [self getApplicantDetail: @"39"  completion:^(NSString *result, NSError *err) {
        
        dispatch_sync(dispatch_get_main_queue(), ^{
            if (!err && result)
            {
                [ProgressHUD dismiss];
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                if (dic)
                {
                    
                    [ProgressHUD dismiss];
                    
                    // play with dic : server response
                    if ([dic[@"status"] integerValue] == 1)
                    {
                        NSMutableArray *applicantData = [[NSMutableArray alloc]init];
                        
                        applicantData = dic[@"info"];
                        
                        dictForCell =  [applicantData objectAtIndex:0];
                        
                        availbility.text = dictForCell[@"availability"];
                        
                        arrayOfJobRefs = dictForCell[@"jobref"];
                        
                        //vinay here-
                        arrayOfLastJobRefs = dictForCell[@"lastjob"];
                        
                        if (([dictForCell[@"qualityscore"] intValue]==0))
                        {
                            score.text = @"Quality Score: N/A";
                        } else {
                            score.text = [NSString stringWithFormat:@"Quality Score: %@%%",[dictForCell[@"qualityscore"] stringValue]];
                        }
                        
                        
                        if ([dictForCell[@"avgrating"] integerValue]>=1) {
                            [self.ratingImg1 setImage:[UIImage imageNamed:@"select_star.png"]];
                        }
                        if ([dictForCell[@"avgrating"] integerValue]>=2) {
                            [self.ratingImg2 setImage:[UIImage imageNamed:@"select_star.png"]];
                        }
                        if ([dictForCell[@"avgrating"] integerValue]>=3) {
                            [self.ratingImg3 setImage:[UIImage imageNamed:@"select_star.png"]];
                        }
                        if ([dictForCell[@"avgrating"] integerValue]>=4) {
                            [self.ratingImg4 setImage:[UIImage imageNamed:@"select_star.png"]];
                        }
                        if ([dictForCell[@"avgrating"] integerValue]>=5) {
                            [self.ratingImg5 setImage:[UIImage imageNamed:@"select_star.png"]];
                        }
                        
                        nextcnt1 = [arrayOfJobRefs count]-1;
                        //vinay here-
                        //nextcnt1 = 0;
                        
                        //arrPics = dictForCell[@"jobimages"];
                        arrPics = dictForCell[@"photo"];
                        arrayUpdateJobImages = [dictForCell[@"photo"] mutableCopy];
                        
                        //for update Profile-
                        //                            NSURL *movieURL = [NSURL URLWithString:dictForCell[@"video"]];
                        //                            NSString *jobImageStr = [NSString stringWithFormat:@"%@",[arrayUpdateJobImages objectAtIndex:0]];
                        //
                        //                            NSString *extension = [movieURL pathExtension];
                        //                            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                        //
                        //                            if ([extension containsString:@"png"]||[jobImageStr containsString:@"/image.png"])
                        //                            {
                        //                                // Do something with it
                        //                                [userDefaults setObject:@"no" forKey:@"isProfileComplete"];
                        //                                [userDefaults synchronize];
                        //                            }else
                        //                            {
                        //                                [userDefaults removeObjectForKey:@"isProfileComplete"];
                        //                            }
                        
                        jobKeywords.text = [dictForCell[@"keywords"] stringByReplacingOccurrencesOfString:@", "
                                                                                               withString:@","];
                        // jobKeywords.text = dictForCell[@"keywords"];
                        
                        
                        if ([dictForCell[@"phone"] rangeOfString:@"+"].location == NSNotFound) {
                            
                            email.text = [NSString stringWithFormat:@"+%@",dictForCell[@"phone"]];
                            
                            oldnumber.text = [NSString stringWithFormat:@"+%@",dictForCell[@"phone"]];                          }
                        else
                        {
                            email.text = dictForCell[@"phone"];
                            
                            oldnumber.text = dictForCell[@"phone"];
                        }
                        
                        @try{
                            //                                btnVideo.imageURL = [NSURL URLWithString:[dictForCell[@"photo"] objectAtIndex:0]];
                            //vinay here-
                            NSURL *movieURL = [NSURL URLWithString:dictForCell[@"video"]];
                            btnVideo.image =[self firstFrame:movieURL];
                        }
                        @catch(NSException *ex)
                        {
                            
                        }
                        
                        [colJobImages reloadData];
                        
                        [self bindrefview];
                        
                        if(arrayOfJobRefs.count >1)
                        {
                            [btnNext setHidden:false];
                        }
                        else
                        {
                            [btnNext setHidden:true];
                        }
                        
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
#pragma mark - Realm methods

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)loadUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId == %@", [FUser currentId]];
    
    DBUser *dbuser = [[DBUser objectsWithPredicate:predicate] firstObject];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    name.text =  [dbuser status];
    
    busninessname.text = dbuser.fullname;
    
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [DownloadManager image:dbuser.picture completion:^(NSString *path, NSError *error, BOOL network)
     {
         if (error == nil)
         {
             imgProfile.image = [[UIImage alloc] initWithContentsOfFile:path];
             
             imgProfile.layer.cornerRadius = imgProfile.frame.size.width/2;
             imgProfile.layer.masksToBounds = YES;
             
         }
         
             [self getEmployeeProfile];
     }];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //name.text = dbuser.fullname;
    
    
    
}
- (IBAction)revealMenu:(id)sender
{
    [self.slidingViewController anchorTopViewTo:ECRight];
    //vinay here-
    [self dismissViewControllerAnimated:true completion:nil];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

-(IBAction)popupClick:(id)sender
{
    // [self showPopUp];
    
    EditProfileView *editProfileView = [[EditProfileView alloc] initWith:NO];
    NavigationController *navController = [[NavigationController alloc] initWithRootViewController:editProfileView];
    
    [self presentViewController:navController animated:YES completion:nil];
}

- (UIImage *)firstFrame:(NSURL *)videoURL {
    
    // courtesy of null0pointer and Javi Campaña
    // http://stackoverflow.com/questions/10221242/first-frame-of-a-video-using-avfoundation
    
    AVURLAsset* asset = [AVURLAsset URLAssetWithURL:videoURL options:nil];
    AVAssetImageGenerator* generator = [AVAssetImageGenerator assetImageGeneratorWithAsset:asset];
    generator.appliesPreferredTrackTransform = YES;
    UIImage* image = [UIImage imageWithCGImage:[generator copyCGImageAtTime:CMTimeMake(0, 1) actualTime:nil error:nil]];
    
    return image;
}

-(IBAction)BtnPlayMovie:(id)sender
{
    
    NSURL *movieURL = [NSURL URLWithString:dictForCell[@"video"]];
    
    
    NSString *extension = [movieURL pathExtension];
    if ([extension containsString:@"png"])
    {
        NSLog(@"Image URL: %@", movieURL);
        // Do something with it
    }
    else
    {
        movieController = [[MPMoviePlayerViewController alloc] initWithContentURL:movieURL];
        
        [movieController.view setFrame:CGRectMake (btnVideo.frame.origin.x, btnVideo.frame.origin.y, btnVideo.frame.size.width,  btnVideo.frame.size.height)];
        
        [movieController.moviePlayer play];
        
        [self presentMoviePlayerViewControllerAnimated:movieController];
        
    }
    
    
}
- (void)getApplicantDetail:(NSString *)employeeid  completion:(void (^)(NSString *, NSError *))completion;
{
    __block NSString *respCompNewData = nil;
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/empapplicantdetail.php?empid=%@",employeeid]];

    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompNewData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompNewData, nil);
        
    }] resume];
    
}
- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
        return arrPics.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    static NSString *identifier = @"profilecell";
    
    ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
    
    if([arrPics[indexPath.row] isKindOfClass:[UIImage class]])
    {
        cell.imgMain.image = arrPics[indexPath.row];
    }
    else
    {
        cell.imgMain.imageURL = [NSURL URLWithString:[NSString
                                                      stringWithFormat:@"%@",arrPics[indexPath.row]]];
    }
 
    //vinay here-
    if (cell.imgMain.image)
    {
        [arrayUpdateJobImages replaceObjectAtIndex:indexPath.row withObject:cell.imgMain.image];
     
    }
    
       cell.btnDeleteImg.tag = indexPath.row;
    
    //vinay here-
    [cell.btnDeleteImg addTarget:self action:@selector(btnDelete:) forControlEvents:UIControlEventTouchUpInside];
    
    return cell;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    
    if([ [ UIScreen mainScreen ] bounds ].size.height > 568)
    {
        return CGSizeMake(160,160);
    }
    else
    {
        return CGSizeMake(130,130);
    }
}
- (void)collectionView:(UICollectionView *)collectionView
didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
//        [arrPics removeObjectAtIndex:indexPath.row];
//    //vinay here-
//    isEditJobImages =YES;
//    [arrayUpdateJobImages removeObjectAtIndex:indexPath.row];
//    NSLog(@"%@ arrayUpdateJobImages %@", arrPics,arrayUpdateJobImages);
//
        [colJobImages reloadData];
  
//    if(arrayUpdateJobImages.count>0)
//    {
//        PictureView *pictureView = [[PictureView alloc] initWith:arrayUpdateJobImages[indexPath.row]];
//
//        [self presentViewController:pictureView animated:YES completion:nil];
//    }
    
}

//vinay here-
-(void)btnDelete:(UIButton *)sender
{
    
    [arrPics removeObjectAtIndex:sender.tag];
    //vinay here-
    isEditJobImages =YES;
    [arrayUpdateJobImages removeObjectAtIndex:sender.tag];
    
    [colJobImages reloadData];
}
-(void)bindrefview
{
    lblJobRefName.text = [[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][1];
    
    lblJobRefCompany.text = [[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][2];
    
    //lblJobRefPhone.text = [[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][3];
    
    [btnPre setHidden:YES];
    
    [tblRefs reloadData];
    //vinay here-
    [tbllastRefs reloadData];
}
-(IBAction)NextRefs:(id)sender
{
    lblJobRefName.text = [[arrayOfJobRefs objectAtIndex:nextcnt1-1]componentsSeparatedByString:@"|"][1];
    
    lblJobRefCompany.text = [[arrayOfJobRefs objectAtIndex:nextcnt1-1]componentsSeparatedByString:@"|"][2];
    
    lblJobRefPhone.text = [[arrayOfJobRefs objectAtIndex:nextcnt1-1]componentsSeparatedByString:@"|"][3];
    
    nextcnt1 = nextcnt1-1;
    
    if(nextcnt1 >0)
    {
        [btnNext setHidden:false];
        
    }
    else
    {
        [btnNext setHidden:true];
    }
    
    if (nextcnt1 == [arrayOfJobRefs count]-1) {
        [btnPre setHidden:true];
    }
    else{
        [btnPre setHidden:false];
    }
    
}
-(IBAction)PreRefs:(id)sender
{
    lblJobRefName.text = [[arrayOfJobRefs objectAtIndex:nextcnt1]componentsSeparatedByString:@"|"][1];
    
    lblJobRefCompany.text = [[arrayOfJobRefs objectAtIndex:nextcnt1]componentsSeparatedByString:@"|"][2];
    
    lblJobRefPhone.text = [[arrayOfJobRefs objectAtIndex:nextcnt1]componentsSeparatedByString:@"|"][3];
    
    nextcnt1 = nextcnt1+1;
    
    if (nextcnt1 == [arrayOfJobRefs count]) {
        [btnPre setHidden:true];
    }
    else{
        [btnPre setHidden:false];
    }
    if(nextcnt1 >0)
    {
        [btnNext setHidden:false];
        
    }
    else
    {
        [btnNext setHidden:true];
    }
    
}
- (IBAction)btnDateTapped:(id)sender {
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, 300, self.view.frame.size.width, 500)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckDate = [[UIDatePicker alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 300)];
    
    pckDate.datePickerMode = UIDatePickerModeDate;
    
    [pckDate setMinimumDate: [NSDate date]];
    
    // [pckDate addTarget:self action:@selector(LabelChange:) forControlEvents:UIControlEventValueChanged];
    
    [viewForDatePicker addSubview:pckDate];
    
    [popOverForDatePicker.view addSubview:viewForDatePicker];
    
    close3Button = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    close3Button.momentary = YES;
    close3Button.frame = CGRectMake(self.view.frame.size.width-60, 305.0f, 50.0f, 30.0f);
    
    [close3Button addTarget:self action:@selector(AddStartDate:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:close3Button];
    
    cancel3Button = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancel3Button.momentary = YES;
    cancel3Button.frame = CGRectMake(10, 305.0f, 50.0f, 30.0f);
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
    
    availbility.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate:pckDate.date]];
}
-(void)dismissActionSheet:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
}
- (IBAction)btnSettingsPressed:(UIButton*)sender
{
    if(btnSettings.tag == 11)
    {
        btnSettings.tag = 12;
        
        NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
        
        [userDefaults setBool:YES forKey:@"isChatAccess"];
        
        [btnSettings setImage:[UIImage imageNamed:@"button_on.png"] forState:UIControlStateNormal];
    }
    else
    {
        btnSettings.tag = 11;
        
        NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
        
        [userDefaults setBool:NO forKey:@"isChatAccess"];
        
        [btnSettings setImage:[UIImage imageNamed:@"button_off.png"] forState:UIControlStateNormal];
        
    }
}
- (IBAction)videotapped:(id)sender
{
    [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Video"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Video";
    NSString *fromCamera = @"Record Video";
    NSString *cancelTitle = @"Cancel Button";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromGallary,fromCamera, nil];
    
    [actionSheet showInView:self.view];
    
    
}
-(IBAction)btnimageClick:(id)sender
{
    [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Picture"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Photo";
    NSString *fromCamera = @"Take Photo";
    NSString *cancelTitle = @"Cancel Button";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromGallary,fromCamera, nil];
    
    [actionSheet showInView:self.view];
    
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSString *buttonTitle = [actionSheet buttonTitleAtIndex:buttonIndex];
    
    if  ([buttonTitle isEqualToString:@"Destructive Button"]) {
        NSLog(@"Destructive pressed --> Delete Something");
        
    }
    if ([buttonTitle isEqualToString:@"Take Photo"]) {
        NSLog(@"Camera Click");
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
        NSLog(@"Choose Existing");
        UIImagePickerController *picker = [[UIImagePickerController alloc] init];
        picker.delegate = self;
        picker.allowsEditing = YES;
        picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
        [self presentViewController:picker animated:YES completion:NULL];
        
    }
    if ([buttonTitle isEqualToString:@"Record Video"]) {
        NSLog(@"Choose Existing");
        if ([UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
            
            UIImagePickerController *picker = [[UIImagePickerController alloc] init];
            picker.delegate = self;
            picker.allowsEditing = YES;
            picker.sourceType = UIImagePickerControllerSourceTypeCamera;
            picker.mediaTypes = [[NSArray alloc] initWithObjects: (NSString *) kUTTypeMovie, nil];
            
            [self presentViewController:picker animated:YES completion:NULL];
        }
        
    }
    if ([buttonTitle isEqualToString:@"Choose Existing Video"]) {
        NSLog(@"Choose Existing");
        UIImagePickerController *videoPicker = [[UIImagePickerController alloc] init];
        videoPicker.delegate = self;
        // videoPicker.modalPresentationStyle = UIModalPresentationCurrentContext;
        // This code ensures only videos are shown to the end user
        videoPicker.mediaTypes = @[(NSString*)kUTTypeMovie, (NSString*)kUTTypeAVIMovie, (NSString*)kUTTypeVideo, (NSString*)kUTTypeMPEG4];
        
        [self presentViewController:videoPicker animated:YES completion:nil];
        
    }
    if ([buttonTitle isEqualToString:@"Cancel Button"]) {
        NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    
    if([info[UIImagePickerControllerMediaType] isEqualToString:(__bridge NSString *)(kUTTypeImage)])
    {
        UIImage *selectedImage = info[UIImagePickerControllerEditedImage];
        
        [arrPics addObject:selectedImage];
        //vinay here-
        isEditJobImages =YES;
        [arrayUpdateJobImages addObject:selectedImage];
      //  NSLog(@"%@,arrayUpdateJobImages %@", arrPics,arrayUpdateJobImages);
        
        [colJobImages reloadData];
        
        
        
        
        [picker dismissViewControllerAnimated:YES completion:NULL];
    }
    else
    {
        self.videoURL = info[UIImagePickerControllerMediaURL];
        
        
        [picker dismissViewControllerAnimated:YES completion:NULL];
        
        //  txtVideo.placeholder = @"Video Selected";
        //vinay here-
        AVURLAsset *sourceAsset = [AVURLAsset URLAssetWithURL:self.videoURL options:nil];
        CMTime duration = sourceAsset.duration;
        
        NSLog(@"seconds = %f", CMTimeGetSeconds(duration));
        
        if (CMTimeGetSeconds(duration)>30)
        {
            [CommonFunctions AlertWithMsg:@"Please choose video less than 30 seconds."];
        }else
        {
            self.videoController = [[MPMoviePlayerController alloc] init];
            
            [self.videoController setContentURL:self.videoURL];
            [self.videoController.view setFrame:CGRectMake (btnVideo.frame.origin.x, btnVideo.frame.origin.y, btnVideo.frame.size.width,  btnVideo.frame.size.height)];
            
            [scrlView addSubview:self.videoController.view];
            
            [self.videoController play];
            
        }
        

    }

}
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
}
- (IBAction)chooseKeywordTapped:(id)sender
{
    ChooseKeywordsViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ChooseKeywordsVC"];
    
    jobdetailVC.addedKeywords = jobKeywords.text;
    jobdetailVC.availableStr = availbility.text;
    jobdetailVC.categoryID =[dictForCell valueForKey:@"catid"];
    jobdetailVC.categoryName =[dictForCell valueForKey:@"catname"];
    [self.navigationController pushViewController:jobdetailVC animated:YES];

}
-(IBAction)UpdateProfile:(id)sender
{
    //vinay here-
    
    if (arrayUpdateJobImages.count==0)
    {
        [CommonFunctions AlertWithMsg:@"Please select atleast one image."];
    } else
    {
     [ProgressHUD show:nil Interaction:NO];
    
    NSString *keywords = [jobKeywords.text stringByReplacingOccurrencesOfString:@","
                                                              withString:@", "];
    
//    [[RegisterAPI sharedRegisterAPI] makeEmployeeUpdateRequest: [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]: keywords: availbility.text completion:^(NSString *result, NSError *err)
        
         [[RegisterAPI sharedRegisterAPI] makeEmployeeUpdateRequest: [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]: keywords: availbility.text: [dictForCell valueForKey:@"catid"]: [dictForCell valueForKey:@"catname"] completion:^(NSString *result, NSError *err)
     {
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
                        
                        if(!self.videoURL && !isEditJobImages)
                        {
                         [CommonFunctions AlertWithMsg:@"Updated successfully."];
                             [ProgressHUD dismiss];
                        }
                        
                        
                            if(self.videoURL)
                            {
                                //vinay here-
                                [ProgressHUD show:nil Interaction:NO];
                                
                                NSData *videoData = [NSData dataWithContentsOfURL:self.videoURL];
                                
                                [[RegisterAPI sharedRegisterAPI] makePostPicRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :videoData :@"video" completion:^(NSString *result, NSError *err) {
                                    
                                    if (!err && result)
                                    {
                                        
                                        SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                                        
                                        NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                                        
                                                
                                                if(!isEditJobImages)
                                                {
                                                    [CommonFunctions AlertWithMsg:@"Updated successfully."];
                                                    [ProgressHUD dismiss];
                                                }

                                    }
                                    
                                    
                                }];
                            }
                        
                        if(isEditJobImages==YES)
                        {
                                checkCounter  = 0 ;
                                [self updateJobImages];
                            
 
                        }
                            
                        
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



-(void)updateJobImages
{
  
    //vinay here-
                                //for(int i=0;i<arrayUpdateJobImages.count;i++)
                                {
                                    [ProgressHUD show:nil Interaction:NO];
                                    
                                    UIImage * image = [CommonFunctions imageWithImage:arrayUpdateJobImages[checkCounter] scaledToSize:CGSizeMake(200, 200)];


                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
                                    
                                    NSString* isfirst_jobImage;
                                    if (checkCounter==0) {
                                        isfirst_jobImage =@"1";
                                    } else {
                                        isfirst_jobImage =@"0";
                                    }

                                    [[RegisterAPI sharedRegisterAPI] emyeditfileupload:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"image" :isfirst_jobImage completion:^(NSString *result, NSError *err) {

                                        if (!err && result)
                                        {

                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];

                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];

                                            if (dic)
                                            {
                                                if ([dic[@"status"] integerValue] == 1)
                                                {
                                                    checkCounter = checkCounter+1;
                                                    if(checkCounter>= arrayUpdateJobImages.count)
                                                    {
                                                        [CommonFunctions AlertWithMsg:@"Updated successfully."];
                                                        [ProgressHUD dismiss];
                                                    }
                                                    else{
                                                        [self updateJobImages];
                                                    }
                                                }
                                            }
                                        }


                                    }];
                                }
}

#pragma mark UITableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    if (tableView==tbllastRefs)
    {
        return arrayOfLastJobRefs.count;
    }
    return arrayOfJobRefs.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    ApplicantTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"EmpProfileTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
    
    if (cell == nil)
    {
        cell = [[ApplicantTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
    
    if (tableView==tbllastRefs)
    {
        cell.lbllastJobTitle.text =  [NSString stringWithFormat:@"%@",[[arrayOfLastJobRefs objectAtIndex:indexPath.row] componentsSeparatedByString:@"|"][0]];
        
        
        cell.lblastJobDesc.text = [[arrayOfLastJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][1];
        
        cell.lbllastDistance.text = [[arrayOfLastJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][2];
        
        
    }else
    {
        cell.lblJobTitle.text =  [NSString stringWithFormat:@"%@",[[arrayOfJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][0]];
        
        cell.lblJobDesc.text = [[arrayOfJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][1];
        
        cell.lblDistance.text = [[arrayOfJobRefs objectAtIndex:indexPath.row]componentsSeparatedByString:@"|"][2];
        
    }

    
    return cell;
}
-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
   
    UITableViewRowAction *button;
    
    if (tableView==tbllastRefs)
    {
        button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Remove" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                  {
                      [arrayOfLastJobRefs removeObjectAtIndex:indexPath.row];
                      [tbllastRefs reloadData];
                  }];
        
    }else
    {
        button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Remove" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
                                        {
                                            [arrayOfJobRefs removeObjectAtIndex:indexPath.row];
                                            [tblRefs reloadData];
                                        }];
        
    }

    button.backgroundColor = [CommonFunctions colorWithHexString:@"CECECE"];
    
    
    return @[button];
    
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}

//vinay here
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return NO;
}


@end
