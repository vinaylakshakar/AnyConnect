

#import "CallView.h"
#import "AppDelegate.h"
#import "VideoView.h"
#import "PictureView.h"
#import "ChatAPI.h"



@interface CallView()
{
    PhotoMediaItem *mediaItem;
    VideoMediaItem *videomediaItem;
    AudioMediaItem *audiomediaItem;
}
@end
//-------------------------------------------------------------------------------------------------------------------------------------------------

@implementation CallView

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    {
          [self.navigationController setNavigationBarHidden:NO];
        self.title = @"Save Message";
        
        NSDictionary *size = [NSDictionary dictionaryWithObjectsAndKeys:[UIFont fontWithName:@"Poppins-Regular-Light" size:17.0],NSFontAttributeName, nil];
        
        self.navigationController.navigationBar.titleTextAttributes = size;

        
        
    }
    return self;
}
-(void)viewDidLoad
{
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:@"chat_back"]
                                                                             style:UIBarButtonItemStylePlain target:self action:@selector(actionBack)];
    
    
    if([_dbmessage.type isEqual: MESSAGE_TEXT])
    {
        _txtMessage.text = [Cryptor decryptText:_dbmessage.text groupId:_group.objectId];
        _txtGroupUser.text = _dbmessage.senderName;
        
        [_imgMessage setHidden:YES];
        [_txtMessage setHidden:NO];
        [_btnVideo setHidden:YES];
    }
    else if([_dbmessage.type isEqual: MESSAGE_PICTURE])
    {
        mediaItem = (PhotoMediaItem *)_jsqmessage.media;
        
        _txtGroupUser.text = _dbmessage.senderName;
      
        _imgMessage.image = mediaItem.image;
        
        [_imgMessage setHidden:NO];
        [_txtMessage setHidden:YES];
        [_btnVideo setHidden:NO];
        
         [_btnVideo setImage:nil forState:UIControlStateNormal];

    }
    else if([_dbmessage.type isEqual: MESSAGE_VIDEO])
    {
       //
         videomediaItem = (VideoMediaItem *)_jsqmessage.media;
        
        NSString *path = [DownloadManager pathVideo:_dbmessage.video];
        
         _imgMessage.image = [Video thumbnail:path];
        
        _txtGroupUser.text = _dbmessage.senderName;
        
       
        
        [_imgMessage setHidden:NO];
        [_txtMessage setHidden:YES];
        [_btnVideo setHidden:NO];

    }
    else if([_dbmessage.type isEqual: MESSAGE_AUDIO])
    {
         _txtGroupUser.text = _dbmessage.senderName;
        
        [_imgMessage setHidden:YES];
        [_txtMessage setHidden:YES];
        [_btnVideo setHidden:NO];
        
        [_btnVideo setImage:[UIImage imageNamed:@"audio_record.png"] forState:UIControlStateNormal];
    }
    
    if ([_msgtype isEqualToString:CHAT_GROUP])
    {
         _txtGroupUser.text = _usergroup.name;
    }
    
    UIColor *floatingLabelColor = [UIColor lightGrayColor];
    
    _txtTags.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"Enter Tags", @"")
                                                                         attributes:@{NSForegroundColorAttributeName: [UIColor darkGrayColor]}];
    _txtTags.font = [UIFont systemFontOfSize:kJVFieldFontSize];
    _txtTags.floatingLabel.font = [UIFont boldSystemFontOfSize:kJVFieldFloatingLabelFontSize];
    _txtTags.floatingLabelTextColor = floatingLabelColor;
    _txtTags.clearButtonMode = UITextFieldViewModeWhileEditing;
    _txtTags.tintColor = [UIColor blueColor];
    
    _txtGroupUser.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"User name / Group Name", @"")
                                                                     attributes:@{NSForegroundColorAttributeName: [UIColor darkGrayColor]}];
    _txtGroupUser.font = [UIFont systemFontOfSize:kJVFieldFontSize];
    _txtGroupUser.floatingLabel.font = [UIFont boldSystemFontOfSize:kJVFieldFloatingLabelFontSize];
    _txtGroupUser.floatingLabelTextColor = floatingLabelColor;
    _txtGroupUser.clearButtonMode = UITextFieldViewModeWhileEditing;
    _txtGroupUser.tintColor = [UIColor blueColor];
}
-(IBAction)actionAnswer:(id)sender
{
    
    if([_dbmessage.type isEqual: MESSAGE_AUDIO])
    {
        audiomediaItem = (AudioMediaItem *)_jsqmessage.media;
        
      
        
       [MediaManager loadAudioManual:audiomediaItem dbmessage:_dbmessage collectionView:nil];
    }
    if([_dbmessage.type isEqual: MESSAGE_PICTURE])
    {
        mediaItem = (PhotoMediaItem *)_jsqmessage.media;
        
        PictureView *pictureView = [[PictureView alloc] initWith:mediaItem.image];
        
        [self presentViewController:pictureView animated:YES completion:nil];
        
    }
    else
    {
       videomediaItem = (VideoMediaItem *)_jsqmessage.media;
        
        VideoView *videoView = [[VideoView alloc] initWith:videomediaItem.fileURL];
        
        [self presentViewController:videoView animated:YES completion:nil];
    }
}
-(IBAction)actionSave:(id)sender
{
    if([self validateForm])
    {
        [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
            
            [self dismissViewControllerAnimated:YES completion:nil];
            
            
        }];
   
        NSString *txtmsg;
        
        if([_dbmessage.type isEqual: MESSAGE_TEXT])
        {
           txtmsg = _txtMessage.text;
            
            [[ChatAPI sharedChatAPI] makeSaveMessageRequest :_txtGroupUser.text :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : txtmsg :_txtTags.text :_dbmessage.type completion:^(NSString *result, NSError *err) {
                NSLog(@"%@",result);
            }];
 
        }
        else if([_dbmessage.type isEqual: MESSAGE_PICTURE])
        {
             NSData *picdata = UIImageJPEGRepresentation(mediaItem.image, 0.8);
            
            [[ChatAPI sharedChatAPI] makeSaveMediaMessageRequest :_txtGroupUser.text :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : picdata :_txtTags.text :_dbmessage.type completion:^(NSString *result, NSError *err) {
                NSLog(@"%@",result);
            }];

        }
        else if([_dbmessage.type isEqual: MESSAGE_VIDEO])
        {
            NSData *videoData = [NSData dataWithContentsOfURL:videomediaItem.fileURL];
            
            [self makeSaveMediaMessageRequest :_txtGroupUser.text :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : videoData :_txtTags.text :_dbmessage.type completion:^(NSString *result, NSError *err) {
                NSLog(@"%@",result);
            }];

        }
        else if([_dbmessage.type isEqual: MESSAGE_AUDIO])
        {
            NSData *audioData =  [audiomediaItem audioData];
            
            [[ChatAPI sharedChatAPI] makeSaveMediaMessageRequest :_txtGroupUser.text :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] : audioData :_txtTags.text :_dbmessage.type completion:^(NSString *result, NSError *err) {
                NSLog(@"%@",result);
            }];

        }
        
        
       // txtmsg =  [txtmsg stringByReplacingOccurrencesOfString:@"&" withString:@"|"];

    }
}

