

#import "RegisterAPI.h"
#import "Utility.h"

static RegisterAPI *sharedRegisterAPI = nil;
@implementation RegisterAPI
+(id)sharedRegisterAPI{
    if(sharedRegisterAPI == nil)
    {
        sharedRegisterAPI = [[RegisterAPI alloc]init];
    }
    return sharedRegisterAPI;
}

-(id)init {
    self = [super init];
    return self;
}

- (void)makeRegisterRequest:(NSString *)mobile :(NSString *)deviceid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"registermobile.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"mobile=%@&deviceid=%@",mobile,deviceid];

    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        NSLog(@"%@",respCompData);
        
    }] resume];
    
}

//vinay here-
//count user active app-
- (void)CountUserActive:(NSString *)userID completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"login_count.php"];
    NSString *final = [NSString stringWithFormat:@"%@?id=%@",urlStr,userID];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
    // [theRequest setHTTPBody:picData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        
        completion(respCompData, nil);
        
    }] resume];
    
}

- (void)makeVerifyOTPRequest:(NSString *)userid :(NSString *)otp completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"verification.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"otp=%@&id=%@",otp,userid];
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
    
}
- (void)makeRequestForUserData:(NSString *)userid  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"userprofile.php"];
    NSString *final = [NSString stringWithFormat:@"%@?id=%@",urlStr,userid];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
    // [theRequest setHTTPBody:picData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        
        completion(respCompData, nil);
        
    }] resume];
}

//- (void)makeEmployeeUpdateRequest:(NSString *)userid :(NSString *)keywords :(NSString *)availbilityval completion:(void (^)(NSString *, NSError *))completion
- (void)makeEmployeeUpdateRequest:(NSString *)userid :(NSString *)keywords :(NSString *)availbilityval :(NSString *)categoryID :(NSString *)categoryName completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"editprofileemployee.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"uid=%@&keywords=%@&catid=%@&catname=%@",userid,keywords,categoryID,categoryName];
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
    
}

- (void)makeOnboardRequest:(NSString *)userid :(NSString *)roll :(NSString *)type :(NSString *)bname :(NSString *)fname :(NSString *)lname :(NSString *)email :(NSString *)gender  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"onboarding.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"roll=%@&id=%@&type=%@&bname=%@&fname=%@&lname=%@&email=%@&gender=%@",roll,userid,type,bname,fname,lname,email,gender];
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
    
}

//vinay here-
- (void)makeUserRequest:(NSString *)userid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"userprofile.php"];
    NSString *final = [NSString stringWithFormat:@"%@?id=%@",urlStr,userid];
    
    //vinay here-
//    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/empapplicantdetail.php?empid=%@",userid]];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
   // [theRequest setHTTPBody:picData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        
        completion(respCompData, nil);
        
    }] resume];
}

- (void)makeEmployeeOnboardStep1:(NSString *)userid :(NSString *)roll :(NSString *)type :(NSString *)bname :(NSString *)fname :(NSString *)lname :(NSString *)email :(NSString *)lat :(NSString *)lng  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"emyonboarding.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"roll=%@&id=%@&type=%@&bname=%@&fname=%@&lname=%@&email=%@&lat=%@&lang=%@",roll,userid,type,bname,fname,lname,email,lat,lng];
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
    
}

- (void)makeEmployeeOnboardStep2:(NSString *)userid :(NSString *)keywords :(NSString *)achieveval :(NSString *)catid  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString: @"http:/silapptest.info/messaginguk/webservices/emyonboarding2.php"];
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"emyid=%@&keywords=%@&achieve=%@&cat_id=%@", userid,keywords,achieveval,catid];
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        completion(respCompData, nil);
        
    }] resume];
    
}


