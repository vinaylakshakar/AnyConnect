
#import "EmployeeOB1ViewController.h"
#import "EmployeeOB2ViewController.h"
#import "RegisterAPI.h"
#import "PictureView.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface EmployeeOB1ViewController ()
{
    CLLocationManager *locationManager;
    CLLocation        *currentLocation;
    CLGeocoder *geocoder;
    NSString *fname;
    NSString *lname;
    MPMoviePlayerViewController *movieController;
    NSMutableDictionary *employeeProfileDict;
}
@end

@implementation EmployeeOB1ViewController
UIImage *selectedImage;
NSString *bemptype;

- (void)viewDidLoad {
    [super viewDidLoad];
    
     bemptype = @"business";
 
       [ProgressHUD show:nil Interaction:NO];
    
    locationManager = [[CLLocationManager alloc] init];
    geocoder = [[CLGeocoder alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];
    
    [CommonFunctions AssignFloatingText :txtBName :@"Business name"];
    [CommonFunctions AssignFloatingText :txtName :@"Your name"];
    [CommonFunctions AssignFloatingText :txtEmail :@"Email address"];
    [CommonFunctions AssignFloatingText :txtVideo :@"Your intro video"];
    [CommonFunctions AssignFloatingText :txtImage :@"Your profile picture"];
       // Do any additional setup after loading the view.
    
    //rajat here-
    fname = [[NSUserDefaults standardUserDefaults] objectForKey:@"userFName"];
    lname = [[NSUserDefaults standardUserDefaults] objectForKey: @"userLName"];
//
    NSString *fullName = [NSString stringWithFormat:@"%@ %@", fname,lname];
    
    //vinay here-
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId == %@", [FUser currentId]];
    
    DBUser *dbuser = [[DBUser objectsWithPredicate:predicate] firstObject];
    
    if (!fname||!lname)
    {
        txtName.text = [[NSString stringWithFormat:@"%@",dbuser.fullname] capitalizedString];
    } else {
        txtName.text = fullName;
    }
    
    //txtName.text = [[NSString stringWithFormat:@"%@",dbuser.fullname] capitalizedString];
    //txtName.text = fullName;
    if(txtName.text == NULL || [txtName.text isEqualToString:@""]){
        txtName.userInteractionEnabled = YES;
    }
    else{
        txtName.userInteractionEnabled = NO;
    }
    //vinay here-
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(doneButtonClick:)
                                                 name:MPMoviePlayerWillExitFullscreenNotification
                                               object:nil];
    //vinay here-
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    if ([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"]) {
        [self updateUserProfile];
    }
}

-(void)updateUserProfile
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    employeeProfileDict= [[userDefaults valueForKey:@"employeeDict"] mutableCopy];
    
    txtEmail.text = [employeeProfileDict valueForKey:@"email"];
    fname = [employeeProfileDict valueForKey:@"fname"];
    lname = [employeeProfileDict valueForKey:@"lname"];
    
    if (fname||lname)
    {
        txtName.text = [NSString stringWithFormat:@"%@ %@",fname,lname];
    }
    
    [lblTitle setHidden:YES];
    [lblinfoLable setHidden:YES];
    
    
    if ([[employeeProfileDict valueForKey:@"bname"] isEqualToString:@"Not Applicable"])
    {
        bemptype = @"individual";
        [btnIndividual setImage:[UIImage imageNamed:@"radio_button_select"] forState:UIControlStateNormal];
        [btnBusiness setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
        txtBName.text = @"Not Applicable";
        txtBName.enabled = false;
    }else
    {
        txtBName.text = [employeeProfileDict valueForKey:@"bname"];
        txtBName.enabled = true;
    }
    
    @try{
        
        UIImageView *videoImage = [[UIImageView alloc]initWithFrame:btnCapVideo.frame];
        //videoImage.imageURL = [NSURL URLWithString:[employeeProfileDict[@"photo"] objectAtIndex:0]];
        NSURL *movieURL = [NSURL URLWithString:employeeProfileDict[@"video"]];
        
        dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
        dispatch_async(queue, ^{
            //do your work in the background here
            dispatch_async(dispatch_get_main_queue(), ^{
                //tell the main UI thread here
                videoImage.image =[self firstFrame:movieURL];
            });
        });
        
        
        [btnCapVideo setImage:[UIImage imageNamed:@"play_icon.png"] forState:UIControlStateNormal];
        [scrlView insertSubview:videoImage belowSubview:btnCapVideo];
        
        imgProfilePic.imageURL = [NSURL URLWithString:[employeeProfileDict[@"photo"] objectAtIndex:0]];
    }
    @catch(NSException *ex)
    {
        
    }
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
- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

//vinay here-
//text Field input validation delegate-

#define ACCEPTABLE_CHARACTERS @" ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string  {
    
    if (textField==txtBName) {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:ACCEPTABLE_CHARACTERS] invertedSet];
        
        NSString *filtered = [[string componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];
        
        return [string isEqualToString:filtered];
    }

    return YES;
}

