// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#include "javax/microedition/lcdui/Image.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif


    
    
    
    
static double GDRecolorizer_Rule_clamp(double value);
    
static double GDRecolorizer_Rule_wrap(double value);
    
    
GDRecolorizer* GDRecolorizer_EMPTY;
JAVA_REFS_OF(GDRecolorizer, nullptr, JAVA_FIELD_OFFSET(GDRecolorizer, rules), JAVA_FIELD_OFFSET(GDRecolorizer, sources), JAVA_FIELD_OFFSET(GDRecolorizer, rendered), -1);






static void GDRecolorizer_staticInitBody(void) {
    J_S(J_SET(GDRecolorizer_EMPTY, J_X(GDRecolorizer_new())));
}

void GDRecolorizer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDRecolorizer", GDRecolorizer_staticInitBody);
}

void GDRecolorizer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRecolorizer", nullptr);
    java_register_class_name("GDRecolorizer", "org.allbinary.game.canvas.GDRecolorizer");
    java_register_method("GDRecolorizer", "<new>", (void*) GDRecolorizer_new);
    java_register_method("GDRecolorizer", "frame", (void*) GDRecolorizer_frame);
    java_register_method("GDRecolorizer", "frame(int|int|)", (void*) GDRecolorizer_frame);
    java_register_method("GDRecolorizer", "frame@3", (void*) GDRecolorizer_frame);
    registered = true;
}

static void GDRecolorizer_initFields(GDRecolorizer* this) {
    
    
    J_S(J_SET(this->rendered, J_X(HashMap_new())));
}


void GDRecolorizer_init(GDRecolorizer* this) {
    GDRecolorizer_register();
    GDRecolorizer_staticInit();
    GDRecolorizer_initFields(this);
        J_S(J_SET(this->rules, J_X(JAVA_ARRAY_NEW(GDRecolorizer_Rule*, 0))));
        J_S(J_SET(this->sources, J_X(JAVA_ARRAY_NEW2(GDWorldImage*, 0, 0))));
}

GDRecolorizer* GDRecolorizer_new(void) {
    GDRecolorizer* this = JAVA_NEW(GDRecolorizer);
    GDRecolorizer_init(this);
    return this;
}


void GDRecolorizer_init3(GDRecolorizer* this, GDRecolorizer* previous, GDWorldImage*** sources, GDRecolorizer_Rule* rule) {
    GDRecolorizer_register();
    GDRecolorizer_staticInit();
    GDRecolorizer_initFields(this);
        J_S(J_SET(this->sources, sources));
        J_S(J_SET(this->rules, J_X(JAVA_ARRAY_NEW(GDRecolorizer_Rule*, J_X(J_X(java_array_length(J_F(previous->rules))) + 1)))));
        J_S(java_array_copy(J_F(previous->rules), 0, J_F(this->rules), 0, J_X(java_array_length(J_F(previous->rules)))));
        J_S(J_SET((*JAVA_AT(J_F(this->rules), J_X(java_array_length(J_F(previous->rules))))), rule));
}

GDRecolorizer* GDRecolorizer_new3(GDRecolorizer* previous, GDWorldImage*** sources, GDRecolorizer_Rule* rule) {
    GDRecolorizer* this = JAVA_NEW(GDRecolorizer);
    GDRecolorizer_init3(this, previous, sources, rule);
    return this;
}


