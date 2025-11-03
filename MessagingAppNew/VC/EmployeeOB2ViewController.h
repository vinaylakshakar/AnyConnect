

#import "ViewController.h"
#import "UIViewController+KNSemiModal.h"

@interface EmployeeOB2ViewController : ViewController<UIPickerViewDelegate,UIPickerViewDataSource>
{
    IBOutlet UITextField *txtKeywords;
    
    IBOutlet UITextView *txtNotes;
    
    IBOutlet UITableView *tblTags;
    
    IBOutlet UIButton *btnCategory;
    
    UIViewController *popOverForDatePicker;
    
    UIPickerView *pckView;
    IBOutlet UILabel *lblTitle;

}
@property (strong, nonatomic) IBOutlet UICollectionView *colLabels;
@end

