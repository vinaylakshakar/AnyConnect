

#import "SavemessageViewController.h"
#import "ChatAPI.h"
#import "OpenJobTableViewCell.h"
#import "PictureView.h"
#import "VideoView.h"

@interface SavemessageViewController ()
{
    NSMutableArray *jobsData;
    NSMutableArray *dataArray,*filteredJobBind;
    NSArray *filterdJobArray,*searchJobArray;
    NSMutableDictionary *imgArray;
}
@end

@implementation SavemessageViewController
@synthesize tblMessages,arrayOfCharacters,objectsForCharacters;


BOOL isSearching;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self.navigationController setNavigationBarHidden:YES];
    
//    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
//        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
//    }
//    
//    [self.view addGestureRecognizer:self.slidingViewController.panGesture];
    
    imgArray = [[NSMutableDictionary alloc]init];
    
    [ProgressHUD show:nil Interaction:NO];;
    searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, tblMessages.frame.size.width, 44)] ;
    searchBar.showsCancelButton = YES;
    searchBar.delegate = self;
    searchBar.showsCancelButton = NO;
    tblMessages.tableHeaderView = searchBar;
    
     [self loadDataFromServer];

}

-(void)loadDataFromServer
{
    [[ChatAPI sharedChatAPI] makeViewMessageRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
        
            dispatch_async(dispatch_get_global_queue( DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
                if (!err && result)
                {
                    [self performSelector:@selector(showhideSearchBar) withObject:nil afterDelay:0.0f];
                    
                    SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                    
                    NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                    
                    [ProgressHUD dismiss];
                    
                    if (dic)
                    {
                        NSLog(@"%@",dic[@"status"]);
                        
                        
                        // play with dic : server response
                        if ([dic[@"status"] integerValue] == 1)
                        {
                            jobsData = [[NSMutableArray alloc] init];
                            
                            filteredJobBind = [[NSMutableArray alloc] init];
                            
                            searchJobArray =  [[NSMutableArray alloc] init];
                            
                            jobsData = dic[@"messages"];
                            
                            filteredJobBind = [jobsData mutableCopy];
                            
                            
                            NSSortDescriptor *sortDescriptor;
                            sortDescriptor = [[NSSortDescriptor alloc] initWithKey:@"tag"
                                                                         ascending:YES];
                            
                            NSArray *sortDescriptors = [NSArray arrayWithObject:sortDescriptor];
                            
                            NSArray *sortedArray = [filteredJobBind sortedArrayUsingDescriptors:sortDescriptors];
                            
                            filteredJobBind = [sortedArray mutableCopy];
                            
                            
                          //  [tblMessages reloadData];
                            
                              [self setupIndexData];
                         }
                        else
                        {
                            [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                        }
                    }
                }
            });
    }];
    
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark UITableViewDelegate
//- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
//{
//    // Return the number of rows in the section.
//    return filteredJobBind.count;
//}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    OpenJobTableViewCell *cell=nil;
    
    static NSString *AutoCompleteRowIdentifier = @"MessageTableCell";
    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier forIndexPath:indexPath];
