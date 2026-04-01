#import <UIKit/UIKit.h>
#import <substrate.h>
#import <mach-o/dyld.h>

%ctor {
    // Offsetni vaqtincha o'chirib qo'yamiz (crash bermasligi uchun)
    // Faqat dylib o'yinga ulanishini tekshiramiz
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Status" 
                                    message:@"weak" 
                                    preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        
        UIViewController *rootVC = [[[[UIApplication sharedApplication] delegate] window] rootViewController];
        if (rootVC) {
            [rootVC presentViewController:alert animated:YES completion:nil];
        }
    });
}
