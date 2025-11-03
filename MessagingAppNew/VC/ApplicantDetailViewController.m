

#import "ApplicantDetailViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "ApplyJobAPI.h"
#import "JobAPI.h"
#import "CallingManager.h"
#import "ChatView.h"
#import "PictureView.h"

@interface ApplicantDetailViewController ()
{
    NSMutableArray *arrPics,*arrSpecial;
    NSMutableArray *arrayOfJobRefs;
    int refcnt;
    NSString *userstatus;
}
@end

@implementation ApplicantDetailViewController
@synthesize dicApplicant,strpagename;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    arrayOfJobRefs = [[NSMutableArray alloc]init];
    
    arrPics = [[NSMutableArray alloc]init];
    
    lblName.text = [NSString stringWithFormat:@"%@ %@",dicApplicant[@"fname"],dicApplicant[@"lname"]];
    
    arrayOfJobRefs = dicApplicant[@"jobref"];
   
    arrPics = dicApplicant[@"photo"];
    
//    arrSpecial = dicApplicant[@"splqualification"];
    //vinay here-
     arrSpecial = dicApplicant[@"jobimages"];
    
    lblJobVideo.imageURL =  [NSURL URLWithString:[NSString
                                                  stringWithFormat:@"%@",arrPics[0]]];
    if(arrayOfJobRefs.count>0&&![[arrayOfJobRefs objectAtIndex:0] isEqualToString:@""])
    {
        //lblJobRefName.text = [[arrayOfJobRefs lastObject]componentsSeparatedByString:@"|"][0];
        //vinay here-
        lblJobRefName.text = [NSString stringWithFormat:@"%@ %@",[[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][0],[[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][1]];
        
        lblJobRefCompany.text = [[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][2];
        
        lblJobRefPhone.text = [[arrayOfJobRefs objectAtIndex:0]componentsSeparatedByString:@"|"][3];
        
//        refcnt = arrayOfJobRefs.count;
       //vinay here-
       refcnt = 1;
    }else
    {
        lblJobRefCompany.text =@"There is no job Reference";
    }
    
    if([dicApplicant[@"fav"] intValue] == 0)
    {
        btnFav.tag = 11;
        
        [btnFav setImage:[UIImage imageNamed:@"favorites_icon.png"] forState:UIControlStateNormal];
    }
    else
    {
        btnFav.tag = 12;
        [btnFav setImage:[UIImage imageNamed:@"favorites_select_icon.png"] forState:UIControlStateNormal];
    }
    
    //tvjobdesc.text = dicApplicant[@"achievements"];
    
    UIFont *font1 = [UIFont fontWithName:@"Poppins-SemiBold" size:17];
    NSDictionary *arialDict = [NSDictionary dictionaryWithObject: font1 forKey:NSFontAttributeName];
    NSMutableAttributedString *aAttrString1 = [[NSMutableAttributedString alloc] initWithString:@"About me: " attributes: arialDict];
    
    UIFont *font2 = [UIFont fontWithName:@"Poppins-Regular" size:15];
    NSDictionary *arialDict2 = [NSDictionary dictionaryWithObject: font2 forKey:NSFontAttributeName];
    
    if (dicApplicant[@"achievements"]) {
        NSMutableAttributedString *aAttrString2 = [[NSMutableAttributedString alloc]
                                                   initWithString:dicApplicant[@"achievements"] attributes: arialDict2];
        [aAttrString1 appendAttributedString:aAttrString2];
        [aAttrString1 setAttributes:@{NSForegroundColorAttributeName:[UIColor colorWithRed:0.17 green:0.73 blue:0.98 alpha:1.0]}
                              range:(NSRange){0,9}];
        tvjobdesc.attributedText = aAttrString1;
    }


    if(refcnt >=arrayOfJobRefs.count)
    {
        [btnNext setHidden:true];
    }
    else
    {
        if (![[arrayOfJobRefs objectAtIndex:0] isEqualToString:@""]) {
            [btnNext setHidden:false];
        }
        
    }
    // Do any additional setup after loading the view.
    
    //vinay here-
   // profilepic.imageURL = [NSURL URLWithString:[NSString stringWithFormat:@"%@",dicApplicant[@"photo"]]];
    profilepic.imageURL = [NSURL URLWithString:[NSString stringWithFormat:@"%@",dicApplicant[@"profilepic"]]];
    
    if (([dicApplicant[@"qualityscore"] intValue]==0)) {
        lblPoints.text = @"Quality Score: N/A";
    } else {
        
        lblPoints.text = [NSString stringWithFormat:@"Quality Score: %@%%",[dicApplicant[@"qualityscore"] stringValue]];
    }
    
    
  //  profilepic.set
    
    profilepic.layer.cornerRadius = profilepic.frame.size.width / 8;
//
    //profilepic.layer.cornerRadius = profilepic.frame.size.width / 2;
    
    profilepic.clipsToBounds = true;
    
    [self setRatings];
    
    if([strpagename isEqualToString:@"favourite"])
    {
        [btnReject setHidden:YES];
        [btnShortList setHidden:YES];
        [btnFav setHidden:YES];
    }
    else
    {
        
        [btnReject setHidden:NO];
        [btnShortList setHidden:NO];
        [btnFav setHidden:NO];
    }
    
    userstatus = dicApplicant[@"emystatus"];
    
     [self BindButtons];
}
-(void)viewWillAppear:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:YES];
}

