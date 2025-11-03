

#import "GTaskView.h"
#import "ChatAPI.h"

@interface GTaskView()
{
    int clicktype;
    UISegmentedControl *closeButton ,*cancelButton;
    NSDate *StartDate;
    UIImage *selectedImage;
}
@end

@implementation GTaskView
@synthesize taskdicdata;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    {
        [self.navigationController setNavigationBarHidden:NO];
        self.title = @"Add Task";
        
        NSDictionary *size = [NSDictionary dictionaryWithObjectsAndKeys:[UIFont fontWithName:@"Poppins-Regular-Light" size:17.0],NSFontAttributeName, nil];
        
        self.navigationController.navigationBar.titleTextAttributes = size;

                
    }
    return self;
}
-(void)viewDidLoad
{
    //---------------------------------------------------------------------------------------------------------------------------------------------
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[[UIImage imageNamed:@"back_icon01"]imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]
                                                                             style:UIBarButtonItemStylePlain target:self action:@selector(actionBack)];
    
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Done" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    _txtDescription.inputAccessoryView = numberToolbar;
    
     UIColor *floatingLabelColor = [UIColor lightGrayColor];
    
    _txtTaskTitle.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"Enter Task Title", @"")
                                                                     attributes:@{NSForegroundColorAttributeName: [UIColor lightGrayColor]}];
    _txtTaskTitle.font = [UIFont systemFontOfSize:kJVFieldFontSize];
    _txtTaskTitle.floatingLabel.font = [UIFont boldSystemFontOfSize:kJVFieldFloatingLabelFontSize];
    _txtTaskTitle.floatingLabelTextColor = floatingLabelColor;
    _txtTaskTitle.clearButtonMode = UITextFieldViewModeWhileEditing;
    _txtTaskTitle.tintColor = [UIColor blueColor];
    
    _txtTag.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"Enter Tags", @"")
                                                                          attributes:@{NSForegroundColorAttributeName: [UIColor lightGrayColor]}];
    _txtTag.font = [UIFont systemFontOfSize:kJVFieldFontSize];
    _txtTag.floatingLabel.font = [UIFont boldSystemFontOfSize:kJVFieldFloatingLabelFontSize];
    _txtTag.floatingLabelTextColor = floatingLabelColor;
    _txtTag.clearButtonMode = UITextFieldViewModeWhileEditing;
    _txtTag.tintColor = [UIColor blueColor];
    
    if([taskdicdata count]>0)
    {
        _txtTaskTitle.text = taskdicdata[@"title"];
        
        _txtTag.text = [NSString stringWithFormat:@"#%@",taskdicdata[@"tag"]];
        
        _txtDate.text = taskdicdata[@"date"];
        
       
        _txtTime.text = taskdicdata[@"time"];
        
        _txtDescription.text = taskdicdata[@"desc"];
        
        
        [_txtTaskTitle setUserInteractionEnabled:NO];
        
        [_txtTag setUserInteractionEnabled:NO];
        
        [_txtDate setUserInteractionEnabled:NO];
    
        [_txtDescription setUserInteractionEnabled:NO];
       
        [_imgAttach setUserInteractionEnabled:NO];
        
        [_btnStart setUserInteractionEnabled:NO];
        
        [_btnEnd setUserInteractionEnabled:NO];
        
        [_btnAddTask setHidden:YES];
        
        _lblMedia.text = @"Task Media( if any )";
        
         self.title = @"View Task";
        
        NSString *strImgURLAsString = taskdicdata[@"taskfile"];
        
        [strImgURLAsString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
        NSURL *imgURL = [NSURL URLWithString:strImgURLAsString];
        [NSURLConnection sendAsynchronousRequest:[NSURLRequest requestWithURL:imgURL] queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *response, NSData *data, NSError *connectionError) {
            if (!connectionError) {
                UIImage *img = [[UIImage alloc] initWithData:data];
                  [_imgAttach setImage:img forState:UIControlStateNormal];
            }else{
                NSLog(@"%@",connectionError);
            }
        }];
        
    }
       
    
}
- (void)actionBack
{
    [self dismissViewControllerAnimated:YES completion:nil];
}
- (IBAction)btnStartDateTapped:(id)sender {
    
    [self.view endEditing:YES];
    
    UIButton *btndate = (UIButton *)sender;
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, 300, self.view.frame.size.width, 500)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckDate = [[UIDatePicker alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 300)];
    
    if(btndate.tag == 11)
    {
        pckDate.datePickerMode = UIDatePickerModeDate;
        
        pckDate.minimumDate = [NSDate date];
        
        clicktype =0;
    }
    else
    {
        pckDate.datePickerMode = UIDatePickerModeTime;
        
        clicktype =1;
    }
    
    pckDate.hidden = NO;
    
    [pckDate addTarget:self action:@selector(LabelChange:) forControlEvents:UIControlEventValueChanged];
    
    [viewForDatePicker addSubview:pckDate];
    
    [popOverForDatePicker.view addSubview:viewForDatePicker];
    
    closeButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    closeButton.momentary = YES;
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, 305.0f, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(AddStartDate:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:closeButton];
    
    cancelButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancelButton.momentary = YES;
    cancelButton.frame = CGRectMake(10, 305.0f, 50.0f, 30.0f);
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
    
    StartDate = pckDate.date;
}
-(void)AddStartDate:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
    
    [dateFormatter setDateFormat:@"dd-MMM-yyyy"];
    
    if(clicktype ==0)
    {
        _txtDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate:pckDate.date]];
        
        StartDate = pckDate.date;
    }
    else
    {
        NSDateFormatter *dateFormatter1 = [[NSDateFormatter alloc]init];
        
        [dateFormatter1 setDateFormat:@"hh:mm_a"];
        
        _txtTime.text  = [NSString stringWithFormat:@"%@", [dateFormatter1 stringFromDate:pckDate.date]];
    }
    
}
-(void)dismissActionSheet:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    return [textField resignFirstResponder];
}



