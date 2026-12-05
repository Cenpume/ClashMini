#import "CMRootTabBarController.h"
#import "CMNodesViewController.h"
#import "CMConfigViewController.h"
#import "CMStatusViewController.h"
#import "CMSettingsViewController.h"
#import "CMLogsViewController.h"

@implementation CMRootTabBarController
- (id)init {
    self = [super init];
    if (self) {
        UIViewController *nodes = [[[CMNodesViewController alloc] init] autorelease];
        UIViewController *config = [[[CMConfigViewController alloc] init] autorelease];
        UIViewController *status = [[[CMStatusViewController alloc] init] autorelease];
        UIViewController *settings = [[[CMSettingsViewController alloc] init] autorelease];
        UIViewController *logs = [[[CMLogsViewController alloc] init] autorelease];

        nodes.title = @"Nodes";
        config.title = @"Config";
        status.title = @"Status";
        settings.title = @"Settings";
        logs.title = @"Logs";

        self.viewControllers = [NSArray arrayWithObjects:
            [self navigationFor:nodes],
            [self navigationFor:config],
            [self navigationFor:status],
            [self navigationFor:settings],
            [self navigationFor:logs], nil];
    }
    return self;
}

- (UINavigationController *)navigationFor:(UIViewController *)controller {
    return [[[UINavigationController alloc] initWithRootViewController:controller] autorelease];
}
@end
