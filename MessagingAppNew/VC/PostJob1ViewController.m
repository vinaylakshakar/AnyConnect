

#import "PostJob1ViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "PostJob2ViewController.h"
#import "JobAPI.h"
#import "RegisterAPI.h"
#import "PictureView.h"
#import <QuartzCore/QuartzCore.h>

@interface PostJob1ViewController ()
{
    
    UISegmentedControl *closeButton ,*cancelButton;
    NSMutableArray *autoCompleteArray;
    NSArray *autoCompleteFilterArray;
    NSMutableArray *arrayOfStats,*arrayOfTags;
    NSString *passcode;
    NSMutableArray *arrcats;
    NSString *pickerVal,*pickerId;
   int checkCounter;
}

@end

@implementation PostJob1ViewController
NSMutableArray *arrPics;


- (void)viewDidLoad {
    [super viewDidLoad];
    
    arrPics = [[NSMutableArray alloc] init];
    // Do any additional setup after loading the view.
    tblKeywords.hidden = TRUE;
     arrcats = [[NSMutableArray alloc]init];
    arrayOfStats = [[NSMutableArray alloc]init];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
    
   [CommonFunctions AssignFloatingText:txtTitle:@"What needs to be done?"];
    
    [CommonFunctions AssignFloatingText:txtKeyword:@"Define keywords?"];
}
- (IBAction)videoBtn:(id)sender {
    [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Video"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Video";
    NSString *fromCamera = @"Take Video";
    NSString *cancelTitle = @"Cancel Button";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromGallary,fromCamera, nil];
    
    [actionSheet showInView:self.view];
}
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    
    if([info[UIImagePickerControllerMediaType] isEqualToString:(__bridge NSString *)(kUTTypeImage)])
    {
        if(arrPics.count<10)
        {
            UIImage *selectedImage = info[UIImagePickerControllerEditedImage];
            
            [arrPics addObject:selectedImage];
            
            [picker dismissViewControllerAnimated:YES completion:NULL];
            
            [_colJobImages reloadData];
        }
        else
        {
            [CommonFunctions AlertWithMsg:@"Maximum upload limit reached"];
        }
    }
    else
    {
        self.videoURL = info[UIImagePickerControllerMediaURL];
        
        
        [picker dismissViewControllerAnimated:YES completion:NULL];
        
        self.videoController = [[MPMoviePlayerController alloc] init];
        //vinay here-
        //[self.videoController setScalingMode:MPMovieScalingModeAspectFit];
         self.videoController.controlStyle = MPMovieControlStyleDefault;
        [self.videoController setContentURL:self.videoURL];
        [self.videoController.view setFrame:CGRectMake (btnCapVideo.frame.origin.x, btnCapVideo.frame.origin.y, btnCapVideo.frame.size.width,  btnCapVideo.frame.size.height)];
        
        [scrlView addSubview:self.videoController.view];
        
        [self.videoController play];
    }
    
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
    if ([buttonTitle isEqualToString:@"Choose Existing Video"]) {
        UIImagePickerController *videoPicker = [[UIImagePickerController alloc] init];
        videoPicker.delegate = self;
        videoPicker.mediaTypes = @[(NSString*)kUTTypeMovie, (NSString*)kUTTypeAVIMovie, (NSString*)kUTTypeVideo, (NSString*)kUTTypeMPEG4];
        
        [self presentViewController:videoPicker animated:YES completion:nil];
        
    }
    if([buttonTitle isEqualToString:@"Take Video"])
    {
        if ([UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
            
            UIImagePickerController *picker = [[UIImagePickerController alloc] init];
            picker.delegate = self;
            picker.allowsEditing = YES;
            picker.sourceType = UIImagePickerControllerSourceTypeCamera;
            picker.mediaTypes = [[NSArray alloc] initWithObjects: (NSString *) kUTTypeMovie, nil];
            
            [self presentViewController:picker animated:YES completion:NULL];
        }
    }
    
    if ([buttonTitle isEqualToString:@"Cancel Button"]) {
        //NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
}
- (IBAction)imageBtn:(id)sender {
     [self.view endEditing:YES];
    NSString *actionSheetTitle = @"Choose Picture"; //Action Sheet Title
    NSString *fromGallary = @"Choose Existing Photo";
    NSString *fromCamera = @"Take Photo";
    NSString *cancelTitle = @"Cancel Button";
    
    UIActionSheet *actionSheet = [[UIActionSheet alloc]initWithTitle:actionSheetTitle delegate:self cancelButtonTitle:cancelTitle destructiveButtonTitle:nil otherButtonTitles:fromGallary,fromCamera, nil];
    
    [actionSheet showInView:self.view];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
    
    if (view == self.keywordsCollectionView){
        return arrayOfStats.count;
    }
    else{
    if(arrPics.count==0)
    {
        [_placeholderImage setHidden:NO];
    }
    else
    {
        [_placeholderImage setHidden:YES];
    }
    return arrPics.count;
    }

}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (cv == self.keywordsCollectionView){
        static NSString *identifier = @"keywordcell";
        ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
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
        
        btntitle.layer.borderWidth = 2.0f;
        btntitle.layer.borderColor = [UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0].CGColor;
        
        //btntitle.backgroundColor = [UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0];
        btntitle.backgroundColor = [UIColor clearColor];
        
        [btntitle setTitleColor:[UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0] forState:UIControlStateNormal];
        
        btntitle.titleLabel.textAlignment = NSTextAlignmentLeft;
        
        btntitle.tag = indexPath.row;
        
        btntitle.layer.cornerRadius = 15; // this value vary as per your desire
        btntitle.clipsToBounds = YES;
        
        [btntitle addTarget:self action:@selector(buttontapped:) forControlEvents:UIControlEventTouchUpInside];
        
        [cell.contentView addSubview:btntitle];
        
        // [cell layoutIfNeeded];
        
        return cell;
    }
    else{
        
        static NSString *identifier = @"applicationcell";
        
         ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
        [cell.imgMain setFrame:CGRectMake(0, 0, cell.frame.size.width, cell.frame.size.height)];
        
        cell.imgMain.contentMode = UIViewContentModeScaleAspectFit;
        
        cell.imgMain.image = arrPics[indexPath.row];
        
        cell.btnDeleteImg.tag = indexPath.row;
        
        [cell layoutIfNeeded];
        
        
        return cell;
        
    }
   
}

