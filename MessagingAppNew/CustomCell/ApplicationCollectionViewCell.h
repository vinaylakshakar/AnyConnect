//
//  ApplicationCollectionViewCell.h
//  MessagingApp
//
//  Created by ashan deep on 9/15/16.
//  Copyright © 2016 SilstoneGroup. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface ApplicationCollectionViewCell : UICollectionViewCell
@property (weak, nonatomic) IBOutlet UIImageView *placeholderImg;
@property(nonatomic,strong) IBOutlet UIImageView *imgMain,*imgDelete;
@property(nonatomic,strong) IBOutlet UILabel *lblkeyword;
@property(nonatomic,strong) IBOutlet UIButton *btnDeleteImg;
@end
