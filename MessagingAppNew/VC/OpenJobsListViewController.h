

#import <UIKit/UIKit.h>
#import "UIViewController+KNSemiModal.h"

@interface OpenJobsListViewController : UIViewController<UITableViewDelegate,UITableViewDataSource,UIPickerViewDelegate,UIPickerViewDataSource,UISearchBarDelegate>
{
     UIViewController *popOverForDataPicker;
   IBOutlet UITableView* tblView;
      UIPickerView *pckView;
    UISearchBar *searchBar;
    IBOutlet UILabel *navTitle;
    
}
@property (weak, nonatomic) IBOutlet UILabel *noJobLable;


@end
