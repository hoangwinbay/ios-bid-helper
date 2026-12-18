#import <Foundation/Foundation.h>
#import <objc/runtime.h>

@implementation NSBundle (CompatHelper)

+ (void)load {
    Method orig = class_getInstanceMethod(self, @selector(bundleIdentifier));
    Method alt = class_getInstanceMethod(self, @selector(compat_bundleIdentifier));
    if (orig && alt) {
        method_exchangeImplementations(orig, alt);
    }
}

- (NSString *)compat_bundleIdentifier {
    if (self == [NSBundle mainBundle]) {
        return @"com.riotgames.league.teamfighttacticsvn";
    }
    return [self compat_bundleIdentifier];
}

@end
