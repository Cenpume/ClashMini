#import "CMConfigViewController.h"
#import "CMLogStore.h"

@implementation CMConfigViewController {
    UITextView *_editor;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Config";
    self.navigationItem.rightBarButtonItem = [[[UIBarButtonItem alloc]
        initWithTitle:@"Save" style:UIBarButtonItemStyleDone target:self action:@selector(saveConfig)] autorelease];

    _editor = [[UITextView alloc] initWithFrame:self.view.bounds];
    _editor.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _editor.font = [UIFont systemFontOfSize:14.0];
    _editor.text = @"# Clash Mini config scaffold\n# Add validated proxy entries in a later version.\n";
    [self.view addSubview:_editor];
}
- (void)saveConfig {
    NSString *path = [NSHomeDirectory() stringByAppendingPathComponent:@"Documents/config.yaml"];
    NSError *error = nil;
    BOOL ok = [_editor.text writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:&error];
    [[CMLogStore sharedStore] append:(ok ? @"Config saved." : [NSString stringWithFormat:@"Config save failed: %@", error])];
    [self showMessage:(ok ? @"Configuration saved locally." : @"Could not save configuration.")];
}
- (void)dealloc {
    [_editor release];
    [super dealloc];
}
@end