//    cell = [tableView dequeueReusableCellWithIdentifier:AutoCompleteRowIdentifier];
    
    if (cell == nil)
    {
        cell = [[OpenJobTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:AutoCompleteRowIdentifier];
    }
    
    cell.selectionStyle = UITableViewCellAccessoryNone;
    
//    NSDictionary *dicData = [filteredJobBind objectAtIndex:indexPath.row];
    
     NSDictionary *dicData =  [[objectsForCharacters objectForKey:[arrayOfCharacters objectAtIndex:indexPath.section]] objectAtIndex:indexPath.row];
    
    cell.lblJobTitle.text = [NSString stringWithFormat:@"#%@",dicData[@"tag"]];
    
    NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = @"yyyy-MM-dd HH:mm:ss";
    NSDate *formattedDate = [dateFormatter dateFromString:dicData[@"date"]];
    dateFormatter.dateFormat = @"dd-MMM-yyyy";
    
    cell.lblJobDesc.text =[NSString stringWithFormat:@"%@ (%@)", dicData[@"name"],[dateFormatter stringFromDate:formattedDate]];
    
    
    cell.btnApply.tag = indexPath.row;
     cell.shareMessageBtn.tag = indexPath.section;
   if([dicData[@"type"] isEqualToString:@"picture"])
    {
        [cell.lblJobAddress setHidden:YES];
        
       // [cell.imgPlay setHidden:YES];
        
        [cell.imgComplete setHidden:NO];
        
        //vinay here-
        NSURL *url = [NSURL URLWithString:[dicData[@"msg"] stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLFragmentAllowedCharacterSet]]];
        
        cell.imgComplete.imageURL = url;
        
        [cell.imgPlay setImage:[UIImage imageNamed:@"gallery_icon.png"]];
    }
    else if([dicData[@"type"] isEqualToString:@"video"])
    {
        [cell.lblJobAddress setHidden:YES];
        
       // [cell.imgPlay setHidden:NO];
        
        [cell.imgComplete setHidden:NO];
        
        @try{
            [DownloadManager video:dicData[@"msg"] md5:nil completion:^(NSString *path, NSError *error, BOOL network) {
                
                cell.imgComplete.image = [Video thumbnail:path];
            }];
        }
        @catch(NSException *ex)
        {
            cell.imgComplete.image = [UIImage imageNamed:@"play.png"];
        }
        
         [cell.imgPlay setImage:[UIImage imageNamed:@"gallery_icon.png"]];
    }
    else
    {
        //vinay here-
        NSString *stringWithoutUrl = [dicData[@"msg"]
                                         stringByReplacingOccurrencesOfString:@"http://silapptest.info/messaginguk" withString:@""];
        
        cell.lblJobAddress.text = stringWithoutUrl;
        
        
        cell.lblJobAddress.numberOfLines = 0;
        
        NSString *myNewLineStr = @"\n";
        
        NSString *myLabelText = [stringWithoutUrl stringByReplacingOccurrencesOfString:@"\\n" withString:myNewLineStr];
        
        cell.lblJobAddress.text = myLabelText;
        
        //[cell.imgPlay setHidden:YES];
        
        [cell.imgComplete setHidden:YES];
        
        [cell.lblJobAddress setHidden:NO];
        
         [cell.imgPlay setImage:[UIImage imageNamed:@"chat_icon01.png"]];
        
        [cell layoutIfNeeded];

    }
    [cell.shareMessageBtn addTarget:self action:@selector(shareMessageBtnClicked:) forControlEvents:UIControlEventTouchUpInside];
    
    cell.shareMessageBtn.layer.cornerRadius = 10; // this value vary as per your desire
    cell.shareMessageBtn.clipsToBounds = YES;
    NSLog(@" index Tag----- %ld ",(long)indexPath.row);
    
    return cell;
}

-(void)shareMessageBtnClicked:(id)sender
{
    int tag = [(UIButton *)sender tag];
    NSLog(@"%d",tag);
    
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:[sender tag]];
    OpenJobTableViewCell *cell = [tblMessages cellForRowAtIndexPath:indexPath];
 
    NSString *textToShare = cell.lblJobAddress.text;
    //NSURL *myWebsite = [NSURL URLWithString:@"http://www.messagingapp.com/"];
    UIImage * image = cell.imgComplete.image;
    
    NSArray *objectsToShare;
    if (image) {
        objectsToShare = @[image];
    } else {
        objectsToShare = @[textToShare];
    }
    
    
    UIActivityViewController *activityVC = [[UIActivityViewController alloc] initWithActivityItems:objectsToShare applicationActivities:nil];
    
    //    NSArray *excludeActivities = @[UIActivityTypeAirDrop,
    //                                   UIActivityTypePrint,
    //                                   UIActivityTypeAssignToContact,
    //                                   UIActivityTypeSaveToCameraRoll,
    //                                   UIActivityTypeAddToReadingList,
    //                                   UIActivityTypePostToFlickr,
    //                                   UIActivityTypePostToVimeo];
    
    //activityVC.excludedActivityTypes = excludeActivities;
    
    [self presentViewController:activityVC animated:YES completion:nil];
}

