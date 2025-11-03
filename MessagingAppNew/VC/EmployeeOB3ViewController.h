
#import "ViewController.h"
#import "UIViewController+KNSemiModal.h"
#import "JVFloatLabeledTextField.h"

@interface EmployeeOB3ViewController : ViewController<UIImagePickerControllerDelegate, UINavigationControllerDelegate,UICollectionViewDelegate>

{
    IBOutlet JVFloatLabeledTextField *txtName, *txtDesignation, *txtPhoneNo;
    
    IBOutlet JVFloatLabeledTextField *txtDate;
    
    IBOutlet UILabel *lblName, *lblDesignation, *lblPhoneNo;
    IBOutlet UILabel *lblTitle;
    
    IBOutlet UIButton *btnNext, *btnPre;
    
    IBOutlet UIImageView *imgRef,*imgNoDataEx,*imgNoDataSc;
    
    UIDatePicker *pckDate;
    
    UIViewController *popOverForDatePicker;
    
    IBOutlet NSLayoutConstraint *heightContrant;
    
    IBOutlet UIView *vwRef;
    
    IBOutlet UITableView *tblRefs;
    
    //vinay here-
    IBOutlet JVFloatLabeledTextField *txtjobName;
    IBOutlet JVFloatLabeledTextField *txtJobDesignation;
    IBOutlet JVFloatLabeledTextField *txtJobPhoneNo;
    IBOutlet UITableView *tblJobRefs;
}
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *lastJobRefViewHeight;
@property (weak, nonatomic) IBOutlet UIView *lastJobRefView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *heightNameTxtFieldAdRef;

//vinay here-
@property (weak, nonatomic) IBOutlet UIView *addRefView;
- (IBAction)cancelRefAction:(id)sender;
- (IBAction)showrefView:(id)sender;
@property (weak, nonatomic) IBOutlet UIScrollView *scrollview;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *adReferenceHeight;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *adRefCancelBtnHeight;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *lineImgHeightAdRef;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *nameLblLastJobRefHeight;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *lineImgLastJobRefHeight;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cancelBtnAdRefHeight;

@property (weak, nonatomic) IBOutlet UIButton *cencelBtnAdRef;
@property (weak, nonatomic) IBOutlet UIButton *addBtnAdRef;
@property (weak, nonatomic) IBOutlet UIButton *cencelBtnLastJobRef;

@property (weak, nonatomic) IBOutlet UIButton *addBtnLastJobRef;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cancelBtnLastJobRefHeight;
@property (strong, nonatomic) IBOutlet UICollectionView *colJobscImages, *colJobImages;

@end
