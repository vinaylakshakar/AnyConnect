
#import <UIKit/UIKit.h>
#import <MediaPlayer/MediaPlayer.h>
#import <MobileCoreServices/MobileCoreServices.h>
#import <CoreLocation/CoreLocation.h>
#import "JVFloatLabeledTextField.h"

@interface EmployeeOB1ViewController : UIViewController<UIImagePickerControllerDelegate, UINavigationControllerDelegate,CLLocationManagerDelegate>
{
    
    IBOutlet JVFloatLabeledTextField *txtBName, *txtName, *txtEmail, *txtVideo, *txtImage;
    IBOutlet UIButton *btnBusiness, *btnIndividual;
    
    IBOutlet UIButton *btnCapVideo;
    IBOutlet UIScrollView *scrlView;
    IBOutlet UIImageView *imgProfilePic;
    IBOutlet UILabel *lblTitle;
    IBOutlet UILabel *lblinfoLable;
}
- (IBAction)btnCapAction:(id)sender;
@property (strong, nonatomic) NSURL *videoURL;
@property (strong, nonatomic) MPMoviePlayerController *videoController;
@end