//vinay here-
-(void)setRatings
{
    if ([dicApplicant[@"avgrating"] integerValue]>=1)
    {
        [self.firstRatingBtn setSelected:YES];
    }
    if ([dicApplicant[@"avgrating"] integerValue]>=2)
    {
        [self.secondRatingBtn setSelected:YES];
    }
    if ([dicApplicant[@"avgrating"] integerValue]>=3)
    {
        [self.thirdRatingBtn setSelected:YES];
    }
    if ([dicApplicant[@"avgrating"] integerValue]>=4)
    {
        [self.fourthRatingBtn setSelected:YES];
    }
    if ([dicApplicant[@"avgrating"] integerValue]>=5)
    {
       [self.fifthRatingBtn setSelected:YES];
    }

 
 
}

-(IBAction)NextRefs:(id)sender
{
    
    //vinay here-
    lblJobRefName.text = [NSString stringWithFormat:@"%@ %@",[[arrayOfJobRefs objectAtIndex:refcnt]componentsSeparatedByString:@"|"][0],[[arrayOfJobRefs objectAtIndex:refcnt]componentsSeparatedByString:@"|"][1]];
    
    lblJobRefCompany.text = [[arrayOfJobRefs objectAtIndex:refcnt]componentsSeparatedByString:@"|"][2];
    
    lblJobRefPhone.text = [[arrayOfJobRefs objectAtIndex:refcnt]componentsSeparatedByString:@"|"][3];
    
    refcnt = refcnt+1;
    
    if(refcnt >=arrayOfJobRefs.count)
    {
        [btnNext setHidden:true];
    }
    else
    {
        [btnNext setHidden:false];
    }
    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
    if(view == colJobImages)
    {
        return arrPics.count;
    }
    else
    {
        return arrSpecial.count;
    }
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    static NSString *identifier = @"jobapplicationcell";
    
    ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
    
    if(cv == colJobImages)
    {
        cell.imgMain.imageURL = [NSURL URLWithString:[NSString
                                                  stringWithFormat:@"%@",arrPics[indexPath.row]]];
    }
    else
    {
        cell.imgMain.imageURL = [NSURL URLWithString:[NSString
                                                      stringWithFormat:@"%@",arrSpecial[indexPath.row]]];
    }

    return cell;
}

//vinay here-
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    return CGSizeMake((collectionView.frame.size.width/2)-10, (collectionView.frame.size.width/2)-10);
}

#pragma mark collection view cell paddings
- (UIEdgeInsets)collectionView:(UICollectionView*)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section {
    return UIEdgeInsetsMake(0, 0, 0, 0); // top, left, bottom, right
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumInteritemSpacingForSectionAtIndex:(NSInteger)section {
    
    return 5.0;
}
-(IBAction)videotapped:(id)sender
{
        NSURL *movieURL = [NSURL URLWithString: dicApplicant[@"video"]];
    
        movieController = [[MPMoviePlayerViewController alloc] initWithContentURL:movieURL];
    
       [movieController.view setFrame:CGRectMake (lblJobVideo.frame.origin.x, lblJobVideo.frame.origin.y, lblJobVideo.frame.size.width,  lblJobVideo.frame.size.height)];
    
        [movieController.moviePlayer play];
    
    
        [self presentMoviePlayerViewControllerAnimated:movieController];
}
-(IBAction)backClick:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)markFav:(id)sender
{
    if(btnFav.tag == 11)
    {
        btnFav.tag = 12;
        [btnFav setImage:[UIImage imageNamed:@"favorites_select_icon.png"] forState:UIControlStateNormal];
        [self ChangeFavStatus:@"1"];
    }
    else
    {
        btnFav.tag = 11;
        [btnFav setImage:[UIImage imageNamed:@"favorites_icon.png"] forState:UIControlStateNormal];
         [self ChangeFavStatus:@"0"];
    }
}
-(void)ChangeFavStatus:(NSString *)status
{
    //@"emyid=%@&set =%@"
    [[ApplyJobAPI sharedApplyJobAPI] markFavApplicantStatus:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :dicApplicant[@"employeeid"] :status completion:^(NSString *result, NSError *err) {
        
        if (!err && result)
        {
            NSLog(@"Mark Favourite: %@",result);
            
        }
    }];
}
-(IBAction)CallUser:(id)sender
{
        isFromCall = YES;

            callingphone = dicApplicant[@"phone"];
        
        [[CallingManager sharedManager] callUser:callingphone :self.navigationController];

    //vinay here-
    [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :dicApplicant[@"employeeid"] :@"call"];
}
-(IBAction)ChatUser:(id)sender
{
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"objectId != %@ AND email CONTAINS[c] %@", [FUser currentId], [NSString stringWithFormat:@"%@@silstonegroup.com",dicApplicant[@"phone"]]];
    
    RLMResults *dbuser2 = [[DBUser objectsWithPredicate:predicate] sortedResultsUsingProperty:FUSER_FULLNAME ascending:YES];
    
    DBUser *dbuser = dbuser2[0];
    
    NSDictionary *dictionary = StartPrivateChat(dbuser);
    
    ChatView *chatView = [[ChatView alloc] initWith:dictionary];
    chatView.hidesBottomBarWhenPushed = YES;
    
    [chatView.navigationController.navigationBar setHidden:NO];
    [self.navigationController pushViewController:chatView animated:YES];
    
    //vinay here-
