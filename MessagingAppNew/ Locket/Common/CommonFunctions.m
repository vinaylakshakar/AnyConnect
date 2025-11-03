

#import "CommonFunctions.h"
#import "ImgCache.h"
#import "AppDelegate.h"
#import "GPImage.h"
#import <AudioToolbox/AudioToolbox.h>
#import "UIImage+RoundedCorner.h"
#import "Validate.h"
#import <CommonCrypto/CommonDigest.h>
#import "JVFloatLabeledTextField.h"
@import Contacts;

@implementation CommonFunctions



#pragma mark - user session
+(BOOL)isUserLogin{
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    
    NSDictionary *dict = [userDefaults objectForKey:@"Userid"];
    
    userDict = dict;
    
    //    pr(@"userdeflt===  %@",[userDefaults objectForKey:@"userDict"]);
    if (dict) {
        userID = dict[@"id"];
        
        //        userLoginWithFB = [dict[@"userLoginByFB"] isEqualToString:@"YES"] ? YES : NO;
        
        if ( userID  && ![Validate isNull:userID] )
        {
            isUserLogin = YES;
            return YES;
        }
    }
    isUserLogin = NO;
    return NO;
}


+ (BOOL)userLoginDetail:(NSDictionary*)userDict{
    
    if (userDict == nil) {
        return NO;
    }
    
    // set SESSION for user
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    [userDefaults setObject:userDict forKey:@"userDict"];
    [userDefaults synchronize];
    userID = userDict[@"id"];
    isUserLogin = YES;
    
    [self notificationStateOn];
    
    
    userLoginWithFB = [userDict[@"userLoginByFB"] isEqualToString:@"YES"] ? YES : NO;
   ;
    return YES;
}
+ (NSString*)getUserID{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    //    pr(@"userdeflt===  %@",[userDefaults objectForKey:@"userDict"]);
    NSString *userIDTemp = [[userDefaults objectForKey:@"userDict"] objectForKey:@"id"];
    if ( userIDTemp  && ![Validate isNull:userIDTemp] )
    {
        return userIDTemp;
    }
    
    return nil;
}

+ (NSString*)getEmailID{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    //    pr(@"userdeflt===  %@",[userDefaults objectForKey:@"userDict"]);
    NSString *emailID = [[userDefaults objectForKey:@"userDict"] objectForKey:@"email"];
    if ( emailID  && ![Validate isNull:emailID] )
    {
        return emailID;
    }
    
    return @"";
}


+ (NSString*)getUsername{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    //    pr(@"userdeflt===  %@",[userDefaults objectForKey:@"userDict"]);
    NSString *username = [[userDefaults objectForKey:@"userDict"] objectForKey:@"email"];
    if ( username  && ![Validate isNull:username] )
    {
        return username;
    }
    
    return nil;
}

+ (BOOL)userLoginWithUserEmail:(NSString*)userEmail andUserID:(NSString*)userID andname:(NSString*)name{
    if ([Validate isNull:userEmail] || [Validate isNull:userID]) {
        return NO;
    }
    
    // set SESSION for user
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    [userDefaults setObject:userEmail forKey:@"email"];
    [userDefaults setObject:userID forKey:@"id"];
    [userDefaults setObject:name forKey:@"email"];
    [userDefaults synchronize];
    isUserLogin = YES;
    return YES;
}
+ (NSDictionary*)userDetailFromUserDefaults{
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
   // pr(@"USER DEFAULT user  detail userDict ===  %@",userDefaults);
    return [userDefaults objectForKey:@"userDict"];
}

+ (void)userLogout{
    //RESET THE DEFAULT USER THUS SESSION LOGOUT
    NSUserDefaults * defs = [NSUserDefaults standardUserDefaults];
    //    [defs removeObjectForKey:@"username"];
    //[defs removeObjectForKey:@"userDict"];
    NSDictionary * dict = [defs dictionaryRepresentation];
    for (id key in dict) {
        [defs removeObjectForKey:key];
    }
    
  
    [defs setObject:nil forKey:@"userDict"];
    
      [defs synchronize];
    
    isUserLogin = NO;
    userLoginWithFB = NO;
    
}

+ (void)removeAllUserDefault{
    // remove all user default
    NSUserDefaults * defs = [NSUserDefaults standardUserDefaults];
    NSDictionary * dict = [defs dictionaryRepresentation];
    for (id key in dict) {
        [defs removeObjectForKey:key];
    }
    [defs synchronize];
    isUserLogin = NO;
}

#pragma mark- navigation bar back btn
// Make Custom back button for Navigation Bar
+(UIBarButtonItem*) getBackBtn{
    UIButton * backBtn=[UIButton buttonWithType:UIButtonTypeCustom];
    //    if (IS_iPad) {
    //        [backBtn setFrame:CGRectMake(0.0f,0.0f,20.0f,20.0f)];
    //    } else {
    [backBtn setFrame:CGRectMake(0.0f,0.0f,55.0f,20.0f)];
    //    }
	   
    [backBtn setImage:[UIImage imageNamedSmart:@"btn-back"] forState:UIControlStateNormal];
    [backBtn addTarget:self action:@selector(BackBtnPressed) forControlEvents:UIControlEventTouchUpInside];
    UIBarButtonItem *backBarButton = [[UIBarButtonItem alloc] initWithCustomView:backBtn];
    return backBarButton;
}
+(void)BackBtnPressed{
    [navController popViewControllerAnimated:YES];
}

