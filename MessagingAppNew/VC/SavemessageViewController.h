

#import "ViewController.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import <MediaPlayer/MediaPlayer.h>

@interface SavemessageViewController : ViewController<UITableViewDelegate,UITableViewDataSource,UISearchBarDelegate>
{
    UISearchBar *searchBar;
     MPMoviePlayerViewController *movieController;
}
@property (nonatomic, retain) IBOutlet UITableView *tblMessages;
@property (nonatomic, retain) NSMutableArray *arrayOfCharacters;
@property (nonatomic, retain) NSMutableDictionary *objectsForCharacters;
@end
