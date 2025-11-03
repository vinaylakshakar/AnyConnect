

#import "ApplyJobAPI.h"

static ApplyJobAPI *sharedApplyJobAPI = nil;
@implementation ApplyJobAPI
+(id)sharedApplyJobAPI{
    if(sharedApplyJobAPI == nil)
    {
        sharedApplyJobAPI = [[ApplyJobAPI alloc]init];
    }
    return sharedApplyJobAPI;
}

-(id)init {
    self = [super init];
    return self;
}

- (void)makeApplyJob1Request:(NSString *)jobid :(NSString *)emyid :(NSData *)picData  completion:(void (^)(NSString *, NSError *))completion

{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"applyjobstep1.php"];
    NSString *final = [NSString stringWithFormat:@"%@?jobid=%@&emyid=%@",urlStr,jobid,emyid];
    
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
    
    
//    if([type  isEqualToString:@"video"])
//    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobvideo\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];
        [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
//    }
//    else{
//        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
//        [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
//    }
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





- (void)makeApplyJob2Request:(NSString *)jobid :(NSString *)emyid :(NSData *)picData  completion:(void (^)(NSString *, NSError *))completion

{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"applyjobstep2.php"];
    NSString *final = [NSString stringWithFormat:@"%@?jobid=%@&emyid=%@",urlStr,jobid,emyid];
    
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
    
    
    //    if([type  isEqualToString:@"video"])
    //    {
//    [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobvideo\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];
//    [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    //    }
    //    else{
            [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobimg\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
            [postBody appendData:[@"Content-Type: image/jpg\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    //    }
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




- (void)makeApplyJob3Request :(NSString *)jobid :(NSString *)emyid :(NSMutableArray *)JobrefData completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"applyjobstep3.php"];
    NSString *final = [NSString stringWithFormat:@"%@?jobid=%@&emyid=%@&vouch=%@",urlStr,jobid,emyid,JobrefData[0]];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    
    [theRequest setHTTPMethod:@"GET"];
    //[theRequest setHTTPBody:picData];
    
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

- (void)makeListEMpJobRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"emymapdashboard.php"];
    NSString *final = [NSString stringWithFormat:@"%@?emyid=%@&lat=%@&lang=%@",urlStr,empid,lat,lang];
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

- (void)makeListApplicantRequest:(NSString *)empid :(NSString *)jobid :(NSString *)limit completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"empapplicantlist.php"];
    NSString *final = [NSString stringWithFormat:@"%@?empid=%@&jobid=%@&limit=%@&lat=%@&lang=%@",urlStr,empid,jobid,limit,@"",@""];
    
    NSLog(@"Applicantlist- %@ ",final);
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

- (void)ReportaJob:(NSString *)emyid :(NSString *)jobid :(NSString *)whtswrong :(NSString *)noticed :(NSString *)opinion completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"emyreportjob.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"emyid=%@&jobid=%@&whtswrong=%@&noticed=%@&opinion=%@",emyid,jobid,whtswrong,noticed,opinion];

    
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

- (void) markFavApplicantStatus:(NSString *)empid :(NSString *)empyid :(NSString *)status completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;

    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"fav.php"]];

    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];

    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];

    NSString *stringData = [NSString stringWithFormat:@"empid=%@&emyid=%@&set=%@",empid,empyid,status];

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
- (void)markFavApplicantList:(NSString *)empid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"empfavlist.php"];
    NSString *final = [NSString stringWithFormat:@"%@?empid=%@",urlStr,empid];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
    
    NSLog(@"a %@",url);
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
- (void)markFavUserStatus:(NSString *)userid :(NSString *)favmobile :(NSString *)status completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"chatfav.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"id=%@&mobile=%@&set=%@",userid,favmobile,status];
    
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

- (void)chkFavUserStatus:(NSString *)userid :(NSString *)favmobile  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"chatfavlist.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"id=%@&mobile=%@",userid,favmobile];
    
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

- (void)getApplicantDetail:(NSString *)employeeid  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"empfavlist.php"];
    NSString *final = [NSString stringWithFormat:@"%@?empid=%@",urlStr,employeeid];
    //vinay here-
    //NSString *final = [NSString stringWithFormat:@"http://silapptest.info/messaginguk/webservices/empapplicantdetail.php?empid=%@",employeeid];
    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];

    NSLog(@"favourite- %@",url);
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

- (void)getApplicantJobDetail:(NSString *)employeeid :(NSString *)jobid completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"empapplicantdetail.php"];
    NSString *final = [NSString stringWithFormat:@"%@?empid=%@&jobid=%@",urlStr,employeeid,jobid];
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
- (void)sendNotification:(NSString *)senderID :(NSString *)recieverID :(NSString *)notificationType completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"chatnotification.php"];
    NSString *final = [NSString stringWithFormat:@"%@?senderID=%@&recieverID=%@&notificationType=%@",urlStr,senderID,recieverID,notificationType];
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
- (void)chatnotify:(NSString *)senderNumber :(NSString *)recieverNumber :(NSString *)chatText completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"chatnotify.php"];
    NSString *final = [NSString stringWithFormat:@"%@?senderNumber=%@&recieverNumber=%@&chatText=%@",urlStr,senderNumber,recieverNumber,chatText];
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

- (void)deletedevicetoken:(NSString *)userid :(NSString *)devicetoken completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"deletedevicetoken.php"];
    NSString *final = [NSString stringWithFormat:@"%@?userid=%@&devicetoken=%@",urlStr,userid,devicetoken];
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