#pragma mark - Time and Date format change
+ (NSDate*)convertStringToDateTimeStyle:(NSString*)oldTimeStyle
                               newStyle:(NSString*)newTimeStyle
                        withOrignalDate:(NSString*)date{
    
    //    NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
    //    dateFormatter.dateFormat = oldTimeStyle;
    //    NSDate *yourDate = [dateFormatter dateFromString:date];
    //    dateFormatter.dateFormat = newTimeStyle;
    //    return [dateFormatter stringFromDate:yourDate];
    
    
    
    NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = oldTimeStyle;
    NSDate *yourDate = [dateFormatter dateFromString:date];
    
    NSTimeZone* sourceTimeZone = [NSTimeZone timeZoneWithName:@"GMT"];
    NSTimeZone* destinationTimeZone = [NSTimeZone systemTimeZone];
    //calc time difference
    NSInteger sourceGMTOffset = [sourceTimeZone secondsFromGMTForDate:yourDate];
    NSInteger destinationGMTOffset = [destinationTimeZone secondsFromGMTForDate:yourDate];
    NSTimeInterval interval = destinationGMTOffset - sourceGMTOffset;
    
    //set current real date
    NSDate *newdate = [[NSDate alloc] initWithTimeInterval:interval sinceDate:yourDate];
    dateFormatter.dateFormat = newTimeStyle;
    return newdate;
}

+ (NSString*)convertTimeStyle:(NSString*)oldTimeStyle
                     newStyle:(NSString*)newTimeStyle
              withOrignalDate:(NSString*)date{
    
    //    NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
    //    dateFormatter.dateFormat = oldTimeStyle;
    //    NSDate *yourDate = [dateFormatter dateFromString:date];
    //    dateFormatter.dateFormat = newTimeStyle;
    //    return [dateFormatter stringFromDate:yourDate];
    
    
    
    NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.dateFormat = oldTimeStyle;
    NSDate *yourDate = [dateFormatter dateFromString:date];
    
    NSTimeZone* sourceTimeZone = [NSTimeZone timeZoneWithName:@"GMT"];
    NSTimeZone* destinationTimeZone = [NSTimeZone systemTimeZone];
    //calc time difference
    NSInteger sourceGMTOffset = [sourceTimeZone secondsFromGMTForDate:yourDate];
    NSInteger destinationGMTOffset = [destinationTimeZone secondsFromGMTForDate:yourDate];
    NSTimeInterval interval = destinationGMTOffset - sourceGMTOffset;
    
    //set current real date
    NSDate *newdate = [[NSDate alloc] initWithTimeInterval:interval sinceDate:yourDate];
    dateFormatter.dateFormat = newTimeStyle;
    NSString *dateToReturn = [dateFormatter stringFromDate:newdate];
    
    return [dateToReturn uppercaseString];
}

+ (NSString*)getDateFormated:(NSString*)date{
    return [self convertTimeStyle:@"yyyy-MM-dd HH:mm:ss" newStyle:@"MMM dd, yyyy" withOrignalDate:date];
}
+ (NSString*)getDateFormatedWithTime:(NSString*)date {
    return [self convertTimeStyle:@"yyyy-MM-dd HH:mm:ss" newStyle:@"MMM dd, yyyy hh:mm a" withOrignalDate:date];
}

#pragma mark -
//Default document paths
+ (NSString *)documentsDirectory {
    NSArray *paths =
    NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,
                                        NSUserDomainMask,
                                        YES);
    return [paths objectAtIndex:0];
}

// Open application methods
+ (void)openEmail:(NSString *)address {
    NSString *url = [NSString stringWithFormat:@"mailto://%@", address];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:url]];
    /*
     // if opening in web view use this code
     // web view delegates
     - (BOOL)webView:(UIWebView *)webView shouldStartLoadWithRequest:(NSURLRequest *)request navigationType:(UIWebViewNavigationType)navigationType {
     if ([[[request URL] scheme] isEqual:@"mailto"]) {
     [[UIApplication sharedApplication] openURL:[request URL]];
     return NO;
     }
     return YES;
     }
     */
}

+ (void)openPhone:(NSString *)number {
    number = [number stringByReplacingOccurrencesOfString:@" " withString:@""];
    NSString *url = [NSString stringWithFormat:@"tel://%@", number];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:url]];
}

+ (void)openSms:(NSString *)number {
    number = [number stringByReplacingOccurrencesOfString:@" " withString:@""];
    NSString *url = [NSString stringWithFormat:@"sms://%@", number];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:url]];
}

+ (void)openBrowser:(NSString *)url {
    if (![url hasPrefix:@"http"]) {
        url = [NSString stringWithFormat:@"http://%@",url];
    }
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:url]];
}

+ (void)openMap:(NSString *)address {
    NSString *addressText = [address stringByAddingPercentEscapesUsingEncoding:NSASCIIStringEncoding];
    NSString *url = [NSString stringWithFormat:@"http://maps.google.com/maps?q=%@", addressText];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:url]];
}



// Custom tab bar
+ (void) hideTabBar:(UITabBarController *) tabbarcontroller {
    
    UIWindow *window = [[[UIApplication sharedApplication] windows] objectAtIndex:0];
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationDuration:0.0];
    for(UIView *view in tabbarcontroller.view.subviews)
    {
        if([view isKindOfClass:[UITabBar class]])
        {
            [view setFrame:CGRectMake(view.frame.origin.x, window.frame.size.height, view.frame.size.width, view.frame.size.height)];
        }
        else
        {
            [view setFrame:CGRectMake(view.frame.origin.x, view.frame.origin.y, view.frame.size.width, window.frame.size.height)];
        }
        
    }
    
    [UIView commitAnimations];
    
}
// Tab bar custmize
+ (void) showTabBar:(UITabBarController *) tabbarcontroller {
    UIWindow *window = [[[UIApplication sharedApplication] windows] objectAtIndex:0];
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationDuration:0.0];
    for(UIView *view in tabbarcontroller.view.subviews)
    {
        //        pr(@"%@", view);
        
        if([view isKindOfClass:[UITabBar class]])
        {
            [view setFrame:CGRectMake(view.frame.origin.x, window.frame.size.height-49, view.frame.size.width, view.frame.size.height)];
            
        }
        else
        {
            [view setFrame:CGRectMake(view.frame.origin.x, view.frame.origin.y, view.frame.size.width, window.frame.size.height-49)];
        }
        
        
    }
    
    [UIView commitAnimations];
    
}



