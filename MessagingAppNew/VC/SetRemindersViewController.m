

#import "SetRemindersViewController.h"
#import "LocationMapViewController.h"
#import "ChatAPI.h"

@interface SetRemindersViewController ()
{
    NSString *dateNTime,*selVal;
    
    UIDatePicker *pckDate;
    UIPickerView *pckView;
    
    NSDate *StartDate,*EndDate;
    
    NSMutableArray *dataArray,* eventData;
    
    UISegmentedControl *closeButton ,*cancelButton;
}
@end

@implementation SetRemindersViewController

@synthesize lblEndDate,lblStartDate,lblRepeat,lblCurrentLocation,lblRemindDay,lblRemindLocation,lblWhenLeave,lblWhenArrive,lblRepeatTitle,lblTitle,lblStartDateTitle,lblAccess,popOverForDatePicker;

@synthesize ToDoDetail,btnLocation,btnrReminder,innerView,dicData;



- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    draggedLoaction = nil;
    
    dataArray = [[NSMutableArray alloc] init];
    
    [dataArray addObject:@"No repeat"];
    [dataArray addObject:@"Every day"];
    [dataArray addObject:@"Every week"];
    [dataArray addObject:@"Every month"];
    
    EKEventStore *eventStore1 = [[EKEventStore alloc] init];
    
    if([eventStore1 respondsToSelector:@selector(requestAccessToEntityType:completion:)])
    {
        // iOS 6 and later
        [eventStore1 requestAccessToEntityType:EKEntityTypeEvent completion:^(BOOL granted, NSError *error) {
            if (!granted)
            {
                
                lblAccess.text = @"To use this feature, please allow the application to access the calendar. Go to Settings-Privacy-Calendar.";
                
                [innerView setHidden:YES];
                
            }
            else
            {
                [innerView setHidden:NO];
                
                lblAccess.text =  @"";
                
            }
        }];
    }
    
    [ProgressHUD show:nil Interaction:NO];
    
     [self loadDataFromServer];
}
-(void)viewWillAppear:(BOOL)animated
{
    if(draggedLoaction)
    {
        [self  getAddressFromLocation:draggedLoaction];
    }
}
-(void)loadDataFromServer
{
    [[ChatAPI sharedChatAPI] makeViewReminderRequest:dicData[@"taskid"] completion:^(NSString *result, NSError *err) {
        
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
                        eventData = [[NSMutableArray alloc] init];
                        
                        eventData = dic[@"reminder"];
                        
                        if([eventData count]>0)
                        {
                            
                            lblStartDate.text = eventData[0][@"date"];
                            
                            NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
                            [dateFormatter setDateFormat:@"MMM dd yyyy, hh:mm a"];
                            
                            StartDate = [dateFormatter dateFromString:lblStartDate.text];
                            
                          
                            
                            lblRepeat.text = eventData[0][@"recurrence"];
                            
                            if([dicData[@"id"] isEqualToString:[NSString stringWithFormat:@"%@",[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]]])
                            {
                                _lblBtnTtile.text = @"Delete Reminder";
                                [_btnSaveReminder setHidden:NO];
                            }
                            else
                            {
                                _lblBtnTtile.text =@"";
                                [_btnSaveReminder setHidden:YES];
                            }

                        }
                        else
                        {
                            if([dicData[@"id"] isEqualToString:[NSString stringWithFormat:@"%@",[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]]])
                            {
                                
                                [_btnSaveReminder setHidden:NO];
                            }
                            else
                            {
                                 _lblBtnTtile.text =@"";
                                [_btnSaveReminder setHidden:YES];
                            }

                        }
                        
                    }
                    else
                    {
                        if([dicData[@"id"] isEqualToString:[NSString stringWithFormat:@"%@",[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]]])
                        {
                            [_btnSaveReminder setHidden:NO];
                        }
                        else
                        {
                             _lblBtnTtile.text =@"";
                            [_btnSaveReminder setHidden:YES];
                        }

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

-(IBAction)Starttime:(id)sender
{
    popOverForDatePicker = [[UIViewController alloc]init];
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDatePicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDatePicker setBackgroundColor:[UIColor whiteColor]];
    
    pckDate = [[UIDatePicker alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 300)];
    
    pckDate.datePickerMode = UIDatePickerModeDateAndTime;
        
    pckDate.minimumDate = [NSDate date];
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
    [dateFormatter setDateFormat:@"dd-MMM-yyyy"];
    
    [pckDate setMaximumDate:[dateFormatter dateFromString:dicData[@"date"]]] ;
    
    pckDate.hidden = NO;
    [pckDate setMinimumDate: [NSDate date]];
    //[pckDate addTarget:self action:@selector(AddStartDate:) forControlEvents:UIControlEventValueChanged];
    
    [viewForDatePicker addSubview:pckDate];
    
    [popOverForDatePicker.view addSubview:viewForDatePicker];
    
    closeButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    closeButton.momentary = YES;
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, yaxis+10, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(AddStartDate:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:closeButton];
    
    cancelButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancelButton.momentary = YES;
    cancelButton.frame = CGRectMake(10, yaxis+10, 50.0f, 30.0f);
    cancelButton.tintColor = [UIColor blackColor];
    [cancelButton addTarget:self action:@selector(dismissActionSheet:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:cancelButton];
    
    [self presentSemiViewController:popOverForDatePicker withOptions:@{
                                                                       KNSemiModalOptionKeys.pushParentBack    : @(NO),
                                                                       KNSemiModalOptionKeys.animationDuration : @(0.5),
                                                                       KNSemiModalOptionKeys.shadowOpacity     : @(0.3),
                                                                       }];
    
}
-(void)AddStartDate:(id)sender
{
   [popOverForDatePicker dismissSemiModalView];
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
    [dateFormatter setDateFormat:@"MMM dd yyyy, hh:mm a"];
    lblStartDate.text = [NSString stringWithFormat:@"%@", [dateFormatter stringFromDate:pckDate.date]];
    StartDate = pckDate.date;
    
   // [self add_event:btnrReminder];
    
}

-(void)dismissActionSheet:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
}

-(IBAction)RepeatEvent:(id)sender
{
    selVal =  @"No repeat";
    
    popOverForDatePicker = [[UIViewController alloc]init];
    
    int yaxis = self.view.frame.size.height-200;
    
    UIView *viewForDataPicker = [[UIView alloc]initWithFrame:CGRectMake(00, yaxis, self.view.frame.size.width, 200)];
    
    [viewForDataPicker setBackgroundColor:[UIColor whiteColor]];
    
    pckView = [[UIPickerView alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 250)];
    [pckView setDataSource: self];
    [pckView setDelegate: self];

    
    [pckView selectRow:0 inComponent:0 animated:YES];
    
     [viewForDataPicker addSubview:pckView];
    
    [popOverForDatePicker.view addSubview:viewForDataPicker];
    
    closeButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Select"]];
    closeButton.momentary = YES;
    closeButton.frame = CGRectMake(self.view.frame.size.width-60, yaxis+10, 50.0f, 30.0f);
    
    [closeButton addTarget:self action:@selector(AddFrequency:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:closeButton];
    
    cancelButton = [[UISegmentedControl alloc] initWithItems:[NSArray arrayWithObject:@"Cancel"]];
    cancelButton.momentary = YES;
    cancelButton.frame = CGRectMake(10, yaxis+10, 50.0f, 30.0f);
    cancelButton.tintColor = [UIColor blackColor];
    [cancelButton addTarget:self action:@selector(dismissActionSheet:) forControlEvents:UIControlEventValueChanged];
    [popOverForDatePicker.view addSubview:cancelButton];
    
    [self presentSemiViewController:popOverForDatePicker withOptions:@{
                                                                       KNSemiModalOptionKeys.pushParentBack    : @(NO),
                                                                       KNSemiModalOptionKeys.animationDuration : @(0.5),
                                                                       KNSemiModalOptionKeys.shadowOpacity     : @(0.3),
                                                                       }];
    
    
}
-(NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView{
    return 1;
}

// Total rows in our component.
-(NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component{
    return [dataArray count];
}

// Display each row's data.
-(NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component{
    return [dataArray objectAtIndex: row];
}

// Do something with the selected row.
-(void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component{
    //  NSLog(@"You selected this: %@", [dataArray objectAtIndex: row]);
    selVal = ((NSString *) [dataArray objectAtIndex: row]);
    
}
-(void)AddFrequency:(id)sender
{
    [popOverForDatePicker dismissSemiModalView];
    
    lblRepeat.text = selVal;
    
 //   [self add_event:btnrReminder];
    
}

-(void)DeleteEventfunction
{
    EKEventStore *eventStore = [[EKEventStore alloc] init];
    if ([eventStore respondsToSelector:@selector(requestAccessToEntityType:completion:)])
    {
        // the selector is available, so we must be on iOS 6 or newer
        [eventStore requestAccessToEntityType:EKEntityTypeEvent completion:^(BOOL granted, NSError *error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (error)
                {
                    // display error message here
                }
                else if (!granted)
                {
                    // display access denied error message here
                }
                else
                {
                    [self DeleteEventById];
                    
                    //                    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Deleted"
                    //                                                                    message:@"Event Deleted Successfully."
                    //                                                                   delegate:nil
                    //                                                          cancelButtonTitle:@"OK"
                    //                                                          otherButtonTitles:nil];
                    //                    [alert show];
                }
            });
        }];
    }
    else
    {
        [self DeleteEventById];
        
        //        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Deleted"
        //                                                        message:@"Event Deleted Successfully."
        //                                                       delegate:nil
        //                                              cancelButtonTitle:@"OK"
        //                                              otherButtonTitles:nil];
        //        [alert show];
    }
    
}
- (IBAction)add_event:(id)sender{
  
    EKEventStore *eventStore = [[EKEventStore alloc] init];
    if ([eventStore respondsToSelector:@selector(requestAccessToEntityType:completion:)])
    {
        // the selector is available, so we must be on iOS 6 or newer
        [eventStore requestAccessToEntityType:EKEntityTypeEvent completion:^(BOOL granted, NSError *error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (error)
                {
                    // display error message here
                }
                else if (!granted)
                {
                    // display access denied error message here
                }
                else
                {
                    if([_lblBtnTtile.text isEqualToString:@"Delete Reminder"])
                    {
                         [self DeleteEventById];
                    }
                    else
                    {


                        [self SaveEventinCal];
                    }
                }
            });
        }];
    }
    else
    {
        [self SaveEventinCal];

    }
    
    //vinay here-
//        EKEventStore *store = [[EKEventStore alloc] init];
//        if ([store respondsToSelector:@selector(requestAccessToEntityType:completion:)])
//        {
//
//    [store requestAccessToEntityType:EKEntityTypeEvent
//                          completion:^(BOOL granted, NSError * _Nullable error) {
//                              NSArray *availablePersonalCalendars = [store calendarsForEntityType:EKEntityTypeEvent];
//
//                              for (EKCalendar *cal in availablePersonalCalendars) {
//
//                                  NSLog(@"ID: %@", cal.calendarIdentifier);
//                                  NSLog(@"Title: %@", cal.title);
//                              }
//
//
//                              {
//                                              dispatch_async(dispatch_get_main_queue(), ^{
//                                                  if (error)
//                                                  {
//                                                      // display error message here
//                                                  }
//                                                  else if (!granted)
//                                                  {
//                                                      // display access denied error message here
//                                                  }
//                                                  else
//                                                  {
//                                                      if([_lblBtnTtile.text isEqualToString:@"Delete Reminder"])
//                                                      {
//                                                           [self DeleteEventById];
//                                                      }
//                                                      else
//                                                      {
//
//
//                                                          [self SaveEventinCal];
//                                                      }
//                                                  }
//                                              });
//                                          };
//                          }];
//
//        }
//        else
//        {
//            [self SaveEventinCal];
//
//        }
    
}
-(void)DeleteEventById
{
    [ProgressHUD dismiss];
    
    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
        
        [self.navigationController popViewControllerAnimated:YES];
        
        
    }];

    if([StartDate isEqual:[NSDate class]])
       {
        EKEventStore *eventStore = [[EKEventStore alloc] init];
        
        
        NSPredicate *predicateForEvents = [eventStore predicateForEventsWithStartDate:StartDate endDate:[StartDate dateByAddingTimeInterval:600] calendars:[NSArray arrayWithObject:[eventStore defaultCalendarForNewEvents]]];
        //set predicate to search for an event of the calendar(you can set the startdate, enddate and check in the calendars other than the default Calendar)
        
        NSArray *events_Array = [eventStore eventsMatchingPredicate: predicateForEvents];
        //get array of events from the eventStore
        
        for (EKEvent *eventToCheck in events_Array)
        {
            if([eventToCheck.title isEqualToString:dicData[@"title"]] )
            {
                NSError *err;
                BOOL success1 =[eventStore removeEvent:eventToCheck span:EKSpanFutureEvents error:&err];
                
                BOOL success = [eventStore removeEvent:eventToCheck span:EKSpanThisEvent error:&err];
                
                break;
            }
        }
     }
    dispatch_queue_t queue = dispatch_get_global_queue
    (DISPATCH_QUEUE_PRIORITY_DEFAULT, 0ul);
    dispatch_async(queue, ^{
        dispatch_sync(dispatch_get_main_queue(), ^{
            
            NSLog(@"%@",eventData[0][@"reminderid"]);
            
            [[ChatAPI sharedChatAPI] makeDeleteReminderRequest:eventData[0][@"reminderid"] completion:^(NSString *result, NSError *err) {
                
                if (!err && result)
                {
                }
            }];
            
            
        });
    });

    
}
-(void)SaveEventinCal
{
    if([lblStartDate.text isEqualToString:@"Choose date"] )
    {
        [CommonFunctions AlertWithMsg:@"Please choose date."];
        return;
        
    }
    
     [ProgressHUD show:nil Interaction:NO];
    
    EKEventStore *eventStore=[[EKEventStore alloc] init];
    EKEvent *addEvent=[EKEvent eventWithEventStore:eventStore];
    addEvent.title= dicData[@"title"];
    addEvent.startDate = StartDate;
    addEvent.endDate = [addEvent.startDate dateByAddingTimeInterval:600];
    
    
    NSDate *twoYearsFromNow = [NSDate dateWithTimeIntervalSinceNow:63113851];
    //Define the recurrance rule
    EKRecurrenceRule *recurrance;
    
    if([lblRepeat.text isEqualToString:@"Every day"])
    {
        recurrance = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyDaily interval:1 end:[EKRecurrenceEnd recurrenceEndWithEndDate:twoYearsFromNow]];
        addEvent.recurrenceRules = [[NSArray alloc]initWithObjects:recurrance,nil];
        
    }
    else if([lblRepeat.text isEqualToString:@"Every week"])
    {
        recurrance = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyWeekly interval:1 end:[EKRecurrenceEnd recurrenceEndWithEndDate:twoYearsFromNow]];
        addEvent.recurrenceRules = [[NSArray alloc]initWithObjects:recurrance,nil];
        
        
    }
    else if([lblRepeat.text isEqualToString:@"Every month"])
    {
        recurrance = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyMonthly interval:1 end:[EKRecurrenceEnd recurrenceEndWithEndDate:twoYearsFromNow]];
        addEvent.recurrenceRules = [[NSArray alloc]initWithObjects:recurrance,nil];
        
    }
    else
    {
        recurrance = nil;
    }
    
