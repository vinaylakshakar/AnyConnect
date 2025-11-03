

#import "ViewController.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import <MediaPlayer/MediaPlayer.h>
#import "UIViewController+KNSemiModal.h"

@interface EmployeeProfileViewController : ViewController
{
    IBOutlet UILabel *busninessname,*name, *email,*score;
    
    IBOutlet UITextField *oldnumber, *newnumber,*availbility;
    
    IBOutlet UIButton *btnSettings;
    
    IBOutlet UIImageView *imgProfile;
    
    MPMoviePlayerViewController *movieController;
    
    IBOutlet UIImageView *btnVideo;
    
    IBOutlet UICollectionView *colJobImages;
    
    IBOutlet UITextView *jobKeywords;
    
    IBOutlet UILabel *lblJobRefName, *lblJobRefCompany, *lblJobRefPhone;
    
    IBOutlet UIButton *btnNext, *btnPre;
    
    UIDatePicker *pckDate;
    
    UIViewController *popOverForDatePicker;
    
    IBOutlet UIScrollView *scrlView;
    
    IBOutlet UITableView *tblRefs;
    //vinay here-
    IBOutlet UITableView *tbllastRefs;
    int checkCounter;

}

@property (strong, nonatomic) NSURL *videoURL;
@property (strong, nonatomic) MPMoviePlayerController *videoController;

@property (weak, nonatomic) IBOutlet UIImageView *ratingImg1;
@property (weak, nonatomic) IBOutlet UIImageView *ratingImg2;
@property (weak, nonatomic) IBOutlet UIImageView *ratingImg3;
@property (weak, nonatomic) IBOutlet UIImageView *ratingImg4;
@property (weak, nonatomic) IBOutlet UIImageView *ratingImg5;


@end
