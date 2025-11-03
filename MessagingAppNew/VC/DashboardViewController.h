

#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import "UserProfileViewController.h"

@interface DashboardViewController : UIViewController <MKMapViewDelegate,CLLocationManagerDelegate,UISearchBarDelegate>
{
    
}
@property (nonatomic, retain)  IBOutlet MKMapView *mapView;
@property (nonatomic, retain)  IBOutlet UISearchBar *searchEmpy;
@property NSMutableArray *arrVal;
@property NSString *page;

- (IBAction)revealMenu:(id)sender;
@end
