

#import "ApplyJob1ViewController.h"
#import "ApplyJob2ViewController.h"
#import "ApplyJobAPI.h"


@interface ApplyJob1ViewController ()

@end

@implementation ApplyJob1ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

-(IBAction)videochoose:(id)sender
{
    [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Video"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Video";
    NSString *fromCamera = @"Record Video";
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
        self.videoURL = info[UIImagePickerControllerMediaURL];
    
        [picker dismissViewControllerAnimated:YES completion:NULL];
    
    //vinay here-
    //NSURL *sourceMovieURL = [NSURL fileURLWithPath:somePath];
    AVURLAsset *sourceAsset = [AVURLAsset URLAssetWithURL:self.videoURL options:nil];
    CMTime duration = sourceAsset.duration;
    
    if (CMTimeGetSeconds(duration)>30)
    {
        [CommonFunctions AlertWithMsg:@"Please choose video less than 30 seconds."];
    } else {
        self.videoController = [[MPMoviePlayerController alloc] init];
        
        [self.videoController setContentURL:self.videoURL];
        [self.videoController.view setFrame:CGRectMake (self.btnCapVideo.frame.origin.x, self.btnCapVideo.frame.origin.y, self.btnCapVideo.frame.size.width,  self.btnCapVideo.frame.size.height)];
        
        [self.view addSubview:self.videoController.view];
        
        [self.videoController play];
    }
    
//    self.videoController = [[MPMoviePlayerController alloc] init];
//
//    [self.videoController setContentURL:self.videoURL];
//    [self.videoController.view setFrame:CGRectMake (self.btnCapVideo.frame.origin.x, self.btnCapVideo.frame.origin.y, self.btnCapVideo.frame.size.width,  self.btnCapVideo.frame.size.height)];
//
//    [self.view addSubview:self.videoController.view];
//
//    [self.videoController play];

    
}
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
}

-(IBAction)ApplyJobStep1:(id)sender
{
    //vinay here-
    [self.videoController pause];
    
    if ([self validateForm]) {
        
        [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
            
            ApplyJob2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplyJob2VC"];
            
            //[dismiss ProgressHUD]
            [self.navigationController pushViewController:otpVC animated:YES];
            
        }];
        
        //[ProgressHUD ]
        
        
        if(self.videoURL)
        {
            
            NSData *videoData = [NSData dataWithContentsOfURL:self.videoURL];
            
            [[ApplyJobAPI sharedApplyJobAPI] makeApplyJob1Request:jobID :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :videoData completion:^(NSString *result, NSError *err) {
                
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

    }
    

}
- (BOOL)validateForm {
    if(self.videoURL == nil && _btnCheckBox.isSelected==false)
    {
        [CommonFunctions AlertWithMsg:@"Please choose video."];
        return false;
    }
    return true;
}
-(IBAction)UserExsisting:(id)sender
{
    if(_btnCheckBox.isSelected)
    {
        _btnCheckBox.selected = false;
    }
    else
    {
        _btnCheckBox.selected = true;
    }
}

@end