//    [self sendNotification:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :dicApplicant[@"employeeid"] :@"message"];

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
-(IBAction)ShortListCandidate:(id)sender
{
    //vinay here-
    if ([userstatus isEqualToString:@"shortlisted"])
    {
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Are you sure to Hire this employee?"
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        [self ChangeApplicantStatus:dicApplicant[@"employeeid"] : jobID : @"selected"];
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
    } else {
        UIAlertController * alert = [UIAlertController
                                     alertControllerWithTitle:@"Any Connect"
                                     message:@"Are you sure to shortlist this employee?"
                                     preferredStyle:UIAlertControllerStyleAlert];
        
        //Add Buttons
        UIAlertAction* yesButton = [UIAlertAction
                                    actionWithTitle:@"OK"
                                    style:UIAlertActionStyleDefault
                                    handler:^(UIAlertAction * action) {
                                        //Handle your yes please button action here
                                        [self ChangeApplicantStatus:dicApplicant[@"employeeid"] : jobID : @"shortlisted"];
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
    }
    
    
   // [self ChangeApplicantStatus:dicApplicant[@"employeeid"] : jobID : @"shortlisted"];
}
-(IBAction)RejectCandidate:(id)sender
{
    //vinay here-
    UIAlertController * alert = [UIAlertController
                                 alertControllerWithTitle:@"Any Connect"
                                 message:@"Are you sure to reject this employee?"
                                 preferredStyle:UIAlertControllerStyleAlert];
    
    //Add Buttons
    UIAlertAction* yesButton = [UIAlertAction
                                actionWithTitle:@"OK"
                                style:UIAlertActionStyleDefault
                                handler:^(UIAlertAction * action) {
                                    //Handle your yes please button action here
                                     [self ChangeApplicantStatus:dicApplicant[@"employeeid"] : jobID : @"rejected"];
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
    // [self ChangeApplicantStatus:dicApplicant[@"employeeid"] : jobID : @"rejected"];
}
-(void)ChangeApplicantStatus:(NSString *)empyid :(NSString *)jobid :(NSString *)status
{
    
    [ProgressHUD show:nil Interaction:NO];
    
    [[JobAPI sharedJobAPI] ChangeApplicantStatus :empyid :jobid :status completion:^(NSString *result, NSError *err) {
        
        //vinay here-
        [ProgressHUD dismiss];
        NSString *message;
        if ([status isEqualToString:@"selected"]) {
             message = [NSString stringWithFormat:@"employee has been hired by you!"];
        } else {
             message = [NSString stringWithFormat:@"employee has been %@ by you!",status];
        }
       
       
        if (!err && result)
        {
           
            userstatus =status;
            
            //vinay here-
            UIAlertController * alert = [UIAlertController
                                         alertControllerWithTitle:@"Any Connect"
                                         message:message
                                         preferredStyle:UIAlertControllerStyleAlert];
            
            //Add Buttons
           UIAlertAction* yesButton = [UIAlertAction
                                        actionWithTitle:@"OK"
                                        style:UIAlertActionStyleDefault
                                        handler:^(UIAlertAction * action) {
                                            //Handle your yes please button action here
                                            [self.navigationController popViewControllerAnimated:YES];
                                        }];

            
            [alert addAction:yesButton];
            
            [self presentViewController:alert animated:YES completion:nil];
            //[self BindButtons];
            
        }
    }];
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

-(void)BindButtons
{
    if([userstatus isEqualToString:@"new"])
    {
        [btnShortList setImage:[UIImage imageNamed:@"shortlist_btn"] forState:UIControlStateNormal];
        
        [btnShortList setHidden:NO];
        [btnReject setHidden:NO];
    }
    else if ([userstatus isEqualToString:@"shortlisted"])
    {
        [btnShortList setImage:[UIImage imageNamed:@"hire_btn"] forState:UIControlStateNormal];
        
        [btnShortList setHidden:NO];
        
        [btnReject setHidden:NO];
    }
    else
    {
        [btnShortList setHidden:YES];
        
        [btnReject setHidden:YES];
    }
    
}

@end
