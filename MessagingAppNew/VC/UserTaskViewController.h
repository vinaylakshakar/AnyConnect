

#import "ViewController.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"

@interface UserTaskViewController : ViewController<UITableViewDelegate,UITableViewDataSource,UISearchBarDelegate>
{
    UISearchBar *searchBar;
    
    IBOutlet UIButton *btnFilter;
}
@property (nonatomic, retain) IBOutlet UITableView *tblTasks;
@property BOOL isFromChat;
@property (strong, nonatomic) IBOutlet UIButton *revealBtn;

@end
