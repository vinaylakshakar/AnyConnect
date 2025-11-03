

#import "ViewController.h"

@interface ViewTaskViewController : ViewController
{
     IBOutlet UITextField *txtTitle,*txtDate, *txtTags, *txtTime;
     IBOutlet UITextView *txtDesc;
}

@property (nonatomic, retain) NSDictionary *dicData;

@end
