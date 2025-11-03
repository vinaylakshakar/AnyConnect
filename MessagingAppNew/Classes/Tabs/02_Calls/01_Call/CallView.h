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

#import "utilities.h"
#import "JVFloatLabeledTextField.h"

//-------------------------------------------------------------------------------------------------------------------------------------------------
@interface CallView : UIViewController

//-------------------------------------------------------------------------------------------------------------------------------------------------
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *txtTags;
@property (strong, nonatomic) IBOutlet JVFloatLabeledTextField *txtGroupUser;
@property (strong, nonatomic) IBOutlet UITextView *txtMessage;
@property (strong, nonatomic) IBOutlet UIImageView *imgMessage;
@property (strong, nonatomic) IBOutlet UIButton *btnVideo;
@property (nonatomic, retain) DBMessage *dbmessage;
@property (nonatomic, retain) DBGroup *usergroup;
@property (nonatomic, retain) FObject *group;
@property (nonatomic, retain) JSQMessage *jsqmessage;
@property (nonatomic, retain) NSString *msgtype;
@end

