

#import "ViewController.h"
#import "UIViewController+KNSemiModal.h"

@interface ChooseKeywordsViewController : ViewController
{
    IBOutlet UITextField *txtKeywords;
    //vinay here-
    IBOutlet UITableView *tblKeywords;
    UIViewController *popOverForDatePicker;
     IBOutlet UIButton *btnCategory;
    IBOutlet UIScrollView *scrlView;
    
}
@property (strong, nonatomic) IBOutlet UICollectionView *colLabels;

@property (strong, nonatomic) NSString *addedKeywords;
@property (strong, nonatomic) NSString *categoryID;
@property (strong, nonatomic) NSString *categoryName;

//vinay here-
- (IBAction)ChooseCategory:(id)sender;
- (IBAction)updateKeyword:(id)sender;
@property (strong, nonatomic) NSString *availableStr;
@property (weak, nonatomic) IBOutlet UIButton *updateBtn;

@end