// set UITextField to be center of UISrollView pass the textFiled and scrollView obj as arguments
+ (void)scrollViewToCenterOfScreen:(UIView *)theView onScrollView:(UIScrollView *) scrollview {
    
    
    CGFloat viewCenterY = theView.center.y;
    CGRect applicationFrame = [[UIScreen mainScreen] applicationFrame];
    
    CGFloat availableHeight = applicationFrame.size.height - 216;            // Remove area covered by keyboard
    
    CGFloat y = viewCenterY - availableHeight / 2.0;
    if (y < 0) {
        y = 0;
    }
    [scrollview setContentOffset:CGPointMake(0, y) animated:YES];
    
}


+(void) becomeNextFirstResponder:(UIView*)vc :(UITextField*)textField{
    
    NSMutableArray *arr1=[[NSMutableArray alloc] init];
    BOOL isFound=NO;
    
    for(UIView *tf in [vc subviews])
    {
        if([tf isKindOfClass:[UITextField class]] && ((UITextField*)tf).enabled  && ((UITextField*)tf).hidden==NO)
        {
            [arr1 addObject:[NSMutableDictionary dictionaryWithObjectsAndKeys:[NSNumber numberWithFloat:((UITextField*)tf).frame.origin.y	], @"y", ((UITextField*)tf), @"obj", nil]];
        }
    }
    NSSortDescriptor *sortByName = [NSSortDescriptor sortDescriptorWithKey:@"y"
                                                                 ascending:YES];
    
    
    NSArray	*sortDescriptors = [NSArray arrayWithObject:sortByName];
    arr1 = [[arr1 sortedArrayUsingDescriptors:sortDescriptors] mutableCopy];
    for(NSMutableDictionary *dic in arr1){
        UITextField *tf=[dic valueForKey:@"obj"];
        if (isFound) {
            [tf becomeFirstResponder];
            break;
        }
        if (textField == tf) {
            isFound=YES;
            [textField resignFirstResponder];
            if ([vc isKindOfClass:[UIScrollView class]]) {
                [(UIScrollView*)vc setContentOffset:CGPointMake(0, 0) animated:YES];
            }
        }
    }
}
+ (void)serverInternalError {
    [self AlertWithMsg:@"We are facing server internal error, please try again later."];
}

+(void)showServerNotFoundError{
    if (![NSThread isMainThread]) {
        dispatch_sync(dispatch_get_main_queue(), ^{
            UIAlertView *alert=[[UIAlertView alloc] initWithTitle:@"Cannot communicate with server"
                                                          message:@"We are currently having trouble connecting to our server. Please make sure you are able to connect to the internet. Thank you!"
                                                         delegate:self
                                                cancelButtonTitle:@"OK"
                                                otherButtonTitles:nil];
            [alert show];
        });
    } else {
        UIAlertView *alert=[[UIAlertView alloc] initWithTitle:@"Cannot communicate with server"
                                                      message:@"We are currently having trouble connecting to our server. Please make sure you are able to connect to the internet. Thank you!"
                                                     delegate:self
                                            cancelButtonTitle:@"OK"
                                            otherButtonTitles:nil];
        [alert show];
        
    }
}
+ (void) AlertWithMsg:(NSString*)msg{
    [self AlertTitle:@"AnyConnect" withMsg:msg];
}
+ (void) AlertWithMsg:(NSString*)msg andDelegate:(id)delegate{
    [self AlertTitle:@"AnyConnect" withMsg:msg andDelegate:delegate];
}

+(void) AlertTitle:(NSString*)title withMsg:(NSString*)msg{
    if (![NSThread isMainThread]) {
        dispatch_sync(dispatch_get_main_queue(), ^{
            
            [[[UIAlertView alloc] initWithTitle:title
                                        message:msg
                                       delegate:nil
                              cancelButtonTitle:@"OK"
                              otherButtonTitles: nil] show];
            
        });
    } else {
        
        [[[UIAlertView alloc] initWithTitle:title
                                    message:msg
                                   delegate:nil
                          cancelButtonTitle:@"OK"
                          otherButtonTitles: nil] show];
        
        
    }
}

+(void) AlertTitle:(NSString*)title withMsg:(NSString*)msg andDelegate:(id)delegate{
    if (![NSThread isMainThread]) {
        dispatch_sync(dispatch_get_main_queue(), ^{
            [[[UIAlertView alloc] initWithTitle:title
                                        message:msg
                                       delegate:delegate
                              cancelButtonTitle:@"OK"
                              otherButtonTitles: nil] show];
        });
    } else {
        [[[UIAlertView alloc] initWithTitle:title
                                    message:msg
                                   delegate:delegate
                          cancelButtonTitle:@"OK"
                          otherButtonTitles: nil] show];
        
    }
}


+ (BOOL)isNetworkConnect{
    if ([UIDevice networkAvailable]){
        return YES;
    }
    
    // if there is no network
    //    [[[UIAlertView alloc] initWithTitle:@"Network Problem"
    //                                message:@"You are not connected to the network!"
    //                               delegate:nil
    //                      cancelButtonTitle:@"Cancel"
    //                      otherButtonTitles:nil] show];
    return NO;
}



+ (BOOL)isValueNotEmpty:(NSString*)aString{
    if (aString == nil || [aString length] == 0){
        [CommonFunctions AlertTitle:@"Server Response Error"
                            withMsg:@"Please try again, server is not responding."];
        return NO;
    }
    return YES;
}

