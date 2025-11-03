

#import "ViewController.h"
#import <MediaPlayer/MediaPlayer.h>
#import <MobileCoreServices/MobileCoreServices.h>
#import "JVFloatLabeledTextField.h"
#import "UIViewController+KNSemiModal.h"

@interface PostJob1ViewController : ViewController <UIImagePickerControllerDelegate, UINavigationControllerDelegate,UICollectionViewDelegate,UIPickerViewDelegate,UIPickerViewDataSource>
{
    UIViewController *popOverForDatePicker;
    UIDatePicker *pckDate;
    UIPickerView *pckView;
    IBOutlet UIButton *btnCapVideo;
    IBOutlet UIScrollView *scrlView;
    IBOutlet JVFloatLabeledTextField *txtTitle,*txtKeyword;
    IBOutlet UILabel *lblKeyword;
    IBOutlet UITextView *txtDesc;
    IBOutlet UITableView *tblKeywords;
    //IBOutlet UIImageView *placeholderImage;
    IBOutlet UIButton *btnCategory;
}
@property (weak, nonatomic) IBOutlet UIImageView *placeholderImage;
@property (strong, nonatomic) IBOutlet UICollectionView *colJobImages;
@property (strong, nonatomic) NSURL *videoURL;
@property (strong, nonatomic) MPMoviePlayerController *videoController;
@property (weak, nonatomic) IBOutlet UICollectionView *keywordsCollectionView;
@property (weak, nonatomic) IBOutlet UICollectionView *photosCollectionView;

@end
