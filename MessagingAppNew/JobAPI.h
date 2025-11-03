

#import <Foundation/Foundation.h>

@interface JobAPI : NSObject
@property (nonatomic, retain) NSError *ErrorMsg;
+(id)sharedJobAPI;


- (void)makePostJobRequest:(NSString *)empid :(NSString *)title :(NSString *)desc :(NSString *)keyword completion:(void (^)(NSString *, NSError *))completion;

- (void)makePostPicRequest:(NSString *)jobid :(NSData *)picData :(NSString *)type  completion:(void (^)(NSString *, NSError *))completion;

- (void)makePostJob2Request:(NSString *)jobid :(NSString *)address :(NSString *)city :(NSString *)state :(NSString *)country :(NSString *)zip :(NSString *)exact :(NSString *)nearby completion:(void (^)(NSString *, NSError *))completion;

- (void)makePostJob3Request:(NSString *)jobid :(NSString *)startdate :(NSString *)expirydate :(NSString *)expirytime :(NSString *)jobtype :(NSString *)priceoption :(NSString *)priceby :(NSString *)pricerange :(NSString *)jobtrial :(NSString *)voluntary :(NSString *)specialreq :(NSString *)specialdesc completion:(void (^)(NSString *, NSError *))completion;

- (void)makeListJobRequest:(NSString *)empid completion:(void (^)(NSString *, NSError *))completion;

- (void)makeListEmployeesRequest:(NSString *)empid :(NSString *)lat :(NSString *)lang completion:(void (^)(NSString *, NSError *))completion;

- (void)ChangeJobStatus:(NSString *)jobid :(NSString *)status completion:(void (^)(NSString *, NSError *))completion;
//vinay here-
- (void)EmployeeRating:(NSString *)empid :(NSString *)emyid :(NSString *)rating :(NSString *)description :(NSString *)jobid completion:(void (^)(NSString *, NSError *))completion;

- (void)ChangeApplicantStatus:(NSString *)empid :(NSString *)jobid :(NSString *)status completion:(void (^)(NSString *, NSError *))completion;

@end
