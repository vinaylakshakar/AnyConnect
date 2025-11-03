
#import <UIKit/UIKit.h>
#import <MediaPlayer/MediaPlayer.h>

@interface ApplicantDetailViewController : UIViewController
{
    IBOutlet UILabel *lblName, *lblPoints, *lblTrial, *lblVoluntary;
    
    IBOutlet UILabel *tvjobdesc, *tvQuailities;
    
    IBOutlet UILabel *lblJobRefName, *lblJobRefCompany, *lblJobRefPhone;
    
    IBOutlet UIImageView *lblJobVideo,*profilepic;
    
    IBOutlet UIButton *btnNext, *btnFav;
    
    IBOutlet UIButton *btnReject, *btnShortList;
    
    IBOutlet UICollectionView *colJobImages, *colJobQualities;
    
    IBOutlet UIScrollView *scrollApplicant;
    
     MPMoviePlayerViewController *movieController;
}

@property (strong, nonatomic) NSDictionary *dicApplicant;

@property (strong, nonatomic) NSString *strpagename;
//vinay here-
@property (weak, nonatomic) IBOutlet UIButton *firstRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *secondRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *thirdRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *fourthRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *fifthRatingBtn;

@end
