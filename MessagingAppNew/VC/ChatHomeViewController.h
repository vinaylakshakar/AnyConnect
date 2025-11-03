

#import "ViewController.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import "PeopleView.h"
#import "ChatView.h"
#import <AddressBookUI/AddressBookUI.h>
#import <AddressBook/AddressBook.h>
#import <MessageUI/MessageUI.h>

@interface ChatHomeViewController : ViewController<UITableViewDelegate,UITableViewDataSource,UISearchBarDelegate,MFMessageComposeViewControllerDelegate,MFMailComposeViewControllerDelegate>
{
    IBOutlet UITableView* tblView;
    UISearchBar *searchBar;
    IBOutlet UIButton *btnmenu;
}
@property (strong, nonatomic) UITabBarController *tabBarController;
@property (strong, nonatomic) PeopleView *peopleView;
@property (strong, nonatomic) ChatsView *chatsView;
//vinay here-
- (IBAction)addTaskBtn:(id)sender;
@end
