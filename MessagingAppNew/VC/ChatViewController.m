//
//  ChatViewController.m
//  DemoMessaging
//
//  Created by atidan on 17/06/16.
//  Copyright © 2016 atidan. All rights reserved.
//

#import "ChatViewController.h"

#import "FirebaseDatabase/FirebaseDatabase.h"
#import "FirebaseAuth/FIRAuth.h"
#import "JSQMessagesViewController/JSQMessagesViewController.h"
#import "JSQMessagesViewController/JSQMessagesBubbleImage.h"
#import "JSQMessagesViewController/JSQMessagesBubbleImageFactory.h"
#import "JSQMessagesViewController/JSQMessage.h"
#import "JSQMessagesViewController/JSQMessageMediaData.h"
#import "JSQSystemSoundPlayer/JSQSystemSoundPlayer.h"
#import "JSQMessagesViewController/JSQPhotoMediaItem.h"
#import <Photos/PhotosTypes.h>
#import <FirebaseStorage/FirebaseStorage.h>
#import "AsyncImageView.h"

 #import <Firebase/Firebase.h>
@import Photos;

@interface ChatViewController ()
{
    FIRDatabaseHandle _msgHandle;
}
@property (nonatomic, strong) FIRDatabaseQuery *typingQuery;
@property (nonatomic, strong) FIRDatabaseReference *rootRef;
@property (nonatomic, strong) FIRDatabaseReference *isTypingRef;
@property (nonatomic, strong) FIRDatabaseReference *isreadRef;
@property (strong, nonatomic) FIRStorageReference *storageRef;
@property (nonatomic, strong) NSMutableArray *messages;
@property (nonatomic, strong) JSQMessagesBubbleImage * outgoingBubbleImageView;
@property (nonatomic, strong) JSQMessagesBubbleImage * incomingBubbleImageView;

@property (nonatomic) Boolean isTyping;
@end

@implementation ChatViewController
NSString *const MessageFieldsimageUrl = @"imageUrl";
NSCache * Cache;

- (void)viewDidLoad
{
    
    [super viewDidLoad];
    
    // Do any additional setup after loading the view.
    
    
  
    
    if(Cache == nil)
    {
         Cache = [[NSCache alloc] init];
    }
    
    self.title = @"amit";
    
    [self setupBubbles];
    
     [self configureStorage];
    
    _messages = [[NSMutableArray alloc] init];

 //   self.collectionView.collectionViewLayout.incomingAvatarViewSize = CGSizeZero;
 //   self.collectionView.collectionViewLayout.outgoingAvatarViewSize = CGSizeZero;
    
    _rootRef= [[FIRDatabase database] reference];
    
    [self observeMessages];
    
//    [self.view addSubview:vwtop];
//    
//    [self.view addConstraint:[NSLayoutConstraint constraintWithItem:vwtop
//                                                          attribute:NSLayoutAttributeTop
//                                                          relatedBy:NSLayoutRelationEqual
//                                                             toItem:self.view
//                                                          attribute:NSLayoutAttributeTop
//                                                         multiplier:1.0
//                                                           constant:0.0]];
//    
//    [self.view addConstraint:[NSLayoutConstraint constraintWithItem:vwtop
//                                                          attribute:NSLayoutAttributeLeading
//                                                          relatedBy:NSLayoutRelationEqual
//                                                             toItem:self.view
//                                                          attribute:NSLayoutAttributeLeading
//                                                         multiplier:1.0
//                                                           constant:0.0]];
//    
//    [self.view addConstraint:[NSLayoutConstraint constraintWithItem:vwtop
//                                                          attribute:NSLayoutAttributeHeight
//                                                          relatedBy:NSLayoutRelationEqual
//                                                             toItem:nil
//                                                          attribute:NSLayoutAttributeNotAnAttribute
//                                                         multiplier:1.0
//                                                           constant:100.0]];
//    
//    [self.view addConstraint:[NSLayoutConstraint constraintWithItem:vwtop
//                                                          attribute:NSLayoutAttributeTrailing
//                                                          relatedBy:NSLayoutRelationEqual
//                                                             toItem:self.view
//                                                          attribute:NSLayoutAttributeTrailing
//                                                         multiplier:1.0
//                                                           constant:0.0]];
//    
//    [self.view updateConstraints];
    
    
    [self.navigationController setNavigationBarHidden:NO];
}

-(void)viewDidAppear:(BOOL)animated
{
    
    [super viewDidAppear:animated];
    
  }

