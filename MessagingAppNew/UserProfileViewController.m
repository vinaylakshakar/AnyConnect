
#import "UserProfileViewController.h"
#import "RegisterAPI.h"
#import "ApplyJobAPI.h"
#import "ApplicationCollectionViewCell.h"
#import "PictureView.h"
#import "ChatView.h"
#import "CallingManager.h"

@interface UserProfileViewController ()
{
    NSMutableArray *imageData;
    NSMutableDictionary *userDetailsAPI;
    NSString * usersID;
    NSMutableArray *arrQualification;
    NSMutableArray *imgData,*arrayOfJobRefs;
}
@end

@implementation UserProfileViewController


- (void)viewDidLoad {
    [super viewDidLoad];

    imageData = [[NSMutableArray alloc]init];
    arrQualification = [[NSMutableArray alloc]init];
    imgData = [[NSMutableArray alloc]init];
    
    _userPoints.text =@"";
    _displayName.text =@"";
    
    //       for (int valcount = 0;valcount<_arrUserDetails.count; valcount++)
    //    {
    usersID = [[NSUserDefaults standardUserDefaults] objectForKey:@"selectedUserID"];
    //userID = @"177";
    [ProgressHUD show:nil Interaction:NO];
    
    //vinay here-
    _profilePicture.image =[UIImage imageNamed:@"no_image_small.png"];
    //    }
    [self userData];
}

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[self navigationController] setNavigationBarHidden:YES animated:YES];
}
- (IBAction)backBtnAction:(UIButton *)sender {
    
    [self.navigationController popViewControllerAnimated:YES];
    
   // [[self presentingViewController] dismissViewControllerAnimated:NO completion:nil];
    
}
-(IBAction)CallUser:(id)sender
{
    isFromCall = YES;
    
    [[CallingManager sharedManager] callUser:callingphone :self.navigationController];
    //vinay here-
    [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :usersID :@"call"];
    
}


-(IBAction)ChatUser:(id)sender
{
    //callingphone = userDetailsAPI[@"mobile"];
    
    [self selectUserfromDB:callingphone];
    //vinay here-
//    [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :usersID :@"message"];
}

-(void)selectUserfromDB:(NSString *)phoneno
{
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], [NSString stringWithFormat:@"%@@silstonegroup.com",phoneno]];
    
    RLMResults *dbuser2 = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
    
    DBUser *dbuser = dbuser2[0];
    
    NSDictionary *dictionary = StartPrivateChat(dbuser);
    
    ChatView *chatView = [[ChatView alloc] initWith:dictionary];
    chatView.hidesBottomBarWhenPushed = YES;
    
    [chatView.navigationController.navigationBar setHidden:NO];
    [self.navigationController pushViewController:chatView animated:YES];
}


- (void)userData{

    [self getApplicantDetail:usersID completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            // userData = [[NSMutableArray alloc] init];
                            userDetailsAPI = [[dic[@"info"] objectAtIndex:0] mutableCopy];
                            NSString *fname = userDetailsAPI[@"fname"];
                            NSString *lname = userDetailsAPI[@"lname"];

                            _displayName.text =[NSString stringWithFormat:@"%@ %@",fname, lname];
                            _userPoints.text = userDetailsAPI[@"email"];
                            
                            _profilePicture.layer.cornerRadius = _profilePicture.frame.size.width / 2;
                            _profilePicture.layer.masksToBounds = YES;
                            _profilePicture.imageURL = [NSURL URLWithString:userDetailsAPI[@"profilepic"]];
                            
                             imageData = userDetailsAPI[@"experience"];
                             imgData = userDetailsAPI[@"experience"];
                            //[imgData addObject:userDetailsAPI[@"photo"]] ;
                            //NSURL *videoURL = [NSURL URLWithString:[imgData objectAtIndex:0]];
                            //vinay here-
                            arrayOfJobRefs = [userDetailsAPI[@"jobref"] mutableCopy];
                            
                            if (([userDetailsAPI[@"qualityscore"] intValue]==0)) {
                                _userPoints.text = @"Quality Score: N/A";
                            } else {
                                
                                _userPoints.text = [NSString stringWithFormat:@"Quality Score: %@%%",[userDetailsAPI[@"qualityscore"] stringValue]];
                            }
                            
                            
                            if(arrayOfJobRefs.count>0&&![[arrayOfJobRefs objectAtIndex:0] isEqualToString:@""])
                            {
                                //vinay here-
                                lblJobRefName.text = [NSString stringWithFormat:@"%@",[[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][0]];
                                
                                lblJobRefCompany.text = [[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][1];
                                
                                lblJobRefPhone.text = [[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][2];

                            }else
                            {
                                lblJobRefCompany.text =@"There is no job Reference";
                            }
                            
                            UIFont *font1 = [UIFont fontWithName:@"Poppins-SemiBold" size:17];
                            NSDictionary *arialDict = [NSDictionary dictionaryWithObject: font1 forKey:NSFontAttributeName];
                            NSMutableAttributedString *aAttrString1 = [[NSMutableAttributedString alloc] initWithString:@"About me: " attributes: arialDict];
                            
                            UIFont *font2 = [UIFont fontWithName:@"Poppins-Regular" size:15];
                            NSDictionary *arialDict2 = [NSDictionary dictionaryWithObject: font2 forKey:NSFontAttributeName];
                            NSMutableAttributedString *aAttrString2 = [[NSMutableAttributedString alloc]
                                                                       initWithString:userDetailsAPI[@"achievements"] attributes: arialDict2];
                            [aAttrString1 appendAttributedString:aAttrString2];
                            [aAttrString1 setAttributes:@{NSForegroundColorAttributeName:[UIColor colorWithRed:0.17 green:0.73 blue:0.98 alpha:1.0]}
                                         range:(NSRange){0,9}];
                            self.tvjobdesc.attributedText = aAttrString1;

                            
//                            self.tvjobdesc.attributedText = [NSString stringWithFormat:@"About me: %@",userDetailsAPI[@"achievements"]];
                            [self setRatings];
                            NSURL *videoURL = [NSURL URLWithString:[imageData objectAtIndex:0]];
                            
                            //  NSURL *videoURL = [imgData objectAtIndex:0];
                            if([videoURL  isEqual: @""] || [videoURL  isEqual: @"null"]){
                                _btnVideo.image = [UIImage imageNamed:@"noImageVideoBackground.png"];
                            }else{
                                _btnVideo.imageURL = videoURL;
                            }
                            callingphone = userDetailsAPI[@"phone"];
                            //[arrQualification addObject:userDetailsAPI[@"splqualification"]];
                            arrQualification = userDetailsAPI[@"splqualification"];
                            [_qualityQualificationCV reloadData];
                            [_photosCV reloadData];
                            [ProgressHUD dismiss];
                        }
                        else
                        {
                            [ProgressHUD dismiss];
                            [CommonFunctions AlertWithMsg:@"Unable to get details, Please try again later."];
                        }
                    }
                    else
                    {
                        [ProgressHUD dismiss];
                        [CommonFunctions AlertWithMsg:@"Unable to get details, Please try again later."];
                    }
                }
                else
                {
                    [ProgressHUD dismiss];
                    [CommonFunctions AlertWithMsg:@"Unable to get details, Please try again later."];
                }
            });
        }
        
    }];
}

