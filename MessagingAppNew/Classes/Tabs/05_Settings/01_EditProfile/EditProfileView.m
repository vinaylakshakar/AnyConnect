

#import "EditProfileView.h"
#import "CountriesView.h"
#import "NavigationController.h"
#import "StatusView.h"
#import "JVFloatLabeledTextField.h"
#import "RegisterAPI.h"

//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface EditProfileView()
{
	BOOL isOnboard;
}

@property (strong, nonatomic) IBOutlet UIView *viewHeader;
@property (strong, nonatomic) IBOutlet UIImageView *imageUser;
@property (strong, nonatomic) IBOutlet UILabel *labelInitials;

@property (strong, nonatomic) IBOutlet UITableViewCell *cellFirstname;
@property (strong, nonatomic) IBOutlet UITableViewCell *cellLastname;
@property (strong, nonatomic) IBOutlet UITableViewCell *cellCountry;
@property (strong, nonatomic) IBOutlet UITableViewCell *cellLocation;
@property (strong, nonatomic) IBOutlet UITableViewCell *cellTask;
@property (strong, nonatomic) IBOutlet UITableViewCell *cellStatus;

@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *fieldFirstname;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *fieldLastname;

@property (strong, nonatomic) IBOutlet UILabel *labelPlaceholder;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *labelCountry;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *fieldStatus;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *fieldLocation;

@end
//-------------------------------------------------------------------------------------------------------------------------------------------------

@implementation EditProfileView

@synthesize viewHeader, imageUser, labelInitials;
@synthesize cellFirstname, cellLastname, cellCountry, cellLocation,cellStatus;
@synthesize fieldFirstname, fieldLastname, fieldStatus;
@synthesize labelPlaceholder, labelCountry, fieldLocation;

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (id)initWith:(BOOL)isOnboard_
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	self = [super init];
	isOnboard = isOnboard_;
	return self;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewDidLoad
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewDidLoad];
	//self.title = @"Edit Profile";
    
    self.title = @"Profile";
    
    NSDictionary *size = [NSDictionary dictionaryWithObjectsAndKeys:[UIFont fontWithName:@"Poppins-Regular" size:17.0],NSFontAttributeName, nil];
    
    self.navigationController.navigationBar.titleTextAttributes = size;

	//---------------------------------------------------------------------------------------------------------------------------------------------
	self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel target:self
																						  action:@selector(actionCancel)];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self
																						   action:@selector(actionDone)];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	UITapGestureRecognizer *gestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissKeyboard)];
	[self.tableView addGestureRecognizer:gestureRecognizer];
	gestureRecognizer.cancelsTouchesInView = NO;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	self.tableView.tableHeaderView = viewHeader;
	//---------------------------------------------------------------------------------------------------------------------------------------------
	imageUser.layer.cornerRadius = imageUser.frame.size.width/2;
	imageUser.layer.masksToBounds = YES;
	//---------------------------------------------------------------------------------------------------------------------------------------------
    
    [self loadUser];
    
    [CommonFunctions AssignFloatingText :fieldFirstname :@"First Name"];
    [CommonFunctions AssignFloatingText :fieldLastname :@"Last Name"];
    [CommonFunctions AssignFloatingText :fieldLocation :@"Postal code"];
	[CommonFunctions AssignFloatingText :fieldStatus :@"Status"];
    [CommonFunctions AssignFloatingText :labelCountry :@"Country"];
}
- (void)viewWillAppear:(BOOL)animated
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    [super viewWillAppear:animated];
    
    //vinay here-
    if(![FUser status] ||[[FUser status] isEqualToString:@""])
    {
        fieldStatus.text = @"Available";
    }else
    {
        fieldStatus.text = [FUser status];
    }
    
}
//-------------------------------------------------------------------------------------------------------------------------------------------------

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewWillDisappear:(BOOL)animated
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewWillDisappear:animated];
	[self dismissKeyboard];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)dismissKeyboard
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[self.view endEditing:YES];
}

