
#import "ViewController.h"
#import "ECSlidingViewController.h"
#import "MenuViewController.h"

@interface EmployerProfileViewController : ViewController
{
    IBOutlet UILabel *busninessname,*name, *email,*score;

    IBOutlet UITextField *oldnumber, *newnumber;
    
    IBOutlet UIButton *btnSettings;
    
    IBOutlet UIImageView *imgProfile;
    
    IBOutlet UITextView *jobdescription;
}
@end