- (void)makeEmployeeOnboardStep3:(NSString *)userid :(NSString *)availability :(NSMutableArray *)lastjob :(NSMutableArray *)jobrefs completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"emyonboarding3.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    //vinay here-
    NSString *jobrefStr =[jobrefs componentsJoinedByString:@","];
    NSString *lastjobrefStr =[lastjob componentsJoinedByString:@","];
    
    NSString *stringData = [NSString stringWithFormat:@"emyid=%@&availability=%@&jobref=%@&lastjob=%@&lastjobname=%@&lastjobphone=%@&lastjobdate=%@",userid,availability,jobrefStr,lastjobrefStr,@"",@"",@""];
    NSLog(@"jobref %@",stringData);
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
}

//vinay here-
- (void)updateEmployeejobRef:(NSString *)userid :(NSString *)availability :(NSMutableArray *)lastjob :(NSMutableArray *)jobrefs completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"emyonboarding3new.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    //vinay here-
    NSString *jobrefStr =[jobrefs componentsJoinedByString:@","];
    NSString *lastjobrefStr =[lastjob componentsJoinedByString:@","];
    
    NSString *stringData = [NSString stringWithFormat:@"emyid=%@&availability=%@&jobref=%@&lastjob=%@&lastjobname=%@&lastjobphone=%@&lastjobdate=%@",userid,availability,jobrefStr,lastjobrefStr,@"",@"",@""];
    NSLog(@"jobref %@",stringData);
    
    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
    
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setHTTPBody:requestBodyData];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
}

- (void)makeUserUpdateRequest:(NSString *)userid :(NSString *)fname :(NSString *)lname :(NSString *)email :(NSData *)picData completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *str=[NSString stringWithFormat:kBaseURL@"editprofile.php?id=%@&fname=%@&lname=%@&email=%@",userid,fname,lname,email];
    
    NSString *newString = [str stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];
    
    
    NSURL *siteURL = [[NSURL alloc] initWithString:urlString];
    
    // create the connection
    NSMutableURLRequest *siteRequest = [NSMutableURLRequest requestWithURL:siteURL
                                                               cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                           timeoutInterval:30.0];
    
    // change type to POST (default is GET)
    [siteRequest setHTTPMethod:@"POST"];
    
    // just some random text that will never occur in the body
    NSString *stringBoundary = @"0xKhTmLbOuNdArY---This_Is_ThE_BoUnDaRyy---pqo";
    
    // header value
    NSString *headerBoundary = [NSString stringWithFormat:@"multipart/form-data; boundary=%@",
                                stringBoundary];
    
    // set header
    [siteRequest addValue:headerBoundary forHTTPHeaderField:@"Content-Type"];
    
    //add body
    NSMutableData *postBody = [NSMutableData data];
    //    pro(@"body made");
    
    //image
    [postBody appendData:[[NSString stringWithFormat:@"--%@\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"photo\"; filename=\"%@\"\r\n",@"iphone.png"] dataUsingEncoding:NSUTF8StringEncoding]];
    
    [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    [postBody appendData:[@"Content-Transfer-Encoding: binary\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    [postBody appendData:picData];
    
    [postBody appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    // final boundary
    [postBody appendData:[[NSString stringWithFormat:@"--%@--\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    //pr(@"message data post data %@",postBody);
    
    // add body to post
    [siteRequest setHTTPBody:postBody];
    
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:siteRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
}


- (void)makeTagsRequest:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"listtags.php"];
    NSString *final = [NSString stringWithFormat:@"%@",urlStr];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        
        completion(respCompData, nil);
        
    }] resume];
}

//vinay here-
- (void)makeServicesRequest:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"categories.php"];
    NSString *final = [NSString stringWithFormat:@"%@",urlStr];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        
        completion(respCompData, nil);
        
    }] resume];
}