+ (BOOL)handelOpenUrl:(NSString*)url{
    if (url) {
        NSString *messageID = [[url substringFromIndex:([url rangeOfString:@"://" options:NSBackwardsSearch].location+3)] stringByRemovingNewLinesAndWhitespace];
        
       pr(@"Message id %@",messageID);
        //[CommonFunctions AlertTitle:messageID withMsg:nil];
        
        //        AppDelegate *appDelegate = (AppDelegate*) [[UIApplication sharedApplication] delegate];
        //        UINavigationController *navController = (UINavigationController*) [[appDelegate window] rootViewController];
        //        HomeViewController *hvc = [HomeViewController new];
        //        HomeViewController *mdvc = [HomeViewController new];
        //        mdvc.messageID = messageID;
        
        //        navController.viewControllers = [NSArray arrayWithObject:hvc];
        //
        //        [CommonFunctions pushViewController:mdvc];
        
        return YES;
    }
    return NO;
}

+ (void)setBadgeNumber:(NSUInteger)totalBedgeNumber{
    
    UIApplication *application = [UIApplication sharedApplication];
    
    application.applicationIconBadgeNumber = totalBedgeNumber;
    
}

+ (void)increaseBadgeNumber{
    UIApplication *application = [UIApplication sharedApplication];
    
    application.applicationIconBadgeNumber += 1;
}

+ (void)decreaseBadgeNumber{
    UIApplication *application = [UIApplication sharedApplication];
    
    application.applicationIconBadgeNumber -= 1;
}


// for base 64 encode decode
static const char _base64EncodingTable[64] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
static const short _base64DecodingTable[256] = {
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -1, -1, -2, -1, -1, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -1, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, 62, -2, -2, -2, 63,
    52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -2, -2, -2, -2, -2, -2,
    -2,  0,  1,  2,  3,  4,  5,  6,  7,  8,  9, 10, 11, 12, 13, 14,
    15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -2, -2, -2, -2, -2,
    -2, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2,
    -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2, -2
};

+ (NSString *)decodeBase64WithStringToString:(NSString *)strBase64{
    if (![CommonFunctions decodeBase64WithString:strBase64]) {
        return @"";
    }
    return [NSString stringWithUTF8String:[[CommonFunctions decodeBase64WithString:strBase64] bytes]];
}

+ (NSData *)decodeBase64WithString:(NSString *)strBase64 {
    const char * objPointer = [strBase64 cStringUsingEncoding:NSASCIIStringEncoding];
    NSInteger intLength = strlen(objPointer);
    int intCurrent;
    int i = 0, j = 0, k;
    
    unsigned char * objResult;
    objResult = calloc(intLength, sizeof(unsigned char));
    
    // Run through the whole string, converting as we go
    while ( ((intCurrent = *objPointer++) != '\0') && (intLength-- > 0) ) {
        if (intCurrent == '=') {
            if (*objPointer != '=' && ((i % 4) == 1)) {// || (intLength > 0)) {
                // the padding character is invalid at this point -- so this entire string is invalid
                free(objResult);
                return nil;
            }
            continue;
        }
        
        intCurrent = _base64DecodingTable[intCurrent];
        if (intCurrent == -1) {
            // we're at a whitespace -- simply skip over
            continue;
        } else if (intCurrent == -2) {
            // we're at an invalid character
            //pr(@"exit string %s",objResult);
            free(objResult);
            return nil;
        }
        
        switch (i % 4) {
            case 0:
                objResult[j] = intCurrent << 2;
                break;
                
            case 1:
                objResult[j++] |= intCurrent >> 4;
                objResult[j] = (intCurrent & 0x0f) << 4;
                break;
                
            case 2:
                objResult[j++] |= intCurrent >>2;
                objResult[j] = (intCurrent & 0x03) << 6;
                break;
                
            case 3:
                objResult[j++] |= intCurrent;
                break;
        }
        i++;
    }
    
    // mop things up if we ended on a boundary
    k = j;
    if (intCurrent == '=') {
        switch (i % 4) {
            case 1:
                // Invalid state
                free(objResult);
                return nil;
                
            case 2:
                k++;
                // flow through
            case 3:
                objResult[k] = 0;
        }
    }
    
    // Cleanup and setup the return NSData
    NSData * objData = [[NSData alloc] initWithBytes:objResult length:j];
    free(objResult);
    return objData;
}
+ (NSString *)encodeBase64WithString:(NSString *)strData {
    if (![CommonFunctions encodeBase64WithData:strData]) {
        return @"";
    }
    return [NSString stringWithUTF8String:[[CommonFunctions encodeBase64WithData:strData] bytes]];
    
}

+ (NSData*)encodeBase64WithData:(NSString *)strBase64 {
    const char * objRawData = [strBase64 cStringUsingEncoding:NSASCIIStringEncoding];;
    
    // Get the Raw Data length and ensure we actually have data
    NSUInteger intLength = strlen(objRawData);
    
    if (intLength == 0) return nil;
    
    unsigned char * objPointer;
    unsigned char * strResult;
    
    // Setup the String-based Result placeholder and pointer within that placeholder
    strResult = (unsigned char *)calloc((((intLength + 2) / 3) * 4) + 1, sizeof(unsigned char));
    objPointer = strResult;
    
    // Iterate through everything
    while (intLength > 2) { // keep going until we have less than 24 bits
        *objPointer++ = _base64EncodingTable[objRawData[0] >> 2];
        *objPointer++ = _base64EncodingTable[((objRawData[0] & 0x03) << 4) + (objRawData[1] >> 4)];
        *objPointer++ = _base64EncodingTable[((objRawData[1] & 0x0f) << 2) + (objRawData[2] >> 6)];
        *objPointer++ = _base64EncodingTable[objRawData[2] & 0x3f];
        
        // we just handled 3 octets (24 bits) of data
        objRawData += 3;
        intLength -= 3;
    }
    
    // now deal with the tail end of things
    if (intLength != 0) {
        *objPointer++ = _base64EncodingTable[objRawData[0] >> 2];
        if (intLength > 1) {
            *objPointer++ = _base64EncodingTable[((objRawData[0] & 0x03) << 4) + (objRawData[1] >> 4)];
            *objPointer++ = _base64EncodingTable[(objRawData[1] & 0x0f) << 2];
            *objPointer++ = '=';
        } else {
            *objPointer++ = _base64EncodingTable[(objRawData[0] & 0x03) << 4];
            *objPointer++ = '=';
            *objPointer++ = '=';
        }
    }
    
    // Terminate the string-based result
    *objPointer = '\0';
    
    // Return the results as an NSString object
    NSData * objData = [[NSData alloc] initWithBytes:strResult length:strlen(objRawData)];
    free(strResult);
    return objData;
    //    return [NSString stringWithCString:strResult encoding:NSASCIIStringEncoding];
}