-(NSArray *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
     NSDictionary *dictForCell =  [[objectsForCharacters objectForKey:[arrayOfCharacters objectAtIndex:indexPath.section]] objectAtIndex:indexPath.row];
   
    UITableViewRowAction *button = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleDefault title:@"Delete" handler:^(UITableViewRowAction *action, NSIndexPath *indexPath)
            {
                [ProgressHUD show:nil Interaction:NO];
                
                [[ChatAPI sharedChatAPI] makeDeleteMessageRequest:dictForCell[@"msgid"] completion:^(NSString *result, NSError *err) {
                    
                    dispatch_sync(dispatch_get_main_queue(), ^{
                        if (!err && result)
                        {
                         SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                            
                            NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                            
                            [ProgressHUD dismiss];
                            
                            if (dic)
                            {
                                NSLog(@"%@",dic[@"status"]);
                                
                                
                                // play with dic : server response
                                if ([dic[@"status"] integerValue] == 1)
                                {
                                    [self loadDataFromServer];
                                }
                                else
                                {
                                    [CommonFunctions AlertWithMsg:@"Unable to delete, Please try again later."];
                                }
                            }
                        }
                    });
                }];
                 

                 
                 
            }];
        return @[button];
        
}
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    // you need to implement this method too or nothing will work:
    
}
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}

-(IBAction)searchbarTapped:(id)sender
{
    
    [self performSelector:@selector(showhideSearchBar) withObject:nil afterDelay:0.0f];
}
-(void)showhideSearchBar
{
    
    if(tblMessages.contentOffset.y == tblMessages.tableHeaderView.frame.size.height)
    {
        [tblMessages setContentOffset:CGPointMake(0, 0) animated:YES];
        [searchBar endEditing:NO];
    }
    else
    {
        [tblMessages setContentOffset:CGPointMake(0.0, tblMessages.tableHeaderView.frame.size.height+40) animated:YES];
        
        [searchBar resignFirstResponder];
    }
    
    [tblMessages layoutIfNeeded];
    
    
    
}
- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    isSearching = YES;
}

- (void)searchBar:(UISearchBar *)sBar textDidChange:(NSString *)searchText {
    
    
    if([searchText length] != 0) {
        isSearching = YES;
        [self searchTableList:searchText];
    }
    else {
        isSearching = NO;
        
        [self searchTableList:@""];
    }
    // [self.tblContentList reloadData];
}



