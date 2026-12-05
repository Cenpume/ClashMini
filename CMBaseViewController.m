#import "CMBaseViewController.h"
@implementation CMBaseViewController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor groupTableViewBackgroundColor];
}
- (void)showMessage:(NSString *)message {
    UIAlertView *alert = [[[UIAlertView alloc] initWithTitle:@"Clash Mini"
        message:message delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil] autorelease];
    [alert show];
}
@end
