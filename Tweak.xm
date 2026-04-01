#import <UIKit/UIKit.h>
#import <substrate.h>

// 4.3.0 uchun uron funksiyasi (Haqiqiy offsetni IDA orqali topish kerak)
float (*old_GetDamage)(void *instance);
float get_Damage(void *instance) {
    if (instance != NULL) {
        // Uronni 2.5 barobar oshirish (Haddan ortig'i tez ban beradi)
        return 250.0f; 
    }
    return old_GetDamage(instance);
}

%ctor {
    // 0x104C12345 - bu yerga 4.3.0 versiyadagi aniq offsetni yozish shart
    unsigned long long damageAddr = 0x104C12345; 
    
    MSHookFunction((void *)((unsigned long long)_dyld_get_image_header(0) + damageAddr), 
                   (void *)get_Damage, 
                   (void **)&old_GetDamage);
}
