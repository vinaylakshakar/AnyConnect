//
//  OpenJobTableViewCell.h
//  MessagingApp
//
//  Created by ashan deep on 9/13/16.
//  Copyright © 2016 SilstoneGroup. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface OpenJobTableViewCell : UITableViewCell
@property(nonatomic,strong) IBOutlet UILabel *lblJobTitle, *lblJobAddress,*lblJobDesc, *lblJobExpDate,*lblDistance;

@property(nonatomic,strong) IBOutlet UITextView *lblJobTextDesc;

@property(nonatomic,strong) IBOutlet UIButton *btnApply;

//vinay here-
@property (weak, nonatomic) IBOutlet UIView *ratingView;
@property (weak, nonatomic) IBOutlet UIButton *rateApplicantBtn;
@property(nonatomic,strong) IBOutlet UIImageView *imgComplete , *imgPlay;
@property (weak, nonatomic) IBOutlet UIButton *firstRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *secondRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *thirdRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *fourthRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *fifthRatingBtn;
@property (weak, nonatomic) IBOutlet UIButton *shareMessageBtn;

@end