#pragma mark - to be done
- (void)updateUserPic:(NSString *)userid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"editprofileemployeefile.php"];
    NSString *final = [NSString stringWithFormat:@"%@?uid=%@&type=%@",urlStr,userid,type];
    NSString *newString = [final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];
    
    
    NSURL *siteURL = [[NSURL alloc] initWithString:urlString];
    
    // create the connection
    NSMutableURLRequest *siteRequest = [NSMutableURLRequest requestWithURL:siteURL
                                                               cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                           timeoutInterval:30.0];
    
    // change type to POST (default is GET)
    [siteRequest setHTTPMethod:@"POST"];
    
    // just some random text that will never occur in the body
    NSString *stringBoundary = @"0xKhTmLbOuNdArY---This_Is_ThE_BoUnDaRyy---pqo";
    
    // header value
    NSString *headerBoundary = [NSString stringWithFormat:@"multipart/form-data; boundary=%@",
                                stringBoundary];
    
    // set header
    [siteRequest addValue:headerBoundary forHTTPHeaderField:@"Content-Type"];
    
    //add body
    NSMutableData *postBody = [NSMutableData data];
    //    pro(@"body made");
    
    //image
    [postBody appendData:[[NSString stringWithFormat:@"--%@\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    if([type  isEqualToString:@"video"])
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];//name=\"photo\" in edit employee profile
        [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    else{
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"photo\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    [postBody appendData:[@"Content-Transfer-Encoding: binary\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    [postBody appendData:picData];
    
    [postBody appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    // final boundary
    [postBody appendData:[[NSString stringWithFormat:@"--%@--\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    //pr(@"message data post data %@",postBody);
    
    // add body to post
    [siteRequest setHTTPBody:postBody];
    
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:siteRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
}

//vinay here-
- (void)makePostPicRequest:(NSString *)userid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion;
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"emyfileupload.php"];
    NSString *final = [NSString stringWithFormat:@"%@?emyid=%@&type=%@",urlStr,userid,type];
    
    NSString *newString = [final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];
    
    
    NSURL *siteURL = [[NSURL alloc] initWithString:urlString];
    
    // create the connection
    NSMutableURLRequest *siteRequest = [NSMutableURLRequest requestWithURL:siteURL
                                                               cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                           timeoutInterval:30.0];
    
    // change type to POST (default is GET)
    [siteRequest setHTTPMethod:@"POST"];
    
    // just some random text that will never occur in the body
    NSString *stringBoundary = @"0xKhTmLbOuNdArY---This_Is_ThE_BoUnDaRyy---pqo";
    
    // header value
    NSString *headerBoundary = [NSString stringWithFormat:@"multipart/form-data; boundary=%@",
                                stringBoundary];
    
    // set header
    [siteRequest addValue:headerBoundary forHTTPHeaderField:@"Content-Type"];
    
    //add body
    NSMutableData *postBody = [NSMutableData data];
    //    pro(@"body made");
    
    //image
    [postBody appendData:[[NSString stringWithFormat:@"--%@\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    if([type  isEqualToString:@"video"])
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    else{
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    [postBody appendData:[@"Content-Transfer-Encoding: binary\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    [postBody appendData:picData];
    
    [postBody appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    // final boundary
    [postBody appendData:[[NSString stringWithFormat:@"--%@--\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    //pr(@"message data post data %@",postBody);
    
    // add body to post
    [siteRequest setHTTPBody:postBody];
    
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:siteRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
}


//vinay here-
- (void)emyeditfileupload:(NSString *)userid :(NSData *)picData :(NSString *)type :(NSString *)isfirst_jobImage  completion:(void (^)(NSString *, NSError *))completion;
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"emyeditfileupload.php"];
    NSString *final = [NSString stringWithFormat:@"%@?emyid=%@&type=%@&isfirst_jobImage=%@",urlStr,userid,type,isfirst_jobImage];
    
    NSString *newString = [final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];
    
    
    NSURL *siteURL = [[NSURL alloc] initWithString:urlString];
    
    // create the connection
    NSMutableURLRequest *siteRequest = [NSMutableURLRequest requestWithURL:siteURL
                                                               cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                           timeoutInterval:30.0];
    
    // change type to POST (default is GET)
    [siteRequest setHTTPMethod:@"POST"];
    
    // just some random text that will never occur in the body
    NSString *stringBoundary = @"0xKhTmLbOuNdArY---This_Is_ThE_BoUnDaRyy---pqo";
    
    // header value
    NSString *headerBoundary = [NSString stringWithFormat:@"multipart/form-data; boundary=%@",
                                stringBoundary];
    
    // set header
    [siteRequest addValue:headerBoundary forHTTPHeaderField:@"Content-Type"];
    
    //add body
    NSMutableData *postBody = [NSMutableData data];
    //    pro(@"body made");
    
    //image
    [postBody appendData:[[NSString stringWithFormat:@"--%@\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    if([type  isEqualToString:@"video"])
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    else{
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    [postBody appendData:[@"Content-Transfer-Encoding: binary\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    [postBody appendData:picData];
    
    [postBody appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    // final boundary
    [postBody appendData:[[NSString stringWithFormat:@"--%@--\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    //pr(@"message data post data %@",postBody);
    
    // add body to post
    [siteRequest setHTTPBody:postBody];
    
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:siteRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
}

-(void)makePostPic3Request:(NSString *)empid :(NSData *)picData :(NSString *)type :(NSString *)isfirst_jobImage :(NSString *)imagesType completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"emyfilesstep3.php"];
    NSString *final = [NSString stringWithFormat:@"%@?emyid=%@&%@=%@",urlStr,empid,imagesType,isfirst_jobImage];
    
    NSString *newString = [final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    NSString *urlString = [NSString stringWithFormat:@"%@",newString];
    
    
    NSURL *siteURL = [[NSURL alloc] initWithString:urlString];
    
    // create the connection
    NSMutableURLRequest *siteRequest = [NSMutableURLRequest requestWithURL:siteURL
                                                               cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                           timeoutInterval:30.0];
    
    // change type to POST (default is GET)
    [siteRequest setHTTPMethod:@"POST"];
    
    // just some random text that will never occur in the body
    NSString *stringBoundary = @"0xKhTmLbOuNdArY---This_Is_ThE_BoUnDaRyy---pqo";
    
    // header value
    NSString *headerBoundary = [NSString stringWithFormat:@"multipart/form-data; boundary=%@",
                                stringBoundary];
    
    // set header
    [siteRequest addValue:headerBoundary forHTTPHeaderField:@"Content-Type"];
    
    //add body
    NSMutableData *postBody = [NSMutableData data];
    //    pro(@"body made");
    
    //image
    [postBody appendData:[[NSString stringWithFormat:@"--%@\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    if([type  isEqualToString:@"splqualification"])
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"splqualification\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    else{
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"experience\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    }
    [postBody appendData:[@"Content-Transfer-Encoding: binary\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    
    [postBody appendData:picData];
    
    [postBody appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    
    // final boundary
    [postBody appendData:[[NSString stringWithFormat:@"--%@--\r\n", stringBoundary] dataUsingEncoding:NSUTF8StringEncoding]];
    
    //pr(@"message data post data %@",postBody);
    
    // add body to post
    [siteRequest setHTTPBody:postBody];
    
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:siteRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        completion(respCompData, self.ErrorMsg);
        
    }] resume];
    
   
}


- (void)makeTagsRequestByCatId:(NSString *)catid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
   // NSString *urlStr =[NSString stringWithFormat:kBaseURL@"listtags.php"];
    //vinay here-
     NSString *urlStr =[NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/listtags.php?"];
    NSString *final = [NSString stringWithFormat:@"%@cat_id=%@",urlStr,catid];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
    
    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
    
    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
        
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
        
        if((long)[httpResponse statusCode]==200)
        {
            self.ErrorMsg = nil;
        }
        else
        {
            self.ErrorMsg = error;
        }
        
        completion(respCompData, nil);
        
    }] resume];
}


@end
