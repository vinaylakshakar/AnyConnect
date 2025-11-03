

#import "ViewController.h"

@interface EmpyRatingViewController : ViewController
- (IBAction)ratingBtnAction:(id)sender;
- (IBAction)postratingAction:(id)sender;

@property (strong, nonatomic) NSDictionary *dicJob;
- (IBAction)backBtnAction:(id)sender;
@property (weak, nonatomic) IBOutlet UIButton *postratingBtn;
@property (weak, nonatomic) IBOutlet UITextView *descriptionView;

@end
