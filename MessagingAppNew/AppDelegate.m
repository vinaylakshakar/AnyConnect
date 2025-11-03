

#import "AppDelegate.h"

#import "CallView.h"
#import "ChatsView.h"
#import "CallsView.h"
#import "PeopleView.h"
#import "GroupsView.h"
#import "SettingsView.h"
#import "NavigationController.h"
#import "ChatAPI.h"
#import "CWStatusBarNotification.h"
#import "CallingManager.h"
#import "InitialSlidingViewController.h"
#import "RegisterAPI.h"

#define IS_OS_8_OR_LATER ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0)

@interface AppDelegate ()<SINClientDelegate, SINCallClientDelegate, SINManagedPushDelegate,SINServiceDelegate>
{
    NSMutableArray *eventData;
    CLLocationManager *locationManager;
    CLLocation        *currentLocation;
    
}
@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    
    //vinay here-
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    [[UIApplication sharedApplication] setApplicationIconBadgeNumber:0];
    if([userDefaults objectForKey:@"logged_in"])
    {

        InitialSlidingViewController *loginController = [[UIStoryboard storyboardWithName:@"Main" bundle:nil] instantiateViewControllerWithIdentifier:@"initialVC"]; //or the homeController
        UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:loginController];
        self.window.rootViewController = navController;
    }
    
    mainWindow = self.window;
    
    locationManager = [[CLLocationManager alloc] init];
    locationManager.delegate = self;
    
    if(IS_OS_8_OR_LATER) {
        
        [locationManager requestWhenInUseAuthorization];
    }
    
    locationManager.desiredAccuracy = kCLLocationAccuracyBest;
    
    [locationManager startUpdatingLocation];
    
    if ([application respondsToSelector:@selector(isRegisteredForRemoteNotifications)])
    {
        // iOS 8 Notifications
        [application registerUserNotificationSettings:[UIUserNotificationSettings settingsForTypes:(UIUserNotificationTypeSound | UIUserNotificationTypeAlert | UIUserNotificationTypeBadge) categories:nil]];
        
        [application registerForRemoteNotifications];
    }
    else
    {
        // iOS < 8 Notifications
        [application registerForRemoteNotificationTypes:
         (UIRemoteNotificationTypeBadge | UIRemoteNotificationTypeAlert | UIRemoteNotificationTypeSound)];
    }
    //
    
    // mainWindow = self.window;
    
    
    
    //  UIApplication *application = [UIApplication sharedApplication];
    if ([application respondsToSelector:@selector(registerUserNotificationSettings:)]) {
        [application registerUserNotificationSettings:[UIUserNotificationSettings settingsForTypes:UIUserNotificationTypeAlert categories:nil]];
    }
    
    dispatch_queue_t queue = dispatch_get_global_queue
    (DISPATCH_QUEUE_PRIORITY_DEFAULT, 0ul);
    dispatch_async(queue, ^{
        dispatch_sync(dispatch_get_main_queue(), ^{
            
            [CommonFunctions loadallcontacts];
            
        });
    });
    
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // Crashlytics initialization
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [Fabric with:@[[Crashlytics class]]];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // Firebase initialization
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [FIRApp configure];
    [FIRDatabase database].persistenceEnabled = NO;
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // Facebook login initialization
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [[FBSDKApplicationDelegate sharedInstance] application:application didFinishLaunchingWithOptions:launchOptions];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // Push notification initialization
    //	//---------------------------------------------------------------------------------------------------------------------------------------------
    if (SYSTEM_VERSION_GREATER_THAN_OR_EQUAL_TO(@"10.0"))
    {
//        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
//        [center requestAuthorizationWithOptions:(UNAuthorizationOptionSound | UNAuthorizationOptionAlert | UNAuthorizationOptionBadge)
//                              completionHandler:^(BOOL granted, NSError *error)
//         {
//             if (error == nil) [[UIApplication sharedApplication] registerForRemoteNotifications];
//         }];
        
        //vinay here -
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        center.delegate = self;
        [center requestAuthorizationWithOptions:(UNAuthorizationOptionSound | UNAuthorizationOptionAlert | UNAuthorizationOptionBadge) completionHandler:^(BOOL granted, NSError * _Nullable error){
            if( !error ){
                [[UIApplication sharedApplication] registerForRemoteNotifications];
            }
        }];
    }
    //---------------------------------------------------------------------------------------------------------------------------------------------
    if (SYSTEM_VERSION_LESS_THAN(@"10.0"))
    {
        if ([application respondsToSelector:@selector(registerUserNotificationSettings:)])
        {
            UIUserNotificationType userNotificationTypes = UIUserNotificationTypeAlert | UIUserNotificationTypeBadge | UIUserNotificationTypeSound;
            UIUserNotificationSettings *settings = [UIUserNotificationSettings settingsForTypes:userNotificationTypes categories:nil];
            [application registerUserNotificationSettings:settings];
            [application registerForRemoteNotifications];
        }
    }
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // OneSignal initialization
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // initialize CWNotification
    self.notification = [CWStatusBarNotification new];
    
    // set default blue color (since iOS 7.1, default window tintColor is black)
    self.notification.notificationLabelBackgroundColor = [UIColor colorWithRed:28.0/255.0 green:186.0/255.0 blue:252.0/255.0 alpha:1.0];

    [OneSignal initWithLaunchOptions:launchOptions appId:ONESIGNAL_APPID handleNotificationReceived:^(OSNotification *notification) {
        NSLog(@"Received Notification - %@", notification.payload.notificationID);
        [self setupNotification:notification.payload.body];
    } handleNotificationAction:nil
                            settings:@{kOSSettingsKeyInFocusDisplayOption:@NO}];
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [OneSignal setLogLevel:ONE_S_LL_NONE visualLevel:ONE_S_LL_NONE];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // This can be removed once Firebase auth issue is resolved
    //---------------------------------------------------------------------------------------------------------------------------------------------
    if ([UserDefaults boolForKey:@"Initialized"] == NO)
    {
        [UserDefaults setObject:@YES forKey:@"Initialized"];
        [FUser logOut];
    }
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // Reachability initialization
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [Connection shared];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    // Realm initialization
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [CallHistories shared];
    [Groups shared];
    [Recents shared];
    [Users shared];
    [UserStatuses shared];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [self.chatsView view];
    [self.callsView view];
    [self.peopleView view];
    [self.groupsView view];
    [self.settingsView view];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    
    
    //----------------------------------------------------
    
