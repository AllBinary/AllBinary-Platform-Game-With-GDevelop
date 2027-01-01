// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSkeletalSprite.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


    
    
GDSkeletalSprite* GDSkeletalSprite_EMPTY;
static HashMap* GDSkeletalSprite_FACTORIES;
JAVA_REFS_OF(GDSkeletalSprite, nullptr, JAVA_FIELD_OFFSET(GDSkeletalSprite, fractionalMillis), JAVA_FIELD_OFFSET(GDSkeletalSprite, horizontalAnchor), JAVA_FIELD_OFFSET(GDSkeletalSprite, verticalAnchor), -1);









static void GDSkeletalSprite_staticInitBody(void) {
    J_S(J_SET(GDSkeletalSprite_EMPTY, J_X(GDSkeletalSprite_new())));
    J_S(J_SET(GDSkeletalSprite_FACTORIES, J_X(HashMap_new())));
}

void GDSkeletalSprite_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSkeletalSprite", GDSkeletalSprite_staticInitBody);
}

void GDSkeletalSprite_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSkeletalSprite", nullptr);
    java_register_class_name("GDSkeletalSprite", "org.allbinary.game.layer.GDSkeletalSprite");
    java_register_method("GDSkeletalSprite", "<new>", (void*) GDSkeletalSprite_new);
    java_register_method("GDSkeletalSprite", "offsetX", (void*) GDSkeletalSprite_offsetX);
    java_register_method("GDSkeletalSprite", "offsetX(int|)", (void*) GDSkeletalSprite_offsetX);
    java_register_method("GDSkeletalSprite", "offsetX@2", (void*) GDSkeletalSprite_offsetX);
    java_register_method("GDSkeletalSprite", "offsetY", (void*) GDSkeletalSprite_offsetY);
    java_register_method("GDSkeletalSprite", "offsetY(int|)", (void*) GDSkeletalSprite_offsetY);
    java_register_method("GDSkeletalSprite", "offsetY@2", (void*) GDSkeletalSprite_offsetY);
    java_register_method("GDSkeletalSprite", "scaledMillis", (void*) GDSkeletalSprite_scaledMillis);
    java_register_method("GDSkeletalSprite", "scaledMillis(long|float|)", (void*) GDSkeletalSprite_scaledMillis);
    java_register_method("GDSkeletalSprite", "scaledMillis@3", (void*) GDSkeletalSprite_scaledMillis);
    java_register_method("GDSkeletalSprite", "setMixDuration", (void*) GDSkeletalSprite_setMixDuration);
    java_register_method("GDSkeletalSprite", "setMixDuration(float|)", (void*) GDSkeletalSprite_setMixDuration);
    java_register_method("GDSkeletalSprite", "setMixDuration@2", (void*) GDSkeletalSprite_setMixDuration);
    java_register_method("GDSkeletalSprite", "advance", (void*) GDSkeletalSprite_advance);
    java_register_method("GDSkeletalSprite", "advance(String|long|)", (void*) GDSkeletalSprite_advance);
    java_register_method("GDSkeletalSprite", "advance@3", (void*) GDSkeletalSprite_advance);
    registered = true;
}

static void GDSkeletalSprite_initFields(GDSkeletalSprite* this) {
    
    
    
}

void GDSkeletalSprite_init(GDSkeletalSprite* this) {
    GDSkeletalSprite_register();
    GDSkeletalSprite_staticInit();
    GDSkeletalSprite_initFields(this);
}

GDSkeletalSprite* GDSkeletalSprite_new(void) {
    GDSkeletalSprite* this = JAVA_NEW(GDSkeletalSprite);
    GDSkeletalSprite_init(this);
    return this;
}


int32_t GDSkeletalSprite_offsetX(GDSkeletalSprite* this, int32_t width) {
        return J_X(J_X(JAVA_ROUND(J_X(((float) width) * J_F(this->horizontalAnchor)))));
}


