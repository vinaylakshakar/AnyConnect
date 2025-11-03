

#import "Pop_reg_tableCell.h"

@implementation Pop_reg_tableCell

- (id)initWithCoder:(NSCoder *)aDecoder {
    if( (self = [super initWithCoder:aDecoder]) ){
        [self layoutIfNeeded];
        [self configurefont];
    }
    return self;
}

- (id)initWithFrame:(CGRect)frame {
    if( (self = [super initWithFrame:frame]) ){
        [self layoutIfNeeded];
        [self configurefont];
    }
    return self;
}

- (void) configurefont {
    
    self.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
    
    self.textColor =  [UIColor colorWithRed:37.0f/255.0f green:36.0f/255.0f blue:36.0f/255.0f alpha:1.0f];
    
    
}


@end