//    id config = [[SinchService configWithApplicationKey:@"d5639f21-3c77-4185-8f9e-f5d66f196c4b"
//                                      applicationSecret:@"42AqCBTck6U85DrFCOQsA=="
//                                        environmentHost:@"sandbox.sinch.com"]
//                 pushNotificationsWithEnvironment:SINAPSEnvironmentAutomatic];
//
//    
//    id<SINService> sinch = [SinchService serviceWithConfig:config];
//    sinch.delegate = self;
//    sinch.callClient.delegate = self;
//    
//    void (^onUserDidLogin)(NSString *) = ^(NSString *userId) {
//        [sinch logInUserWithId:userId];
//        [sinch.push registerUserNotificationSettings];
//    };
//
//    _sinchService = sinch;
//    
//    [[NSNotificationCenter defaultCenter] addObserverForName:@"UserDidLoginNotification"
//                                                      object:nil
//                                                       queue:nil
//                                                  usingBlock:^(NSNotification *note) {
//                                                      onUserDidLogin(note.userInfo[@"userId"]);
//                                                  }];

    
    
   
    
    //-----------------------
    
    arrnotificationdic = launchOptions;
    
    
    return YES;
}


- (void)application:(UIApplication*)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData*)deviceToken
{
    
    appDeviceTokenD = deviceToken;
   
    
    appDeviceToken = [NSString stringWithFormat:@"%@",deviceToken];
    
    appDeviceToken = [appDeviceToken stringByReplacingOccurrencesOfString:@"<" withString:@""];
    
    appDeviceToken = [appDeviceToken stringByReplacingOccurrencesOfString:@">" withString:@""];
    
    appDeviceToken = [appDeviceToken stringByReplacingOccurrencesOfString:@" " withString:@""];
    
    //vinay here-
    NSLog(@"appDeviceTokenD %@",appDeviceTokenD);
    
    [self.push application:application didRegisterForRemoteNotificationsWithDeviceToken:deviceToken];

}
- (void)application:(UIApplication *)application didRegisterUserNotificationSettings:(UIUserNotificationSettings *)notificationSettings {
    if (notificationSettings.types != UIUserNotificationTypeNone) {
        NSLog(@"didRegisterUser");
        [application registerForRemoteNotifications];
    }
}