-(void)viewWillAppear:(BOOL)animated
{
    
    [super viewWillAppear:animated];
    
   [self observeIsTyping];
  
}


- (void)didReceiveMemoryWarning
{
    
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
    
}


/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

#pragma mark - Helpers

-(void)setupBubbles
{
    
    JSQMessagesBubbleImageFactory * factory = [[JSQMessagesBubbleImageFactory alloc ]init];
    
  //  rgb(28, 186, 252)
    
    _outgoingBubbleImageView = [factory outgoingMessagesBubbleImageWithColor:[UIColor colorWithRed:28/266.0f green:186/266.0f blue:252/266.0f alpha:1.0]];
    
    _incomingBubbleImageView = [factory incomingMessagesBubbleImageWithColor:[UIColor colorWithHue:240.0f / 360.0f
                                                                                        saturation:0.02f
                                                                                        brightness:0.92f
                                                                                             alpha:1.0f]];
    
}

-(void)addMessagewithId:(NSString*) senderId andText:(NSString*) text andMedia:(BOOL)val andImageurl:(NSString*) imagestr
{
    
    if(val)
    {
        
        JSQPhotoMediaItem *imgdata = [[JSQPhotoMediaItem alloc] init];
        
        if([Cache objectForKey:imagestr])
        {
            imgdata.image = [Cache objectForKey:imagestr];
            
            NSLog(@"binding from cache");
        }
        else
        {
        
            dispatch_queue_t queue = dispatch_get_global_queue
            (DISPATCH_QUEUE_PRIORITY_HIGH, 0ul);
            dispatch_async(queue, ^{
                [[[FIRStorage storage] referenceForURL:imagestr] dataWithMaxSize:INT64_MAX
                  completion:^(NSData *data, NSError *error) {
                      if (error) {
                          NSLog(@"Error downloading: %@", error);
                          return;
                      }
                          imgdata.image =[UIImage imageWithData:data];
                      
                          [Cache setObject:imgdata.image forKey: imagestr];
                      
                        //  [self finishReceivingMessage];
                    }];
               
            });
        }
        
        
         JSQMessage* message = [JSQMessage messageWithSenderId:senderId displayName:@"ashandeep" media:imgdata];
        
        [_messages addObject:message];
    }
    else
    {
        JSQMessage* message = [JSQMessage messageWithSenderId:senderId displayName:@"ashandeep" text:text];
        
        [_messages addObject:message];

    }
    
}
- (void)configureStorage {
    self.storageRef = [[FIRStorage storage] referenceForURL:@"gs://mychatapp-7333f.appspot.com"];
}


-(void)observeMessages
{
       _msgHandle = [[_rootRef child:@"ashan-amit"] observeEventType:FIRDataEventTypeChildAdded withBlock:^(FIRDataSnapshot *snapshot) {
        
        NSDictionary<NSString *, NSString *> *message = snapshot.value;
        
        NSString *name = message[@"senderId"];
        NSString *text = message[@"text"];
        
         NSString *imageUrl = message[MessageFieldsimageUrl];
        
       // NSLog(@"%@",imageUrl);
        
        if (imageUrl) {
            if ([imageUrl hasPrefix:@"gs://"]) {
            
                [self addMessagewithId:name andText:text andMedia:YES andImageurl:imageUrl];
                
                 [self finishReceivingMessage];
            }
        }
        else
        {
            [self addMessagewithId:name andText:text andMedia:NO andImageurl:@""];
            
              [self finishReceivingMessage];
        }
        // animates the receiving of a new message on the view
      
    }];
    
    
}
-(void)observeIsRead
{
    [_isreadRef observeEventType:FIRDataEventTypeValue withBlock:  ^ (FIRDataSnapshot *snapshot) {
        
        NSLog(@"Mssage Read");
        
    }];
}
-(void)observeIsTyping
{

    
    _isTypingRef = [[_rootRef child:@"isTypingIndicator"] child:self.senderId ];
    
    [_isTypingRef onDisconnectRemoveValue];
    
    _typingQuery = [[[_rootRef child:@"isTypingIndicator"] queryOrderedByValue] queryEqualToValue:@"1"];
    
    [_typingQuery observeEventType:FIRDataEventTypeValue withBlock:  ^ (FIRDataSnapshot *snapshot) {
        
        
        if ( snapshot.hasChildren)
        {
            if (snapshot.childrenCount == 1 && self.isTyping)
            {
                //  You're the only typing, don't show the indicator
                [self setShowTypingIndicator:NO];
            }
            else
            {
                //  others typing
                [self setShowTypingIndicator:YES];
            }
        }
        else
        {
            [self setShowTypingIndicator:NO];
        }
        
        [self scrollToBottomAnimated:YES];
    }];

}
-(void)sendIsTyping
{

    // Push data to Firebase Database
    if(_isTyping)
    {
        [_isTypingRef setValue:@"1"];
    }
    else
    {
        [_isTypingRef setValue:@"0"];
    }
   
}

