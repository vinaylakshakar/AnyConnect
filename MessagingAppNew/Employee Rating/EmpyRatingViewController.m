

#import "EmpyRatingViewController.h"
#import <QuartzCore/QuartzCore.h>
#import "JobAPI.h"

@interface EmpyRatingViewController ()
{
    NSString *rating;
}
@end

@implementation EmpyRatingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    rating=@"";
    NSLog(@"%@",self.dicJob);
    [self.postratingBtn.layer setCornerRadius:20.0f];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {
    
    if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    return YES;
}
/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

- (IBAction)ratingBtnAction:(id)sender {
    
    for (int tag=11; tag<=15; tag++) {
        UIButton *btn =[self.view viewWithTag:tag];
        
        if (tag<=[sender tag]) {
            [btn setSelected:YES];
        } else {
            [btn setSelected:NO];
        }
        
    }

    rating =[NSString stringWithFormat:@"%ld",[sender tag]-10];
    
}

- (IBAction)postratingAction:(id)sender {
    
    if ([rating isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"please select rating."];
        
    } else
    {
        NSLog(@"%@",rating);
        [self EmployeeRating:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :[self.dicJob valueForKey:@"employeeid"] :rating :self.descriptionView.text :[self.dicJob valueForKey:@"jobid"]];
    }
}
- (IBAction)backBtnAction:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

-(void)EmployeeRating:(NSString *)empid :(NSString *)emyid :(NSString *)rating :(NSString *)description :(NSString *)jobid
{
    [ProgressHUD show:nil Interaction:NO];
    
    [[JobAPI sharedJobAPI] EmployeeRating:empid :emyid :rating :description :jobid  completion:^(NSString *result, NSError *err) {
        
        [ProgressHUD dismiss];
        
        if (!err && result)
        {
            NSLog(@"%@",result);
            
            
            dispatch_async(dispatch_get_main_queue(), ^{
                UIAlertController * alert = [UIAlertController
                                             alertControllerWithTitle:@"Any Connect"
                                             message:@"your rating has been submitted."
                                             preferredStyle:UIAlertControllerStyleAlert];
                
                //Add Buttons
                UIAlertAction* yesButton = [UIAlertAction
                                            actionWithTitle:@"OK"
                                            style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction * action) {
                                                //Handle your yes please button action here
                                                [self.navigationController popViewControllerAnimated:YES];
                                            }];
                
                
                [alert addAction:yesButton];
                
                [self presentViewController:alert animated:YES completion:nil];
                
            });
            
        }
    }];
    
    
    
}

@end
