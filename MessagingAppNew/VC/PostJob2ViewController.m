

#import "PostJob2ViewController.h"
#import "JobAPI.h"
#import "PostJob3ViewController.h"
#import "SearchTableCell.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface PostJob2ViewController ()
{
    CLLocationManager *locationManager;
    CLGeocoder *geocoder;
    CLPlacemark *placemark;
    int nearbyloc;
    MKMapItem *mapItem;
}
@end

@implementation PostJob2ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    nearbyloc =0;
    
    [txtMLocation setHidden:YES];
    
     [btnisLocationShowed setImage:[UIImage imageNamed:@"checkbox_deselect.png"] forState:UIControlStateNormal];
    
    [CommonFunctions AssignFloatingText :txtJobAddress :@"Job address"];
    [CommonFunctions AssignFloatingText :txtCity :@"City"];
    [CommonFunctions AssignFloatingText :txtState :@"State"];
    [CommonFunctions AssignFloatingText :txtCountry :@"Country"];
    [CommonFunctions AssignFloatingText :txtZipCode :@"Zip code"];
    
    //vinay here-
    UIToolbar* numberToolbar = [[UIToolbar alloc]initWithFrame:CGRectMake(0, 0, 320, 50)];
    numberToolbar.barStyle = UIBarButtonItemStylePlain;
    numberToolbar.items = @[[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil],
                            [[UIBarButtonItem alloc]initWithTitle:@"Done" style:UIBarButtonItemStyleDone target:self action:@selector(doneWithNumberPad)]];
    
    [numberToolbar sizeToFit];
    txtZipCode.inputAccessoryView = numberToolbar;
    
    [self getUserLocation];
   
    // Do any additional setup after loading the view.
}
-(void)doneWithNumberPad{
    [txtZipCode resignFirstResponder];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

//vinay here-
//text Field input validation delegate-

#define ACCEPTABLE_CHARACTERS @" ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string  {
    
    if (textField==txtCity||textField==txtState||textField==txtCountry) {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:ACCEPTABLE_CHARACTERS] invertedSet];
        
        NSString *filtered = [[string componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];
        
        return [string isEqualToString:filtered];
    }
    
    if(textField == txtJobAddress)
    {
        [self SearchText:textField.text];
    }
    return YES;
}

