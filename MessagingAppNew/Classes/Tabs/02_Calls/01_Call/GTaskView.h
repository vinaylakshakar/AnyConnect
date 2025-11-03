

#import <UIKit/UIKit.h>
#import "UIViewController+KNSemiModal.h"
#import "JVFloatLabeledTextField.h"

@interface GTaskView : UIViewController<UIImagePickerControllerDelegate,UINavigationControllerDelegate>
{
    UIViewController *popOverForDatePicker;
    UIDatePicker *pckDate;
    
}
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *txtTaskTitle;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *txtTag;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *txtDate;
@property (strong, nonatomic) IBOutlet UITextField *txtTime;
@property (strong, nonatomic) IBOutlet UIButton *imgAttach,*btnAddTask,*btnStart,*btnEnd;
@property (strong, nonatomic) IBOutlet UITextView *txtDescription;
@property (strong, nonatomic) IBOutlet UILabel *lblMedia;
@property (strong, nonatomic) NSMutableArray *arrdbUsers;
@property (nonatomic, retain) NSDictionary *taskdicdata;
@property BOOL isSingleUserTask;
@end