- (BOOL)validateForm {
    if([_txtTags.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter tags for message."];
        return false;
    }
    else if([_dbmessage.type isEqual: MESSAGE_TEXT] && [_txtMessage.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter message text to save."];
        return false;
    }
    return true;
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    return [textField resignFirstResponder];
}
- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {
    
    if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    return YES;
}
- (void)actionBack
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)makeSaveMediaMessageRequest:(NSString *)name :(NSString *)recieverid :(NSData *)picData :(NSString *)tag :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSString *str=[NSString stringWithFormat:@"http://tamapptesting.info/messaginguk/webservices/savemediamsg.php?name=%@&recieverid=%@&tag=%@&type=%@",name,recieverid,tag,messageType];
    
    NSString *newString = [str stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];
    
    NSURL *siteURL = [[NSURL alloc] initWithString:urlString];
    NSMutableURLRequest *siteRequest = [NSMutableURLRequest requestWithURL:siteURL
                                                               cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                           timeoutInterval:30.0];
    
    
    [siteRequest setHTTPMethod:@"POST"];
    NSString *stringBoundary = @"0xKhTmLbOuNdArY---This_Is_ThE_BoUnDaRyy---pqo";
    NSString *headerBoundary = [NSString stringWithFormat:@"multipart/form-data; boundary=%@",stringBoundary];
    [siteRequest addValue:headerBoundary forHTTPHeaderField:@"Content-Type"];
    NSMutableData *postBody = [NSMutableData data];
    
    [postBody appendData:[[NSString stringWithFormat:@"--%@\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    if([messageType isEqualToString:@"picture"])
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"msg\"; filename=\"%@\"\r\n",@"profile.png"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    else if([messageType isEqualToString:@"video"])
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"msg\"; filename=\"%@\"\r\n",@"profile.mov"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: video/quicktime\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    else
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"msg\"; filename=\"%@\"\r\n",@"profile.wav"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: audio/wav\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    
    [postBody appendData:[@"Content-Transfer-Encoding: binary\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    [postBody appendData:picData];
    [postBody appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    [postBody appendData:[[NSString stringWithFormat:@"--%@--\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    [siteRequest setHTTPBody:postBody];
    
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:siteRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompData, nil);
        
    }] resume];
    
}

@end

