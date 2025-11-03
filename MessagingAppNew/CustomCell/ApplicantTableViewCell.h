//
//  ApplicantTableViewCell.h
//  MessagingApp
//
//  Created by ashan deep on 10/28/16.
//  Copyright © 2016 SilstoneGroup. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface ApplicantTableViewCell : UITableViewCell

@property(nonatomic,strong) IBOutlet UILabel *lblJobTitle, *lblJobDesc,*lblDistance;

@property(nonatomic,strong) IBOutlet UIButton *btnCall, *btnMessage, *btnVideoPlay;

@property(nonatomic,strong) IBOutlet UIButton *btnShortList, *btnReject;

@property(nonatomic,strong) IBOutlet UIImageView *imgApplicant;

@property(nonatomic,strong) IBOutlet UILabel *lbllastJobTitle, *lblastJobDesc,*lbllastDistance;

@end