void GDRecolorizer_apply(int32_t* pixels, GDRecolorizer_Rule** rules) {
    GDRecolorizer_staticInit();
        J_VAR(GDRecolorizer_Hsl*, pixel, J_X(GDRecolorizer_Hsl_new(0)));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(pixels))); i++) {
            int32_t color = J_X(J_F((*JAVA_AT(pixels, i))));
            if (J_X((J_X(java_int32_unsigned_shift(color, (int32_t) (24)))) == 0)) {
                continue;
            }
            J_S(({ void* c23_receiver = (void*) (pixel); ((typeof(&GDRecolorizer_Hsl_set)) java_virtual_method(c23_receiver, "set", "set(int|)", (void*) &GDRecolorizer_Hsl_set))(c23_receiver, color); }));
            for (int32_t j = J_X(J_X(J_X(java_array_length(rules)) - 1)); j >= 0; j--) {
                if (J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(rules, j)))); ((typeof(&GDRecolorizer_Rule_matches)) java_virtual_method(c23_receiver, "matches", "matches(GDRecolorizer_Hsl|)", (void*) &GDRecolorizer_Rule_matches))(c23_receiver, pixel); }))) {
                    J_S(J_SET((*JAVA_AT(pixels, i)), J_X((color & ((int32_t) 0xff000000u)) | J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(rules, j)))); ((typeof(&GDRecolorizer_Rule_rgb)) java_virtual_method(c23_receiver, "rgb", "rgb(GDRecolorizer_Hsl|)", (void*) &GDRecolorizer_Rule_rgb))(c23_receiver, pixel); })))));
                    break;
                }
            }
        }
}


GDWorldImage* GDRecolorizer_frame(GDRecolorizer* this, int32_t animation, int32_t frame) {
        J_VAR(GDWorldImage**, frames, J_L((*JAVA_AT(J_F(this->sources), J_X(JAVA_MAX(0, J_X(JAVA_MIN(animation, J_X(J_X(java_array_length(J_F(this->sources))) - 1)))))))));
        J_VAR(GDWorldImage*, source, J_L((*JAVA_AT(frames, J_X(java_math_floorMod(frame, J_X(java_array_length(frames))))))));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->rendered), source)))) {
            J_VAR(Image*, image, J_X(({ void* c23_receiver = (void*) (source); ((typeof(&GDWorldImage_getSource)) java_virtual_method(c23_receiver, "getSource", "getSource()", (void*) &GDWorldImage_getSource))(c23_receiver); })));
            int32_t width = J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); })));
            int32_t height = J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })));
            J_VAR(int32_t*, pixels, J_X(JAVA_ARRAY_NEW(int32_t, width * height)));
            J_S(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, pixels, 0, width, 0, 0, width, height); }));
            J_S(GDRecolorizer_apply(pixels, J_F(this->rules)));
            J_VAR(GDWorldImage*, mapped, J_X(GDWorldImage_new1(image)));
            J_S(({ void* c23_receiver = (void*) (mapped); ((typeof(&GDWorldImage_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int[]|)", (void*) &GDWorldImage_setFrame))(c23_receiver, pixels); }));
            J_S(HashMap_put(J_F(this->rendered), source, mapped));
        }
        return J_X(J_X(HashMap_get(J_F(this->rendered), source)));
}


JAVA_REFS_OF(GDRecolorizer_Hsl, nullptr, JAVA_FIELD_OFFSET(GDRecolorizer_Hsl, hue), JAVA_FIELD_OFFSET(GDRecolorizer_Hsl, saturation), JAVA_FIELD_OFFSET(GDRecolorizer_Hsl, lightness), -1);

    
    

static void GDRecolorizer_Hsl_staticInitBody(void) {
}

void GDRecolorizer_Hsl_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDRecolorizer$Hsl", GDRecolorizer_Hsl_staticInitBody);
}

void GDRecolorizer_Hsl_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRecolorizer_Hsl", nullptr);
    java_register_class_name("GDRecolorizer_Hsl", "org.allbinary.game.canvas.GDRecolorizer$Hsl");
    java_register_method("GDRecolorizer_Hsl", "set", (void*) GDRecolorizer_Hsl_set);
    java_register_method("GDRecolorizer_Hsl", "set(int|)", (void*) GDRecolorizer_Hsl_set);
    java_register_method("GDRecolorizer_Hsl", "set@2", (void*) GDRecolorizer_Hsl_set);
    registered = true;
}

static void GDRecolorizer_Hsl_initFields(GDRecolorizer_Hsl* this) {
        
        
        
}
    

    void GDRecolorizer_Hsl_init(GDRecolorizer_Hsl* this, int32_t color) {
    GDRecolorizer_Hsl_register();
    GDRecolorizer_Hsl_staticInit();
        GDRecolorizer_Hsl_initFields(this);
            J_S(((typeof(&GDRecolorizer_Hsl_set)) java_virtual_method(this, "set", "set(int|)", (void*) &GDRecolorizer_Hsl_set))(this, color));
    }

    GDRecolorizer_Hsl* GDRecolorizer_Hsl_new(int32_t color) {
        GDRecolorizer_Hsl* this = JAVA_NEW(GDRecolorizer_Hsl);
        GDRecolorizer_Hsl_init(this, color);
        return this;
    }
    

    void GDRecolorizer_Hsl_set(GDRecolorizer_Hsl* this, int32_t color) {
            double r = ((double) (color >> 16 & 255)) / 255.0;
            double g = ((double) (color >> 8 & 255)) / 255.0;
            double b = ((double) (color & 255)) / 255.0;
            double high = J_X(J_X(JAVA_MAX(r, J_X(JAVA_MAX(g, b)))));
            double low = J_X(J_X(JAVA_MIN(r, J_X(JAVA_MIN(g, b)))));
            double range = high - low;
            J_S(J_SET(this->lightness, (high + low) / 2.0));
            if (range == 0.0) {
                J_S(J_SET(this->hue, 0.0));
                J_S(J_SET(this->saturation, 0.0));
            } else {
                J_S(J_SET(this->saturation, J_X(range / (J_X((J_X(J_F(this->lightness) > 0.5) ? 2.0 - high - low : high + low))))));
                if (high == r) {
                    J_S(J_SET(this->hue, (g - b) / range + ((double) ((g < b ? 6 : 0)))));
                } else if (high == g) {
                    J_S(J_SET(this->hue, (b - r) / range + 2.0));
                } else {
                    J_S(J_SET(this->hue, (r - g) / range + 4.0));
                }
                this->hue /= 6;
            }
    }


JAVA_REFS_OF(GDRecolorizer_Rule, nullptr, JAVA_FIELD_OFFSET(GDRecolorizer_Rule, from), JAVA_FIELD_OFFSET(GDRecolorizer_Rule, to), JAVA_FIELD_OFFSET(GDRecolorizer_Rule, hueScope), JAVA_FIELD_OFFSET(GDRecolorizer_Rule, saturationScope), JAVA_FIELD_OFFSET(GDRecolorizer_Rule, lightnessScope), -1);

    
    
static double GDRecolorizer_Rule_clamp(double value);
    
static double GDRecolorizer_Rule_wrap(double value);
    
    

static void GDRecolorizer_Rule_staticInitBody(void) {
}

void GDRecolorizer_Rule_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDRecolorizer$Rule", GDRecolorizer_Rule_staticInitBody);
}