//vinay here-
- (void)getApplicantDetail:(NSString *)employeeid  completion:(void (^)(NSString *, NSError *))completion;
{
    __block NSString *respCompNewData = nil;
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/empapplicantdetail.php?empid=%@",employeeid]];
    
    NSLog(@"profile %@",url);
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompNewData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompNewData, nil);
        
    }] resume];
    
}


//vinay here-
-(void)setRatings
{
    if ([userDetailsAPI[@"avgrating"] integerValue]>=1)
    {
        [self.firstRatingBtn setSelected:YES];
    }
    if ([userDetailsAPI[@"avgrating"] integerValue]>=2)
    {
        [self.secondRatingBtn setSelected:YES];
    }
    if ([userDetailsAPI[@"avgrating"] integerValue]>=3)
    {
        [self.thirdRatingBtn setSelected:YES];
    }
    if ([userDetailsAPI[@"avgrating"] integerValue]>=4)
    {
        [self.fourthRatingBtn setSelected:YES];
    }
    if ([userDetailsAPI[@"avgrating"] integerValue]>=5)
    {
        [self.fifthRatingBtn setSelected:YES];
    }
    
    
    
}

//vinay here-
-(void)sendNotification:(NSString *)senderID :(NSString *)recieverID :(NSString *)notificationType
{
    [[ApplyJobAPI sharedApplyJobAPI] sendNotification:senderID :recieverID :notificationType completion:^(NSString *result, NSError *err) {
        
        //    [ApplyJobAPI makeListApplicantRequest:@"9" : @"34" : @"5" completion:^(NSString *result, NSError *err) {
        
        if (![NSThread isMainThread]) {
            
            dispatch_sync(dispatch_get_main_queue(), ^{
                if (!err && result)
                {
                    [ProgressHUD dismiss];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    if (dic)
                    {
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            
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

-(IBAction)BtnPlayMovie:(id)sender
{
    NSURL *movieURL = [NSURL URLWithString:userDetailsAPI[@"video"]];
//    if([movieURL  isEqual: @""] || [movieURL  isEqual: @"null"]){
//        _btnVideo.image = [UIImage imageNamed:@"noImageVideoBackground.png"];
//    }else{
//        _btnVideo.imageURL = [NSURL URLWithString:[imgData objectAtIndex:0]];
//    }
    
    movieController = [[MPMoviePlayerViewController alloc] initWithContentURL:movieURL];
    
    [movieController.view setFrame:CGRectMake (_btnVideo.frame.origin.x, _btnVideo.frame.origin.y, _btnVideo.frame.size.width,  _btnVideo.frame.size.height)];
    
    [movieController.moviePlayer play];
    
    [self presentMoviePlayerViewControllerAnimated:movieController];
    
}

- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
    if(view == _qualityQualificationCV){
        return arrQualification.count;
    }
    else{
        return imgData.count;
    }
    
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    if(cv == _qualityQualificationCV){
        
        static NSString *identifier = @"jobdetailcell";
        ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
        cell.imgMain.imageURL = [NSURL URLWithString:[NSString
                                                      stringWithFormat:@"%@",arrQualification[indexPath.row]]];
        
        return cell;
    }
    else{
        static NSString *identifier = @"jobdetailcell1";
        ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
        cell.imgMain.imageURL = [NSURL URLWithString:[NSString
                                                      stringWithFormat:@"%@",imgData[indexPath.row]]];
        
        return cell;
    }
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

