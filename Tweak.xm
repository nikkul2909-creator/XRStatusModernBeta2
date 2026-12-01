#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static NSString *const PrefsPath = @"/var/mobile/Library/Preferences/com.xrstatusmodern.beta.plist";
static NSString *const ReloadName = @"com.xrstatusmodern.beta/reload";
static BOOL enabled = NO; // opt-in: safer initial state
static CGFloat leftShift = 16.0;
static CGFloat rightShift = -16.0;

static void ReadPrefs(void) {
    NSDictionary *p = [NSDictionary dictionaryWithContentsOfFile:PrefsPath] ?: @{};
    enabled = [p[@"Enabled"] boolValue];
    leftShift = p[@"LeftShift"] ? [p[@"LeftShift"] floatValue] : 16.0;
    rightShift = p[@"RightShift"] ? [p[@"RightShift"] floatValue] : -16.0;
}
static BOOL IsCandidateStatusBarView(UIView *view) {
    NSString *cn = NSStringFromClass([view class]);
    // Narrow name-based heuristic only; private class names vary between iOS releases.
    return ([cn containsString:@"StatusBar"] || [cn containsString:@"statusBar"])
        && view.subviews.count >= 2;
}
static void ApplyPositioning(UIView *view) {
    if (!enabled || !IsCandidateStatusBarView(view)) return;
    CGFloat center = CGRectGetMidX(view.bounds);
    for (UIView *child in view.subviews) {
        CGFloat childCenter = CGRectGetMidX(child.frame);
        // Do not change size; translation only. A heuristic for left/right group.
        CGFloat dx = (childCenter < center) ? leftShift : rightShift;
        child.transform = CGAffineTransformMakeTranslation(dx, 0);
    }
}
%hook UIView
- (void)layoutSubviews {
    %orig;
    if (enabled && IsCandidateStatusBarView(self)) ApplyPositioning(self);
}
%end

static void ReloadPrefsCallback(CFNotificationCenterRef center, void *observer, CFStringRef name, const void *object, CFDictionaryRef userInfo) {
    ReadPrefs();
}
%ctor {
    ReadPrefs();
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL,
        ReloadPrefsCallback, (__bridge CFStringRef)ReloadName, NULL,
        CFNotificationSuspensionBehaviorDeliverImmediately);
}
