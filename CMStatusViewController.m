#import "CMStatusViewController.h"
#import "CMCoreManager.h"

@implementation CMStatusViewController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Status";
    UILabel *label = [[[UILabel alloc] initWithFrame:CGRectInset(self.view.bounds, 20, 30)] autorelease];
    label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    label.numberOfLines = 0;
    label.textAlignment = UITextAlignmentCenter;
    label.text = @"Core: stopped\nLocal listener: not started\nTraffic counters: unavailable\n\nThe core is an interface stub in this build.";
    [self.view addSubview:label];
}
@end
