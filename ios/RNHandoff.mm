#import <RNHandoffSpec/RNHandoffSpec.h>
#import <React/RCTInvalidating.h>
#import <UIKit/UIKit.h>

@interface RNHandoff : NSObject <NativeRNHandoffSpec, RCTInvalidating>
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSUserActivity *> *activities;
@end

@implementation RNHandoff
RCT_EXPORT_MODULE(RNHandoff)

+ (BOOL)requiresMainQueueSetup { return NO; }

- (instancetype)init {
  if ((self = [super init])) _activities = [NSMutableDictionary new];
  return self;
}

- (void)becomeCurrent:(NSString *)activityId type:(NSString *)type title:(NSString *)title userInfoJson:(NSString *)userInfoJson url:(NSString *)url {
  dispatch_async(dispatch_get_main_queue(), ^{
    [self.activities[activityId] invalidate];
    NSUserActivity *activity = [[NSUserActivity alloc] initWithActivityType:type];
    activity.title = title;
    activity.eligibleForHandoff = YES;
    NSData *data = [userInfoJson dataUsingEncoding:NSUTF8StringEncoding];
    id info = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
    if ([info isKindOfClass:[NSDictionary class]]) activity.userInfo = info;
    if (url.length) activity.webpageURL = [NSURL URLWithString:url];
    self.activities[activityId] = activity;
    [activity becomeCurrent];
  });
}

- (void)invalidateActivity:(NSString *)activityId {
  dispatch_async(dispatch_get_main_queue(), ^{
    [self.activities[activityId] invalidate];
    [self.activities removeObjectForKey:activityId];
  });
}

- (void)invalidate {
  dispatch_async(dispatch_get_main_queue(), ^{
    for (NSUserActivity *activity in self.activities.allValues) [activity invalidate];
    [self.activities removeAllObjects];
  });
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:(const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeRNHandoffSpecJSI>(params);
}
@end
