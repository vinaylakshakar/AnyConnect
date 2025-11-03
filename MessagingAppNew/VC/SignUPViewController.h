

#import "ViewController.h"
#import "JVFloatLabeledTextField.h"

@interface SignUPViewController : ViewController
{
   
    IBOutlet JVFloatLabeledTextField *txtPhoneNumber;
    IBOutlet UILabel *lblCntryCode;
    
    //vinay here-
    __weak IBOutlet UILabel *exampleLabel;
}
@end
