

#import "JobDetailViewController.h"
#import "ApplyJob1ViewController.h"
#import "ReportaJobViewController.h"
#import "VideoView.h"
#import "ApplicationCollectionViewCell.h"
#import "PictureView.h"

@interface JobDetailViewController ()
{
    NSMutableArray *arrPics;
   
}
@end

@implementation JobDetailViewController
@synthesize dicJob;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
   
    
    lblJobTitle.text = dicJob[@"title"];
    
    lblBusinessName.text = dicJob[@"bname"];
    
    lblAdress1.text =  dicJob[@"address"];
    
    lblAdress2.text = [NSString stringWithFormat:@"%@, %@",dicJob[@"city"],dicJob[@"state"]];
    
    lblAdress3.text = dicJob[@"zip"];
    
    lblAddress4.text =dicJob[@"country"];
    
   // lblJobDesc.text = dicJob[@"desc"];
    
    
    NSString *myNewLineStr = @"\n";
    
    NSString *myLabelText = [dicJob[@"desc"] stringByReplacingOccurrencesOfString:@"\\n" withString:myNewLineStr];
    
    lblJobDesc.text = myLabelText;
    
    lblExpDateTime.text = [NSString stringWithFormat:@"%@ -  %@",dicJob[@"startdate"],dicJob[@"expirydate"]];
    
    lblprice.text = [NSString stringWithFormat:@"%@ %@",@"£",dicJob[@"pricerange"]];
    //lblprice.text = dicJob[@"pricerange"];
    [lblprice.text stringByReplacingOccurrencesOfString:@"(null)"
                                   withString:@""];
    
    lblJobType.text = dicJob[@"jobtype"];
    
    arrPics = dicJob[@"image"];
    
//    @try{
//
//        NSURL *videoURL = [NSURL URLWithString:[dicJob[@"image"] objectAtIndex:0]];
//        if([videoURL  isEqual: @""] || [videoURL  isEqual: @"null"]){
//            btnVideo.image = [UIImage imageNamed:@"noImageVideoBackground.png"];
//        }else{
//            //btnVideo.imageURL = [NSURL URLWithString:[dicJob[@"image"] objectAtIndex:0]];
//            NSURL *movieURL = [NSURL URLWithString:dicJob[@"video"]];
//            btnVideo.image =[self firstFrame:movieURL];
//        }
//
//    }
//    @catch(NSException *ex)
//    {
//
//    }
    
    //vinay here-
//    btnVideo.layer.borderWidth = 10;
//    btnVideo.layer.borderColor = [UIColor whiteColor].CGColor;
    
    NSLog(@"%@",dicJob);
    
     NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    if([[userDefaults objectForKey:@"userType"] isEqualToString:@"employee"])
    {
        if([_isApplied isEqualToString:@"yes"])
        {
            [btnApplyJob setHidden:YES];
            
            [btnReportJob setHidden:YES];
            
            _heightContrant.constant = 0;

        }
        else
        {
            [btnApplyJob setHidden:NO];
        
            [btnReportJob setHidden:NO];
            
            _heightContrant.constant = 108;
        }
    }
    else
    {
        [btnApplyJob setHidden:YES];
        
        [btnReportJob setHidden:YES];
        
        _heightContrant.constant = 0;

    }

    
}
-(void)viewWillAppear:(BOOL)animated
{
    @try{
        
        NSURL *videoURL = [NSURL URLWithString:[dicJob[@"image"] objectAtIndex:0]];
        if([videoURL  isEqual: @""] || [videoURL  isEqual: @"null"]){
            btnVideo.image = [UIImage imageNamed:@"noImageVideoBackground.png"];
        }else{
            //btnVideo.imageURL = [NSURL URLWithString:[dicJob[@"image"] objectAtIndex:0]];
            
            dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
            dispatch_async(queue, ^{
                //do your work in the background here
                dispatch_async(dispatch_get_main_queue(), ^{
                    //tell the main UI thread here
                    NSURL *movieURL = [NSURL URLWithString:dicJob[@"video"]];
                    btnVideo.image =[self firstFrame:movieURL];
                });
            });
           
        }
        
    }
    @catch(NSException *ex)
    {
        
    }
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

//vinay here-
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
    NSURL *movieURL = [NSURL URLWithString:dicJob[@"video"]];
    if([movieURL  isEqual: @""] || [movieURL  isEqual: @"null"]){
        btnVideo.image = [UIImage imageNamed:@"noImageVideoBackground.png"];
    }else{
        btnVideo.imageURL = [NSURL URLWithString:[dicJob[@"image"] objectAtIndex:0]];
    }
    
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
-(IBAction)ApplyJobClick:(id)sender
{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    if ([userDefaults valueForKey:@"CheckStepThird"]||[userDefaults valueForKey:@"CheckStepFirst"]||[userDefaults valueForKey:@"CheckStepSecond"])
    {
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect!"
                                     message:@"Your Profile is incomplete. Please Complete you Profile detail."
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        
                                        UIViewController *newTopViewController = [self.storyboard instantiateViewControllerWithIdentifier:@"EOB1VC"];
                                        [self.navigationController pushViewController:newTopViewController animated:YES];
//                                        UINavigationController *empProfileNav =[[UINavigationController alloc]initWithRootViewController:newTopViewController];
//
//                                        [self presentViewController:empProfileNav animated:YES completion:nil];
                                    }];
        UIAlertAction* CncelButton = [UIAlertAction
                                      actionWithTitle:@"Cancel"
                                      style:UIAlertActionStyleDefault
                                      handler:^(UIAlertAction * action) {
                                          //Handle your yes please button action here
                                          [self pushTojobApplyVC];
                                      }];
        
        
        [alert addAction:yesButton];
        [alert addAction:CncelButton];
        
        [self presentViewController:alert animated:YES completion:nil];
    } else
    {
        [self pushTojobApplyVC];
    }
//    NSDictionary *dictForCell =  dicJob ;
//
//    ApplyJob1ViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplyJob1VC"];
//
//    jobID = [dictForCell objectForKey:@"jobid"];
//
//    [self.navigationController pushViewController:jobdetailVC animated:YES];
}

-(void)pushTojobApplyVC
{
    NSDictionary *dictForCell =  dicJob ;
    
    ApplyJob1ViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplyJob1VC"];
    
    jobID = [dictForCell objectForKey:@"jobid"];
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];
    
    
}

-(IBAction)ReportJobClick:(id)sender
{
    
    NSDictionary *dictForCell =  dicJob ;
    
    ReportaJobViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ReportaJobVC"];
    
    jobID = [dictForCell objectForKey:@"jobid"];
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];
}
- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
    return arrPics.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    static NSString *identifier = @"jobdetailcell";
    
    ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
    
    cell.imgMain.imageURL = [NSURL URLWithString:[NSString
                                                  stringWithFormat:@"%@",arrPics[indexPath.row]]];
    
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
    
    @try {
        
        
        ApplicationCollectionViewCell *datasetCell =
        (ApplicationCollectionViewCell *)[collectionView cellForItemAtIndexPath:indexPath];
        
        UIImage * image = [UIImage imageWithCGImage:datasetCell.imgMain.image.CGImage];
        
        PictureView *pictureView = [[PictureView alloc] initWith:image];
        
        [self presentViewController:pictureView animated:YES completion:nil];
        
        
    }
    @catch (NSException *exception) {
        NSLog(@"Exception :%@",exception.debugDescription);
    }
}
@end