//    NSTimeInterval alarmOffset = -1*60*5;//5 mins
//    EKAlarm *alarm = [EKAlarm alarmWithRelativeOffset:alarmOffset];
//
//    [addEvent addAlarm:alarm];
    
    //vinay here-
    NSTimeInterval interval = 60*-5;
    //Where min is the time when you want to show alert. this should be a negative value so that this will appear (min) before of your event.
    EKAlarm *alarm = [EKAlarm alarmWithRelativeOffset:interval];
    [addEvent addAlarm:alarm];
    
    [addEvent setCalendar:[eventStore defaultCalendarForNewEvents]];
    NSError *err;
    [eventStore saveEvent:addEvent span:EKSpanThisEvent error:&err];
    if (err == nil) {
        NSString* str = [[NSString alloc] initWithFormat:@"%@", addEvent.eventIdentifier];
        NSLog(@"Event ID: %@" , str );
        
        
        if(draggedLoaction)
        {
            [self saveLocationReminder];
        }
        
        [self saveEventInDB:str];
        
    }
    else {
        NSLog(@"Error %@",err);
    }
}
-(void)saveLocationReminder
{
    if (_eventStore == nil)
    {
        _eventStore = [[EKEventStore alloc]init];
        
        [_eventStore requestAccessToEntityType:EKEntityTypeReminder completion:^(BOOL granted, NSError *error) {
            
            if (!granted)
                NSLog(@"Access to store not granted");
        }];
    }

    
    EKReminder *reminder = [EKReminder
                            reminderWithEventStore:_eventStore];
    
    reminder.title = dicData[@"title"];
    
    reminder.calendar = [_eventStore defaultCalendarForNewReminders];
    
    EKStructuredLocation *location = [EKStructuredLocation
                                      locationWithTitle:@"Reminder Location"];
    
    location.geoLocation = draggedLoaction;
    
     location.radius = 10*100;
    
    EKAlarm *alarm = [[EKAlarm alloc]init];
    
    alarm.structuredLocation = location;
    
    
   // alarm.proximity = EKAlarmProximityLeave;
    alarm.proximity = EKAlarmProximityEnter;
    
    [reminder addAlarm:alarm];
    
    NSError *error = nil;
    
    [_eventStore saveReminder:reminder commit:YES error:&error];
    
    if (error)
        NSLog(@"Failed to set reminder: %@", error);

}
-(void)saveEventInDB:(NSString *) strid
{
    [ProgressHUD dismiss];
    
    [[NSOperationQueue mainQueue] addOperationWithBlock:^ {
        
        [self.navigationController popViewControllerAnimated:YES];

        
    }];
    

    NSString *latlongval = [NSString stringWithFormat:@"%f,%f",draggedLoaction.coordinate.latitude,draggedLoaction.coordinate.longitude];
    
   [[ChatAPI sharedChatAPI] makeAddReminderRequest:dicData[@"taskid"] :@"1" :lblStartDate.text :latlongval :lblRepeat.text :@"test" :strid completion:^(NSString *result, NSError *err) {
        
       
        
        if (!err && result)
        {
            
        }
    }];
}

