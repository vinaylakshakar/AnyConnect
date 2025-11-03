

#import "JobAPI.h"

static JobAPI *sharedJobAPI = nil;
@implementation JobAPI
+(id)sharedJobAPI{
    if(sharedJobAPI == nil)
    {
        sharedJobAPI = [[JobAPI alloc]init];
    }
    return sharedJobAPI;
}

-(id)init {
    self = [super init];
    return self;
}

- (void)makePostJobRequest:(NSString *)empid :(NSString *)title :(NSString *)desc :(NSString *)keyword completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"jobadstep1.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"empid=%@&title=%@&desc=%@&keyword=%@&cat_id=%@",empid,title,desc,keyword,@"0"];
    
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

- (void)makePostJob2Request:(NSString *)jobid :(NSString *)address :(NSString *)city :(NSString *)state :(NSString *)country :(NSString *)zip :(NSString *)exact :(NSString *)nearby completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"jobadstep2.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"jobid=%@&address=%@&city=%@&state=%@&country=%@&zip=%@&exact=%@&nearby=%@",jobid,address,city,state,country,zip,exact,nearby];
    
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

- (void)makePostJob3Request:(NSString *)jobid :(NSString *)startdate :(NSString *)expirydate :(NSString *)expirytime :(NSString *)jobtype :(NSString *)priceoption :(NSString *)priceby :(NSString *)pricerange :(NSString *)jobtrial :(NSString *)voluntary :(NSString *)specialreq :(NSString *)specialdesc completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"jobadstep3.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"jobid=%@&startdate=%@&expirydate=%@&expirytime=%@&jobtype=%@&priceoption=%@&priceby=%@&pricerange=%@&jobtrial=%@&voluntary=%@&splreq=%@&spldesc=%@",jobid,startdate,expirydate,expirytime,jobtype,priceoption,priceby,pricerange,jobtrial,voluntary,specialreq,specialdesc];
    
    NSLog(@"job3 data %@",stringData);
    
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

- (void)makeListJobRequest:(NSString *)empid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"empjoblist.php"];
    NSString *final = [NSString stringWithFormat:@"%@?empid=%@&statu=%@",urlStr,empid,@"all"];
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

- (void)makeListEmployeesRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"emydashboard.php"];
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



- (void)makePostPicRequest:(NSString *)jobid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"filesstep1.php"];
    NSString *final = [NSString stringWithFormat:@"%@?jobid=%@&type=%@",urlStr,jobid,type];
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

- (void)ChangeJobStatus:(NSString *)jobid :(NSString *)status completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"jobstatus.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"jobid=%@&status=%@",jobid,status];
    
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
- (void)EmployeeRating:(NSString *)empid :(NSString *)emyid :(NSString *)rating :(NSString *)description :(NSString *)jobid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"rating.php"];
    NSString *final = [NSString stringWithFormat:@"%@?empid=%@&emyid=%@&rating=%@&description=%@&jobid=%@",urlStr,empid,emyid,rating,description,jobid];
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

- (void)ChangeApplicantStatus:(NSString *)empid :(NSString *)jobid :(NSString *)status completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"applicantstatus.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"jobid=%@&emyid=%@&status=%@",jobid,empid,status];
    NSLog(@"%@",stringData);
    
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
        
        NSLog(@"applicantstatus %@, %@",respCompData, self.ErrorMsg);
        
    }] resume];
    
    
}
@end
