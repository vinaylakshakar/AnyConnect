

#import <UIKit/UIKit.h>

@interface TutorialViewController : UIViewController<UIScrollViewDelegate,UITableViewDelegate,UITableViewDataSource>
{
    UIScrollView* scrollView;
    UIPageControl* tutorialPageControl;
    
    BOOL pageControlBeingUsed;
}
@property (nonatomic, retain) IBOutlet UIScrollView* scrollView;
@property (nonatomic, retain) IBOutlet UIPageControl* tutorialPageControl;
@property (nonatomic, retain) IBOutlet UILabel *lblTitleGuide;
@property (nonatomic, retain) IBOutlet UIButton *btnSkip;
@property (nonatomic, retain) NSString *lblMoodString;
- (IBAction)changePage;


@end
