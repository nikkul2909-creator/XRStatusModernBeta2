#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
@interface XRSMRootListController : PSListController @end
@implementation XRSMRootListController
- (NSArray *)specifiers {
 if (!_specifiers) _specifiers = [self loadSpecifiersFromPlistName:@"Root" bundle:[NSBundle bundleForClass:self.class]];
 return _specifiers;
}
- (void)setPreferenceValue:(id)value forSpecifier:(PSSpecifier *)specifier {
 NSMutableDictionary *prefs = [NSMutableDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/com.xrstatusmodern.beta.plist"] ?: [NSMutableDictionary new];
 NSString *key = specifier.properties[@"key"];
 if (key) prefs[key] = value;
 [prefs writeToFile:@"/var/mobile/Library/Preferences/com.xrstatusmodern.beta.plist" atomically:YES];
 CFNotificationCenterPostNotification(CFNotificationCenterGetDarwinNotifyCenter(), CFSTR("com.xrstatusmodern.beta/reload"), NULL, NULL, YES);
 [super setPreferenceValue:value forSpecifier:specifier];
}
@end
