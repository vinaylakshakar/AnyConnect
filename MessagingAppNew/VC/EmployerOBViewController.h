

#import <UIKit/UIKit.h>
#import "ECSlidingViewController.h"
#import "MenuViewController.h"
#import "JVFloatLabeledTextField.h"

@interface EmployerOBViewController : UIViewController
{
    IBOutlet JVFloatLabeledTextField *txtBName, *txtFName, *txtLName, *txtEmail;
    IBOutlet UIButton *btnBusiness, *btnIndividual, *btnMale, *btnFeMale, *btnSecert,*btnCheckBox ;
}

- (IBAction)BTypeTapped:(id)sender;
- (IBAction)GTypeTapped:(id)sender;
- (IBAction)TermsTapped:(id)sender;

- (IBAction)termsAndCondition:(id)sender;
- (IBAction)backBtnAction:(id)sender;

@end
