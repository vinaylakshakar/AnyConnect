
#import "utilities.h"

#import "SelectSingleView.h"
#import "SelectMultipleView.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import "LoginEmailView.h"
#import "PeopleView.h"
//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface ChatsView : UIViewController <UISearchBarDelegate, UITableViewDataSource, UITableViewDelegate, SWTableViewCellDelegate, SelectSingleDelegate, SelectMultipleDelegate,LoginEmailDelegate>
//-------------------------------------------------------------------------------------------------------------------------------------------------
@property (strong, nonatomic) UITabBarController *tabBarController;
@property (strong, nonatomic) PeopleView *peopleView;
//vinay here-
-(void)pushToCompleteProfile;
@end