- (void)application:(UIApplication *)app didFailToRegisterForRemoteNotificationsWithError:(NSError *)err {
    NSString *str = [NSString stringWithFormat: @"Error: %@", err];
    NSLog(@"%@",str);
}
- (void)applicationWillResignActive:(UIApplication *)application {
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    
    [OneSignal IdsAvailable:^(NSString *userId, NSString *pushToken)
     {
         if (pushToken != nil)
             [UserDefaults setObject:userId forKey:@"OneSignalId"];
         else [UserDefaults removeObjectForKey:@"OneSignalId"];
         UpdateOneSignalId();
     }];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [CacheManager cleanupExpired];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [NotificationCenter post:NOTIFICATION_APP_STARTED];

}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
    
    [OneSignal IdsAvailable:^(NSString *userId, NSString *pushToken)
     {
         if (pushToken != nil)
             [UserDefaults setObject:userId forKey:@"OneSignalId"];
         else [UserDefaults removeObjectForKey:@"OneSignalId"];
         UpdateOneSignalId();
     }];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [CacheManager cleanupExpired];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [NotificationCenter post:NOTIFICATION_APP_STARTED];

}

- (void)applicationDidBecomeActive:(UIApplication *)application {
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [OneSignal IdsAvailable:^(NSString *userId, NSString *pushToken)
     {
         if (pushToken != nil)
             [UserDefaults setObject:userId forKey:@"OneSignalId"];
         else [UserDefaults removeObjectForKey:@"OneSignalId"];
         UpdateOneSignalId();
     }];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [CacheManager cleanupExpired];
    //---------------------------------------------------------------------------------------------------------------------------------------------
    [NotificationCenter post:NOTIFICATION_APP_STARTED];
    
    NSLog(@"Application is now active");
    
    if ([[NSUserDefaults standardUserDefaults] objectForKey:@"userID"]) {
        [self UserCountActive];
    }
    //[self initUserStatuses];
}

- (void)UserCountActive{
    
    
    RegisterAPI *api = [RegisterAPI sharedRegisterAPI];
    [api CountUserActive:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] completion:^(NSString *result, NSError *err) {
        
        dispatch_sync(dispatch_get_main_queue(), ^{
            if (!err && result)
            {
                [ProgressHUD dismiss];
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                if (dic)
                {
                    NSLog(@"%@",dic);
                    NSLog(@"%@",dic[@"status"]);
                    
                }
            }
        });
        
    }];
}

- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)initUserStatuses
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    [self initUserStatus:@"Available"];
    [self initUserStatus:@"Busy"];
    [self initUserStatus:@"At school"];
    [self initUserStatus:@"At the movies"];
    [self initUserStatus:@"At work"];
    [self initUserStatus:@"Battery about to die"];
    [self initUserStatus:@"Can't talk now"];
    [self initUserStatus:@"In a meeting"];
    [self initUserStatus:@"At the gym"];
    [self initUserStatus:@"Sleeping"];
    [self initUserStatus:@"Urgent calls only"];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)initUserStatus:(NSString *)name
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    FObject *object = [FObject objectWithPath:FUSERSTATUS_PATH];
    object[FUSERSTATUS_NAME] = name;
    [object saveInBackground:^(NSError *error)
     {
         if (error != nil) NSLog(@"initUserStatus error: %@", error);
     }];
}

//-----------------------------------------------------------------------------
-(void) application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void
                                                                                                                               (^)(UIBackgroundFetchResult))completionHandler
{
  // UIApplicationState state = [application applicationState];
   
     [self.push application:application didReceiveRemoteNotification:userInfo];
    
    [self checkEventInCal:[[userInfo valueForKey:@"aps"] valueForKey:@"taskid"]];
    
//    // If your app is running
//    if (state == UIApplicationStateActive)
//    {
//        
//        //You need to customize your alert by yourself for this situation. For ex,
//        NSString *cancelTitle = @"Close";
//        NSString *showTitle = @"Get Photos";
//        NSString *message = [[userInfo valueForKey:@"aps"] valueForKey:@"alert"];
//        
//        NSString *reminderid = [[userInfo valueForKey:@"aps"] valueForKey:@"reminderid"];
//        
//        UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@""
//                                                            message:message
//                                                           delegate:self
//                                                  cancelButtonTitle:cancelTitle
//                                                  otherButtonTitles:showTitle, nil];
//        [alertView show];
//        
//    }
//    // If your app was in in active state
//    else if (state == UIApplicationStateInactive)
//    {
//        //You need to customize your alert by yourself for this situation. For ex,
//        NSString *cancelTitle = @"Close";
//        NSString *showTitle = @"Get Photos 1";
//        NSString *message = [[userInfo valueForKey:@"aps"] valueForKey:@"alert"];
//        UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@""
//                                                            message:message
//                                                           delegate:self
//                                                  cancelButtonTitle:cancelTitle
//                                                  otherButtonTitles:showTitle, nil];
//        [alertView show];
//        
//        
//    }
    
}

- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo {
    [self.push application:application didReceiveRemoteNotification:userInfo];
}

