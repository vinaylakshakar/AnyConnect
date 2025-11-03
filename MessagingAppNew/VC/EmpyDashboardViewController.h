

#import "ViewController.h"
#import <CoreLocation/CoreLocation.h>
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import "UIViewController+KNSemiModal.h"

@interface EmpyDashboardViewController : ViewController<UITableViewDelegate,UITableViewDataSource,CLLocationManagerDelegate,UISearchBarDelegate,UIPickerViewDataSource,UIPickerViewDelegate>
{
    IBOutlet UITableView* tblView;

    
    UIViewController *popOverForDataPicker;
    
    UIPickerView *pckView;
    
    IBOutlet UILabel *lblTitle;
}
@property (weak, nonatomic) IBOutlet UILabel *noJobLable;


@end
