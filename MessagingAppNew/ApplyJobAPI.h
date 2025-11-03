

#import <Foundation/Foundation.h>

@interface ApplyJobAPI : NSObject

@property (nonatomic, retain) NSError *ErrorMsg;
+(id)sharedApplyJobAPI;
- (void)makeApplyJob1Request:(NSString *)jobid :(NSString *)emyid :(NSData *)picData  completion:(void (^)(NSString *, NSError *))completion;

- (void)makeApplyJob2Request:(NSString *)jobid :(NSString *)emyid :(NSData *)picData completion:(void (^)(NSString *, NSError *))completion;

- (void)makeApplyJob3Request :(NSString *)jobid :(NSString *)emyid :(NSMutableArray *)JobrefData completion:(void (^)(NSString *, NSError *))completion;

- (void)makeListEMpJobRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang completion:(void (^)(NSString *, NSError *))completion;

- (void)makeListApplicantRequest:(NSString *)empid :(NSString *)jobid :(NSString *)limit completion:(void (^)(NSString *, NSError *))completion;

- (void)ReportaJob:(NSString *)emyid :(NSString *)jobid :(NSString *)whtswrong :(NSString *)noticed :(NSString *)opinion completion:(void (^)(NSString *, NSError *))completion;

- (void)markFavApplicantStatus:(NSString *)empid :(NSString *)empyid :(NSString *)status completion:(void (^)(NSString *, NSError *))completion;

- (void)markFavApplicantList:(NSString *)empid completion:(void (^)(NSString *, NSError *))completion;

- (void)markFavUserStatus:(NSString *)userid :(NSString *)favmobile :(NSString *)status completion:(void (^)(NSString *, NSError *))completion;

- (void)chkFavUserStatus:(NSString *)userid :(NSString *)favmobile  completion:(void (^)(NSString *, NSError *))completion;

- (void)getApplicantDetail:(NSString *)employeeid  completion:(void (^)(NSString *, NSError *))completion;

- (void)getApplicantJobDetail:(NSString *)employeeid :(NSString *)jobid completion:(void (^)(NSString *, NSError *))completion;

//vinay here-
- (void)sendNotification:(NSString *)senderID :(NSString *)recieverID :(NSString *)notificationType completion:(void (^)(NSString *, NSError *))completion;

- (void)chatnotify:(NSString *)senderNumber :(NSString *)recieverNumber :(NSString *)chatText completion:(void (^)(NSString *, NSError *))completion;

- (void)deletedevicetoken:(NSString *)userid :(NSString *)devicetoken completion:(void (^)(NSString *, NSError *))completion;
@end
