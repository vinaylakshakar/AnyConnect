



#import "Config.h"  

@implementation Config

NSString *SiteAPIURL = @"http://codetesting.xyz/loyalty-africa/app/";

//NSString *SiteSecureKey = @"3k656k90asd3l489f024kj0d934j0dsfk3456h9d343l";

AppDelegate *app;
UIWindow *mainWindow;
UIStoryboard *mainStoryBoard;
CGFloat kJVFieldFontSize = 15.0f;
CGFloat kJVFieldFloatingLabelFontSize = 12.0f;


NSString *appDeviceToken;

NSData *appDeviceTokenD;

BOOL isBackgroundMode = NO;

BOOL isDebuggerMode = NO;

BOOL isUserLogin = NO;
BOOL userLoginWithFB = NO;
BOOL isFromCall = NO;
NSString *userID = @"";
NSString *jobID = @"";
NSString *jobkeywords=@"";
NSString *cat_id=@"";
NSString *callingphone =@"";
//NSString *callingphone =@""
NSDictionary *userDict = nil;
NSString *alertMessage = @"";
NSMutableArray *arrcontacts = nil;
NSMutableArray *arrApplyPics = nil;
NSDictionary *arrnotificationdic = nil;
CLLocation *draggedLoaction;

// for GPS current location
float core_latitude = 0.0f, core_longitude = 0.0f;

BOOL isDeviceInBackgroundMode = NO;



void pt(NSString *format, ...) {
    if (isDebuggerMode) {
        va_list args;
        va_start(args, format);
        NSLogv(format, args);
        va_end(args);
    }
}

// custom alert

NSString *INAPPKey  = @"775bacc6d32b4b6ab81ae4e81286fd74";


NSString *catImageFolderPath = @"", *catImagePath = @"";
BOOL catfileExists = NO;


id<SINClient> _client;
id<SINCall> _call;

@end
