// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDButtonEffect.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


GDButtonEffect* GDButtonEffect_EMPTY;
JAVA_REFS_OF(GDButtonEffect, nullptr, JAVA_FIELD_OFFSET(GDButtonEffect, mode), JAVA_FIELD_OFFSET(GDButtonEffect, state), JAVA_FIELD_OFFSET(GDButtonEffect, target), JAVA_FIELD_OFFSET(GDButtonEffect, easing), JAVA_FIELD_OFFSET(GDButtonEffect, start), JAVA_FIELD_OFFSET(GDButtonEffect, duration), JAVA_FIELD_OFFSET(GDButtonEffect, from), JAVA_FIELD_OFFSET(GDButtonEffect, to), JAVA_FIELD_OFFSET(GDButtonEffect, value), JAVA_FIELD_OFFSET(GDButtonEffect, color), JAVA_FIELD_OFFSET(GDButtonEffect, fromColor), JAVA_FIELD_OFFSET(GDButtonEffect, toColor), JAVA_FIELD_OFFSET(GDButtonEffect, source), JAVA_FIELD_OFFSET(GDButtonEffect, output), JAVA_FIELD_OFFSET(GDButtonEffect, width), JAVA_FIELD_OFFSET(GDButtonEffect, height), JAVA_FIELD_OFFSET(GDButtonEffect, drawWidth), JAVA_FIELD_OFFSET(GDButtonEffect, drawHeight), JAVA_FIELD_OFFSET(GDButtonEffect, thickness), JAVA_FIELD_OFFSET(GDButtonEffect, edge), JAVA_FIELD_OFFSET(GDButtonEffect, outlined), JAVA_FIELD_OFFSET(GDButtonEffect, outline), -1);







static double GDButtonEffect_ease(GDButtonEffect* this, double t);


static void GDButtonEffect_rasterize(GDButtonEffect* this, GDGameLayer* layer);


static void GDButtonEffect_staticInitBody(void) {
    J_S(J_SET(GDButtonEffect_EMPTY, J_X(GDButtonEffect_new())));
}

void GDButtonEffect_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDButtonEffect", GDButtonEffect_staticInitBody);
}

void GDButtonEffect_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDButtonEffect", nullptr);
    java_register_class_name("GDButtonEffect", "org.allbinary.game.layer.GDButtonEffect");
    java_register_method("GDButtonEffect", "<new>", (void*) GDButtonEffect_new);
    java_register_method("GDButtonEffect", "target", (void*) GDButtonEffect_target);
    java_register_method("GDButtonEffect", "target()", (void*) GDButtonEffect_target);
    java_register_method("GDButtonEffect", "target@1", (void*) GDButtonEffect_target);
    java_register_method("GDButtonEffect", "value", (void*) GDButtonEffect_value);
    java_register_method("GDButtonEffect", "value()", (void*) GDButtonEffect_value);
    java_register_method("GDButtonEffect", "value@1", (void*) GDButtonEffect_value);
    java_register_method("GDButtonEffect", "color", (void*) GDButtonEffect_color);
    java_register_method("GDButtonEffect", "color()", (void*) GDButtonEffect_color);
    java_register_method("GDButtonEffect", "color@1", (void*) GDButtonEffect_color);
    java_register_method("GDButtonEffect", "ease", (void*) GDButtonEffect_ease);
    java_register_method("GDButtonEffect", "ease(double|)", (void*) GDButtonEffect_ease);
    java_register_method("GDButtonEffect", "ease@2", (void*) GDButtonEffect_ease);
    java_register_method("GDButtonEffect", "update", (void*) GDButtonEffect_update);
    java_register_method("GDButtonEffect", "update(GDGameLayer|String|String|long|String|long|)", (void*) GDButtonEffect_update);
    java_register_method("GDButtonEffect", "update@7", (void*) GDButtonEffect_update);
    java_register_method("GDButtonEffect", "rasterize", (void*) GDButtonEffect_rasterize);
    java_register_method("GDButtonEffect", "rasterize(GDGameLayer|)", (void*) GDButtonEffect_rasterize);
    java_register_method("GDButtonEffect", "rasterize@2", (void*) GDButtonEffect_rasterize);
    java_register_method("GDButtonEffect", "paint", (void*) GDButtonEffect_paint);
    java_register_method("GDButtonEffect", "paint(Graphics|int|int|)", (void*) GDButtonEffect_paint);
    java_register_method("GDButtonEffect", "paint@4", (void*) GDButtonEffect_paint);
    registered = true;
}

