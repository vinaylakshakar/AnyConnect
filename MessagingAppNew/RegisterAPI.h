

#import <Foundation/Foundation.h>

typedef void(^completion_block)(id object);
typedef void(^error_block)(NSError *error);
typedef void (^upload_completeBlock)(NSString *url);
@interface RegisterAPI : NSObject

@property (nonatomic, retain) NSError *ErrorMsg;
+(id)sharedRegisterAPI;
- (void)makeRegisterRequest:(NSString *)mobile :(NSString *)deviceid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeVerifyOTPRequest:(NSString *)userid :(NSString *)otp completion:(void (^)(NSString *, NSError *))completion;

- (void)makeOnboardRequest:(NSString *)userid :(NSString *)roll :(NSString *)type :(NSString *)bname :(NSString *)fname :(NSString *)lname :(NSString *)email :(NSString *)gender  completion:(void (^)(NSString *, NSError *))completion;

- (void)makeUserRequest:(NSString *)userid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeRequestForUserData:(NSString *)userid  completion:(void (^)(NSString *, NSError *))completion;

- (void)updateUserPic:(NSString *)jobid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion;

- (void)makeEmployeeOnboardStep1:(NSString *)userid :(NSString *)roll :(NSString *)type :(NSString *)bname :(NSString *)name :(NSString *)email :(NSString *)address :(NSString *)lat :(NSString *)lng  completion:(void (^)(NSString *, NSError *))completion;

- (void)makeEmployeeOnboardStep2:(NSString *)userid :(NSString *)keywords :(NSString *)achieveval :(NSString *)catid  completion:(void (^)(NSString *, NSError *))completion;

//- (void)makeEmployeeOnboardStep3:(NSString *)userid :(NSString *)availability :(NSMutableArray *)jobrefs completion:(void (^)(NSString *, NSError *))completion;

- (void)updateEmployeejobRef:(NSString *)userid :(NSString *)availability :(NSMutableArray *)lastjob :(NSMutableArray *)jobrefs completion:(void (^)(NSString *, NSError *))completion;
//vinay here-
- (void)makeEmployeeOnboardStep3:(NSString *)userid :(NSString *)availability :(NSMutableArray *)lastjob :(NSMutableArray *)jobrefs completion:(void (^)(NSString *, NSError *))completion;

- (void)makePostPicRequest:(NSString *)userid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion;

-(void)makePostPic3Request:(NSString *)empid :(NSData *)picData :(NSString *)type :(NSString *)isfirst_jobImage :(NSString *)imagesType completion:(void (^)(NSString *, NSError *))completion;

- (void)emyeditfileupload:(NSString *)userid :(NSData *)picData :(NSString *)type :(NSString *)isfirst_jobImage  completion:(void (^)(NSString *, NSError *))completion;

//- (void)makePostPic3Request:(NSString *)empid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion;

- (void)makeUserUpdateRequest:(NSString *)userid :(NSString *)fname :(NSString *)lname :(NSString *)email :(NSData *)picData completion:(void (^)(NSString *, NSError *))completion;

//- (void)makeEmployeeUpdateRequest:(NSString *)userid :(NSString *)keywords :(NSString *)availbilityval completion:(void (^)(NSString *, NSError *))completion;

- (void)makeEmployeeUpdateRequest:(NSString *)userid :(NSString *)keywords :(NSString *)availbilityval :(NSString *)categoryID :(NSString *)categoryName completion:(void (^)(NSString *, NSError *))completion;

- (void)makeTagsRequest:(void (^)(NSString *, NSError *))completion;

- (void)makeTagsRequestByCatId:(NSString *)catid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeServicesRequest:(void (^)(NSString *, NSError *))completion;

//vinay here-
- (void)CountUserActive:(NSString *)mobile completion:(void (^)(NSString *, NSError *))completion;
@end
