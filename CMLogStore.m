#import "CMLogStore.h"

@implementation CMLogStore {
    NSMutableArray *_entries;
}
+ (CMLogStore *)sharedStore {
    static CMLogStore *store = nil;
    @synchronized(self) {
        if (!store) store = [[CMLogStore alloc] init];
    }
    return store;
}
- (id)init {
    self = [super init];
    if (self) _entries = [[NSMutableArray alloc] init];
    return self;
}
- (void)append:(NSString *)message {
    @synchronized(self) {
        NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
        [formatter setDateFormat:@"HH:mm:ss"];
        NSString *line = [NSString stringWithFormat:@"%@  %@", [formatter stringFromDate:[NSDate date]], message];
        [_entries addObject:line];
        while ([_entries count] > 200) [_entries removeObjectAtIndex:0];
    }
}
- (NSArray *)entries {
    @synchronized(self) { return [NSArray arrayWithArray:_entries]; }
}
- (void)clear {
    @synchronized(self) { [_entries removeAllObjects]; }
}
- (void)dealloc {
    [_entries release];
    [super dealloc];
}
@end
