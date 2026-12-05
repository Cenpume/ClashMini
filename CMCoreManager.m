#import "CMCoreManager.h"
#import "CMLogStore.h"

/*
 * Deliberate boundary only.
 * This class does NOT yet open a listener or forward traffic.
 * Protocol adapters must be implemented and audited separately.
 */
@implementation CMCoreManager {
    BOOL _running;
}
+ (CMCoreManager *)sharedManager {
    static CMCoreManager *manager = nil;
    @synchronized(self) {
        if (!manager) manager = [[CMCoreManager alloc] init];
    }
    return manager;
}
- (BOOL)isRunning { return _running; }
- (void)start {
    [[CMLogStore sharedStore] append:@"Core start requested; no proxy backend is linked yet."];
}
- (void)stop {
    _running = NO;
    [[CMLogStore sharedStore] append:@"Core stopped."];
}
@end
