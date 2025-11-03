

#import "OpenJobTableViewCell.h"

@implementation OpenJobTableViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    [self.rateApplicantBtn.layer setCornerRadius:15.0f];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
