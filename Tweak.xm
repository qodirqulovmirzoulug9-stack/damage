#import <UIKit/UIKit.h>
#import <substrate.h>
#import <mach-o/dyld.h>

// Uron funksiyasi
float (*old_GetDamage)(void *instance);
float get_Damage(void *instance) {
    if (instance != NULL) {
        return 450.0f; // Kuchaytirilgan uron
    }
    return old_GetDamage(instance);
}

%ctor {
    // 4.3.0.20967 uchun offset
    unsigned long long damageOffset = 0x109F2B3C8; 

    intptr_t slide = _dyld_get_image_vmaddr_slide(0);
    uintptr_t targetAddr = (uintptr_t)slide + damageOffset;

    // Hook qilishga urinish
    if (targetAddr > 0x100000000) {
        MSHookFunction((void *)targetAddr, (void *)get_Damage, (void **)&old_GetDamage);
        
        // O'yin ochilganda 5 soniyadan keyin "weak" yozuvini chiqarish
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Status" 
                                        message:@"weak" 
                                        preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            
            // Xabarni ekranda ko'rsatish
            id rootVC = [[[[UIApplication sharedApplication] delegate] window] rootViewController];
            if (rootVC) {
                [rootVC presentViewController:alert animated:YES completion:nil];
            }
        });
    }
}