#pragma mark - button actions

-(void)didPressSendButton:(UIButton *)button withMessageText:(NSString *)text senderId:(NSString *)senderId senderDisplayName:(NSString *)senderDisplayName date:(NSDate *)date
{

    NSDictionary *mdata = @{@"text": text, @"senderId":senderId,@"status":@"sent" };

    // Push data to Firebase Database
    [[[_rootRef child:@"ashan-amit"] childByAutoId] setValue:mdata];
    
    [[JSQSystemSoundPlayer sharedPlayer] playVibrateSound];
    
    
    _isTyping =true;
    [self sendIsTyping];
    [self finishSendingMessage];
    
    
}
- (void)didPressAccessoryButton:(UIButton *)sender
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
    if ([buttonTitle isEqualToString:@"Cancel Button"]) {
        NSLog(@"Cancel pressed --> Cancel ActionSheet");
    }

}
//- (IBAction)Logout:(id)sender
//{
//
//    FIRAuth *firebaseAuth = [FIRAuth auth];
//    
//    NSError *signOutError;
//    
//    BOOL status = [firebaseAuth signOut:&signOutError];
//    
//    if (!status)
//    {
//        NSLog(@"Error signing out: %@", signOutError);
//        return;
//    }
//    
////    [AppState sharedInstance].signedIn = false;
//    
//    [self performSegueWithIdentifier:@"SeguesToSignIn"sender:nil];
//    
//}


#pragma mark - TextView
-(void)textViewDidChange:(UITextView *)textView
{
    [super textViewDidChange:textView];
    
    _isTyping =  ![textView.text  isEqual: @""];
  
    [self sendIsTyping];

}

#pragma mark - CollectionView

- (id<JSQMessageData>)collectionView:(JSQMessagesCollectionView *)collectionView messageDataForItemAtIndexPath:(NSIndexPath *)indexPath
{
    // handle tap for image
    
    return [_messages objectAtIndex:indexPath.row] ;
    
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    
    return _messages.count;
    
}

-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    
    JSQMessagesCollectionViewCell * cell = (JSQMessagesCollectionViewCell*)[super  collectionView:collectionView cellForItemAtIndexPath:indexPath];
   
    JSQMessage * msg = [_messages objectAtIndex:indexPath.row] ;
    
    if ([msg.senderId isEqualToString: self.senderId] )
    {
        cell.textView.textColor = [UIColor whiteColor];
    }
    else
    {
        cell.textView.textColor = [UIColor blackColor];
    }
    
     cell.avatarImageView.image = [UIImage imageNamed:@"profile_dummy_img.png"];
    
    return cell;

}
//- (NSAttributedString *)collectionView:(JSQMessagesCollectionView *)collectionView attributedTextForCellBottomLabelAtIndexPath:(NSIndexPath *)indexPath {
//    
//    JSQMessage * msg = [_messages objectAtIndex:indexPath.row] ;
//    
//    NSDateFormatter *dateFormatter = [NSDateFormatter new];
//    [dateFormatter setDateFormat:@"dd-mm-yyyy HH:mm"];//22-Nov-2012
//    [dateFormatter setLocale:[[NSLocale alloc] initWithLocaleIdentifier:@"EN"] ];
//
//    NSLog(@"firstPeriodTime: %@",[dateFormatter stringFromDate:msg.date]);
//    
//    NSString *formattedDateString = [dateFormatter stringFromDate:msg.date];
//    
//    return [[NSAttributedString alloc] initWithString:formattedDateString];
//}
-(NSAttributedString *)collectionView:(JSQMessagesCollectionView *)collectionView attributedTextForCellBottomLabelAtIndexPath:(NSIndexPath *)indexPath{
    
    JSQMessage * msg = [_messages objectAtIndex:indexPath.row] ;
    
    //check if outgoing
    if ([self.senderId isEqualToString:msg.senderId]) {
        //status could be: 'sent', 'sending', etc
       // return [[NSAttributedString alloc] initWithString:msg.status];
    }
    
    //return nothing for incoming messages
    return nil;
}
- (CGFloat)collectionView:(JSQMessagesCollectionView *)collectionView
                   layout:(JSQMessagesCollectionViewFlowLayout *)collectionViewLayout heightForCellBottomLabelAtIndexPath:(NSIndexPath *)indexPath {
    return kJSQMessagesCollectionViewCellLabelHeightDefault;
}

