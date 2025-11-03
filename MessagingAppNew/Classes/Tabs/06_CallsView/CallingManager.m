//
//  CallingManager.m
//  SinchCallingUIKit
//
//  Created by christian jensen on 2/24/15.
//  Copyright (c) 2015 christian jensen. All rights reserved.
//

#import "CallingManager.h"
#import <Sinch/Sinch.h>
#import "ClientDelegate.h"
#import "CallScreenViewController.h"

@interface CallingManager()<SINManagedPushDelegate>
{
    id<SINClient> sinchClient;
    id<SINClientDelegate> clientDelegate;
    id<SINCall> currentCall;
}

@end

@implementation CallingManager
+ (CallingManager*)sharedManager {
    static CallingManager *sharedManagerInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedManagerInstance = [[self alloc] init];
        [sharedManagerInstance requestUserNotificationPermission];
//        sharedManagerInstance.logLevel = SINLogSeverityCritical;
    });
    return sharedManagerInstance;
}

- (void)requestUserNotificationPermission {
    if ([[UIApplication sharedApplication] respondsToSelector:@selector(registerUserNotificationSettings:)]) {
        UIUserNotificationType types = UIUserNotificationTypeAlert | UIUserNotificationTypeSound;
        UIUserNotificationSettings *settings = [UIUserNotificationSettings settingsForTypes:types categories:nil];
        [[UIApplication sharedApplication] registerUserNotificationSettings:settings];
    }
}
-(void)showCallController :(UINavigationController *)navcontoller
{
    
   // NSBundle* bundle = [NSBundle bundleWithIdentifier:@"com.sinch.SinchCallingUIKit"];
    CallScreenViewController *vc = [[CallScreenViewController alloc] initWithNibName:@"CallScreenViewController" bundle:[NSBundle mainBundle]];
    currentCall.delegate = vc;
    vc.currentCall = currentCall;
    vc.audioController = [sinchClient audioController];
//    UIWindow* window  = [[[UIApplication sharedApplication] delegate] window];
//    [[window rootViewController] presentViewController:vc animated:true completion:^{
//        NSLog(@"presented");
//    }];
    [navcontoller presentViewController:vc animated:true completion:^{
                NSLog(@"presented");
            }];
    
}
-(void)callUser:(NSString*)userName :(UINavigationController *)navcontoller
{
    //currentCall = [[sinchClient callClient] callUserWithId:userName];
    
    currentCall = [[sinchClient callClient] callUserVideoWithId:userName];

    
    //---------------------------------------------------------------------------------------------------------------------------------------------
    //NSLog(@"%@ - %@", oneSignalIds, text);
    //---------------------------------------------------------------------------------------------------------------------------------------------
   // [OneSignal postNotification:@{@"contents":@{@"en":@"test"}, @"include_player_ids":userName}];
    
    
    
    [self showCallController:navcontoller];
}

-(void)callNumber:(NSString *)phoneNumber
{
    if (![sinchClient isStarted])
    {
        [[[UIAlertView alloc] initWithTitle:@"Error" message:@"Please start the sinch client before making a call" delegate:nil cancelButtonTitle:@"Ok" otherButtonTitles:nil] show];
        return;
    }
    
    currentCall = [[sinchClient callClient] callPhoneNumber:phoneNumber];
   // [self showCallController];
    
}

- (void)handleLocalNotification:(UILocalNotification *)notification {
    if (notification) {
        id<SINNotificationResult> result = [sinchClient relayLocalNotification:notification];
        if ([result isCall] && [[result callResult] isTimedOut]) {
            UIAlertView *alert = [[UIAlertView alloc]
                                  initWithTitle:@"Missed call"
                                  message:[NSString stringWithFormat:@"Missed call from %@", [[result callResult] remoteUserId]]
                                  delegate:nil
                                  cancelButtonTitle:nil
                                  otherButtonTitles:@"OK", nil];
            [alert show];
        }
    }
}

/// public Methods
-(void)startClientWithKey:(NSString*)appKey secret:(NSString*)secret userName:(NSString*)userName sandbox:(bool)sandbox launchOptions:(NSDictionary*)launchOptions
{
    NSString* url = sandbox ? @"sandbox.sinch.com" : @"sandbox.sinch.com";
    sinchClient = [Sinch clientWithApplicationKey:appKey applicationSecret:secret environmentHost:url userId:userName];
    [sinchClient setSupportCalling:YES];
    [sinchClient setSupportMessaging:YES];
    clientDelegate = [[ClientDelegate alloc] init];
    sinchClient.delegate =clientDelegate;
     
    [sinchClient setSupportPushNotifications:YES];
    [sinchClient enableManagedPushNotifications];
    
    [sinchClient start];
    
    [sinchClient startListeningOnActiveConnection];
    
    self.push = [Sinch managedPushWithAPSEnvironment:SINAPSEnvironmentDevelopment];
    self.push.delegate = self;
    
    [self.push setDesiredPushTypeAutomatically];
    [self.push registerUserNotificationSettings];
    
    [[SinchService configWithApplicationKey:SINCH_KEY
                          applicationSecret:SINCH_SECRET
                            environmentHost:@"sandbox.sinch.com"]
     pushNotificationsWithEnvironment:SINAPSEnvironmentAutomatic];
    
    if(appDeviceTokenD)
    {
        [sinchClient registerPushNotificationData:appDeviceTokenD];
    }
    [self handleLocalNotification:[launchOptions objectForKey:UIApplicationLaunchOptionsLocalNotificationKey]];
}
- (void)managedPush:(id<SINManagedPush>)unused
didReceiveIncomingPushWithPayload:(NSDictionary *)payload
            forType:(NSString *)pushType {
    id<SINClient> client; // get previously created client
    [client relayRemotePushNotification:payload];
}

@end