- (void)searchBarSearchButtonClicked:(UISearchBar *)sBar {
    NSLog(@"Search Clicked");
    [self searchTableList:sBar.text];
}
-(void)searchTableList:(NSString *)searchtext
{
    if(isSearching)
    {
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"name CONTAINS[cd] %@ OR tag CONTAINS[cd] %@ ",searchtext,searchtext];
        
        searchJobArray = [jobsData filteredArrayUsingPredicate:predicate];
        
        filteredJobBind = [searchJobArray mutableCopy];
        
        //[tblMessages reloadData];
        
        [self setupIndexData];
    }
    else
    {
        filteredJobBind = [jobsData mutableCopy];
        
         //[tblMessages reloadData];
        
         [self setupIndexData];
    }
    
    
    
}
- (IBAction)revealMenu:(id)sender
{
    //vinay here-
    [self.view endEditing:YES];
    
    [self.slidingViewController anchorTopViewTo:ECRight];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    //  NSDictionary *dicData = [filteredJobBind objectAtIndex:indexPath.row];
    
     NSDictionary *dicData =  [[objectsForCharacters objectForKey:[arrayOfCharacters objectAtIndex:indexPath.section]] objectAtIndex:indexPath.row];
    
    if([dicData[@"type"] isEqualToString:@"text"])
    {

    // Fetch yourText for this row from your data source..
        NSString *titleText = dicData[@"msg"];
        
        NSString *myNewLineStr = @"\n";
        
        NSString *myLabelText = [titleText stringByReplacingOccurrencesOfString:@"\\n" withString:myNewLineStr];
        
        int calculatedHeight = [CommonFunctions CalculateHeight: myLabelText] +60;
        
        return (float)calculatedHeight;
    }
    else
    {
        return 170.0f ;
    }
    
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    
    // [CommonFunctions AlertTitle:@"check" withMsg:@"in"];
    
     NSDictionary *dictForCell =  [[objectsForCharacters objectForKey:[arrayOfCharacters objectAtIndex:indexPath.section]] objectAtIndex:indexPath.row];
    
   // UITableViewCell *selectedCell = (UITableViewCell *)[(UITableView *)self.view cellForRowAtIndexPath:indexPath];
    
     OpenJobTableViewCell *selectedCell = (OpenJobTableViewCell *)[tblMessages cellForRowAtIndexPath:indexPath];
    
    //UITableViewCell *selectedCell=[tblMessages cellForRowAtIndexPath:indexPath];
    
    // perform required operation
    
    
    
    //    if([_dbmessage.type isEqual: MESSAGE_AUDIO])
    //    {
    //        AudioMediaItem *mediaItem = (AudioMediaItem *)_jsqmessage.media;
    //
    //        [MediaManager loadAudioManual:mediaItem dbmessage:_dbmessage collectionView:nil];
    //    }
    if([dictForCell[@"type"] isEqualToString:@"picture"])
    {
        UIImage * image =selectedCell.imgComplete.image;
        
        PictureView *pictureView = [[PictureView alloc] initWith:image];
        
        [self presentViewController:pictureView animated:YES completion:nil];
        
    }
    else if([dictForCell[@"type"] isEqualToString:@"video"])
    {
       
        @try{
                [DownloadManager video:dictForCell[@"msg"] md5:nil completion:^(NSString *path, NSError *error, BOOL network) {
               
                 NSURL *fileURL = [[NSURL alloc] initFileURLWithPath:path];
                
                VideoView *videoView = [[VideoView alloc] initWith:fileURL];
                
                [self presentViewController:videoView animated:YES completion:nil];

            }];
        }
        @catch(NSException *ex)
        {
            NSURL *movieURL = [NSURL URLWithString:dictForCell[@"msg"]];
            
            MPMoviePlayerViewController *movieController = [[MPMoviePlayerViewController alloc] initWithContentURL:movieURL];
            
            [movieController.view setFrame:CGRectMake (0, 0, self.view.frame.size.width,  self.view.frame.size.height)];
            
            [movieController.moviePlayer play];
            
            [self presentMoviePlayerViewControllerAnimated:movieController];
        }

    }

    
}
- (void)setupIndexData {
    
    self.arrayOfCharacters = [[NSMutableArray alloc] init];
    
    self.objectsForCharacters = [[NSMutableDictionary alloc] init];
    
    NSNumberFormatter *formatter = [[NSNumberFormatter alloc] init];
    NSMutableArray *arrayOfNames = [[NSMutableArray alloc] init];
    
    //  NSString *numbericSection = @"#";
    NSString *firstLetter;
    
    //  NSString *frID, *frName, *frMobile;
    int valcount = 0;
    
    for (NSMutableArray *inObject in filteredJobBind)
    {
        NSMutableDictionary *data = [filteredJobBind objectAtIndex:valcount];
        
        NSLog(@"%@",[data objectForKey:@"tag"]);
        
        firstLetter = [[data objectForKey:@"tag"] stringByTrimmingCharactersInSet:
                         [NSCharacterSet whitespaceCharacterSet]]  ;
        
        // firstLetter = [cellData.Name substringToIndex:1];
        
            if (![objectsForCharacters objectForKey:firstLetter])
            {
                
                [arrayOfNames removeAllObjects];
                [arrayOfCharacters addObject:firstLetter];
            }
            
            [arrayOfNames addObject:[filteredJobBind objectAtIndex:valcount]];
        
            valcount = valcount+1;
            
            /**
            * arrayOfNames is released below it still has a retain count of +1
             */
            [objectsForCharacters setObject:[arrayOfNames copy] forKey:firstLetter];
    }
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [tblMessages reloadData];
    });
   
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
    return [[objectsForCharacters objectForKey:[arrayOfCharacters objectAtIndex:section]] count];
}
- (void)tableView:(UITableView *)tableView willDisplayHeaderView:(UIView *)view forSection:(NSInteger)section {
    
    UITableViewHeaderFooterView *header = (UITableViewHeaderFooterView *)view;
    
    
    
    header.textLabel.text =   [NSString stringWithFormat:@"%@",arrayOfCharacters[section]];
    
    header.textLabel.font = [UIFont fontWithName: @"Poppins-Regular" size: 15.0 ];
  
    CGRect headerFrame = header.frame;
    
    header.textLabel.frame = headerFrame;
    
   
    
    header.textLabel.textAlignment = NSTextAlignmentLeft;
    view.tintColor = [UIColor colorWithRed:0.17 green:0.73 blue:0.98 alpha:1.0];
    
    
    
}
- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 35.0;
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    
    return [arrayOfCharacters count];
    
}
-(void)deleteMessage
{
   // + (void)makeDeleteMessageRequest:(NSString *)messageid completion:(void (^)(NSString *, NSError *))completion;
}
@end
