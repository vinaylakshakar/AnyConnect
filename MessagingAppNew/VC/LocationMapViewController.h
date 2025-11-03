

#import "ViewController.h"

@interface LocationMapViewController : ViewController<MKMapViewDelegate,CLLocationManagerDelegate>
{
    IBOutlet MKMapView *mapkitView;
}
@end
