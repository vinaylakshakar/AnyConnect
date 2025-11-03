

#import "ViewController.h"
#import "JVFloatLabeledTextField.h"

@interface ApplyJob3ViewController : ViewController
{
    IBOutlet JVFloatLabeledTextField *txtFName, *txtLName, *txtDesignation, *txtPhoneNo;
    
    IBOutlet UIButton *btnNext,*btnPre;
    
    IBOutlet UILabel *lblName, *lblDesignation, *lblPhoneNo;
    
    IBOutlet NSLayoutConstraint *heightContrant;
    
    IBOutlet UIView *vwRef;
    
    IBOutlet UITableView *tblRefs;
}
@end
