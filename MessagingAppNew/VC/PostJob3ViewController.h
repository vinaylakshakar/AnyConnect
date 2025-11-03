

#import "ViewController.h"
#import "UIViewController+KNSemiModal.h"
#import "JVFloatLabeledTextField.h"

@interface PostJob3ViewController : ViewController<UIPickerViewDelegate,UIPickerViewDataSource>
{
    UIViewController *popOverForDatePicker;
    UIDatePicker *pckDate;
    UIPickerView *pckView;
    IBOutlet JVFloatLabeledTextField *txtStartDate, *txtTime,*txtSepReq;
    IBOutlet JVFloatLabeledTextField *txtJobType, *txtPriceOpt, *txtPriceBy, *txtPrice;
    IBOutlet UIButton *btnJobTrialYes, *btnJobTrialNo;
    IBOutlet UIButton *btnSepReqYes, *btnSepReqNo;
    IBOutlet UIButton *btnVPYes, *btnVPNo;
}
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *spclReqTxtFieldHeight;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *underLIneHeight;
@property (weak, nonatomic) IBOutlet JVFloatLabeledTextField *txtEndDate;

@end