int32_t GDSkeletalSprite_offsetY(GDSkeletalSprite* this, int32_t height) {
        return J_X(J_X(JAVA_ROUND(J_X(((float) height) * J_F(this->verticalAnchor)))));
}


int64_t GDSkeletalSprite_scaledMillis(GDSkeletalSprite* this, int64_t elapsed, float speed) {
        if (elapsed <= 0LL || speed == 0.0f) {
            return 0LL;
        }
        double scaled = J_X(J_X(J_F(this->fractionalMillis) + J_X(elapsed * J_X(JAVA_ABS(((double) speed))))));
        int64_t whole = J_X(J_X(java_double_to_int64(scaled)));
        J_S(J_SET(this->fractionalMillis, scaled - ((double) whole)));
        return whole;
}


void GDSkeletalSprite_registerMethod(const char* key, GDSkeletalSprite_Factory* factory) {
    GDSkeletalSprite_staticInit();
        J_S(HashMap_put(J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_FACTORIES), key, factory));
}


// throws Exception
void GDSkeletalSprite_update(GDGameLayer* layer, const char* key, int64_t millis) {
    GDSkeletalSprite_staticInit();
        if (J_X(J_F(layer->skeleton) == J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_EMPTY))) {
            J_VAR(GDSkeletalSprite_Factory*, factory, J_X(HashMap_get(J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_FACTORIES), key)));
            if (factory == nullptr) {
                java_throw(J_X(java_exception_new("IllegalStateException", J_X(java_concat("Missing skeletal sprite factory ", key)))));
            }
            int32_t width = J_X(J_L(J_F(layer->gdObject)->width));
            int32_t height = J_X(J_L(J_F(layer->gdObject)->height));
            if (width <= 0 || height <= 0) {
                return;
            }
            J_S(J_SET(layer->skeleton, J_X(({ void* c23_receiver = (void*) (factory); ((typeof(&GDSkeletalSprite_Factory_create)) java_virtual_method(c23_receiver, "create", "create(int|int|)", (void*) &GDSkeletalSprite_Factory_create))(c23_receiver, width, height); }))));
        }
        J_VAR(const char*, clip, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(c23_receiver, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(c23_receiver, J_L(J_F(layer->gdObject)->animation)); })));
        J_S(({ void* c23_receiver = (void*) (J_F(layer->skeleton)); ((typeof(&GDSkeletalSprite_setMixDuration)) java_virtual_method(c23_receiver, "setMixDuration", "setMixDuration(float|)", (void*) &GDSkeletalSprite_setMixDuration))(c23_receiver, J_L(J_F(layer->gdObject)->animationMixingDuration)); }));
        J_VAR(int32_t*, pixels, J_X(({ auto jo1 = J_X(J_F(layer->skeleton)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDSkeletalSprite_advance)) java_virtual_method(c23_receiver, "advance", "advance(String|long|)", (void*) &GDSkeletalSprite_advance))(c23_receiver, clip, J_X((J_F(layer->animationPaused) ? 0 : J_X(GDSkeletalSprite_scaledMillis(JAVA_RECEIVER(J_F(layer->skeleton)), millis, J_L(J_F(layer->gdObject)->timeScale)))))); }); })));
        if (J_X(J_X(java_array_length(pixels)) != 0)) {
            if (J_X(J_X(java_array_length(J_F(layer->worldImage))) == 0)) {
                J_VAR(Image*, first, J_X(Image_createRGBImage(pixels, J_L(J_F(layer->gdObject)->width), J_L(J_F(layer->gdObject)->height), true)));
                J_S(J_SET(layer->worldImage, J_X(((GDWorldImage**) JAVA_ARRAY_FROM(GDWorldImage*, 1, (GDWorldImage*[]){ J_X(GDWorldImage_new1(first)) })))));
            }
            J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(layer->worldImage), 0))), setFrame, pixels));
        }
}


void GDSkeletalSprite_setMixDuration(GDSkeletalSprite* this, float seconds) {
}


