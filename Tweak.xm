#import <UIKit/UIKit.h>
#import <substrate.h>
#import <mach-o/dyld.h>

%ctor {
    // O'yin ochilganda 5 soniyadan keyin xabar chiqaradi
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Damage Mod" 
                                    message:@"Mod muvaffaqiyatli yuklandi!" 
                                    preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [[[[UIApplication sharedApplication] keyWindow] rootViewController] presentViewController:alert animated:YES completion:nil];
    });
}