-(void)getUserLocation{
    
    [ProgressHUD show:nil Interaction:NO];
    
    locationManager = [[CLLocationManager alloc] init];
    geocoder = [[CLGeocoder alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];
    
}


- (IBAction)btnExtractLocation:(id)sender {
    
      [ProgressHUD show:nil Interaction:NO];
    
    locationManager = [[CLLocationManager alloc] init];
    geocoder = [[CLGeocoder alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];
    
}
- (IBAction)btnRevelAddress:(id)sender {

    if(nearbyloc==0)
    {
        [btnisLocationShowed setImage:[UIImage imageNamed:@"checkbox_select.png"] forState:UIControlStateNormal];
        
        nearbyloc =1;
        
 //vinay here-
//        [txtMLocation setHidden:NO];
//
//        txtMLocation.text = @"Nearby location or rough location";
        
        
        txtJobAddress.text = mapItem.placemark.name;
        txtCity.text = @"";
        txtState.text = @"";
        txtCountry.text = @"";
        txtZipCode.text = mapItem.placemark.postalCode;


    }
    else
    {
        [btnisLocationShowed setImage:[UIImage imageNamed:@"checkbox_deselect.png"] forState:UIControlStateNormal];
        
        nearbyloc =0;
        
        [txtMLocation setHidden:YES];

        txtJobAddress.text = mapItem.placemark.name;
        txtCity.text = mapItem.placemark.locality;
        txtState.text = mapItem.placemark.administrativeArea;
        txtCountry.text = mapItem.placemark.country;
        txtZipCode.text = mapItem.placemark.postalCode;
    }

}
- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    return [textField resignFirstResponder];
}

//- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
//{
//    if(textField == txtJobAddress)
//    {
//        [self SearchText:textField.text];
//    }
//    return true;
//}

- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@"Nearby location or rough location"]) {
        textView.text = @"";
        
    }
    [textView becomeFirstResponder];
}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if ([text isEqualToString:@"Nearby location or rough location"]) {
        [self.view endEditing:YES];
    }
    else if([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    return YES;
    
}
- (BOOL)validateForm {
    if ([Validate isNull:txtJobAddress.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter Job Address."];
        return false;
    }
    else  if ([Validate isNull:txtZipCode.text])
    {
        [CommonFunctions AlertWithMsg:@"Please enter ZipCode."];
        return false;
    }
    else if(nearbyloc==1 && [txtMLocation.text isEqualToString:@""])
    {
        [CommonFunctions AlertWithMsg:@"Please enter nearby location."];
        return false;
    }
    
    if (nearbyloc==0)
    {
        if ([Validate isNull:txtCity.text])
        {
            [CommonFunctions AlertWithMsg:@"Please enter City Name."];
            return false;
        }
        else  if ([Validate isNull:txtState.text])
        {
            [CommonFunctions AlertWithMsg:@"Please enter State Name."];
            return false;
        }
        else  if ([Validate isNull:txtCountry.text])
        {
            [CommonFunctions AlertWithMsg:@"Please enter Country Name."];
            return false;
        }

    }
        
    
    return true;
}
#pragma mark - Location Delegate

// Location Update
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation
{
    //    NSLog(@"didUpdateToLocation: %@", newLocation);
    CLLocation *currentLocation = newLocation;
    searchedRegion = MKCoordinateRegionMakeWithDistance(currentLocation.coordinate, 3000, 3000);
    // Stop Location Manager
    [locationManager stopUpdatingLocation];
    
    
    [geocoder reverseGeocodeLocation:currentLocation completionHandler:^(NSArray *placemarks, NSError *error) {
        //        NSLog(@"Found placemarks: %@, error: %@", placemarks, error);
        if (error == nil && [placemarks count] > 0) {
            
           [ProgressHUD dismiss];
            
        } else {
            
          [ProgressHUD dismiss];
        }
    } ];
    
    
}
- (IBAction)btnSendDataToAPI:(id)sender {
    
    if ([self validateForm]) {

        //vinay here-
        [ProgressHUD show:nil Interaction:NO];
        
        [[JobAPI sharedJobAPI] makePostJob2Request:jobID :txtJobAddress.text :txtCity.text :txtState.text :txtCountry.text :txtZipCode.text :[NSString stringWithFormat:@"%d",nearbyloc] :txtMLocation.text completion:^(NSString *result, NSError *err) {
            
            if (![NSThread isMainThread]) {
                
                dispatch_sync(dispatch_get_main_queue(), ^{
                    if (!err && result)
                    {
                        //vinay here-
                        [ProgressHUD dismiss];
                        
                        SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                        
                        NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                        
                        if (dic)
                        {
                            //NSLog(@"%@",dic[@"status"]);
 
                            
                            // play with dic : server response
                            if ([dic[@"status"] integerValue] == 1)
                            {
                                [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
                                    
                                    PostJob3ViewController *otpVC = [self.storyboard instantiateViewControllerWithIdentifier:@"PostJob3VC"];
                                    
                                    [ProgressHUD dismiss];
                                    
                                    [self.navigationController pushViewController:otpVC animated:YES];
                                    
                                }];
                              
                            }
                            else
                            {
                                [CommonFunctions AlertWithMsg:@"Unable to save details, Please try again later."];
                            }
                        }
                    }
                });
            }
            
        }];
    }
    
}
- (IBAction)backtapped:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return searchArr.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    SearchTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"SearchTableCell" forIndexPath:indexPath];
    cell.btnLocation.tag = indexPath.row;
    mapItem = [searchArr objectAtIndex:indexPath.row];
    cell.lblLocation.text = [NSString stringWithFormat:@"%@",[[mapItem placemark] title]];
    [cell.btnLocation addTarget:self action:@selector(locationClick:) forControlEvents:UIControlEventTouchUpInside];
    [cell.textLabel setTextColor:[UIColor blackColor]];
    
    return cell;
}

-(void)locationClick:(UIButton *)btn
{
    //MKMapItem *mapItem = [searchArr objectAtIndex:(int)btn.tag];
    //vinay here-
    mapItem = [searchArr objectAtIndex:(int)btn.tag];
    txtJobAddress.text = mapItem.placemark.name;
    txtCity.text = mapItem.placemark.locality;
    txtState.text = mapItem.placemark.administrativeArea;
    txtCountry.text = mapItem.placemark.country;
    txtZipCode.text = mapItem.placemark.postalCode;
    searchTableView.hidden  =true;
}

-(void)SearchText:(NSString *)text
{
    MKLocalSearchRequest *searchRequest = [[MKLocalSearchRequest alloc] init];
    NSString *typedData = text;
    if([typedData isEqualToString:@""])
    {}
    else{
        
        [searchRequest setNaturalLanguageQuery:typedData];
        [searchRequest setRegion:searchedRegion];
        
        
        // Create the local search to perform the search
        MKLocalSearch *localSearch = [[MKLocalSearch alloc] initWithRequest:searchRequest];
        
        [ProgressHUD show];
        [localSearch startWithCompletionHandler:^(MKLocalSearchResponse *response, NSError *error) {
            if (!error) {
                
                [ProgressHUD dismiss];
                searchArr = [NSMutableArray arrayWithArray:[response mapItems]];
                if(searchArr.count>=1)
                {
                    searchTableView.hidden  = false;
                    searchTableView.delegate = self;
                    searchTableView.dataSource  =self;
                    [searchTableView reloadData];
                }
                else{
                    searchTableView.hidden  = true;
                }
                
                
                
                
            } else {
               // NSLog(@"Search Request Error: %@", [error localizedDescription]);
            }
        }];
    }
    
}

@end
