

#import "ViewController.h"
#import <EventKit/EventKit.h>
#import <CoreLocation/CoreLocation.h>
#import "UIViewController+KNSemiModal.h"

@interface SetRemindersViewController : ViewController<UIPickerViewDelegate,UIPickerViewDataSource,CLLocationManagerDelegate>

@property (nonatomic, retain) IBOutlet UILabel *lblRepeat,*lblStartDate,*lblEndDate,*lblRemindDay,*lblRemindLocation,*lblCurrentLocation,*lblWhenLeave,*lblWhenArrive,*lblRepeatTitle,*lblTitle,*lblStartDateTitle,*lblAccess,*lblBtnTtile;

@property (nonatomic, strong) NSArray *ToDoDetail;

@property (strong, nonatomic) EKEventStore *eventStore;

@property (nonatomic, strong)  UIViewController *popOverForDatePicker;

@property (strong, nonatomic) IBOutlet NSLayoutConstraint *heightContrant;


@property (strong, nonatomic) CLLocationManager *manager;

@property (strong, nonatomic) IBOutlet UITextField *locationText;

@property (nonatomic, strong) IBOutlet UISwitch *btnrReminder,*btnLocation;

@property (nonatomic, retain) IBOutlet UIView *innerView,*headerView,*DayView,*LocView;

@property (nonatomic, retain) IBOutlet UIButton *btnSaveReminder;

@property (nonatomic, retain) IBOutlet UILabel *lblloc;

@property (nonatomic, retain) IBOutlet UISwitch *swDay, *swLocation;

@property (nonatomic, retain) NSString *strtaskName;

@property (nonatomic, retain) NSDictionary *dicData;

- (IBAction)setLocationReminder:(id)sender;

- (IBAction)add_event:(id)sender;


@end
