

#import "utilities.h"
#import <UIKit/UIKit.h>
#import <EventKit/EventKit.h>
#import "ChatsView.h"
#import "CallsView.h"
#import "PeopleView.h"
#import "GroupsView.h"
#import "SettingsView.h"
#import <UserNotifications/UserNotifications.h>
#import <Sinch/Sinch.h>
#import "CWStatusBarNotification.h"

@interface AppDelegate: UIResponder <UIApplicationDelegate,CLLocationManagerDelegate,UNUserNotificationCenterDelegate,SINManagedPushDelegate>

@property (strong, nonatomic) UIWindow *window;

@property (strong, nonatomic) ChatsView *chatsView;
@property (strong, nonatomic) CallsView *callsView;
@property (strong, nonatomic) PeopleView *peopleView;
@property (strong, nonatomic) GroupsView *groupsView;
@property (strong, nonatomic) SettingsView *settingsView;

@property (nonatomic) CLLocationCoordinate2D coordinate;
@property (strong, nonatomic) EKEventStore *eventStore;
@property (nonatomic, readwrite, strong) id<SINManagedPush> push;
@property (strong, nonatomic) CWStatusBarNotification *notification;
@end

