

#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>
#import "ECSlidingViewController.h"
#import "MenuViewController.h"

@interface EmployeeMapViewController : UIViewController<MKMapViewDelegate, CLLocationManagerDelegate>


@property (strong, nonatomic) NSMutableArray *EmpAllJobs;
@property (nonatomic, retain)  IBOutlet MKMapView *mapView;


- (IBAction)revealMenu:(id)sender;
@end
