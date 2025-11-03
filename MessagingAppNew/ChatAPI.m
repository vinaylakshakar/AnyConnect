

#import "ChatAPI.h"

static ChatAPI *sharedChatAPI = nil;
@implementation ChatAPI
+(id)sharedChatAPI{
    if(sharedChatAPI == nil)
    {
        sharedChatAPI = [[ChatAPI alloc]init];
    }
    return sharedChatAPI;
}

-(id)init {
    self = [super init];
    return self;
}

- (void)makeSaveMessageRequest:(NSString *)name :(NSString *)recieverid :(NSString *)msg :(NSString *)tag :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"savemsg.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"name=%@&recieverid=%@&msg=%@&tag=%@",name,recieverid,msg,tag];
    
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

- (void)makeSaveMediaMessageRequest:(NSString *)name :(NSString *)recieverid :(NSData *)picData :(NSString *)tag :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion
//{
//
//    __block NSString *respCompData = nil;
//
//    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"savemediamsg.php"]];
//
//    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
//
//    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
//
//    NSString *stringData = [NSString stringWithFormat:@"name=%@&recieverid=%@&type=%@&tag=%@",name,recieverid,messageType,tag];
//
//    NSData *requestBodyData = [stringData dataUsingEncoding:NSUTF8StringEncoding];
//
//    [theRequest setHTTPMethod:@"POST"];
//    [theRequest setHTTPBody:picData];
//
//    [theRequest setHTTPBody:requestBodyData];
//
//    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
//
//    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
//        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
//
//        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
//
//        if((long)[httpResponse statusCode]==200)
//        {
//            self.ErrorMsg = nil;
//        }
//        else
//        {
//            self.ErrorMsg = error;
//        }
//        completion(respCompData, self.ErrorMsg);
//
//    }] resume];
//}
//vinay here-
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"savemediamsg.php"];
    NSString *final = [NSString stringWithFormat:@"%@?name=%@&recieverid=%@&type=%@&tag=%@",urlStr,name,recieverid,messageType,tag];
//    NSString *final = [NSString stringWithFormat:@"%@?title=%@&tag=%@&date=%@&time=%@&desc=%@&id=%@&withid=%@",urlStr,title,tag,date,time,desc,id,withid];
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
    //        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];//name=\"photo\" in edit employee profile
    //        [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    //    }
    //    else
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"msg\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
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

- (void)makeViewMessageRequest:(NSString *)recieverid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"viewmsg.php"];
    NSString *final = [NSString stringWithFormat:@"%@?recieverid=%@&msgid=%@&tag=%@",urlStr,recieverid,@"",@""];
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
- (void)makeViewTasksRequest:(NSString *)recieverid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"viewtask.php"];
    NSString *final = [NSString stringWithFormat:@"%@?id=%@&taskid=%@",urlStr,recieverid,@""];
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

- (void)makeSaveTaskRequest:(NSString *)title :(NSString *)tag :(NSString *)date :(NSString *)time :(NSString *)desc  :(NSString *)id :(NSString *)withid :(NSData *)picData :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion
//vinay here-
//{
//
//    __block NSString *respCompData = nil;
//
//    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"savetask.php"];
//    NSString *final = [NSString stringWithFormat:@"%@?title=%@&tag=%@&date=%@&time=%@&desc=%@&id=%@&withid=%@",urlStr,title,tag,date,time,desc,id,withid];
//    NSURL *url = [NSURL URLWithString:[final stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
//
//    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
//
//
//    [theRequest setHTTPMethod:@"GET"];
//    [theRequest setHTTPBody:picData];
//
//    NSURLSession *session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration]];
//
//    [[session dataTaskWithRequest:theRequest completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
//        respCompData = [[NSString alloc] initWithData:data encoding:NSASCIIStringEncoding];
//
//        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse *) response;
//
//        if((long)[httpResponse statusCode]==200)
//        {
//            self.ErrorMsg = nil;
//        }
//        else
//        {
//            self.ErrorMsg = error;
//        }
//
//        completion(respCompData, nil);
//
//    }] resume];
//}

{
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"savetask.php"];
    NSString *final = [NSString stringWithFormat:@"%@?title=%@&tag=%@&date=%@&time=%@&desc=%@&id=%@&withid=%@",urlStr,title,tag,date,time,desc,id,withid];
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
//        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"jobfile\"; filename=\"%@\"\r\n",@"iphone.mov"] dataUsingEncoding:NSUTF8StringEncoding]];//name=\"photo\" in edit employee profile
//        [postBody appendData:[@"Content-Type: video/mov\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
//    }
//    else
    {
        [postBody appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"taskfile\"; filename=\"%@\"\r\n",@"iphone.jpg"] dataUsingEncoding:NSUTF8StringEncoding]];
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

- (void)makDeleteTasksRequest:(NSString *)taskid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"deltask.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"taskid=%@",taskid];
    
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

- (void)makeCompleteTasksRequest:(NSString *)taskid :(NSString *)taskstatus completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"taskstatus.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"taskid=%@&status=%@",taskid,taskstatus];
    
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
- (void)makeAddReminderRequest:(NSString *)taskid :(NSString *)type :(NSString *)date :(NSString *)location :(NSString *)recurrence :(NSString *)notype :(NSString *)reminderid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"savereminder.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"taskid=%@&type=%@&date=%@&location=%@&recurrence=%@&notype=%@&reminderid=%@",taskid,type,date,location,recurrence,notype,reminderid];
    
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

- (void)makeViewReminderRequest:(NSString *)taskid completion:(void (^)(NSString *, NSError *))completion
{
    
    __block NSString *respCompData = nil;
    
    NSString *urlStr =[NSString stringWithFormat:kBaseURL@"viewreminder.php"];
    NSString *final = [NSString stringWithFormat:@"%@?taskid=%@",urlStr,taskid];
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


- (void)makeDeleteReminderRequest:(NSString *)reminderid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"delreminder.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"reminderid=%@",reminderid];
    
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

- (void)makeDeleteMessageRequest:(NSString *)messageid completion:(void (^)(NSString *, NSError *))completion
{
    __block NSString *respCompData = nil;
    
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:kBaseURL@"delmsg.php"]];
    
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:url];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *stringData = [NSString stringWithFormat:@"msgid=%@",messageid];
    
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
@end
