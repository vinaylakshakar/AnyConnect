

#import "utilities.h"

#import "StickersView.h"

//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface ChatView : JSQMessagesViewController <RNGridMenuDelegate, UIImagePickerControllerDelegate, IQAudioRecorderViewControllerDelegate, StickersDelegate,CLLocationManagerDelegate,SelectMultipleDelegate>
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    JSQMessagesAvatarImageFactory *obj;
    
}
- (id)initWith:(NSDictionary *)dictionary;

- (IBAction)btnactionDetails:(id)sender;

//vinay here-
- (void)messageSend:(NSString *)text Video:(NSURL *)video Picture:(UIImage *)picture Audio:(NSString *)audio;

@end

