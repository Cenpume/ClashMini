#import <Foundation/Foundation.h>
@interface CMLogStore : NSObject
+ (CMLogStore *)sharedStore;
- (void)append:(NSString *)message;
- (NSArray *)entries;
- (void)clear;
@end
