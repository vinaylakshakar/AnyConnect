

#import "InitialSlidingViewController.h"
#import "appDelegate.h"
#import "NavigationController.h"
#import "CallingManager.h"


@implementation InitialSlidingViewController
AppDelegate *appDelegate;
@synthesize isFromTaskDetail,isForTaskList;

- (void)viewDidLoad {
  [super viewDidLoad];
  
    appDelegate =(AppDelegate*)[[UIApplication sharedApplication] delegate];
    
    UIStoryboard *storyboard = [UIStoryboard storyboardWithName:@"Main" bundle:nil];
    
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    
    [[CallingManager sharedManager]
     startClientWithKey:SINCH_KEY
     secret:SINCH_SECRET
     userName:[userDefaults  objectForKey:@"userPhone"] sandbox:YES
     launchOptions:arrnotificationdic];
    
    NSLog(@"%@",appDeviceToken);
    
    if(![_screenname isEqualToString:@""] && _screenname != nil)
    {
        self.topViewController = [storyboard instantiateViewControllerWithIdentifier:_screenname];
        
    }
    else 
    
    {
     self.topViewController = [storyboard instantiateViewControllerWithIdentifier:@"homeChatVC"];
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation
{
  return YES;
}


@end
