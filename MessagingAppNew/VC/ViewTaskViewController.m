

#import "ViewTaskViewController.h"
#import "SetRemindersViewController.h"

@interface ViewTaskViewController ()

@end

@implementation ViewTaskViewController
@synthesize dicData;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    txtTitle.text = dicData[@"title"];
    
    txtTags.text = [NSString stringWithFormat:@"#%@",dicData[@"tag"]];
    
    txtDate.text = [NSString stringWithFormat:@"%@ %@",dicData[@"date"],dicData[@"time"]];
    
    NSMutableArray *arrname = dicData[@"name"] ;
    
    NSString *names=@"";
    for(int i=0;i<arrname.count;i++)
    {
        if(![arrname[i] isEqualToString:@""] && ![arrname[i] isEqualToString:@"(null)"])
        {
            if([names isEqualToString:@""])
            {
                names = arrname[i];
            }
            else
            {
                names = [NSString stringWithFormat:@"%@, %@",names,arrname[i]];
            }
        }
    }
    
    txtTime.text = [names stringByReplacingOccurrencesOfString:@", ," withString:@""];
    
    txtDesc.text = dicData[@"desc"];
    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (IBAction)backtapped:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (IBAction)reminderstapped:(id)sender {
    
    SetRemindersViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"SetReminderVC"];
    
    DealDetailVC.dicData = dicData;
    
    [self.navigationController pushViewController:DealDetailVC animated:YES];
}

@end