static void GDButtonEffect_initFields(GDButtonEffect* this) {
    J_S(J_SET(this->mode, ""));
    J_S(J_SET(this->state, ""));
    J_S(J_SET(this->target, ""));
    J_S(J_SET(this->easing, ""));
    
    
    
    
    
    J_S(J_SET(this->color, 0xffffff));
    
    
    J_S(J_SET(this->source, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->output, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    
    
    
    
    J_S(J_SET(this->outline, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDButtonEffect_init(GDButtonEffect* this) {
    GDButtonEffect_register();
    GDButtonEffect_staticInit();
    GDButtonEffect_initFields(this);
}

GDButtonEffect* GDButtonEffect_new(void) {
    GDButtonEffect* this = JAVA_NEW(GDButtonEffect);
    GDButtonEffect_init(this);
    return this;
}


void GDButtonEffect_init4(GDButtonEffect* this, const char* mode, const char* asset, int32_t thickness, const char* outline) {
    GDButtonEffect_register();
    GDButtonEffect_staticInit();
    GDButtonEffect_initFields(this);
        J_S(J_SET(this->mode, mode));
        J_S(J_SET(this->thickness, thickness));
        if (J_X(!J_X((outline[0] == '\0')))) {
            J_S(J_SET(this->edge, J_X(GDRichText_rgb(outline))));
        }
        if (J_X(J_X(java_string_endsWith(mode, "ButtonAnimationName")) || J_X(java_string_endsWith(mode, "ButtonAngleTween")))) {
            return;
        }
        J_VAR(Image*, image, J_X(GDWorldImage_load(asset)));
        J_S(J_SET(this->width, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->height, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))));
        J_S(J_SET(this->source, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
        J_S(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, J_F(this->source), 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
}

GDButtonEffect* GDButtonEffect_new4(const char* mode, const char* asset, int32_t thickness, const char* outline) {
    GDButtonEffect* this = JAVA_NEW(GDButtonEffect);
    GDButtonEffect_init4(this, mode, asset, thickness, outline);
    return this;
}


const char* GDButtonEffect_target(GDButtonEffect* this) {
        return J_X(J_F(this->target));
}


double GDButtonEffect_value(GDButtonEffect* this) {
        return J_X(J_F(this->value));
}


int32_t GDButtonEffect_color(GDButtonEffect* this) {
        return J_X(J_F(this->color));
}


static double GDButtonEffect_ease(GDButtonEffect* this, double t) {
        if (J_X(java_string_equals("easeOutQuad", J_F(this->easing)))) {
            return t * (2.0 - t);
        }
        if (J_X(java_string_equals("easeInOutQuad", J_F(this->easing)))) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        if (J_X(java_string_equals("easeOutBounce", J_F(this->easing)))) {
            if (t < 1.0 / 2.75) {
                return 7.5625 * t * t;
            }
            double shift = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            double bump = t - shift / 2.75;
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return t;
}


// throws Exception
void GDButtonEffect_update(GDButtonEffect* this, GDGameLayer* layer, const char* next, const char* requested, int64_t now, const char* easing, int64_t millis) {
        bool changed = J_X(J_X(!J_X(java_string_equals(next, J_F(this->state)))));
        if (changed) {
            J_S(J_SET(this->duration, J_X((J_X((J_F(this->state)[0] == '\0')) ? 0 : millis))));
            J_S(J_SET(this->state, next));
            J_S(J_SET(this->start, now));
            J_S(J_SET(this->easing, easing));
            J_S(J_SET(this->target, requested));
            if (J_X(java_string_endsWith(J_F(this->mode), "ButtonAnimationName"))) {
                if (J_X(J_X(!J_X((requested[0] == '\0'))) && J_X(({ auto jo1 = J_X(J_F(layer->gdObject)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDObject_setAnimation)) java_virtual_method(c23_receiver, "setAnimation", "setAnimation(String|)", (void*) &GDObject_setAnimation))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation(String|)", (void*) &GDObject_getAnimation))(c23_receiver, requested); }))); }); })))) {
                    J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
                }
                return;
            }
            if (J_X(java_string_endsWith(J_F(this->mode), "ButtonColorTintTween"))) {
                J_S(J_SET(this->fromColor, J_F(this->color)));
                J_S(J_SET(this->toColor, J_X(GDRichText_rgb(requested))));
            } else if (J_X(!J_X(java_string_endsWith(J_F(this->mode), "ButtonObjectEffects")))) {
                J_S(J_SET(this->from, J_F(this->value)));
                J_S(J_SET(this->to, J_X(java_parse_double(requested))));
            }
        } else if (J_X(J_F(this->duration) == 0LL)) {
            return;
        }
        int64_t elapsed = J_X(J_X(JAVA_MAX(0, J_X(now - J_F(this->start)))));
        if (J_X(elapsed >= J_F(this->duration))) {
            J_S(J_SET(this->duration, 0LL));
        }
        double progress = J_X(J_X((J_X(J_F(this->duration) == 0LL) ? 1 : J_X(GDButtonEffect_ease(this, J_X(((double) elapsed) / ((double) J_F(this->duration))))))));
        J_S(J_SET(this->value, J_X(J_F(this->from) + J_X((J_X(J_F(this->to) - J_F(this->from))) * progress))));
        if (J_X(java_string_endsWith(J_F(this->mode), "ButtonAngleTween"))) {
            J_S(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X((int16_t) JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->value))))), layer); }));
            return;
        }
        if (J_X(java_string_endsWith(J_F(this->mode), "ButtonScaleTween"))) {
            J_S(J_SET(J_F(layer->gdObject)->scaleX, J_X(((float) J_F(this->value)))));
            J_S(J_SET(J_F(layer->gdObject)->scaleY, J_X(((float) J_F(this->value)))));
        }
        if (J_X(java_string_endsWith(J_F(this->mode), "ButtonColorTintTween"))) {
            J_S(J_SET(this->color, 0));
            for (int32_t shift = 0; shift <= 16; shift += 8) {
                int32_t a = J_X(J_X((J_X(java_int32_unsigned_shift(J_F(this->fromColor), (int32_t) (shift)))) & 255));
                int32_t b = J_X(J_X((J_X(java_int32_unsigned_shift(J_F(this->toColor), (int32_t) (shift)))) & 255));
                J_S(this->color |= J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) a) + ((double) (b - a)) * progress)))) << ((shift) & 31)));
            }
        }
        J_S(GDButtonEffect_rasterize(this, layer));
}