- (void)userNotificationCenter:(UNUserNotificationCenter *)center
       willPresentNotification:(UNNotification *)notification
         withCompletionHandler:(void (^)(UNNotificationPresentationOptions options))completionHandler
{
    NSLog( @"Handle push from foreground" );
    // custom code to handle push while app is in the foreground
    NSLog(@"%@", notification.request.content.userInfo);
    
    //You need to customize your alert by yourself for this situation. For ex,
//    NSString *cancelTitle = @"Close";
//    NSString *showTitle = @"Get Photos";
//    NSString *message = @"User Notification";
//    UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@""
//                                                        message:message
//                                                       delegate:self
//                                              cancelButtonTitle:cancelTitle
//                                              otherButtonTitles:showTitle, nil];
//    [alertView show];
    //vinay here-
    NSLog( @"Handle push from foreground %@",notification.request.content.body);
     if (SYSTEM_VERSION_GREATER_THAN_OR_EQUAL_TO(@"10.0"))
    {
        completionHandler(UNNotificationPresentationOptionSound | UNNotificationPresentationOptionAlert);
    } else {
        // Fallback on earlier versions
    }
    //[self showAlertForNotification:notification.request.content.body];
    
}

//vinay here-

- (void)userNotificationCenter:(UNUserNotificationCenter *)center
didReceiveNotificationResponse:(UNNotificationResponse *)response
         withCompletionHandler:(void (^)())completionHandler
{
//    NSLog( @"Handle push from background or closed" );
    // if you set a member variable in didReceiveRemoteNotification, you  will know if this is from closed or background
//    NSLog(@"%@", response.notification.request.content.userInfo);
    
//    NSString *cancelTitle = @"Close";
//    NSString *showTitle = @"Get Photos";
//    NSString *message = @"User Notification 1";
//    UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@""
//                                                        message:message
//                                                       delegate:self
//                                              cancelButtonTitle:cancelTitle
//                                              otherButtonTitles:showTitle, nil];
//    [alertView show];
    
    
}
-(void)checkEventInCal:(NSString *)taskid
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
                    [self SaveEventinCal:taskid];
                }
            });
        }];
    }
}
-(void)SaveEventinCal:(NSString *)taskid
{
    [[ChatAPI sharedChatAPI] makeViewReminderRequest:taskid completion:^(NSString *result, NSError *err) {
        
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
                            
                            NSDateFormatter *dateFormatter = [[NSDateFormatter alloc]init];
                            [dateFormatter setDateFormat:@"MMM dd yyyy, hh:mm a"];
                            
                            NSDate *StartDate = [dateFormatter dateFromString:eventData[0][@"date"]];
                            
                            EKEventStore *eventStore = [[EKEventStore alloc] init];
                            
                            EKEvent *addEvent=[EKEvent eventWithEventStore:eventStore];
                            
                            addEvent.title= [dic[@"task"][0] objectForKey:@"title"];
                            
                            addEvent.startDate = StartDate;
                            
                            addEvent.endDate = [addEvent.startDate dateByAddingTimeInterval:600];
                            
                            
                            NSDate *twoYearsFromNow = [NSDate dateWithTimeIntervalSinceNow:63113851];
                            
                            EKRecurrenceRule *recurrance;
                            
                            //lblRepeat.text = eventData[0][@"recurrence"];
                            
                            
                            if([eventData[0][@"recurrence"] isEqualToString:@"Every Day"])
                            {
                                recurrance = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyDaily interval:1 end:[EKRecurrenceEnd recurrenceEndWithEndDate:twoYearsFromNow]];
                                addEvent.recurrenceRules = [[NSArray alloc]initWithObjects:recurrance,nil];
                                
                            }
                            else if([eventData[0][@"recurrence"] isEqualToString:@"Every Week"])
                            {
                                recurrance = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyWeekly interval:1 end:[EKRecurrenceEnd recurrenceEndWithEndDate:twoYearsFromNow]];
                                addEvent.recurrenceRules = [[NSArray alloc]initWithObjects:recurrance,nil];
                                
                                
                            }
                            else if([eventData[0][@"recurrence"] isEqualToString:@"Every Month"])
                            {
                                recurrance = [[EKRecurrenceRule alloc] initRecurrenceWithFrequency:EKRecurrenceFrequencyMonthly interval:1 end:[EKRecurrenceEnd recurrenceEndWithEndDate:twoYearsFromNow]];
                                addEvent.recurrenceRules = [[NSArray alloc]initWithObjects:recurrance,nil];
                                
                            }
                            else
                            {
                                recurrance = nil;
                            }
                            
                            NSTimeInterval alarmOffset = -1*60*5;//5 mins
                            EKAlarm *alarm = [EKAlarm alarmWithRelativeOffset:alarmOffset];
                            
                            [addEvent addAlarm:alarm];
                            
                            [addEvent setCalendar:[eventStore defaultCalendarForNewEvents]];
                            NSError *err;
                            [eventStore saveEvent:addEvent span:EKSpanThisEvent error:&err];
                            
                            
                        NSString *strlat = eventData[0][@"location"] ;
                            
                            NSRange range = [strlat rangeOfString:@","];
                            if (range.location != NSNotFound)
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
                                
                                reminder.title =  [dic[@"task"][0] objectForKey:@"title"];
                                
                                reminder.calendar = [_eventStore defaultCalendarForNewReminders];
                                
                                EKStructuredLocation *location = [EKStructuredLocation
                                                                  locationWithTitle:@"Reminder Location"];
                                
                                
                                float latval = [[strlat componentsSeparatedByString:@","][0] floatValue];
                                
                                 float lngval = [[strlat componentsSeparatedByString:@","][1] floatValue];
                                
                                draggedLoaction = [[CLLocation alloc] initWithLatitude: latval longitude:lngval];
                                
                                location.geoLocation = draggedLoaction;
                                
                                location.radius = 10*100;
                                
                                EKAlarm *alarm1 = [[EKAlarm alloc]init];
                                
                                
                                alarm1.structuredLocation = location;
                                
                                // alarm.proximity = EKAlarmProximityLeave;
                                alarm1.proximity = EKAlarmProximityEnter;
                                
                                [reminder addAlarm:alarm1];
                                
                                NSError *error = nil;
                                
                                [_eventStore saveReminder:reminder commit:YES error:&error];
                                
                                if (error)
                                    NSLog(@"Failed to set reminder: %@", error);
                                
                            }
                        }
                    }
                }
            }
            
        });
        
    }];
}
- (void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation {
    
    _coordinate = newLocation.coordinate;
    
    [locationManager stopUpdatingLocation];
    
}
# pragma mark - show notification

- (void)setupNotification:(NSString *)msg
{
    self.notification.notificationAnimationInStyle = 0;
    self.notification.notificationAnimationOutStyle = 0;
    self.notification.notificationStyle =  0 ;
    [self.notification displayNotificationWithMessage:msg forDuration:2];
}
#pragma mark -


- (void)handleRemoteNotification:(NSDictionary *)userInfo {
    if (!_client) {
        NSString *userId = [[NSUserDefaults standardUserDefaults] objectForKey:@"userId"];
        if (userId) {
            [CallingManager sharedManager];
        }
    }
    [_client relayRemotePushNotification:userInfo];
}

#pragma mark - SINManagedPushDelegate

- (void)managedPush:(id<SINManagedPush>)unused
didReceiveIncomingPushWithPayload:(NSDictionary *)payload
            forType:(NSString *)pushType {
    id<SINClient> client; // get previously created client
    [client relayRemotePushNotification:payload];
}

#pragma mark - SINCallClientDelegate

- (void)client:(id<SINCallClient>)client didReceiveIncomingCall:(id<SINCall>)call {
    // Find MainViewController and present CallViewController from it.
    UIViewController *top = self.window.rootViewController;
    while (top.presentedViewController) {
        top = top.presentedViewController;
    }
    [top performSegueWithIdentifier:@"callView" sender:call];
}

- (SINLocalNotification *)client:(id<SINClient>)client localNotificationForIncomingCall:(id<SINCall>)call {
    SINLocalNotification *notification = [[SINLocalNotification alloc] init];
    notification.alertAction = @"Answer";
    notification.alertBody = [NSString stringWithFormat:@"Incoming call from %@", [call remoteUserId]];
    return notification;
}

#pragma mark - SINClientDelegate

- (void)clientDidStart:(id<SINClient>)client {
    NSLog(@"Sinch client started successfully (version: %@)", [Sinch version]);
}

- (void)clientDidFail:(id<SINClient>)client error:(NSError *)error {
    NSLog(@"Sinch client error: %@", [error localizedDescription]);
}

- (void)client:(id<SINClient>)client
    logMessage:(NSString *)message
          area:(NSString *)area
      severity:(SINLogSeverity)severity
     timestamp:(NSDate *)timestamp {
    if (severity == SINLogSeverityCritical) {
        NSLog(@"%@", message);
    }
}
- (void)application:(UIApplication *)application didReceiveLocalNotification:(UILocalNotification *)notification {
    [[CallingManager sharedManager] handleLocalNotification:notification];
}
@end
