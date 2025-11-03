

#import "ReportaJobViewController.h"
#import "ApplyJobAPI.h"
#import "InitialSlidingViewController.h"
#import "EmpyDashboardViewController.h"

@interface ReportaJobViewController ()

@end

@implementation ReportaJobViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    return YES;
    
}

-(IBAction)backClick:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}
-(IBAction)Reportajobtapped:(id)sender
{
    if([self validateForm])
    {
          [ProgressHUD show:nil Interaction:NO];

        
         [[ApplyJobAPI sharedApplyJobAPI] ReportaJob :[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :jobID :tvWhatWrong.text :tvWhatNotice.text :tvWhatOpinitions.text completion:^(NSString *result, NSError *err) {

            if (!err && result)
            {
             
                [ProgressHUD dismiss];
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                NSLog(@"report job %@ result %@",dic,result);
                
                if (dic)
                {

                    dispatch_async(dispatch_get_main_queue(), ^{
                        InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];
                        
                        DealDetailVC.screenname = @"EmpyDashboardVC";
                        
                        [self.navigationController pushViewController:DealDetailVC animated:YES];
                    });
                    


                }
            }
            
            
        }];
    }

}
- (BOOL)validateForm {
    if([tvWhatWrong.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter whats wrong in the job."];
        return false;
    }
    else if([tvWhatNotice.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter what you notice in the job."];
        return false;
    }
    return true;
}
@end
