

#import <UIKit/UIKit.h>
#import "ECSlidingViewController.h"

@interface MenuViewController : UIViewController <UITableViewDataSource, UITabBarControllerDelegate>
{
    IBOutlet UILabel *lblname,*lblemail;
    IBOutlet UIImageView *imgpropic;
}
@property (weak, nonatomic) IBOutlet UITableView *tblSlide;



@end
