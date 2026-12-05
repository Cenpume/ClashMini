#import "AppDelegate.h"
#import "CMRootTabBarController.h"
#import "CMLogStore.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    [[CMLogStore sharedStore] append:@"Clash Mini launched (UI scaffold)."];

    self.window = [[[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]] autorelease];
    CMRootTabBarController *tabs = [[[CMRootTabBarController alloc] init] autorelease];
    self.window.rootViewController = tabs;
    [self.window makeKeyAndVisible];
    return YES;
}

- (void)applicationDidReceiveMemoryWarning:(UIApplication *)application {
    [[CMLogStore sharedStore] append:@"Received memory warning."];
}

- (void)dealloc {
    [_window release];
    [super dealloc];
}
@end
