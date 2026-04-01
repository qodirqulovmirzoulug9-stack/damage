#import <UIKit/UIKit.h>
#import <substrate.h>
#import <mach-o/dyld.h> // Bu qator xatolikni tuzatadi

// 4.3.0 uchun uron funksiyasi
float (*old_GetDamage)(void *instance);
float get_Damage(void *instance) {
    if (instance != NULL) {
        // Uronni 2.5 barobar oshirish
        return 250.0f; 
    }
    return old_GetDamage(instance);
}

%ctor {
    // 4.3.0 versiya uchun aniq offsetni topib shu yerga yozing
    unsigned long long damageAddr = 0x104C12345; 
    
    // O'yinning asosiy xotira manzilini (ASLR) hisobga olgan holda hook qilish
    intptr_t aslr_slide = _dyld_get_image_vmaddr_slide(0);
    uintptr_t finalAddr = (uintptr_t)aslr_slide + damageAddr;

    MSHookFunction((void *)finalAddr, 
                   (void *)get_Damage, 
                   (void **)&old_GetDamage);
}