// view shaker
+ (void)shakeView:(UIView *)viewToShake{
    CGFloat t = 5.0;
    CGAffineTransform translateRight  = CGAffineTransformTranslate(CGAffineTransformIdentity, t, 0.0);
    CGAffineTransform translateLeft   = CGAffineTransformTranslate(CGAffineTransformIdentity, -t, 0.0);
    
    viewToShake.transform = translateLeft;
    
    [UIView animateWithDuration:0.07
                          delay:0.0
                        options:UIViewAnimationOptionAutoreverse|UIViewAnimationOptionRepeat
                     animations:^{[UIView setAnimationRepeatCount:2.0];
                         viewToShake.transform = translateRight;}
                     completion:^(BOOL finished) {
                         if (finished) {
                             [UIView animateWithDuration:0.05
                                                   delay:0.0
                                                 options:UIViewAnimationOptionBeginFromCurrentState
                                              animations:^{viewToShake.transform = CGAffineTransformIdentity;}
                                              completion:NULL];
                         }
                     }];
}

+ (void)vibrate{
    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
}

+ (void) setNetworkActivityIndicatorVisible:(BOOL)setVisible {
    [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:setVisible];
}

+ (NSString*)md5:(NSString*)str {
    NSString *salt = @"passwdIs";
    NSString *strWithSalt = [NSString stringWithFormat:@"%@%@",str,salt];
    const char *cStr = [strWithSalt UTF8String];
    unsigned char result[CC_MD5_DIGEST_LENGTH];
    CC_MD5( cStr, (CC_LONG) strlen(cStr), result );
    return [NSString stringWithFormat:@"%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X%02X",
            result[0], result[1],
            result[2], result[3],
            result[4], result[5],
            result[6], result[7],
            result[8], result[9],
            result[10], result[11],
            result[12], result[13],
            result[14], result[15]
            ];
}



#pragma mark - design
+ (void)designLable:(UILabel*)lblDynamic {
    lblDynamic.layer.borderColor = [UIColor lightGrayColor].CGColor;
    lblDynamic.layer.borderWidth = 0.5;
    
    [lblDynamic setFont:UIFontBellotaRegularSize(15.0f)];
    [lblDynamic setBackgroundColor:[UIColor whiteColor]];
    [lblDynamic setTextColor:UIColorFromRGB(0x827f7f)];
}

+ (void)designTextField:(UITextField*)txtField {
    [txtField setTextColor:[UIColor whiteColor]];
    [txtField setFont:UIFontBellotaRegularSize(15.0f)];
    [txtField setBackgroundColor:[UIColor clearColor]];
    //    txtField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:@"Email"
    //                                                                     attributes:@{NSForegroundColorAttributeName: UIColorFromRGB(0xb0b0b0)}];
}



// notification & wifi upload
+ (void)notificationStateOn {
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    [userDefaults setObject:@"YES" forKey:@"notification"];
    [userDefaults synchronize];
}
+ (void)notificationChangeState {
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    NSString *state = [userDefaults objectForKey:@"notification"];
    if ([state isEqualToString:@"YES"]) {
        [userDefaults setObject:@"NO" forKey:@"notification"];
    } else {
        [userDefaults setObject:@"YES" forKey:@"notification"];
    }
    [userDefaults synchronize];
}
+ (BOOL)notificationState {
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    NSString *state = [userDefaults objectForKey:@"notification"];
    if ([state isEqualToString:@"YES"]) {
        return YES;
    }
    return NO;
}


+ (void)wifiChangeState:(BOOL)state {
    
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    [userDefaults setObject:state?@"NO":@"YES"
                     forKey:@"wifi"];
    [userDefaults synchronize];
}
+ (BOOL)wifiState {
    NSUserDefaults *userDefaults = [NSUserDefaults standardUserDefaults];
    NSString *state = [userDefaults objectForKey:@"wifi"];
    if ([state isEqualToString:@"YES"]) {
        return YES;
    }
    return NO;
}




+ (void)fireLocalNotification:(NSString*)msg  {
    UILocalNotification *localNotification = [[UILocalNotification alloc] init];
    
   localNotification.fireDate = [NSDate dateWithTimeIntervalSinceNow:1];
    localNotification.alertBody = msg;
   // localNotification
    localNotification.timeZone = [NSTimeZone defaultTimeZone];
    [[UIApplication sharedApplication] scheduleLocalNotification:localNotification];
    
    [[UIApplication sharedApplication] scheduleLocalNotification:localNotification];
}


#pragma mark design
+ (void)designBtn:(UIButton*)btn {
    btn.titleLabel.textColor = UIColorFromRGB(0xffffff);
    btn.layer.borderWidth = 1;
    btn.layer.cornerRadius = 31.0f;
}

+ (void)designWhiteBtn:(UIButton*)btn {
    btn.backgroundColor = UIColorFromRGB(0xffffff);
    btn.layer.borderColor = UIColorFromRGB(0xffffff).CGColor;
    btn.titleLabel.textColor = UIColorFromRGB(0x5bc0ee);
    btn.layer.borderWidth = 1;
    btn.layer.cornerRadius = 31.0f;
}

+ (void)designBtnCorner:(UIButton*)btn {
    btn.layer.borderColor = [UIColor clearColor].CGColor;
    btn.layer.borderWidth = 1;
    btn.layer.cornerRadius = 5.0f;
}


