

#import "TutorialViewController.h"
#import "EmployeeOB1ViewController.h"
#import "EmployerOBViewController.h"
#import "InitialSlidingViewController.h"

@interface TutorialViewController ()
@property (nonatomic, strong) NSArray *guideContent, *guideContent1;
@end

@implementation TutorialViewController
@synthesize scrollView,tutorialPageControl;
@synthesize lblTitleGuide,lblMoodString;


UITableView *tblscroll;
int cntvalguide;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    cntvalguide=4;
    
    self.guideContent = [NSArray arrayWithObjects:
                         @"mobile_device01.png", @"mobile_device02.png",@"mobile_device03.png",@"mobile_device04.png",@"mobile_device05.png",nil];
    
    self.guideContent1 = [NSArray arrayWithObjects:
                          @"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Morbi facilisis sed dui et mollis. Integer fermentum varius dolor, et rutrum augue blandit a.",@"Así no te encuentres en una zona Find it mira en la sección de En Casa todo lo que espera por ti.", @"En la sección de notificaciones verás toda la información que te puede interesar de locales que estén más cerca de ti.",@"En la sección de retos, podrás encontrar retos que las tiendas han asignado para ti, una vez los completes podrás ganar puntos.",@"Una vez hayas reunido los puntos suficientes, podrás cambiarlos por los premios que escojas en nuestra sección de premios.",nil];
    
    
    
    
    pageControlBeingUsed = NO;
    
    for (int i = 0; i <  self.guideContent.count; i++) {
        CGRect frame;
        frame.origin.x = self.view.frame.size.width * i;
        frame.origin.y = 0;
        frame.size = self.view.frame.size;
        
        tblscroll = [[UITableView alloc]initWithFrame:frame style:UITableViewStylePlain];
        
        tblscroll.dataSource = self;
        tblscroll.delegate= self;
        tblscroll.backgroundColor= [UIColor clearColor];
        tblscroll.separatorStyle = UITableViewCellSeparatorStyleNone;
        tblscroll.editing = NO;
        tblscroll.showsVerticalScrollIndicator= NO;
        tblscroll.bounces = NO;
        tblscroll.allowsSelection=NO;
        
        //[tblscroll reloadData];
        [self.scrollView addSubview:tblscroll];
        
    }
    
    self.scrollView.contentSize = CGSizeMake(self.view.frame.size.width *  self.guideContent.count, self.view.frame.size.height-250);
    
    self.tutorialPageControl.currentPage = 0;
    self.tutorialPageControl.numberOfPages = self.guideContent.count;
    
}

- (void)scrollViewDidScroll:(UIScrollView *)sender {
    if (!pageControlBeingUsed) {
        // Switch the indicator when more than 50% of the previous/next page is visible
        CGFloat pageWidth = self.view.frame.size.width;
        int page = floor((self.scrollView.contentOffset.x - pageWidth / 2) / pageWidth) + 1;
        self.tutorialPageControl.currentPage = page;
        
                if(page<4)
                {
                    [_btnSkip setImage:[UIImage imageNamed:@"skip_btn.png"] forState:UIControlStateNormal];
                }
                else
                {
                     [_btnSkip setImage:[UIImage imageNamed:@"next_btn.png"] forState:UIControlStateNormal];
                }
        
    }
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    pageControlBeingUsed = NO;
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    pageControlBeingUsed = NO;
}

- (IBAction)changePage {
    // Update the scroll view to the appropriate page
    CGRect frame;
    frame.origin.x = self.scrollView.frame.size.width * self.tutorialPageControl.currentPage;
    frame.origin.y = 0;
    frame.size = self.scrollView.frame.size;
    [self.scrollView scrollRectToVisible:frame animated:YES];
    
    // Keep track of when scrolls happen in response to the page control
    // value changing. If we don't do this, a noticeable "flashing" occurs
    // as the the scroll delegate will temporarily switch back the page
    // number.
    pageControlBeingUsed = YES;
    
    
}

- (void)didReceiveMemoryWarning {
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return 1;
    
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 360;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell * cell = [tblscroll
                              dequeueReusableCellWithIdentifier: CellIdentifier];
    
    if(cell == nil) {
        
        cell = [[UITableViewCell alloc]
                initWithStyle:UITableViewCellStyleDefault
                reuseIdentifier:CellIdentifier];
    }
    cell.backgroundColor = [UIColor clearColor];
    
    UIImageView *imagevw = [[UIImageView alloc] initWithFrame:CGRectMake(20, 110, self.view.frame.size.width-40, self.view.frame.size.height-300)];
    
    imagevw.contentMode = UIViewContentModeScaleAspectFit;
    
    imagevw.backgroundColor = [UIColor clearColor];
    
    [imagevw setImage:[UIImage imageNamed:[self.guideContent objectAtIndex:cntvalguide]]];
    
    [cell addSubview:imagevw];
    
    UILabel *lblProductName2 = [[UILabel alloc]initWithFrame:CGRectMake(20, 0, self.view.frame.size.width-40, 100)];
    lblProductName2.text = [self.guideContent1 objectAtIndex:cntvalguide];
    lblProductName2.textColor=[UIColor blackColor];
    lblProductName2.numberOfLines=0;
    lblProductName2.textAlignment = NSTextAlignmentCenter;
    lblProductName2.font = [UIFont fontWithName:@"Poppins-Regular" size:16];
    
    // [cell addSubview:lblProductName1];
    [cell addSubview:lblProductName2];
    
    
    //   [self.scrollView addSubview:tblscroll];
    cntvalguide= cntvalguide-1;
    return cell;
}

-(IBAction)NextClick:(id)sender
{
    
    InitialSlidingViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"initialVC"];

    [self.navigationController pushViewController:DealDetailVC animated:YES];

    
//    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Proceed"
//                                                    message:@"Please Continue As "
//                                                   delegate:self
//                                          cancelButtonTitle:@"Employer"
//                                          otherButtonTitles:@"Worker", nil];
//    [alert show];

    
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
