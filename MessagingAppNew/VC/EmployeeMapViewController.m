

#import "EmployeeMapViewController.h"
#import "JPSThumbnailAnnotation.h"
#import "JobDetailViewController.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface EmployeeMapViewController ()
{
    CLLocationManager *locationManager;
    CLLocation        *currentLocation;
    MKCoordinateRegion region;
    NSMutableArray *annotations;
    BOOL shouldAdjustZoom;
}
@end

@implementation EmployeeMapViewController
@synthesize mapView,EmpAllJobs;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self.navigationController setNavigationBarHidden:YES];
    
//    if (![self.slidingViewController.underLeftViewController isKindOfClass:[MenuViewController class]]) {
//        self.slidingViewController.underLeftViewController  = [self.storyboard instantiateViewControllerWithIdentifier:@"Menu"];
//    }
//    
//    [self.view addGestureRecognizer:self.slidingViewController.panGesture];
//    
    
    mapView.delegate = self;
    locationManager = [[CLLocationManager alloc] init];
    shouldAdjustZoom = YES;
    
    [mapView setCenterCoordinate:mapView.userLocation.location.coordinate animated:YES];
    
    //rajat here
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.delegate = self;
    locationManager.desiredAccuracy = kCLLocationAccuracyKilometer;
    [locationManager startUpdatingLocation];
    
    annotations = [NSMutableArray new];
    
    shouldAdjustZoom = YES;
    
    [mapView setZoomEnabled:YES];
    
    [self getAnnottion];

    
    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}
- (IBAction)revealMenu:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)getAnnottion{
   
    [mapView removeAnnotations:mapView.annotations];
    
    [mapView addAnnotations:[self annotations]];
    
}

- (NSArray *)annotations {
    
    for (int valcount=0;valcount<EmpAllJobs.count;valcount++)
    {
        
        CLLocationCoordinate2D zoomLocation;
        zoomLocation.latitude = [[EmpAllJobs[valcount] objectForKey:@"lat"] doubleValue];
        
        //  NSLog(@"%f",zoomLocation.latitude);
        zoomLocation.longitude = [[EmpAllJobs[valcount] objectForKey:@"lang"] doubleValue];
        
        //  NSLog(@"%f",zoomLocation.longitude);
        
        MKCoordinateRegion viewRegion = MKCoordinateRegionMakeWithDistance(zoomLocation, 1000000, 1000000);
        MKCoordinateRegion adjustedRegion = [mapView regionThatFits:viewRegion];
        [mapView setRegion:adjustedRegion animated:YES];
        [mapView setShowsUserLocation:NO];
        
        
        
        if(zoomLocation.latitude != 0 && zoomLocation.longitude != 0)
        {
            // Empire State Building
            JPSThumbnail *empire = [[JPSThumbnail alloc] init];
            
            NSURL *imageURL = [NSURL URLWithString:[[EmpAllJobs[valcount] objectForKey:@"image"] objectAtIndex:0]];
            //                    NSData *imageData = [NSData dataWithContentsOfURL:imageURL];
            
            empire.imgMapURL = imageURL;
            
            empire.title = [NSString stringWithFormat:@"%@",[EmpAllJobs[valcount] objectForKey:@"title"]];
            
            empire.subtitle = [NSString stringWithFormat:@"%@ away",[EmpAllJobs[valcount] objectForKey:@"distance"]];
            
            empire.coordinate = CLLocationCoordinate2DMake(zoomLocation.latitude, zoomLocation.longitude);
            empire.disclosureBlock = ^{
                
            [self openDetail:EmpAllJobs[valcount]];
                
            };
            
            [annotations addObject:[JPSThumbnailAnnotation annotationWithThumbnail:empire]];
        }
    }
    return [annotations mutableCopy];
    
}

#pragma mark - MKMapViewDelegate

- (void)mapView:(MKMapView *)mapView2 didSelectAnnotationView:(MKAnnotationView *)view {
    if ([view conformsToProtocol:@protocol(JPSThumbnailAnnotationViewProtocol)]) {
        [((NSObject<JPSThumbnailAnnotationViewProtocol> *)view) didSelectAnnotationViewInMap:mapView];
    }
}

- (void)mapView:(MKMapView *)mapView2 didDeselectAnnotationView:(MKAnnotationView *)view {
    if ([view conformsToProtocol:@protocol(JPSThumbnailAnnotationViewProtocol)]) {
        [((NSObject<JPSThumbnailAnnotationViewProtocol> *)view) didDeselectAnnotationViewInMap:mapView];
    }
}

- (MKAnnotationView *)mapView:(MKMapView *)mapView2 viewForAnnotation:(id<MKAnnotation>)annotation {
    if ([annotation conformsToProtocol:@protocol(JPSThumbnailAnnotationProtocol)]) {
        return [((NSObject<JPSThumbnailAnnotationProtocol> *)annotation) annotationViewInMap:mapView];
    }
    return nil;
}



- (void)mapView:(MKMapView *)mapView1 didUpdateUserLocation:(MKUserLocation *)userLocation {
    
    if (shouldAdjustZoom) {
        shouldAdjustZoom =NO;
        MKCoordinateRegion mapRegion;
        mapRegion.center = mapView.userLocation.coordinate;

        mapRegion.span = MKCoordinateSpanMake(0.01, 0.01 );
        [mapView setRegion:mapRegion animated: YES];
    }
}

- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation {
    
    if (shouldAdjustZoom) {
        
        // Use the manually defined span
        region.span.longitudeDelta  *= 0.1;
        region.span.latitudeDelta  *= 0.1;
        region.center.latitude = newLocation.coordinate.latitude;
        region.center.longitude = newLocation.coordinate.longitude;
       // [mapView setRegion:region animated:YES];
        [locationManager stopUpdatingLocation];
        
    } else {
        // Keep the current span
        MKCoordinateRegion mapRegion = mapView.region;  // To get the current span
        mapRegion.center = newLocation.coordinate;
        mapView.region = mapRegion;
        
    }
    
}

// Annotation clicked
-(void)openDetail:(NSDictionary *)dictForCell {
   
    JobDetailViewController *jobdetailVC = [self.storyboard instantiateViewControllerWithIdentifier:@"JobDetailVC"];
    
    jobdetailVC.dicJob = dictForCell;
    //vinay here-
    if([dictForCell[@"appstatus"] isEqualToString:@""])
    {
        jobdetailVC.isApplied = @"no";
    }
    else
    {
        jobdetailVC.isApplied = @"yes";
    }
    
    [self.navigationController pushViewController:jobdetailVC animated:YES];
}

@end