#pragma mark - Backend actions

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)loadUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	FUser *user = [FUser currentUser];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	labelInitials.text = [user initials];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[DownloadManager image:user[FUSER_PICTURE] completion:^(NSString *path, NSError *error, BOOL network)
	{
		if (error == nil)
		{
			imageUser.image = [[UIImage alloc] initWithContentsOfFile:path];
			labelInitials.text = nil;
		}
	}];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	fieldFirstname.text = user[FUSER_FIRSTNAME];
	fieldLastname.text = user[FUSER_LASTNAME];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	labelCountry.text = user[FUSER_COUNTRY];
	fieldLocation.text = user[FUSER_LOCATION];
    if([user[FUSER_STATUS] isEqualToString:@""] || user[FUSER_STATUS] == nil || [fieldStatus.text isEqualToString:@""]){
        fieldStatus.text = @"Available";
    }
    else{
        fieldStatus.text = user[FUSER_STATUS];
    }
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self updateViewDetails];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)saveUser
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    [ProgressHUD show:nil Interaction:NO];
    
	FUser *user = [FUser currentUser];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	NSString *fullname = [NSString stringWithFormat:@"%@ %@", fieldFirstname.text, fieldLastname.text];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	user[FUSER_FULLNAME] = fullname;
	user[FUSER_FIRSTNAME] = fieldFirstname.text;
	user[FUSER_LASTNAME] = fieldLastname.text;
	user[FUSER_COUNTRY] = labelCountry.text;
	user[FUSER_LOCATION] = fieldLocation.text;
    @try{
        user[FUSER_STATUS] = fieldStatus.text;
    }
    @catch(NSException *ex)
    {
    
    }
        //---------------------------------------------------------------------------------------------------------------------------------------------
	[user saveInBackground:^(NSError *error)
	{
		if (error != nil) [ProgressHUD showError:@"Network error."];
        
        NSData *picdata = UIImageJPEGRepresentation(imageUser.image, 0.8);
        
        [[RegisterAPI sharedRegisterAPI] makeUserUpdateRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :fieldFirstname.text: fieldLastname.text:@"":picdata  completion:^(NSString *result, NSError *err) {
            
            //rajat here-
            [[NSUserDefaults standardUserDefaults] setObject:fieldFirstname.text forKey:@"userFName"];
            [[NSUserDefaults standardUserDefaults] setObject:fieldLastname.text forKey:@"userLName"];
            NSLog(@"%@", result);
            
            //vinay here-
            [ProgressHUD dismiss];
            [self dismissViewControllerAnimated:YES completion:nil];
            
        }];
        
        
	}];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)saveUserPictures:(NSDictionary *)links
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	FUser *user = [FUser currentUser];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	user[FUSER_PICTURE] = links[@"linkPicture"];
	user[FUSER_THUMBNAIL] = links[@"linkThumbnail"];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[user saveInBackground:^(NSError *error)
	{
        if (error != nil) {[ProgressHUD showError:@"Network error."];}
        
        NSData *picdata = UIImageJPEGRepresentation(imageUser.image, 0.8);
        
        [[RegisterAPI sharedRegisterAPI] makeUserUpdateRequest:[[NSUserDefaults standardUserDefaults] objectForKey:@"userID"] :fieldFirstname.text :fieldLastname.text :@"":picdata  completion:^(NSString *result, NSError *err) {
            if (!err && result)
            {
                
                SBJsonParser *jsonParser=[[SBJsonParser alloc] init];
                
                NSMutableDictionary *dic=[jsonParser objectWithString:result error:nil];
                
                NSLog(@"%@", result);
                
                if (dic)
                {
                    
                }
            }
            
            
        }];

	}];
}

#pragma mark - User actions

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionCancel
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    if (![fieldFirstname.text isEqualToString:@""] && ![fieldLastname.text isEqualToString:@""])
    {
        NSLog(@"Action Cancel");
        if (isOnboard) LogoutUser(DEL_ACCOUNT_ALL);
        [self dismissViewControllerAnimated:YES completion:nil];
    }

}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionDone
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if ([fieldFirstname.text length] == 0)	{	[ProgressHUD showError:@"Firstname must be set."];	return; }
	if ([fieldLastname.text length] == 0)	{	[ProgressHUD showError:@"Lastname must be set."];	return; }
//    if ([labelCountry.text length] == 0)    {    [ProgressHUD showError:@"Country must be set."];    return; }
	//if ([fieldLocation.text length] == 0)	{	[ProgressHUD showError:@"Location must be set."];	return; }
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[self saveUser];
	//[self dismissViewControllerAnimated:YES completion:nil];
    
    
}

