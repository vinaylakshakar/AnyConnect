

#import "ViewController.h"
#import <MediaPlayer/MediaPlayer.h>
#import <MobileCoreServices/MobileCoreServices.h>

@interface JobDetailViewController : ViewController
{
    IBOutlet UILabel *lblJobTitle, *lblBusinessName, *lblAdress1,  *lblAdress2,  *lblAdress3,*lblAddress4, *lblExpDateTime, *lblprice, *lblPriceopt, *lblJobType,*lblOpenTrial,*lblSpecialReq;
    
    IBOutlet UITextView *lblJobDesc;
    
    IBOutlet UIImageView *btnVideo;
    
    IBOutlet UIScrollView *scrlView;
    
    IBOutlet UIButton *btnReportJob, *btnApplyJob;
    
    IBOutlet UICollectionView *colJobImages;

    MPMoviePlayerViewController *movieController;
    
    
}
@property (strong, nonatomic) NSDictionary *dicJob;
@property (strong, nonatomic) NSString *isApplied;

@property (strong, nonatomic) IBOutlet NSLayoutConstraint *heightContrant;
@end
