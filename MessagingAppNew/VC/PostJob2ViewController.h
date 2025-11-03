

#import "ViewController.h"
#import <CoreLocation/CoreLocation.h>
#import "JVFloatLabeledTextField.h"

@interface PostJob2ViewController : ViewController<CLLocationManagerDelegate,UITableViewDelegate,UITableViewDataSource>
{
    IBOutlet UIScrollView *scrlView;
    IBOutlet JVFloatLabeledTextField *txtJobAddress, *txtCity, *txtState, *txtCountry, *txtZipCode;
    IBOutlet UITextView *txtMLocation;
    IBOutlet UIButton *btnisLocationShowed;
    
    IBOutlet UITableView *searchTableView;
    NSMutableArray *searchArr;
    MKCoordinateRegion searchedRegion;
}
@end
