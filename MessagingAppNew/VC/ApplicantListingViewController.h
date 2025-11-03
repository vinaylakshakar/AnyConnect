

#import "ViewController.h"
#import <MediaPlayer/MediaPlayer.h>
#import <MapKit/MapKit.h>

@interface ApplicantListingViewController : ViewController<UITableViewDelegate,UITableViewDataSource,CLLocationManagerDelegate,MKMapViewDelegate,UINavigationControllerDelegate>
{
    IBOutlet UITableView* tblView;
    
      MPMoviePlayerViewController *movieController;
    
    IBOutlet UIButton* btnShortListNave, *btnApplicantNav,*btnViewType;
     IBOutlet UIImageView* imgShortListNave, *imgApplicantNav;
}

@property (nonatomic, retain)  IBOutlet MKMapView *mapView;
- (IBAction)backBtnAction:(id)sender;

@end