#pragma mark - Location Delegate

// Location Update
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation
{
    currentLocation = newLocation;
    
    // Stop Location Manager
    [locationManager stopUpdatingLocation];
    
      [ProgressHUD dismiss];
    
    [geocoder reverseGeocodeLocation:currentLocation completionHandler:^(NSArray *placemarks, NSError *error) {
        //        NSLog(@"Found placemarks: %@, error: %@", placemarks, error);
         } ];
    
    
}
-(void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error{

    if([CLLocationManager locationServicesEnabled]){
        
          [ProgressHUD dismiss];
        
        if([CLLocationManager authorizationStatus]==kCLAuthorizationStatusDenied){
            UIAlertView    *alert = [[UIAlertView alloc] initWithTitle:@"App Permission Denied"
                                                               message:@"To re-enable, please go to Settings and turn on Location Service for this app."
                                                              delegate:nil
                                                     cancelButtonTitle:@"OK"
                                                     otherButtonTitles:nil];
            [alert show];
        }
    }
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    return [textField resignFirstResponder];
}

- (IBAction)backtapped:(id)sender {
 
    
    UIAlertController * alert=[UIAlertController alertControllerWithTitle:@"AnyConnect!" message:@"Filled information will be destroyed. would you like to go back?"  preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction* ok = [UIAlertAction
                         actionWithTitle:@"OK"
                         style:UIAlertActionStyleDefault
                         handler:^(UIAlertAction * action)
                         {
                             //vinay here-
                             NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                             if ([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"]) {
                                 [self.navigationController popViewControllerAnimated:YES];
                             }else
                             {
                                 [self.slidingViewController anchorTopViewTo:ECRight];
                             }
                         }];
    
    UIAlertAction* Cancel = [UIAlertAction
                         actionWithTitle:@"Cancel"
                         style:UIAlertActionStyleDefault
                         handler:^(UIAlertAction * action)
                         {
                             [alert dismissViewControllerAnimated:YES completion:nil];
                         }];
    
    [alert addAction:ok];
    [alert addAction:Cancel];

    [self presentViewController:alert animated:YES completion:nil];
    
//    [self dismissViewControllerAnimated:true completion:nil];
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
//vinay here-
-(void)doneButtonClick:(NSNotification*)aNotification{
    NSNumber *reason = [aNotification.userInfo objectForKey:MPMoviePlayerPlaybackDidFinishReasonUserInfoKey];
    
    if ([reason intValue] == MPMovieFinishReasonUserExited) {
        // Your done button action here
        [self.videoController setScalingMode:MPMovieScalingModeAspectFill];
    }
    
    [self.videoController setScalingMode:MPMovieScalingModeAspectFill];
}


- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSString *buttonTitle = [actionSheet buttonTitleAtIndex:buttonIndex];
    
    if  ([buttonTitle isEqualToString:@"Destructive Button"]) {
       // NSLog(@"Destructive pressed --> Delete Something");
        
    }
    if ([buttonTitle isEqualToString:@"Take Photo"]) {
       // NSLog(@"Camera Click");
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
    if ([buttonTitle isEqualToString:@"Record Video"]) {
        //NSLog(@"Choose Existing");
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
        //NSLog(@"Choose Existing");
        UIImagePickerController *videoPicker = [[UIImagePickerController alloc] init];
        videoPicker.delegate = self;
        // videoPicker.modalPresentationStyle = UIModalPresentationCurrentContext;
        // This code ensures only videos are shown to the end user
        videoPicker.mediaTypes = @[(NSString*)kUTTypeMovie, (NSString*)kUTTypeAVIMovie, (NSString*)kUTTypeVideo, (NSString*)kUTTypeMPEG4];
        
        [self presentViewController:videoPicker animated:YES completion:nil];
        
    }
    if ([buttonTitle isEqualToString:@"Cancel Button"]) {
        //NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    
    if([info[UIImagePickerControllerMediaType] isEqualToString:(__bridge NSString *)(kUTTypeImage)])
    {
        selectedImage = info[UIImagePickerControllerEditedImage];
        
        [picker dismissViewControllerAnimated:YES completion:NULL];
        
        //txtImage.placeholder = @"Image Selected";
        
        imgProfilePic.image = selectedImage;
    }
    else
    {
        self.videoURL = info[UIImagePickerControllerMediaURL];
        
        
        [picker dismissViewControllerAnimated:YES completion:NULL];
        
        //vinay here-
        //NSURL *sourceMovieURL = [NSURL fileURLWithPath:somePath];
        AVURLAsset *sourceAsset = [AVURLAsset URLAssetWithURL:self.videoURL options:nil];
        CMTime duration = sourceAsset.duration;
        
        //NSLog(@"seconds = %f", CMTimeGetSeconds(duration));
        
        if (CMTimeGetSeconds(duration)>30)
        {
            [CommonFunctions AlertWithMsg:@"Please choose video less than 30 seconds."];
        } else
        {
            self.videoController = [[MPMoviePlayerController alloc] init];
            //vinay here-
            [self.videoController setScalingMode:MPMovieScalingModeFill];
            
            [self.videoController setContentURL:self.videoURL];
            [self.videoController.view setFrame:CGRectMake (btnCapVideo.frame.origin.x, btnCapVideo.frame.origin.y, btnCapVideo.frame.size.width,  btnCapVideo.frame.size.height)];
            
            [scrlView addSubview:self.videoController.view];
            
            [self.videoController play];
            
        }
        
        
    }
    
}
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
}

- (IBAction)imagetapped:(id)sender
{
    [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Picture"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Photo";
    NSString *fromCamera = @"Take Photo";
    NSString *cancelTitle = @"Cancel Button";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromGallary,fromCamera, nil];
    
    [actionSheet showInView:self.view];
}

- (IBAction)PostJobTapped:(id)sender {

 if ([self validateForm]) {

        [ProgressHUD show:nil Interaction:NO];

     [[RegisterAPI sharedRegisterAPI] makeEmployeeOnboardStep1:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :@"employee" :bemptype :txtBName.text :fname :lname :txtEmail.text :[NSString stringWithFormat:@"%f",currentLocation.coordinate.latitude] :[NSString stringWithFormat:@"%f",currentLocation.coordinate.longitude] completion:^(NSString *result, NSError *err) {
            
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
//                                NSString *jobId = dic[@"empid"];
//                                jobID = jobId;
                                //vinay here-
                                NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];

                                    if (!selectedImage||!self.videoURL) {
                                        [userDefaults setObject:@"no" forKey:@"CheckStepFirst"];
                                        
                                    }else
                                    {
                                        [userDefaults removeObjectForKey:@"CheckStepFirst"];
                                    }
                                    [userDefaults synchronize];
\
                                
                                
                                if(selectedImage)
                                {
                                    UIImage * image = [selectedImage scaledToSize:CGSizeMake(200, 200)];
                                    
                                    
                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
                                    
                                    
                                        [[RegisterAPI sharedRegisterAPI] makePostPicRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata :@"image" completion:^(NSString *result, NSError *err) {
                                        
                                        if (!err && result)
                                        {
                                            
                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                                            
                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                                            
                                            if (dic)
                                            {
                                                
                                            }
                                        }
                                        
                                         
                                    }];
                                }
                                
                                if(self.videoURL)
                                {
                                    NSData *videoData = [NSData dataWithContentsOfURL:self.videoURL];
                                    
                                    [[RegisterAPI sharedRegisterAPI] makePostPicRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :videoData :@"video" completion:^(NSString *result, NSError *err) {
                                        
                                        if (!err && result)
                                        {
                                           
                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                                            
                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                                            
                                            
                                            if (dic)
                                            {
                                                [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                                EmployeeOB2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"EmployeeOB2VC"];
                                                [ProgressHUD dismiss];
                                                [self.navigationController pushViewController:otpVC animated:YES];
                                                
                                                     }];
                                            }
                                        }
                                        
                                        
                                    }];
                                }else
                                {
                                    
                                    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                        EmployeeOB2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"EmployeeOB2VC"];
                                        [ProgressHUD dismiss];
                                        [self.navigationController pushViewController:otpVC animated:YES];
                                        
                                    }];
                                }
                                
                            }
                            else
                            {
                                [ProgressHUD dismiss];
                                [CommonFunctions AlertWithMsg:dic[@"msg"]];
                            }
                        }
                    }
                    else{
                        [ProgressHUD dismiss];
                        [CommonFunctions AlertWithMsg:@"Error While Uploading Media Please try again"];
                    }
                });
            }
            
        }];
    }
    
}
- (BOOL)validateForm {
    if ([Validate isNull:txtBName.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter Business Name."];
        return false;
    }
    else  if ([Validate isNull:txtName.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter your name."];
        return false;
    }
    else  if (![self validateEmailWithString:txtEmail.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter a valid email address."];
        return false;
    }
    //vinay here-
//    else if(selectedImage==nil || self.videoURL ==nil)
//    {
//        [CommonFunctions AlertWithMsg:@"Please attach image and videos."];
//        return false;
//    }
    return true;
}

- (BOOL)validateEmailWithString:(NSString*)email
{
    NSString *emailRegex = @"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
    NSPredicate *emailTest = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", emailRegex];
    return [emailTest evaluateWithObject:email];
}
- (IBAction)BTypeTapped:(id)sender
{
    [btnBusiness setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    [btnIndividual setImage:[UIImage imageNamed:@"radio_button_deselect"] forState:UIControlStateNormal];
    
    UIButton *btnType = (UIButton *)sender;
    
    [btnType setImage:[UIImage imageNamed:@"radio_button_select"] forState:UIControlStateNormal];
    
    if(btnType.tag==11)
    {
        bemptype = @"business";
        
        txtBName.text = @"";
        txtBName.enabled = true;
        
    }
    else
    {
        bemptype = @"individual";
        
        txtBName.text = @"Not Applicable";
        txtBName.enabled = false;
    }

}
-(IBAction)btnExpandImage:(id)sender
{
    
    if (![self image:imgProfilePic.image isEqualTo:[UIImage imageNamed:@"no_image_icon.png"]])
    {
        PictureView *pictureView = [[PictureView alloc] initWith:imgProfilePic.image];
        
        [self presentViewController:pictureView animated:YES completion:nil];
    }
   
}
//vinay here-
- (BOOL)image:(UIImage *)image1 isEqualTo:(UIImage *)image2
{
    NSData *data1 = UIImagePNGRepresentation(image1);
    NSData *data2 = UIImagePNGRepresentation(image2);
    
    return [data1 isEqual:data2];
}

- (IBAction)btnCapAction:(id)sender {
    
    NSURL *movieURL = [NSURL URLWithString:employeeProfileDict[@"video"]];
    
    
    NSString *extension = [movieURL pathExtension];
    if ([extension containsString:@"png"])
    {
        NSLog(@"Image URL: %@", movieURL);
        // Do something with it
    }
    else
    {
        if (![self image:btnCapVideo.imageView.image isEqualTo:[UIImage imageNamed:@"no_video_icon.png"]])
        {
            movieController = [[MPMoviePlayerViewController alloc] initWithContentURL:movieURL];
            
            [movieController.view setFrame:CGRectMake (btnCapVideo.frame.origin.x, btnCapVideo.frame.origin.y, btnCapVideo.frame.size.width,  btnCapVideo.frame.size.height)];
            
            [movieController.moviePlayer play];
            
            [self presentMoviePlayerViewControllerAnimated:movieController];
        }
       
        
    }
}
@end
