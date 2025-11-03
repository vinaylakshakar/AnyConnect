

#import <Foundation/Foundation.h>
#import "URBAlertView.h"
#import "FXBlurView.h"
#import "JVFloatLabeledTextField.h"


@protocol CommonProtocol <NSObject>

@required
- (void)customAlertFire:(NSInteger)index;

@end







@interface CommonFunctions : NSObject {
//
//    FXBlurView *dimView;
//    UIView *confirmPwdView *alertShakeView ;;
//    UITextField *txtConfirmPwd;
//    UILabel *authMessage;

}

// user check session
+ (BOOL)isUserLogin;
+ (BOOL)userLoginDetail:(NSDictionary*)userDict;
+ (BOOL)userLoginWithUserEmail:(NSString*)userEmail andUserID:(NSString*)userID andname:(NSString*)name;
+ (NSString*)getUserID;
//+ (NSString*)getJobID;
+ (NSString*)getEmailID;
+ (NSDictionary*)userDetailFromUserDefaults;
+ (void)userLogout;
+ (void)removeAllUserDefault;



+(UIBarButtonItem*) getBackBtn;
+(void)BackBtnPressed;

+ (NSDate*)convertStringToDateTimeStyle:(NSString*)oldTimeStyle
                               newStyle:(NSString*)newTimeStyle
                        withOrignalDate:(NSString*)date;
+ (NSString*)convertTimeStyle:(NSString*)oldTimeStyle
                     newStyle:(NSString*)newTimeStyle
              withOrignalDate:(NSString*)date;
+ (NSString*)getDateFormated:(NSString*)date;
+ (NSString*)getDateFormatedWithTime:(NSString*)date;


+ (NSString *)documentsDirectory;


+ (void)openEmail:(NSString *)address;
+ (void)openPhone:(NSString *)number;
+ (void)openSms:(NSString *)number;
+ (void)openBrowser:(NSString *)url;
+ (void)openMap:(NSString *)address;

+ (void) hideTabBar:(UITabBarController *) tabbarcontroller;
+ (void) showTabBar:(UITabBarController *) tabbarcontroller;

+ (void)scrollViewToCenterOfScreen:(UIView *)theView onScrollView:(UIScrollView *) scrollview;
+ (void) becomeNextFirstResponder:(UIView*)vc :(UITextField*)textField;


// Alert View
+ (void)serverInternalError;
+(void)showServerNotFoundError;
+ (void) AlertWithMsg:(NSString*)msg;
+ (void) AlertWithMsg:(NSString*)msg andDelegate:(id)delegate;
+(void) AlertTitle:(NSString*)title withMsg:(NSString*)msg;
+(void) AlertTitle:(NSString*)title withMsg:(NSString*)msg andDelegate:(id)delegate;

// check that network available or not 
+ (BOOL)isNetworkConnect;

//check that server is resonse is null or not 
+ (BOOL)isValueNotEmpty:(NSString*)aString;

// handel open url for this app 
+ (BOOL)handelOpenUrl:(NSString*)url;

// badge number set and increase decrease
+ (void)setBadgeNumber:(NSUInteger)totalBedgeNumber;
+ (void)increaseBadgeNumber;
+ (void)decreaseBadgeNumber;

// for base 64 converter
+ (NSString *)decodeBase64WithStringToString:(NSString *)strBase64;
+ (NSData *)decodeBase64WithString:(NSString *)strBase64;
+ (NSString *)encodeBase64WithString:(NSString *)strData;
+ (NSData*)encodeBase64WithData:(NSString *)strBase64 ;

// view shaker 
+ (void)shakeView:(UIView *)viewToShake;
+ (void)vibrate;

// show network activity indicator
+ (void) setNetworkActivityIndicatorVisible:(BOOL)setVisible;


+ (NSString*)md5:(NSString*)str;


// design
+ (void)designLable:(UILabel*)lblDynamic;
+ (void)designTextField:(UITextField*)txtField;

+ (void)designBtn:(UIButton*)btn;
+ (void)designWhiteBtn:(UIButton*)btn;
+ (void)designBtnCorner:(UIButton*)btn;
+ (void)designImageCorner:(UIImageView*)img;


+ (UIImage*)getCurrentScreenShot;


// notification & wifi upload
+ (void)notificationStateOn;
+ (void)notificationChangeState;
+ (BOOL)notificationState;

+ (void)wifiChangeState:(BOOL)state;
+ (BOOL)wifiState;

+ (void)fireLocalNotification:(NSString*)msg;


+(void)AlertTitle:(NSString *)title
          withMsg:(NSString *)msg
     andAnimation:(URBAlertAnimation)animationtype;
+ (void)AlertTitle:(NSString *)title
           withMsg:(NSString *)msg
       andDelegate:(id)delegate
      andAnimation:(URBAlertAnimation)animationtype;


+ (void)AlertTitle:(NSString *)title
           withMsg:(NSString *)msg
   withotherbutton:(NSString *)btnname
       andDelegate:(id)delegate
      andAnimation:(URBAlertAnimation)animationtype;



+ (UIImage*)getCurrentScreenShotOfView:(UIView*)view ;
+ (UIImage *)imageWithImage:(UIImage *)image scaledToSize:(CGSize)newSize;
+ (void)resetDefaults;
+(UIColor*)colorWithHexString:(NSString*)hex;
+(void)loadallcontacts;
+(CGFloat)CalculateHeight:(NSString *)ContentValue;
+ (NSDictionary *)getCountryCodeDictionary;
+(void)AssignFloatingText:(JVFloatLabeledTextField* )txtField :(NSString *)placeholdertext;
@end