- (void)textViewDidEndEditing:(UITextView *)textView
{
    [self animateTextView:NO];
}

- (void) animateTextView:(BOOL) up
{
    const int movementDistance = -(_txtDescription.frame.origin.y-100); // tweak as needed
    const float movementDuration = 0.3f; // tweak as needed
    
    int movement = (up ? movementDistance : -movementDistance);
    
    [UIView beginAnimations: @"animateTextField" context: nil];
    [UIView setAnimationBeginsFromCurrentState: YES];
    [UIView setAnimationDuration: movementDuration];
    self.view.frame = CGRectOffset(self.view.frame, 0, movement);
    [UIView commitAnimations];
}
-(void)doneWithNumberPad{
    [_txtDescription resignFirstResponder];
}
- (BOOL)validateForm {
    if([_txtTaskTitle.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter task title."];
        return false;
    }
    else if([_txtDescription.text isEqualToString:@""] || [_txtDescription.text isEqualToString:@"Enter Task Description"])
    {
        [CommonFunctions AlertWithMsg:@"Please enter task description."];
        return false;
    }
    else if([_txtTag.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter task tags."];
        return false;
    }
    else if([_txtDate.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please choose task date."];
        return false;
    }
    else if([_txtTime.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please choose task time."];
        return false;
    }
    return true;
}
-(IBAction)SubmitTask:(id)sender
{
    if ([self validateForm]) {
    
//        [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
//            
//            [self dismissViewControllerAnimated:YES completion:nil];
//            
//        }];
        
        NSString *userids;
        
        [ProgressHUD show:nil Interaction:NO];
        
        if (self.isSingleUserTask)
        {
            NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
            
            userids = [NSString stringWithFormat:@"%@,%@", [userDefaults  objectForKey:@"userPhone"], [[_arrdbUsers objectAtIndex:0][@"email"] stringByReplacingOccurrencesOfString:
                                                                                                       @"@silstonegroup.com" withString:@""]];
        }
        else
        {
            if(_arrdbUsers.count >1)
            {
                
                for (int i=0;i<_arrdbUsers.count;i++)
                {
                    if(userids != nil)
                    {
                        
                        userids = [NSString stringWithFormat:@"%@,%@", userids, [[_arrdbUsers objectAtIndex:i][@"email"] stringByReplacingOccurrencesOfString:
                                                                                 @"@silstonegroup.com" withString:@""]];
                    }
                    else
                    {
                        userids = [NSString stringWithFormat:@"%@",[[_arrdbUsers objectAtIndex:i][@"email"] stringByReplacingOccurrencesOfString:
                                                                    @"@silstonegroup.com" withString:@""]];
                    }
                }
            }
            else if(_arrdbUsers.count==1)
            {
                NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                
                userids = [NSString stringWithFormat:@"%@,%@", [userDefaults  objectForKey:@"userPhone"], [[_arrdbUsers objectAtIndex:0][@"email"] stringByReplacingOccurrencesOfString:
                                                                                                           @"@silstonegroup.com" withString:@""]];
            }
            else
            {
                NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
                
                userids = [NSString stringWithFormat:@"%@", [userDefaults  objectForKey:@"userPhone"]];
            }
        }
        
        
        
        
        if(selectedImage)
        {
              NSData *picdata = UIImageJPEGRepresentation(selectedImage, 0.8);
            
//            [[ChatAPI sharedChatAPI] makeSaveTaskRequest:_txtTaskTitle.text :_txtTag.text : _txtDate.text : _txtTime.text : _txtDescription.text :  [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :userids : picdata :@"picture"  completion:^(NSString *result, NSError *err)
            //vinay here-
             [[ChatAPI sharedChatAPI] makeSaveTaskRequest:_txtTaskTitle.text :_txtTag.text : _txtDate.text : _txtTime.text : _txtDescription.text :  [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :userids : picdata :@"taskfile"  completion:^(NSString *result, NSError *err)
            {
            
                [ProgressHUD dismiss];
            
                if (!err && result)
                    {
                         [[NSNotificationCenter defaultCenter] postNotificationName:@"loadTasks" object:nil];
                        
                         [self dismissViewControllerAnimated:YES completion:nil];
                }
            
            
            }];
        }
        else
        {
            NSData *picdata;
            
            [[ChatAPI sharedChatAPI] makeSaveTaskRequest:_txtTaskTitle.text :_txtTag.text : _txtDate.text : _txtTime.text : _txtDescription.text :  [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :userids : picdata :@""  completion:^(NSString *result, NSError *err) {
                
                [ProgressHUD dismiss];
                
                if (!err && result)
                {
                      [[NSNotificationCenter defaultCenter] postNotificationName:@"loadTasks" object:nil];
                    
                    //vinay here-
                    dispatch_async(dispatch_get_main_queue(), ^{
                        // Call UI related operations
                        [self dismissViewControllerAnimated:YES completion:nil];
                    });
                    
                }
                
                
            }];

        }
        
        
    //    [ChatAPI makeSaveTaskRequest:_txtTaskTitle.text :_txtTag.text : _txtDate.text : _txtTime.text : _txtDescription.text :  [[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :userids  completion:^(NSString *result, NSError *err) {
            
    //        [ProgressHUD dismiss];
            
    //        if (!err && result)
    //        {
    //              [self dismissViewControllerAnimated:YES completion:nil];
    //        }
            
            
    //    }];
        
        //vinay here-
        NSString *dateTime = [NSString stringWithFormat:@"%@_%@",_txtDate.text,_txtTime.text];
        
        NSDictionary * itemDetails = [[NSDictionary alloc] initWithObjectsAndKeys: _txtTaskTitle.text,@"TaskName" ,dateTime,@"DateTime", nil];
        [[NSNotificationCenter defaultCenter] postNotificationName:@"displayTaskToChat" object:self userInfo:itemDetails];

    }

}
- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if ([text isEqualToString:@"Enter Task Description"]) {
        [self.view endEditing:YES];
    }
    else if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    return YES;
    
}
- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@"Enter Task Description"]) {
        textView.text = @"";
        
    }
    [self animateTextView: YES];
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
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
    
    if([info[UIImagePickerControllerMediaType] isEqualToString:(__bridge NSString *)(kUTTypeImage)])
    {
        selectedImage = info[UIImagePickerControllerEditedImage];
        
        [_imgAttach setImage:selectedImage forState:UIControlStateNormal];
        
        [picker dismissViewControllerAnimated:YES completion:NULL];
    }
    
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
@end
