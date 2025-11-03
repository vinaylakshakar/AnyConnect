

#import "ViewController.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"

@interface FavListViewController : ViewController<UITableViewDelegate,UITableViewDataSource,UISearchBarDelegate>
{
    UISearchBar *searchBar;
    
    IBOutlet UIButton *btnFilter;
}
@property (nonatomic, retain) IBOutlet UITableView *tblFavs;

@end