+ (void)designImageCorner:(UIImageView*)img
{   img.layer.borderColor = UIColorFromRGB(0xE5DFDF).CGColor;
    img.layer.borderWidth = 0.5;
    img.layer.cornerRadius = CORNER_RADIUS;
    img.clipsToBounds = YES;
}
+ (UIImage*)getCurrentScreenShot {
    
    UIWindow *window = [(AppDelegate*)[[UIApplication sharedApplication] delegate] window];
    
    if ([[UIScreen mainScreen] respondsToSelector:@selector(scale)])
        
        UIGraphicsBeginImageContextWithOptions(window.bounds.size, NO, [UIScreen mainScreen].scale);
    
    else
        
        UIGraphicsBeginImageContext(window.bounds.size);
    
    [window.layer renderInContext:UIGraphicsGetCurrentContext()];
    
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    
    UIGraphicsEndImageContext();
    
    return image;
}


//custom alert

URBAlertView *alertUrbView;

+(void)AlertTitle:(NSString *)title
          withMsg:(NSString *)msg
     andAnimation:(URBAlertAnimation)animationtype
{
    if (!alertUrbView) {
        
        URBAlertView *alertView = [[URBAlertView alloc] initWithTitle:title
                                                              message:msg
                                                    cancelButtonTitle:@"OK"
                                                    otherButtonTitles: nil];
        alertUrbView = alertView;
        alertUrbView.animationType = animationtype;
         [alertUrbView show];
     }
    else {
        
        alertUrbView = [alertUrbView initWithTitle:title
                                          message:msg
                                cancelButtonTitle:@"OK"
                                otherButtonTitles: nil];
//        alertUrbView.title = title;
//
//        alertUrbView.message = msg;
        
        [alertUrbView show];
    }
    
   
}

+ (void)AlertTitle:(NSString *)title
           withMsg:(NSString *)msg
       andDelegate:(id)delegate
      andAnimation:(URBAlertAnimation)animationtype{
    
    if (!alertUrbView) {
    URBAlertView *alertView = [[URBAlertView alloc] initWithTitle:title
                                             message:msg
                                   cancelButtonTitle:@"OK"
                                   otherButtonTitles: nil];
    
        //alertUrbView.animationType = animationtype;
    [alertView setHandlerBlock:^(NSInteger buttonIndex, URBAlertView *alertView) {
        
        //pr(@"button tapped: index=%li", (long)buttonIndex);
        if ([delegate conformsToProtocol:@protocol(CommonProtocol)])
        {
            if ([delegate respondsToSelector:@selector(customAlertFire:)]) {
                [delegate customAlertFire:0];
            }
        }
        
        [alertUrbView hideWithCompletionBlock:^{
            // stub
            
        }];
    }];
     alertUrbView = alertView;
 }
    else{
        
        alertUrbView = [alertUrbView initWithTitle:title
                                           message:msg
                                 cancelButtonTitle:@"OK"
                                 otherButtonTitles: nil];
        [alertUrbView setHandlerBlock:^(NSInteger buttonIndex, URBAlertView *alertView) {
            
           // pr(@"button tapped: index=%li", (long)buttonIndex);
            if ([delegate conformsToProtocol:@protocol(CommonProtocol)])
            {
                if ([delegate respondsToSelector:@selector(customAlertFire:)]) {
                    [delegate customAlertFire:0];
                }
            }
            
            [alertUrbView hideWithCompletionBlock:^{
                // stub
                
            }];
        }];
       
    }
      [alertUrbView showWithAnimation:animationtype];
}



+ (void)AlertTitle:(NSString *)title
           withMsg:(NSString *)msg
    withotherbutton:(NSString *)btnname
       andDelegate:(id)delegate
      andAnimation:(URBAlertAnimation)animationtype{
    
    if (!alertUrbView) {
        URBAlertView *alertView = [[URBAlertView alloc] initWithTitle:title
                                                              message:msg
                                                    cancelButtonTitle:btnname
                                                    otherButtonTitles:@"OK", nil];
        
        //alertUrbView.animationType = animationtype;
        [alertView setHandlerBlock:^(NSInteger buttonIndex, URBAlertView *alertView) {
            
            //pr(@"button tapped: index=%li", (long)buttonIndex);
            if ([delegate conformsToProtocol:@protocol(CommonProtocol)])
            {
                if ([delegate respondsToSelector:@selector(customAlertFire:)]) {
                    [delegate customAlertFire:buttonIndex];
                }
            }
            
            [alertUrbView hideWithCompletionBlock:^{
                // stub
                
            }];
        }];
        alertUrbView = alertView;
    }
    else{
        
        alertUrbView = [alertUrbView initWithTitle:title
                                           message:msg
                                 cancelButtonTitle:btnname
                                 otherButtonTitles:@"OK", nil];
        [alertUrbView setHandlerBlock:^(NSInteger buttonIndex, URBAlertView *alertView) {
            
            //pr(@"button tapped: index=%li", (long)buttonIndex);
            if ([delegate conformsToProtocol:@protocol(CommonProtocol)])
            {
                if ([delegate respondsToSelector:@selector(customAlertFire:)]) {
                    [delegate customAlertFire:buttonIndex];
                }
            }
            
            [alertUrbView hideWithCompletionBlock:^{
                // stub
                
            }];
        }];
        
    }
    [alertUrbView showWithAnimation:animationtype];
}

#pragma mark - 