// throws Exception
int32_t* GDSkeletalSprite_advance(GDSkeletalSprite* this, const char* clip, int64_t millis) {
        return J_X(J_X(JAVA_ARRAY_NEW(int32_t, 0)));
}


JAVA_REFS_OF(GDSkeletalSprite_Factory, nullptr, -1);

    

static void GDSkeletalSprite_Factory_staticInitBody(void) {
}

void GDSkeletalSprite_Factory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSkeletalSprite$Factory", GDSkeletalSprite_Factory_staticInitBody);
}

void GDSkeletalSprite_Factory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSkeletalSprite_Factory", nullptr);
    java_register_class_name("GDSkeletalSprite_Factory", "org.allbinary.game.layer.GDSkeletalSprite$Factory");
    java_register_method("GDSkeletalSprite_Factory", "<new>", (void*) GDSkeletalSprite_Factory_new);
    java_register_method("GDSkeletalSprite_Factory", "create", (void*) GDSkeletalSprite_Factory_create);
    java_register_method("GDSkeletalSprite_Factory", "create(int|int|)", (void*) GDSkeletalSprite_Factory_create);
    java_register_method("GDSkeletalSprite_Factory", "create@3", (void*) GDSkeletalSprite_Factory_create);
    registered = true;
}

void GDSkeletalSprite_Factory_init(GDSkeletalSprite_Factory* this) {
    GDSkeletalSprite_Factory_register();
    GDSkeletalSprite_Factory_staticInit();
}

GDSkeletalSprite_Factory* GDSkeletalSprite_Factory_new(void) {
    GDSkeletalSprite_Factory* this = JAVA_NEW(GDSkeletalSprite_Factory);
    GDSkeletalSprite_Factory_init(this);
    return this;
}
    

    // throws Exception
    GDSkeletalSprite* GDSkeletalSprite_Factory_create(GDSkeletalSprite_Factory* this, int32_t width, int32_t height) {
            return J_X(J_LS(GDSkeletalSprite_staticInit(), GDSkeletalSprite_EMPTY));
    }


JAVA_REFS_OF(GDSkeletalSprite_Texture, nullptr, JAVA_FIELD_OFFSET(GDSkeletalSprite_Texture, width), JAVA_FIELD_OFFSET(GDSkeletalSprite_Texture, height), JAVA_FIELD_OFFSET(GDSkeletalSprite_Texture, pixels), -1);

    

static void GDSkeletalSprite_Texture_staticInitBody(void) {
}

void GDSkeletalSprite_Texture_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSkeletalSprite$Texture", GDSkeletalSprite_Texture_staticInitBody);
}

void GDSkeletalSprite_Texture_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSkeletalSprite_Texture", nullptr);
    java_register_class_name("GDSkeletalSprite_Texture", "org.allbinary.game.layer.GDSkeletalSprite$Texture");
    registered = true;
}

static void GDSkeletalSprite_Texture_initFields(GDSkeletalSprite_Texture* this) {
        
        
        
}
    

    void GDSkeletalSprite_Texture_init(GDSkeletalSprite_Texture* this, const char* asset) {
    GDSkeletalSprite_Texture_register();
    GDSkeletalSprite_Texture_staticInit();
        GDSkeletalSprite_Texture_initFields(this);
            J_VAR(Image*, source, J_X(GDWorldImage_load(asset)));
            J_S(J_SET(this->width, J_X(({ void* c23_receiver = (void*) (source); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
            J_S(J_SET(this->height, J_X(({ void* c23_receiver = (void*) (source); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))));
            J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
            J_S(({ void* c23_receiver = (void*) (source); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, J_F(this->pixels), 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
    }

    GDSkeletalSprite_Texture* GDSkeletalSprite_Texture_new(const char* asset) {
        GDSkeletalSprite_Texture* this = JAVA_NEW(GDSkeletalSprite_Texture);
        GDSkeletalSprite_Texture_init(this, asset);
        return this;
    }

