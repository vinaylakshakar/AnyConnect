

#import <Foundation/Foundation.h>

@interface ChatAPI : NSObject
@property (nonatomic, retain) NSError *ErrorMsg;
+(id)sharedChatAPI;

- (void)makeSaveMessageRequest:(NSString *)name :(NSString *)recieverid :(NSString *)msg :(NSString *)tag :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion;

- (void)makeSaveMediaMessageRequest:(NSString *)name :(NSString *)recieverid :(NSData *)picData :(NSString *)tag :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion;

- (void)makeViewMessageRequest:(NSString *)recieverid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeSaveTaskRequest:(NSString *)title :(NSString *)tag :(NSString *)date :(NSString *)time :(NSString *)desc  :(NSString *)id :(NSString *)withid :(NSData *)picData :(NSString *)messageType completion:(void (^)(NSString *, NSError *))completion;

- (void)makeViewTasksRequest:(NSString *)recieverid completion:(void (^)(NSString *, NSError *))completion;

- (void)makDeleteTasksRequest:(NSString *)taskid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeCompleteTasksRequest:(NSString *)taskid :(NSString *)taskstatus completion:(void (^)(NSString *, NSError *))completion;

- (void)makeAddReminderRequest:(NSString *)taskid :(NSString *)type :(NSString *)date :(NSString *)location :(NSString *)recurrence :(NSString *)notype :(NSString *)reminderid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeViewReminderRequest:(NSString *)taskid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeDeleteReminderRequest:(NSString *)reminderid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeDeleteMessageRequest:(NSString *)messageid completion:(void (^)(NSString *, NSError *))completion;
@end