-(void)deleteEventInDB
{
//    DBController *dataController = [[DBController alloc]init];
//    
//    [dataController initDatabase];
//    
//    [dataController DeleteEvent:[ToDoDetail objectAtIndex:0]];
//    
}
- (IBAction)backClick:(id)sender{
    [self.navigationController popViewControllerAnimated:YES];
}
- (IBAction)locationButtonTapped:(id)sender{
    
    
    LocationMapViewController *DealDetailVC= [self.storyboard instantiateViewControllerWithIdentifier:@"LocationMapVC"];
    
   [self presentViewController:DealDetailVC animated:YES completion:nil];
    
    
    //[self.navigationController pushViewController:DealDetailVC animated:YES];
}
- (IBAction)RemindDayTapped:(id)sender{
    
    if(_swDay.on)
    {
        //[_DayView setHidden:NO];
        
        
        _DayView.alpha = 0;
        _DayView.hidden = NO;
        [UIView animateWithDuration:0.3 animations:^{
            _DayView.alpha = 1;
            _heightContrant.constant = 108;
            
        }];

        
    }
    else
    {
        // [_DayView setHidden:YES];
        
       // _DayView.constraints[0].accessibilityValue=0;
    
        [UIView animateWithDuration:0.3 animations:^{
            _DayView.alpha = 0;
        } completion: ^(BOOL finished) {//creates a variable (BOOL) called "finished" that is set to *YES* when animation IS completed.
            _DayView.hidden = finished;
            _heightContrant.constant = 0;

            //if animation is finished ("finished" == *YES*), then hidden = "finished" ... (aka hidden = *YES*)
        }];
        
           }
    [self.view layoutIfNeeded];
}
- (IBAction)RemindLocTapped:(id)sender{
   
    if(_swLocation.on)
    {
       // [_LocView setHidden:NO];
        
        _LocView.alpha = 0;
        _LocView.hidden = NO;
        [UIView animateWithDuration:0.3 animations:^{
            _LocView.alpha = 1;
        }];
           }
    else
    {
      //  [_LocView setHidden:YES];
        
      
        
        [UIView animateWithDuration:0.3 animations:^{
            _LocView.alpha = 0;
        } completion: ^(BOOL finished) {//creates a variable (BOOL) called "finished" that is set to *YES* when animation IS completed.
            _LocView.hidden = finished;//if animation is finished ("finished" == *YES*), then hidden = "finished" ... (aka hidden = *YES*)
        }];
        

    }
   
    [self.view layoutIfNeeded];
}
-(NSString *)getAddressFromLocation:(CLLocation *)location {
    NSString *addressloc;
    CLGeocoder *geocoder = [[CLGeocoder alloc] init];
    [geocoder reverseGeocodeLocation:location
              completionHandler:^(NSArray *placemarks, NSError *error) {
                  CLPlacemark *placemark = [placemarks objectAtIndex:0];
                 
                  NSString *locatedAt = [[placemark.addressDictionary valueForKey:@"FormattedAddressLines"] componentsJoinedByString:@", "];
                  
                  _lblloc.text = locatedAt;

              }
     
     ];
    return addressloc;
}
@end
