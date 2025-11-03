

#import "LocationMapViewController.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface LocationMapViewController ()
{
    CLLocationManager *locationManager;
    CLLocation        *currentLocation;
    MKCoordinateRegion region;
    int count;
    NSMutableArray *annotations;
    BOOL shouldAdjustZoom;
    NSArray *locArray;
    NSMutableArray *jobsData;

}
@end

@implementation LocationMapViewController


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    shouldAdjustZoom = YES;
    
    mapkitView.delegate = self;
    [mapkitView setShowsUserLocation:YES];
    [mapkitView setZoomEnabled:YES];
    
    
    
    locationManager = [[CLLocationManager alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];

}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

-(void)mapView:(MKMapView *)mapView didUpdateUserLocation:(MKUserLocation *)userLocation
{
  
    
      draggedLoaction = [[CLLocation alloc] initWithLatitude: mapView.userLocation.coordinate.latitude longitude:mapView.userLocation.coordinate.longitude];
    
     if (shouldAdjustZoom) {
         MKCoordinateRegion mapRegion;
         mapRegion.center = mapView.userLocation.coordinate;
         mapRegion.span.latitudeDelta = 0.2;
         mapRegion.span.longitudeDelta = 0.2;
         [mapView setRegion:mapRegion animated: YES];
     }
  
//
//    MKPointAnnotation *point = [[MKPointAnnotation alloc] init];
//    point.coordinate = userLocation.coordinate;
//    point.title = @"Current Location";
//    point.subtitle = @"Drag to change";
//    
//    [mapView addAnnotation:point];
}


- (IBAction)userbackClick:(id)sender{
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
       [self dismissViewControllerAnimated:YES completion:nil];
    });
  
}
- (MKAnnotationView *) mapView: (MKMapView *) mapView viewForAnnotation: (id<MKAnnotation>) annotation {
    MKPinAnnotationView *pin = (MKPinAnnotationView *) [mapView dequeueReusableAnnotationViewWithIdentifier: @"currentloc"];
    if (pin == nil) {
        
        pin = [[MKPinAnnotationView alloc] initWithAnnotation: annotation reuseIdentifier: @"currentloc"] ; // If you use ARC, take out 'autorelease'
    } else {
        pin.annotation = annotation;
    }
    pin.animatesDrop = NO;
    pin.draggable = YES;
    
    return pin;
}

- (void)mapView:(MKMapView *)mapView
 annotationView:(MKAnnotationView *)annotationView
didChangeDragState:(MKAnnotationViewDragState)newState
   fromOldState:(MKAnnotationViewDragState)oldState
{
    if (newState == MKAnnotationViewDragStateEnding)
    {
        [mapView removeAnnotations:mapView.annotations];
        
        CLLocationCoordinate2D droppedAt = annotationView.annotation.coordinate;
        NSLog(@"Pin dropped at %f,%f", droppedAt.latitude, droppedAt.longitude);
        
        draggedLoaction = [[CLLocation alloc] initWithLatitude: droppedAt.latitude longitude:droppedAt.longitude];
        
        MKPointAnnotation *Pin = [[MKPointAnnotation alloc]init];
        Pin.coordinate = droppedAt;
        Pin.title = @"Dragged Location";
        Pin.subtitle = @"";
        
        // add annotation to mapview
        [mapView addAnnotation:Pin];
    }
}
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation {
    
    if (shouldAdjustZoom) {
        // Use the manually defined span
        region.span.longitudeDelta  *= 0.1;
        region.span.latitudeDelta  *= 0.1;
        region.center.latitude = newLocation.coordinate.latitude;
        region.center.longitude = newLocation.coordinate.longitude;
        [mapkitView setRegion:region animated:YES];
        [locationManager stopUpdatingLocation];
        shouldAdjustZoom = NO;
    } else {
        // Keep the current span
        MKCoordinateRegion mapRegion = mapkitView.region;  // To get the current span
        mapRegion.center = newLocation.coordinate;
        mapkitView.region = mapRegion;
        
    }
    
}

- (void)viewDidUnload
{
    NSArray *pointsArray = [mapkitView overlays];
    
    [mapkitView removeOverlays:pointsArray];
    
    mapkitView.delegate = nil;
    mapkitView = nil;
    locationManager.delegate = nil;
    [super viewDidUnload];
}
@end