-(IBAction)buttontapped:(id)sender
{
    if(arrayOfStats.count>0)
    {
        [arrayOfStats removeObjectAtIndex:((UIButton *)sender).tag];
        [_keywordsCollectionView reloadData];
    }
    
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (collectionView == self.keywordsCollectionView){
    CGSize size = CGSizeMake([(NSString *)[arrayOfStats objectAtIndex:indexPath.item] length]*10, CGFLOAT_MAX);
    
    size.height= 30;
    
    return size;
    }
    
    return CGSizeMake(160, 160);
    
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumInteritemSpacingForSectionAtIndex:(NSInteger)section {
    return 2.0;
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumLineSpacingForSectionAtIndex:(NSInteger)section {
    return 2.0;
}


- (void)collectionView:(UICollectionView *)collectionView
didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
   // [arrPics removeObjectAtIndex:indexPath.row];
    if (collectionView == self.photosCollectionView){
        
    PictureView *pictureView = [[PictureView alloc] initWith:arrPics[indexPath.row]];
    
    [self presentViewController:pictureView animated:YES completion:nil];
    
  //  [_colJobImages reloadData];
    }
    
}
- (IBAction)btnDeleteImg:(id)sender
{
   [arrPics removeObjectAtIndex:((UIButton *)sender).tag];
    
     [_colJobImages reloadData];
    
}
- (IBAction)PostJobTapped:(id)sender {
    
//    PostJob2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"PostJob2VC"];
//
//    [ProgressHUD dismiss];
//
//    [self.navigationController pushViewController:otpVC animated:YES];
    

    //[ProgressHUD show:nil Interaction:NO];
    if ([self validateForm]) {
        
        //vinay here-
        if(self.videoURL) {
            [ProgressHUD show:@"Please Wait. Video uploading may take time depending your internet connection." Interaction:NO];
        } else {
            [ProgressHUD show:nil Interaction:NO];
        }
        
       
        NSString *strval  = [arrayOfStats componentsJoinedByString:@", "];
        //NSString *strval = @"Skimming and Plastering";
        
        [self makePostJobRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]  :txtTitle.text :txtDesc.text :strval : pickerId completion:^(NSString *result, NSError *err) {
            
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
 
//                                for(int i=0;i<arrPics.count;i++)
//                                {
//                                    UIImage * image = [CommonFunctions imageWithImage:arrPics[i] scaledToSize:CGSizeMake(200, 200)];
//
//
//                                    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
//
//
//                                    [[JobAPI sharedJobAPI] makePostPicRequest:jobId :picdata :@"image" completion:^(NSString *result, NSError *err) {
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
                                
                                if(self.videoURL)
                                {
                                    NSData *videoData = [NSData dataWithContentsOfURL:self.videoURL];
                                    
                                    [[JobAPI sharedJobAPI] makePostPicRequest:jobId :videoData :@"video" completion:^(NSString *result, NSError *err) {
                                        
                                        if (!err && result)
                                        {
                                            
                                            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                                            
                                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                                            
                                            if (dic)
                                            {
                                               
                                                
                                                if (arrPics.count>0)
                                                {
                                                    checkCounter = 0;
                                                    [self uploadJobImages];
                                                } else
                                                {
                                                    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                                        
                                                        PostJob2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"PostJob2VC"];
                                                        
                                                        [ProgressHUD dismiss];
                                                        
                                                        [self.navigationController pushViewController:otpVC animated:YES];
                                                        
                                                        
                                                    }];
                                                }
                                            }
                                        }
                                        
                                        
                                    }];
                                }else
                                {
                                    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                        
                                        PostJob2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"PostJob2VC"];
                                        
                                        [ProgressHUD dismiss];
                                        
                                        [self.navigationController pushViewController:otpVC animated:YES];
                                        
                                        
                                    }];
                                }
                                
                               
                                
                            }
                            else
                            {
                                [CommonFunctions AlertWithMsg:dic[@"msg"]];
                            }
                        }
                    }
                    else{
                        [ProgressHUD dismiss];
                        [CommonFunctions AlertWithMsg:@"Error"];
                    }
                });
            }
            
        }];
    }
    
    
}