static void GDButtonEffect_rasterize(GDButtonEffect* this, GDGameLayer* layer) {
        if (J_X(J_X(java_array_length(J_F(this->source))) == 0)) {
            return;
        }
        bool scale = J_X(J_X(java_string_endsWith(J_F(this->mode), "ButtonScaleTween")));
        J_S(J_SET(this->drawWidth, J_X(JAVA_MAX(1, J_X((scale ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->width)) * J_F(this->value)))))) : J_L(J_F(layer->gdObject)->width)))))));
        J_S(J_SET(this->drawHeight, J_X(JAVA_MAX(1, J_X((scale ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->height)) * J_F(this->value)))))) : J_L(J_F(layer->gdObject)->height)))))));
        int32_t count = J_X(J_X(J_F(this->drawWidth) * J_F(this->drawHeight)));
        if (J_X(J_X(java_array_length(J_F(this->output))) < count)) {
            J_S(J_SET(this->output, J_X(JAVA_ARRAY_NEW(int32_t, count))));
        }
        bool grey = J_X(J_X(java_string_equals("BlackAndWhite", J_F(this->target))));
        double brightness = J_X(J_X((J_X(java_string_endsWith(J_F(this->mode), "ButtonObjectEffectTween")) ? J_F(this->value) : 1)));
        double red = J_X(J_X(J_X(((double) (J_X(J_X(J_F(this->color) >> 16) & 255))) * brightness) / 255.0));
        double green = J_X(J_X(J_X(((double) (J_X(J_X(J_F(this->color) >> 8) & 255))) * brightness) / 255.0));
        double blue = J_X(J_X(J_X(((double) (J_X(J_F(this->color) & 255))) * brightness) / 255.0));
        for (int32_t y = 0; J_X(y < J_F(this->drawHeight)); y++) {
            int32_t row = J_X(J_X((J_X(java_int32_divide(J_X(y * J_F(this->height)), J_F(this->drawHeight)))) * J_F(this->width)));
            for (int32_t x = 0; J_X(x < J_F(this->drawWidth)); x++) {
                int32_t px = J_X(J_L((*JAVA_AT(J_F(this->source), J_X(row + J_X(java_int32_divide(J_X(x * J_F(this->width)), J_F(this->drawWidth))))))));
                int32_t r = J_X(J_X(JAVA_MIN(255, J_X(java_double_to_int32((((double) (px >> 16 & 255)) * red))))));
                int32_t g = J_X(J_X(JAVA_MIN(255, J_X(java_double_to_int32((((double) (px >> 8 & 255)) * green))))));
                int32_t b = J_X(J_X(JAVA_MIN(255, J_X(java_double_to_int32((((double) (px & 255)) * blue))))));
                int32_t rgb = (grey ? ((r * 299 + g * 587 + b * 114) / 1000) * 0x010101 : r << 16 | g << 8 | b);
                J_S(J_SET((*JAVA_AT(J_F(this->output), J_X(J_X(y * J_F(this->drawWidth)) + x))), (px & ((int32_t) 0xff000000u)) | rgb));
            }
        }
        J_S(J_SET(this->outlined, J_X(java_string_equals("Outline", J_F(this->target)))));
        if (J_F(this->outlined)) {
            if (J_X(J_X(java_array_length(J_F(this->outline))) != count)) {
                J_S(J_SET(this->outline, J_X(JAVA_ARRAY_NEW(int32_t, count))));
            }
            for (int32_t i = 0; i < count; i++) {
                J_S(J_SET((*JAVA_AT(J_F(this->outline), i)), J_X((J_X(J_L((*JAVA_AT(J_F(this->output), i))) & ((int32_t) 0xff000000u))) | J_F(this->edge))));
            }
        }
}


bool GDButtonEffect_paint(GDButtonEffect* this, Graphics* graphics, int32_t x, int32_t y) {
        if (J_X(J_X(java_array_length(J_F(this->output))) == 0)) {
            return false;
        }
        if (J_F(this->outlined)) {
            for (int32_t step = 0; step < 16; step++) {
                int32_t dx = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->thickness)) * J_X(cos(J_X(J_X(((double) step) * J_X((Math_staticInit(), Math_PI))) / 8.0)))))))));
                int32_t dy = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->thickness)) * J_X(sin(J_X(J_X(((double) step) * J_X((Math_staticInit(), Math_PI))) / 8.0)))))))));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->outline), 0, J_F(this->drawWidth), x + dx, y + dy, J_F(this->drawWidth), J_F(this->drawHeight), true); }));
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->output), 0, J_F(this->drawWidth), x, y, J_F(this->drawWidth), J_F(this->drawHeight), true); }));
        return true;
}

