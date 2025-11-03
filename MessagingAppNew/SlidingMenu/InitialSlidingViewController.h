
#import "ECSlidingViewController.h"
#import <Sinch/Sinch.h>

@interface InitialSlidingViewController : ECSlidingViewController<SINCallClientDelegate,SINCallDelegate>
@property (nonatomic) bool isFromTaskDetail;
@property (nonatomic) bool isForTaskList;
@property (strong, nonatomic) ChatsView *chatsView;
@property (strong, nonatomic) NSString *screenname;
@end
