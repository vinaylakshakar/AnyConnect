

#import "ApplyJob2ViewController.h"
#import "ApplicationCollectionViewCell.h"
#import "ApplyJobAPI.h"
#import "ApplyJob3ViewController.h"
#import "PictureView.h"

@interface ApplyJob2ViewController ()
{
    NSMutableArray *arrNoImage;
     int checkCounter;
}
@end

@implementation ApplyJob2ViewController
@synthesize colJobImages;

- (void)viewDidLoad {
    [super viewDidLoad];
    if(arrApplyPics == nil)
    {
        arrApplyPics = [[NSMutableArray alloc]init];
        
        arrNoImage = [[NSMutableArray alloc]init];
       
        [arrNoImage addObject:[UIImage imageNamed:@"no_image_icon.png"]];
        
         [arrNoImage addObject:[UIImage imageNamed:@"no_image_icon.png"]];
        
    }
    else if(arrApplyPics.count==0)
    {
        arrNoImage = [[NSMutableArray alloc]init];
        
        [arrNoImage addObject:[UIImage imageNamed:@"no_image_icon.png"]];
        
        [arrNoImage addObject:[UIImage imageNamed:@"no_image_icon.png"]];
        
        
    }
     [colJobImages reloadData];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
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
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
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
    if ([buttonTitle isEqualToString:@"Cancel Button"]) {
        NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }
}
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    
    UIImage *selectedImage = info[UIImagePickerControllerEditedImage];
    
    [arrApplyPics addObject:selectedImage];
        
    [colJobImages reloadData];
   
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
}

- (NSInteger)collectionView:(UICollectionView *)view numberOfItemsInSection:(NSInteger)section {
    if(arrApplyPics.count==0)
    {
         return arrNoImage.count;
    }
    else
    {
        return arrApplyPics.count;
    }
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)cv cellForItemAtIndexPath:(NSIndexPath *)indexPath {
        static NSString *identifier = @"applyjobcell";
        
        ApplicationCollectionViewCell *cell = (ApplicationCollectionViewCell *)[cv dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        
        [cell.imgMain setFrame:CGRectMake(0, 0, cell.frame.size.width, cell.frame.size.height)];
        
        cell.imgMain.contentMode = UIViewContentModeScaleAspectFit;
    
        if(arrApplyPics.count==0)
        {
            cell.imgMain.image = arrNoImage[indexPath.row];
            [cell.btnDeleteImg setHidden:YES];
        }
        else
        {
            cell.imgMain.image = arrApplyPics[indexPath.row];
            [cell.btnDeleteImg setHidden:NO];
        }

      cell.btnDeleteImg.tag = indexPath.row;
    
    //vinay here-
    [cell.btnDeleteImg addTarget:self action:@selector(btnDelete:) forControlEvents:UIControlEventTouchUpInside];
        [cell layoutIfNeeded];
        
        return cell;
}

- (void)collectionView:(UICollectionView *)collectionView
didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if(arrApplyPics.count>0)
    {
        PictureView *pictureView = [[PictureView alloc] initWith:arrApplyPics[indexPath.row]];
        
        [self presentViewController:pictureView animated:YES completion:nil];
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
-(IBAction)ApplyJobStep2:(id)sender
{
    if ([self validateForm]) {
        
        [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
            
            ApplyJob3ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"ApplyJob3VC"];
            
            [self.navigationController pushViewController:otpVC animated:YES];
            
        }];
        
        checkCounter= 0;
        if (arrApplyPics.count>0)
        {
              [self updateApplyImages];
        }
      
//        for(int i=0;i<arrApplyPics.count;i++)
//        {
//            UIImage * image = [CommonFunctions imageWithImage:arrApplyPics[i] scaledToSize:CGSizeMake(200, 200)];
//
//
//            NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
//
//
//            [[ApplyJobAPI sharedApplyJobAPI] makeApplyJob2Request:jobID :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata completion:^(NSString *result, NSError *err) {
//
//                if (!err && result)
//                {
//
//                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
//
//                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
//
//                    if (dic)
//                    {
//
//                    }
//                }
//
//
//            }];
//        }
    }
    
}

-(void)updateApplyImages
{
    UIImage * image = [CommonFunctions imageWithImage:arrApplyPics[checkCounter] scaledToSize:CGSizeMake(200, 200)];
    
    
    NSData *picdata = UIImageJPEGRepresentation(image, 0.8);
    
    
    [[ApplyJobAPI sharedApplyJobAPI] makeApplyJob2Request:jobID :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :picdata completion:^(NSString *result, NSError *err) {
        
        if (!err && result)
        {
            
            SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
            
            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
            
            if (dic)
            {
                
                checkCounter = checkCounter+1;
                if(checkCounter>= arrApplyPics.count)
                {
                    //[CommonFunctions AlertWithMsg:@"Updated successfully image."];
                    [ProgressHUD dismiss];
                }
                else{
                    [self updateApplyImages];
                }
            }
        }
        
        
    }];
}
- (BOOL)validateForm {
    if(arrApplyPics.count==0 && _btnCheckBox.isSelected==false)
    {
        [CommonFunctions AlertWithMsg:@"Please choose photos."];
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
//-(IBAction)btnDelete:(id)sender
//vinay here-
-(void)btnDelete:(UIButton *)sender
{
    [arrApplyPics removeObjectAtIndex:((UIButton *)sender).tag];
    
    [colJobImages reloadData];
}
@end
