

#import "ViewController.h"

@interface ApplyJob2ViewController : ViewController<UIImagePickerControllerDelegate, UINavigationControllerDelegate,UICollectionViewDelegate>

@property (strong, nonatomic) IBOutlet UICollectionView *colJobImages;
@property (strong, nonatomic) IBOutlet UIButton *btnCheckBox;

@end