-(void)uploadJobImages
{
    UIImage * image = [CommonFunctions imageWithImage:arrPics[checkCounter] scaledToSize:CGSizeMake(200, 200)];
    
    
    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
    
    
    [[JobAPI sharedJobAPI] makePostPicRequest:jobID :picdata :@"image" completion:^(NSString *result, NSError *err) {
        
        if (!err && result)
        {
            
            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
            
            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
            
            if (dic)
            {
                checkCounter = checkCounter+1;
                if(checkCounter>= arrPics.count)
                {
                   // [CommonFunctions AlertWithMsg:@"Updated successfully."];
                    [ProgressHUD dismiss];
                    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                        
                        PostJob2ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"PostJob2VC"];
                        
                        [ProgressHUD dismiss];
                        
                        [self.navigationController pushViewController:otpVC animated:YES];
                        
                        
                    }];
                }
                else{
                    [self uploadJobImages];
                }
            }
        }
        
        
    }];
}
- (BOOL)validateForm {
    if ([Validate isNull:txtTitle.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter Title."];
        return false;
    }
    else  if ([Validate isNull:txtDesc.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter what you want to do."];
        return false;
    }
    else  if (arrayOfStats.count==0)
    {
        [CommonFunctions AlertWithMsg:@"Please enter some keywords."];
        return false;
    }
    //vinay here-
//    else if(!self.videoURL)
//    {
//        [CommonFunctions AlertWithMsg:@"Please Select Video."];
//        return false;
//    }
//    else if(arrPics.count==0)
//    {
//        [CommonFunctions AlertWithMsg:@"Please Select Images."];
//        return false;
//    }
    
    return true;
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    if(textField == txtKeyword)
    {
        
        if (![txtKeyword.text isEqualToString:@""])
        {
            if(pickerId > 0)
            {
                 //vinay here-
//                [arrayOfStats addObject:txtKeyword.text];
//
//                txtKeyword.text = @"";
//
//                tblKeywords.hidden = TRUE;
            }
            else
            {
                [CommonFunctions AlertWithMsg:@"Please choose category"];
            }
        }
        
        [_keywordsCollectionView reloadData];
        
        
//        if(![txtKeyword.text isEqualToString:@""])
//        {
//
//        }
//
//        if([lblKeyword.text isEqualToString:@"eg. marketing, Snapchat, infuencer etc"])
//        {
//            lblKeyword.text = [NSString stringWithFormat:
//                               @"%@",txtKeyword.text];
//        }
//        else
//        {
//            lblKeyword.text = [NSString stringWithFormat:
//                               @"%@, %@",lblKeyword.text,txtKeyword.text];
//         }
//
//        txtKeyword.text = @"";
    }
    return [textField resignFirstResponder];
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
                       // NSLog(@"%@",dic[@"status"]);
                        
                        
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
    txtKeyword.text = Cell.textLabel.text;
    txtKeyword.textColor = [UIColor blackColor];
    NSString *keyword = txtKeyword.text;
    [arrayOfStats addObject:keyword];
  //  if (arrayOfStats.count>0){
    txtKeyword.text = @"";
  //  }
    tblKeywords.hidden = TRUE;
    [_keywordsCollectionView reloadData];
    
    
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
    
    if(textField == txtKeyword)
    {
   [scrlView setContentOffset:CGPointMake(0, 200) animated:YES];
    
   // NSLog(@"Range:%@",NSStringFromRange(range));
    //NSLog(@"%@",textField.text);
    
    NSPredicate *predicate = [NSPredicate predicateWithFormat:
                              @"SELF CONTAINS[c] %@",txtKeyword.text];
    // NSPredicate *predicate = [NSPredicate predicateWithFormat:@"ANY SELF = %@", passcode];
    
    autoCompleteFilterArray = [arrayOfTags filteredArrayUsingPredicate:predicate];
    
   // NSLog(@"%@", autoCompleteFilterArray);
    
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
-(IBAction)ChooseCategory:(id)sender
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

//vinay here-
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
    //  NSLog(@"You selected this: %@", [dataArray objectAtIndex: row]);
        pickerVal = ((NSString *) [arrcats objectAtIndex: row][@"category_name"]);
        pickerId = ((NSString *) [arrcats objectAtIndex: row][@"category_id"]);
    
}
-(void)ChoosePicker:(id)sender
{
    //vinay here-
    [arrayOfStats removeAllObjects];
    [self.keywordsCollectionView reloadData];
    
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
- (void)makePostJobRequest:(NSString *)empid :(NSString *)title :(NSString *)desc :(NSString *)keyword :(NSString *)catid completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString: @"http://silapptest.info/messaginguk/webservices/jobadstep1.php"];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"empid=%@&title=%@&desc=%@&keyword=%@&cat_id=%@",empid,title,desc,keyword,catid];
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSASCIIStringEncoding];
    
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompData, nil);
        
    }] resume];
    
}
- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    
    textView.textColor = [UIColor colorWithRed:65.0f/255.0f green:83.0f/255.0f blue:98.0f/255.0f alpha:1.0f];
    
    if([text isEqualToString:@"\n"])
    {
        [textView resignFirstResponder];
        return NO;
    }
    
    return YES;
}
- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@"Describe what needs to be done ?"]) {
        textView.text = @"";
    }
}

@end
