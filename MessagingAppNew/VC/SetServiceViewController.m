

#import "SetServiceViewController.h"
#import "EmployeeOB1ViewController.h"
#import "EmployerOBViewController.h"
#import "InitialSlidingViewController.h"

@interface SetServiceViewController ()

@end

@implementation SetServiceViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
- (IBAction)NextTapped:(id)sender {
    
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Proceed"
                                                    message:@"Please Continue As "
                                                   delegate:self
                                          cancelButtonTitle:@"Employer"
                                          otherButtonTitles:@"Worker", nil];
    [alert show];
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    switch(buttonIndex) {
        case 0: //"No" pressed
        {
//            InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
//            
//            [self.navigationController pushViewController:DealDetailVC animated:YES];
            
            EmployerOBViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"EOBVC"];
            
            [self.navigationController pushViewController:DealDetailVC animated:YES];
            

            break;
        }
        case 1:
        {
            EmployeeOB1ViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"EOB1VC"];
            
            [self.navigationController pushViewController:DealDetailVC animated:YES];

            break;
        }
    }
}
@end