+ (UIImage*)getCurrentScreenShotOfView:(UIView*)view {
    
    if ([[UIScreen mainScreen] respondsToSelector:@selector(scale)])
        
        UIGraphicsBeginImageContextWithOptions(view.bounds.size, NO, [UIScreen mainScreen].scale);
    
    else
        
        UIGraphicsBeginImageContext(view.bounds.size);
    
    [view.layer renderInContext:UIGraphicsGetCurrentContext()];
    
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    
    UIGraphicsEndImageContext();
    
    return [image applyBlur];
}
+ (UIImage *)imageWithImage:(UIImage *)image scaledToSize:(CGSize)newSize {
    UIGraphicsBeginImageContext(newSize);
    [image drawInRect:CGRectMake(0, 0, newSize.width, newSize.height)];
    UIImage *newImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return newImage;
}
+ (void)resetDefaults {
    NSUserDefaults * defs = [NSUserDefaults standardUserDefaults];
    NSDictionary * dict = [defs dictionaryRepresentation];
    for (id key in dict) {
        [defs removeObjectForKey:key];
    }
    [defs synchronize];
}
+(UIColor*)colorWithHexString:(NSString*)hex
{
    NSString *cString = [[hex stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] uppercaseString];
    
    // String should be 6 or 8 characters
    if ([cString length] < 6) return [UIColor grayColor];
    
    // strip 0X if it appears
    if ([cString hasPrefix:@"0X"]) cString = [cString substringFromIndex:2];
    
    if ([cString length] != 6) return  [UIColor grayColor];
    
    // Separate into r, g, b substrings
    NSRange range;
    range.location = 0;
    range.length = 2;
    NSString *rString = [cString substringWithRange:range];
    
    range.location = 2;
    NSString *gString = [cString substringWithRange:range];
    
    range.location = 4;
    NSString *bString = [cString substringWithRange:range];
    
    // Scan values
    unsigned int r, g, b;
    [[NSScanner scannerWithString:rString] scanHexInt:&r];
    [[NSScanner scannerWithString:gString] scanHexInt:&g];
    [[NSScanner scannerWithString:bString] scanHexInt:&b];
    
    return [UIColor colorWithRed:((float) r / 255.0f)
                           green:((float) g / 255.0f)
                            blue:((float) b / 255.0f)
                           alpha:1.0f];
}
+(CGFloat)CalculateHeight:(NSString *)ContentValue
{
    CGSize labelWidth = CGSizeMake(300, CGFLOAT_MAX); // 300 is fixed width of label. You can change this value
    
    CGRect textRect = [ContentValue boundingRectWithSize:labelWidth
                                                 options:(NSStringDrawingUsesLineFragmentOrigin|NSStringDrawingUsesFontLeading)
                                              attributes:@{NSFontAttributeName : [UIFont systemFontOfSize:14]}
                                                 context:nil];
    
    int calculatedHeight = textRect.size.height;
    
    return (float)calculatedHeight;
}
+(void)loadallcontacts
{
    NSMutableArray *allContacts = [[NSMutableArray alloc] init];
    
    CNAuthorizationStatus status = [CNContactStore authorizationStatusForEntityType:CNEntityTypeContacts];
    if (status == CNAuthorizationStatusDenied || status == CNAuthorizationStatusRestricted) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"This app previously was refused permissions to contacts; Please go to settings and grant permission to this app so it can use contacts" preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    }

    
    CNContactStore *store = [[CNContactStore alloc] init];
    [store requestAccessForEntityType:CNEntityTypeContacts completionHandler:^(BOOL granted, NSError * _Nullable error) {
        
        // make sure the user granted us access
        
        if (!granted) {
            dispatch_async(dispatch_get_main_queue(), ^{
                UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"This app need access to contact to work.Please go to settings and grant permission to this app so it can use contacts" preferredStyle:UIAlertControllerStyleAlert];
                [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            });
            return;
        }
        
        // build array of contacts
        
        NSMutableArray *contacts = [NSMutableArray array];
        
        NSError *fetchError;
        CNContactFetchRequest *request = [[CNContactFetchRequest alloc] initWithKeysToFetch:@[CNContactIdentifierKey,CNContactPhoneNumbersKey,CNContactThumbnailImageDataKey, [CNContactFormatter descriptorForRequiredKeysForStyle:CNContactFormatterStyleFullName]]];
        
        BOOL success = [store enumerateContactsWithFetchRequest:request error:&fetchError usingBlock:^(CNContact *contact, BOOL *stop) {
            [contacts addObject:contact];
        }];
        if (!success) {
            NSLog(@"error = %@", fetchError);
        }
        
        // you can now do something with the list of contacts, for example, to show the names
        
        // CNContactFormatter *formatter = [[CNContactFormatter alloc] init];
        
        for (CNContact *contact in contacts) {
             
            NSMutableDictionary *dictionary = [NSMutableDictionary new];
            NSString *nameString = contact.givenName;
            [dictionary setValue:nameString forKey:@"name"];
            
            if(contact.phoneNumbers.count>0)
            {
                NSArray<CNLabeledValue<CNPhoneNumber*>*> *phoneNumbers = contact.phoneNumbers;
                CNPhoneNumber *phone = [phoneNumbers[0] value];
                
                
                NSString *phoneString = phone.stringValue;
                [dictionary setValue:phoneString forKey:@"phone"];
            }
            if (contact.thumbnailImageData) {
                [dictionary setValue:contact.thumbnailImageData forKey:@"image"];
                
            }
           
            [allContacts addObject:dictionary];
        }
        arrcontacts = [[NSMutableArray alloc] init];
        
        arrcontacts = [allContacts mutableCopy];
        
        [[NSNotificationCenter defaultCenter] postNotificationName:@"loadContacts" object:nil];

        
    }];


}
+ (NSDictionary *)getCountryCodeDictionary {
    return [NSDictionary dictionaryWithObjectsAndKeys:@"972", @"IL",
            @"93", @"AF", @"355", @"AL", @"213", @"DZ", @"1", @"AS",
            @"376", @"AD", @"244", @"AO", @"1", @"AI", @"1", @"AG",
            @"54", @"AR", @"374", @"AM", @"297", @"AW", @"61", @"AU",
            @"43", @"AT", @"994", @"AZ", @"1", @"BS", @"973", @"BH",
            @"880", @"BD", @"1", @"BB", @"375", @"BY", @"32", @"BE",
            @"501", @"BZ", @"229", @"BJ", @"1", @"BM", @"975", @"BT",
            @"387", @"BA", @"267", @"BW", @"55", @"BR", @"246", @"IO",
            @"359", @"BG", @"226", @"BF", @"257", @"BI", @"855", @"KH",
            @"237", @"CM", @"1", @"CA", @"238", @"CV", @"345", @"KY",
            @"236", @"CF", @"235", @"TD", @"56", @"CL", @"86", @"CN",
            @"61", @"CX", @"57", @"CO", @"269", @"KM", @"242", @"CG",
            @"682", @"CK", @"506", @"CR", @"385", @"HR", @"53", @"CU",
            @"537", @"CY", @"420", @"CZ", @"45", @"DK", @"253", @"DJ",
            @"1", @"DM", @"1", @"DO", @"593", @"EC", @"20", @"EG",
            @"503", @"SV", @"240", @"GQ", @"291", @"ER", @"372", @"EE",
            @"251", @"ET", @"298", @"FO", @"679", @"FJ", @"358", @"FI",
            @"33", @"FR", @"594", @"GF", @"689", @"PF", @"241", @"GA",
            @"220", @"GM", @"995", @"GE", @"49", @"DE", @"233", @"GH",
            @"350", @"GI", @"30", @"GR", @"299", @"GL", @"1", @"GD",
            @"590", @"GP", @"1", @"GU", @"502", @"GT", @"224", @"GN",
            @"245", @"GW", @"595", @"GY", @"509", @"HT", @"504", @"HN",
            @"36", @"HU", @"354", @"IS", @"91", @"IN", @"62", @"ID",
            @"964", @"IQ", @"353", @"IE", @"972", @"IL", @"39", @"IT",
            @"1", @"JM", @"81", @"JP", @"962", @"JO", @"77", @"KZ",
            @"254", @"KE", @"686", @"KI", @"965", @"KW", @"996", @"KG",
            @"371", @"LV", @"961", @"LB", @"266", @"LS", @"231", @"LR",
            @"423", @"LI", @"370", @"LT", @"352", @"LU", @"261", @"MG",
            @"265", @"MW", @"60", @"MY", @"960", @"MV", @"223", @"ML",
            @"356", @"MT", @"692", @"MH", @"596", @"MQ", @"222", @"MR",
            @"230", @"MU", @"262", @"YT", @"52", @"MX", @"377", @"MC",
            @"976", @"MN", @"382", @"ME", @"1", @"MS", @"212", @"MA",
            @"95", @"MM", @"264", @"NA", @"674", @"NR", @"977", @"NP",
            @"31", @"NL", @"599", @"AN", @"687", @"NC", @"64", @"NZ",
            @"505", @"NI", @"227", @"NE", @"234", @"NG", @"683", @"NU",
            @"672", @"NF", @"1", @"MP", @"47", @"NO", @"968", @"OM",
            @"92", @"PK", @"680", @"PW", @"507", @"PA", @"675", @"PG",
            @"595", @"PY", @"51", @"PE", @"63", @"PH", @"48", @"PL",
            @"351", @"PT", @"1", @"PR", @"974", @"QA", @"40", @"RO",
            @"250", @"RW", @"685", @"WS", @"378", @"SM", @"966", @"SA",
            @"221", @"SN", @"381", @"RS", @"248", @"SC", @"232", @"SL",
            @"65", @"SG", @"421", @"SK", @"386", @"SI", @"677", @"SB",
            @"27", @"ZA", @"500", @"GS", @"34", @"ES", @"94", @"LK",
            @"249", @"SD", @"597", @"SR", @"268", @"SZ", @"46", @"SE",
            @"41", @"CH", @"992", @"TJ", @"66", @"TH", @"228", @"TG",
            @"690", @"TK", @"676", @"TO", @"1", @"TT", @"216", @"TN",
            @"90", @"TR", @"993", @"TM", @"1", @"TC", @"688", @"TV",
            @"256", @"UG", @"380", @"UA", @"971", @"AE", @"44", @"GB",
            @"1", @"US", @"598", @"UY", @"998", @"UZ", @"678", @"VU",
            @"681", @"WF", @"967", @"YE", @"260", @"ZM", @"263", @"ZW",
            @"591", @"BO", @"673", @"BN", @"61", @"CC", @"243", @"CD",
            @"225", @"CI", @"500", @"FK", @"44", @"GG", @"379", @"VA",
            @"852", @"HK", @"98", @"IR", @"44", @"IM", @"44", @"JE",
            @"850", @"KP", @"82", @"KR", @"856", @"LA", @"218", @"LY",
            @"853", @"MO", @"389", @"MK", @"691", @"FM", @"373", @"MD",
            @"258", @"MZ", @"970", @"PS", @"872", @"PN", @"262", @"RE",
            @"7", @"RU", @"590", @"BL", @"290", @"SH", @"1", @"KN",
            @"1", @"LC", @"590", @"MF", @"508", @"PM", @"1", @"VC",
            @"239", @"ST", @"252", @"SO", @"47", @"SJ", @"963", @"SY",
            @"886", @"TW", @"255", @"TZ", @"670", @"TL", @"58", @"VE",
            @"84", @"VN", @"1", @"VG", @"1", @"VI", nil];
}
+(void)AssignFloatingText:(JVFloatLabeledTextField* )txtField :(NSString *)placeholdertext
{
    UIColor *floatingLabelColor = [UIColor lightGrayColor];
    
    txtField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(placeholdertext, @"")
                                                                     attributes:@{NSForegroundColorAttributeName: [UIColor lightGrayColor]}];
    txtField.font = [UIFont fontWithName:@"Poppins-Regular" size:14];

   // txtField.floatingLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:12.0];

    txtField.floatingLabelTextColor = floatingLabelColor;
    txtField.clearButtonMode = UITextFieldViewModeWhileEditing;
    txtField.tintColor = [UIColor colorWithRed:28.0f/255 green:186.0/255 blue:252.0f/255 alpha:1.0];
    
    
}
@end
