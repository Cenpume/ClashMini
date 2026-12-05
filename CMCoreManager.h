#import <Foundation/Foundation.h>

typedef enum {
    CMProxyProtocolHTTP = 0,
    CMProxyProtocolSOCKS5,
    CMProxyProtocolShadowsocks,
    CMProxyProtocolOther
} CMProxyProtocol;

@protocol CMProxyAdapter <NSObject>
- (NSString *)protocolName;
- (BOOL)validateConfiguration:(NSDictionary *)configuration error:(NSError **)error;
@end

@interface CMCoreManager : NSObject
+ (CMCoreManager *)sharedManager;
- (BOOL)isRunning;
- (void)start;
- (void)stop;
@end