#define ACCEPTABLE_CHARACTERS @" ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string  {
    
    if (textField==fieldFirstname||textField==fieldLastname)
    {
        NSCharacterSet *cs = [[NSCharacterSet characterSetWithCharactersInString:ACCEPTABLE_CHARACTERS] invertedSet];
        
        NSString *filtered = [[string componentsSeparatedByCharactersInSet:cs] componentsJoinedByString:@""];
        
        return [string isEqualToString:filtered];
    }

    return YES;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (IBAction)actionPhoto:(id)sender
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:nil preferredStyle:UIAlertControllerStyleActionSheet];

	UIAlertAction *action1 = [UIAlertAction actionWithTitle:@"Open camera" style:UIAlertActionStyleDefault
													handler:^(UIAlertAction *action) { PresentPhotoCamera(self, YES); }];
	UIAlertAction *action2 = [UIAlertAction actionWithTitle:@"Photo library" style:UIAlertActionStyleDefault
													handler:^(UIAlertAction *action) { PresentPhotoLibrary(self, YES); }];
	UIAlertAction *action3 = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil];

	[alert addAction:action1]; [alert addAction:action2]; [alert addAction:action3];
	[self presentViewController:alert animated:YES completion:nil];
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)actionCountries
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	CountriesView *countriesView = [[CountriesView alloc] init];
	countriesView.delegate = self;
	NavigationController *navController = [[NavigationController alloc] initWithRootViewController:countriesView];
	[self presentViewController:navController animated:YES completion:nil];
}

#pragma mark - UIImagePickerControllerDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    [ProgressHUD show:nil Interaction:NO];;
    
    
	UIImage *image = info[UIImagePickerControllerEditedImage];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	UIImage *imagePicture = [Image square:image size:140];
	UIImage *imageThumbnail = [Image square:image size:60];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	NSData *dataPicture = UIImageJPEGRepresentation(imagePicture, 0.6);
	NSData *dataThumbnail = UIImageJPEGRepresentation(imageThumbnail, 0.6);
	//---------------------------------------------------------------------------------------------------------------------------------------------
	FIRStorage *storage = [FIRStorage storage];
	FIRStorageReference *reference1 = [[storage referenceForURL:FIREBASE_STORAGE] child:Filename(@"profile_picture", @"jpg")];
	FIRStorageReference *reference2 = [[storage referenceForURL:FIREBASE_STORAGE] child:Filename(@"profile_thumbnail", @"jpg")];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[reference1 putData:dataPicture metadata:nil completion:^(FIRStorageMetadata *metadata1, NSError *error)
	{
		if (error == nil)
		{
			[reference2 putData:dataThumbnail metadata:nil completion:^(FIRStorageMetadata *metadata2, NSError *error)
			{
				if (error == nil)
				{
					labelInitials.text = nil;
					imageUser.image = imagePicture;
					NSString *linkPicture = metadata1.downloadURL.absoluteString;
					NSString *linkThumbnail = metadata2.downloadURL.absoluteString;
					[self saveUserPictures:@{@"linkPicture":linkPicture, @"linkThumbnail":linkThumbnail}];
                    
                     [ProgressHUD dismiss];
				}
				else [ProgressHUD showError:@"Network error."];
			}];
		}
		else [ProgressHUD showError:@"Network error."];
	}];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	[picker dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark - CountriesDelegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)didSelectCountry:(NSString *)country CountryCode:(NSString *)countryCode
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	labelCountry.text = country;
	[fieldLocation becomeFirstResponder];
	[self updateViewDetails];
}

#pragma mark - Table view data source

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return 1;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return 3;
}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if ((indexPath.section == 0) && (indexPath.row == 0)) return cellFirstname;
	if ((indexPath.section == 0) && (indexPath.row == 1)) return cellLastname;
//    if ((indexPath.section == 0) && (indexPath.row == 2)) return cellCountry;
//    if ((indexPath.section == 0) && (indexPath.row == 3)) return cellLocation;
    if ((indexPath.section == 0) && (indexPath.row == 2)) return cellStatus;
	return nil;
}

#pragma mark - Table view delegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[tableView deselectRowAtIndexPath:indexPath animated:YES];
	//---------------------------------------------------------------------------------------------------------------------------------------------
	//if ((indexPath.section == 0) && (indexPath.row == 2)) [self actionCountries];
   if ((indexPath.section == 0) && (indexPath.row == 2)) [self actionStatus];
   
        
}

#pragma mark - UITextField delegate

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (BOOL)textFieldShouldReturn:(UITextField *)textField
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	if (textField == fieldFirstname)	[fieldLastname becomeFirstResponder];
	if (textField == fieldLastname)
        //vinay here-
        //[self actionCountries];
        [fieldLastname resignFirstResponder];
	if (textField == fieldLocation)		[self actionDone];
	return YES;
}

#pragma mark - Helper methods

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)updateViewDetails
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	labelPlaceholder.hidden = (labelCountry.text != nil);
}
- (void)actionStatus
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
    StatusView *statusView = [[StatusView alloc] init];
    statusView.hidesBottomBarWhenPushed = YES;
    [self.navigationController pushViewController:statusView animated:YES];
}

@end