-(id<JSQMessageBubbleImageDataSource>)collectionView:(JSQMessagesCollectionView *)collectionView messageBubbleImageDataForItemAtIndexPath:(NSIndexPath *)indexPath
{

    JSQMessage * msg = [_messages objectAtIndex:indexPath.row] ;
    
    if ([msg.senderId isEqualToString: self.senderId] )
    {
        return _outgoingBubbleImageView;
    }
    else
    {
        return _incomingBubbleImageView;
    }

}

-(id<JSQMessageAvatarImageDataSource>)collectionView:(JSQMessagesCollectionView *)collectionView avatarImageDataForItemAtIndexPath:(NSIndexPath *)indexPath
{

    return nil;
    
}



- (IBAction)Logout:(id)sender{
//    UIImagePickerController * picker = [[UIImagePickerController alloc] init];
//    picker.delegate = self;
//    if ([UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
//        picker.sourceType = UIImagePickerControllerSourceTypeCamera;
//    } else {
//        picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
//    }
//    
//
    
//    [self presentViewController:picker animated:YES completion:NULL];
    
    }

- (void)imagePickerController:(UIImagePickerController *)picker
didFinishPickingMediaWithInfo:(NSDictionary *)info {
    [picker dismissViewControllerAnimated:YES completion:NULL];
    
    NSURL *referenceUrl = info[UIImagePickerControllerReferenceURL];
    // if it's a photo from the library, not an image from the camera
    if (referenceUrl) {
        PHFetchResult* assets = [PHAsset fetchAssetsWithALAssetURLs:@[referenceUrl] options:nil];
        PHAsset *asset = [assets firstObject];
        [asset requestContentEditingInputWithOptions:nil
                                   completionHandler:^(PHContentEditingInput *contentEditingInput, NSDictionary *info) {
                                       NSURL *imageFile = contentEditingInput.fullSizeImageURL;
                                       NSString *filePath = [NSString stringWithFormat:@"%@/%lld/%@",
                                                             [FIRAuth auth].currentUser.uid,
                                                             (long long)([[NSDate date] timeIntervalSince1970] * 1000.0),[referenceUrl lastPathComponent]];
                                       
                                       
                                       [[_storageRef child:filePath]putFile:
                                        imageFile metadata:nil
                                        completion:^(FIRStorageMetadata *metadata, NSError *error) {
                                            if (error) {
                                                NSLog(@"Error uploading: %@", error);
                                                return;
                                            }
                                            
                                              [self sendMessage:@{MessageFieldsimageUrl:[_storageRef child:metadata.path].description}];
                                            }
                                        ];
                                   }];
                                   
    }
    else {
        UIImage *image = info[UIImagePickerControllerOriginalImage];
        NSData *imageData = UIImageJPEGRepresentation(image, 0.1);
        NSString *imagePath =
        [NSString stringWithFormat:@"%@/%lld.jpg",
         [FIRAuth auth].currentUser.uid,
         (long long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
        FIRStorageMetadata *metadata = [FIRStorageMetadata new];
        metadata.contentType = @"image/jpeg";
        [[_storageRef child:imagePath] putData:imageData metadata:metadata
                                    completion:^(FIRStorageMetadata * _Nullable metadata, NSError * _Nullable error) {
                                        if (error) {
                                            NSLog(@"Error uploading: %@", error);
                                            return;
                                        }
                                        [self sendMessage:@{MessageFieldsimageUrl:[_storageRef child:metadata.path].description}];
                                    }];
    }
}



- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:NULL];
}

- (void)sendMessage:(NSDictionary *)data {
    NSMutableDictionary *mdata = [data mutableCopy];
    mdata[@"text"] = self.senderDisplayName;
    mdata[@"senderId"] =self.senderId;
    
     [[[_rootRef child:@"ashan-amit"] childByAutoId] setValue:mdata];
}

-(IBAction)backtapped:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}
@end
