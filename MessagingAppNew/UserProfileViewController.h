
#import "ViewController.h"
#import <MediaPlayer/MediaPlayer.h>
#import <MobileCoreServices/MobileCoreServices.h>

@interface UserProfileViewController : ViewController
{
    MPMoviePlayerViewController *movieController;
    //vinay here-
    IBOutlet UILabel *lblJobRefName, *lblJobRefCompany, *lblJobRefPhone;
}

@property (weak, nonatomic) IBOutlet UIImageView *profilePicture;
@property (weak, nonatomic) IBOutlet UILabel *displayName;
@property (weak, nonatomic) IBOutlet UILabel *userPoints;
@property (weak, nonatomic) IBOutlet UICollectionView *qualityQualificationCV;
@property (weak, nonatomic) IBOutlet UICollectionView *photosCV;
@property (weak, nonatomic) IBOutlet UIImageView *btnVideo;

@property (nonatomic,strong) NSMutableArray *arrUserDetails;

//vinay here-
@property (weak, nonatomic) IBOutlet UILabel *tvjobdesc;
@property (weak, nonatomic) IBOutlet UIButton *firstRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *secondRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *thirdRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *fourthRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *fifthRatingBtn;

@end