void GDRecolorizer_Rule_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRecolorizer_Rule", nullptr);
    java_register_class_name("GDRecolorizer_Rule", "org.allbinary.game.canvas.GDRecolorizer$Rule");
    java_register_method("GDRecolorizer_Rule", "matches", (void*) GDRecolorizer_Rule_matches);
    java_register_method("GDRecolorizer_Rule", "matches(GDRecolorizer_Hsl|)", (void*) GDRecolorizer_Rule_matches);
    java_register_method("GDRecolorizer_Rule", "matches@2", (void*) GDRecolorizer_Rule_matches);
    java_register_method("GDRecolorizer_Rule", "rgb", (void*) GDRecolorizer_Rule_rgb);
    java_register_method("GDRecolorizer_Rule", "rgb(GDRecolorizer_Hsl|)", (void*) GDRecolorizer_Rule_rgb);
    java_register_method("GDRecolorizer_Rule", "rgb@2", (void*) GDRecolorizer_Rule_rgb);
    registered = true;
}

static void GDRecolorizer_Rule_initFields(GDRecolorizer_Rule* this) {
        
        
        
        
        
}
    

    void GDRecolorizer_Rule_init(GDRecolorizer_Rule* this, int32_t from, int32_t to, double hue, double saturation, double lightness) {
    GDRecolorizer_Rule_register();
    GDRecolorizer_Rule_staticInit();
        GDRecolorizer_Rule_initFields(this);
            J_S(J_SET(this->from, J_X(GDRecolorizer_Hsl_new(from))));
            J_S(J_SET(this->to, J_X(GDRecolorizer_Hsl_new(to))));
            J_S(J_SET(this->hueScope, J_X(JAVA_MAX(0, hue / 360.0))));
            J_S(J_SET(this->saturationScope, J_X(JAVA_MAX(0, saturation / 100.0))));
            J_S(J_SET(this->lightnessScope, J_X(JAVA_MAX(0, lightness / 100.0))));
    }

    GDRecolorizer_Rule* GDRecolorizer_Rule_new(int32_t from, int32_t to, double hue, double saturation, double lightness) {
        GDRecolorizer_Rule* this = JAVA_NEW(GDRecolorizer_Rule);
        GDRecolorizer_Rule_init(this, from, to, hue, saturation, lightness);
        return this;
    }
    

    static double GDRecolorizer_Rule_clamp(double value) {
    GDRecolorizer_Rule_staticInit();
            return J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, value)))));
    }
    

    static double GDRecolorizer_Rule_wrap(double value) {
    GDRecolorizer_Rule_staticInit();
            return J_X(J_X(value - J_X(floor(value))));
    }
    

    bool GDRecolorizer_Rule_matches(GDRecolorizer_Rule* this, GDRecolorizer_Hsl* pixel) {
            double difference = J_X(J_X(J_X(GDRecolorizer_Rule_wrap(J_X(J_X(J_F(pixel->hue) - J_L(J_F(this->from)->hue)) + 0.5))) - 0.5));
            return J_X(J_X(J_X((J_X(J_X(J_F(this->hueScope) >= 0.5) || J_X(J_X(JAVA_ABS(difference)) <= J_F(this->hueScope)))) && J_X(J_X(JAVA_ABS(J_X(J_F(pixel->saturation) - J_L(J_F(this->from)->saturation)))) <= J_F(this->saturationScope))) && J_X(J_X(JAVA_ABS(J_X(J_F(pixel->lightness) - J_L(J_F(this->from)->lightness)))) <= J_F(this->lightnessScope))));
    }
    

    int32_t GDRecolorizer_Rule_rgb(GDRecolorizer_Rule* this, GDRecolorizer_Hsl* pixel) {
            double hue = J_X(J_X(360 * (J_X((J_X(J_F(pixel->saturation) == 0) ? J_L(J_F(this->to)->hue) : J_X(GDRecolorizer_Rule_wrap(J_X(J_X(J_F(pixel->hue) - J_L(J_F(this->from)->hue)) + J_L(J_F(this->to)->hue)))))))));
            double saturation = J_X(J_X((J_X(J_F(pixel->lightness) > 0.999) ? J_L(J_F(this->to)->saturation) : J_X(GDRecolorizer_Rule_clamp(J_X(J_X(J_F(pixel->saturation) + J_L(J_F(this->to)->saturation)) - J_L(J_F(this->from)->saturation)))))));
            double lightness = J_X(J_X(GDRecolorizer_Rule_clamp(J_X(J_X(J_F(pixel->lightness) + J_L(J_F(this->to)->lightness)) - J_L(J_F(this->from)->lightness)))));
            return J_X(J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(J_X(GDInstructionOperands_channel(hue, saturation, lightness, 0)) << 16)); jo2 | J_X(J_X(GDInstructionOperands_channel(hue, saturation, lightness, 8)) << 8); }))); jo1 | J_X(GDInstructionOperands_channel(hue, saturation, lightness, 4)); })));
    }

