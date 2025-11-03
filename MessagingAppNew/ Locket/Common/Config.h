


#import <Foundation/Foundation.h>
#import "AppDelegate.h"
#import "GSFont.h"





#define DOCUMENT_PATH [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) objectAtIndex:0]


#define UIFontBellotaRegularSize(s) [UIFont fontWithName:@"Poppins-Regular" size:s]

#define UIFontBellotaBoldITSize(s) [UIFont fontWithName:@"Poppins-Regular-BoldItalic" size:s]

#define UIFontBellotaLightSize(s) [UIFont fontWithName:@"Poppins-Regular-Light" size:s]

#define UIFontBellotaBoldSize(s) [UIFont fontWithName:@"Poppins-Regular-Bold" size:s]

#define UIFontBellotaITSize(s) [UIFont fontWithName:@"Poppins-Regular-Italic" size:s]


#define IS_iPad (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad)

#define IS_iPHONE_5 ( fabs( ( double )[ [ UIScreen mainScreen ] bounds ].size.height - ( double )568 ) < DBL_EPSILON )

#define DELEGATE ((AppDelegate*)[[UIApplication sharedApplication]delegate])

#define kBaseURL @"http://silapptest.info/messaginguk/webservices/"

#ifdef __IPHONE_7_0
# define STATUS_STYLE UIStatusBarStyleLightContent
#else
# define STATUS_STYLE UIStatusBarStyleBlackTranslucent
#endif


#define pr(str,args...) NSLog(str,args);
#define pro(str)        NSLog(@"%@",str);
#define DEGREES_TO_RADIANS(x) (M_PI * (x) / 180.0)

#define APP_REVIEW_NEVER_ASK -1
#define APP_REVIEW_ASK_AFTER 5

#define CORNER_RADIUS  19.5f

//#define INAPPKey

@interface Config : NSObject {

    
}


//configuration section...
extern  NSString            *SiteAPIURL;
//extern  NSString            *SiteSecureKey;

extern AppDelegate *app;
extern UIWindow *mainWindow;
extern UIStoryboard *mainStoryBoard;
extern UINavigationController *navController;

extern NSDictionary *userDict;

extern  NSString *appDeviceToken;
extern  NSData *appDeviceTokenD;
extern  NSString *alertMessage;
extern  NSString *userID;
extern  NSString *jobID;
extern  NSString *jobkeywords;
extern  NSString *INAPPKey;
extern  NSString *cat_id;
extern  NSString *catImageFolderPath, *catImagePath;
extern NSMutableArray *arrcontacts ;
extern NSDictionary *arrnotificationdic ;
extern CLLocation *draggedLoaction;

extern BOOL isBackgroundMode;
extern BOOL isDebuggerMode;
extern BOOL isUserLogin;
extern BOOL userLoginWithFB;
extern BOOL isDeviceInBackgroundMode;
extern BOOL isFromCall;
extern CGFloat kJVFieldFontSize;
extern CGFloat kJVFieldFloatingLabelFontSize;

//for GPS current location
extern float core_latitude, core_longitude;

// hud
//extern MBProgressHUD *HUD;

//

extern id<SINClient> _client;
extern id<SINCall> _call;
extern  NSString *callingphone;

void pt(NSString *format, ...);


extern BOOL catfileExists;

extern NSMutableArray *arrApplyPics;

@end
