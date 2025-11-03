//
// Copyright (c) 2016 Related Code - http://relatedcode.com
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
// THE SOFTWARE.

#import "NavigationController.h"

@implementation NavigationController

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (void)viewDidLoad
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	[super viewDidLoad];
	//---------------------------------------------------------------------------------------------------------------------------------------------
    
//    self.navigationBar.translucent = NO;
//    self.navigationBar.barTintColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:245/255.0 alpha:1.0];
//	//self.navigationBar.tintColor = [UIColor colorWithRed:62/255.0 green:63/255.0 blue:64/255.0 alpha:1.0];
//	self.navigationBar.titleTextAttributes = @{NSForegroundColorAttributeName:[UIColor colorWithRed:62/255.0 green:63/255.0 blue:64/255.0 alpha:1.0]};
//    
    [self.navigationBar setBackgroundImage:[[UIImage alloc] init]
                                      forBarPosition:UIBarPositionAny
                                          barMetrics:UIBarMetricsDefault];
    
    [self.navigationBar setShadowImage:[[UIImage alloc] init]];
    
    [self.navigationBar setBarTintColor:[CommonFunctions colorWithHexString:@"F4F5F5"]];
    
    [self.navigationBar setTranslucent:NO];

}

//-------------------------------------------------------------------------------------------------------------------------------------------------
- (UIStatusBarStyle)preferredStatusBarStyle
//-------------------------------------------------------------------------------------------------------------------------------------------------
{
	return UIStatusBarStyleDefault;
}

@end

