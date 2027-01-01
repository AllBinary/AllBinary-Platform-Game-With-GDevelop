// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRichText.h"
#include "javax/microedition/lcdui/Graphics.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


    
GDRichText* GDRichText_NONE;
static GDRichText_Renderer* GDRichText_renderer;
JAVA_REFS_OF(GDRichText, nullptr, JAVA_FIELD_OFFSET(GDRichText, markup), JAVA_FIELD_OFFSET(GDRichText, family), JAVA_FIELD_OFFSET(GDRichText, align), JAVA_FIELD_OFFSET(GDRichText, size), JAVA_FIELD_OFFSET(GDRichText, fontScale), JAVA_FIELD_OFFSET(GDRichText, fontPixels), JAVA_FIELD_OFFSET(GDRichText, naturalWrap), JAVA_FIELD_OFFSET(GDRichText, wrap), JAVA_FIELD_OFFSET(GDRichText, color), JAVA_FIELD_OFFSET(GDRichText, outline), JAVA_FIELD_OFFSET(GDRichText, outlineWidth), JAVA_FIELD_OFFSET(GDRichText, shadow), JAVA_FIELD_OFFSET(GDRichText, shadowColor), JAVA_FIELD_OFFSET(GDRichText, distance), JAVA_FIELD_OFFSET(GDRichText, direction), JAVA_FIELD_OFFSET(GDRichText, drawnLines), JAVA_FIELD_OFFSET(GDRichText, drawnStyles), -1);








static void GDRichText_staticInitBody(void) {
    J_S(J_SET(GDRichText_NONE, J_X(GDRichText_new())));
    J_S(J_SET(GDRichText_renderer, J_X(GDRichText_Renderer_new())));
}

void GDRichText_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRichText", GDRichText_staticInitBody);
}

void GDRichText_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRichText", nullptr);
    java_register_class_name("GDRichText", "org.allbinary.game.layer.GDRichText");
    java_register_method("GDRichText", "<new>", (void*) GDRichText_new);
    java_register_method("GDRichText", "refreshDimensions", (void*) GDRichText_refreshDimensions);
    java_register_method("GDRichText", "refreshDimensions()", (void*) GDRichText_refreshDimensions);
    java_register_method("GDRichText", "refreshDimensions@1", (void*) GDRichText_refreshDimensions);
    java_register_method("GDRichText", "configure", (void*) GDRichText_configure);
    java_register_method("GDRichText", "configure(String|String|int|int|int|)", (void*) GDRichText_configure);
    java_register_method("GDRichText", "configure@6", (void*) GDRichText_configure);
    java_register_method("GDRichText", "configureOutlined", (void*) GDRichText_configureOutlined);
    java_register_method("GDRichText", "configureOutlined(String|int|int|int|String|int|)", (void*) GDRichText_configureOutlined);
    java_register_method("GDRichText", "configureOutlined@7", (void*) GDRichText_configureOutlined);
    java_register_method("GDRichText", "paint", (void*) GDRichText_paint);
    java_register_method("GDRichText", "paint(Graphics|GDGameLayer|int|int|)", (void*) GDRichText_paint);
    java_register_method("GDRichText", "paint@5", (void*) GDRichText_paint);
    registered = true;
}

static void GDRichText_initFields(GDRichText* this) {
    
    J_S(J_SET(this->family, "Arial"));
    J_S(J_SET(this->align, "left"));
    J_S(J_SET(this->size, 24));
    J_S(J_SET(this->fontScale, 1.0));
    J_S(J_SET(this->fontPixels, 24.0));
    
    
    J_S(J_SET(this->color, 0xffffff));
    
    
    
    
    
    
    
    
}

void GDRichText_init(GDRichText* this) {
    GDRichText_register();
    GDRichText_staticInit();
    GDRichText_initFields(this);
}

GDRichText* GDRichText_new(void) {
    GDRichText* this = JAVA_NEW(GDRichText);
    GDRichText_init(this);
    return this;
}


void GDRichText_install(GDRichText_Renderer* renderer) {
    GDRichText_staticInit();
        J_S(J_SET(GDRichText_renderer, renderer));
}


void GDRichText_refreshDimensions(GDRichText* this) {
        J_S(J_SET(this->size, J_X(JAVA_MAX(1, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->fontPixels) * J_F(this->fontScale))))))))));
        J_S(J_SET(this->wrap, J_X(JAVA_MAX(0, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->naturalWrap) * J_F(this->fontScale))))))))));
}


void GDRichText_configure(GDRichText* this, const char* font, const char* alignment, int32_t fontSize, int32_t color, int32_t width) {
        J_S(J_SET(this->markup, true));
        J_S(J_SET(this->family, font));
        J_S(J_SET(this->align, alignment));
        J_S(J_SET(this->size, fontSize));
        J_S(J_SET(this->fontPixels, ((double) fontSize)));
        J_S(J_SET(this->naturalWrap, ((double) width)));
        J_S(J_SET(this->color, color));
        J_S(J_SET(this->wrap, width));
}


void GDRichText_configureOutlined(GDRichText* this, const char* alignment, int32_t fontSize, int32_t color, int32_t width, const char* strokeColor, int32_t strokeWidth) {
        J_S(((typeof(&GDRichText_configure)) java_virtual_method(this, "configure", "configure(String|String|int|int|int|)", (void*) &GDRichText_configure))(this, J_F(this->family), alignment, fontSize, color, width));
        J_S(J_SET(this->markup, false));
        J_S(J_SET(this->outline, J_X(GDRichText_rgb(strokeColor))));
        J_S(J_SET(this->outlineWidth, strokeWidth));
}


int32_t GDRichText_rgb(const char* value) {
    GDRichText_staticInit();
        if (J_X(java_string_startsWith(value, "#"))) {
            return J_X(J_X(java_parse_int32(J_X(java_substring_from(value, 1)), 16)));
        }
        int32_t first = J_X(J_X(java_string_indexOf(value, u';')));
        int32_t last = J_X(J_X(java_string_lastIndexOf(value, u';')));
        if (first <= 0 || first == last) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", value)));
        }
        return J_X(J_X(J_X((J_X(J_X(java_parse_int32(J_X(java_substring(value, 0, first)), 10)) << 16)) | (J_X(J_X(java_parse_int32(J_X(java_substring(value, first + 1, last)), 10)) << 8))) | J_X(java_parse_int32(J_X(java_substring_from(value, last + 1)), 10))));
}


bool GDRichText_paint(GDRichText* this, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_LS(GDRichText_staticInit(), GDRichText_renderer)); ((typeof(&GDRichText_Renderer_paint)) java_virtual_method(c23_receiver, "paint", "paint(GDRichText|Graphics|GDGameLayer|int|int|)", (void*) &GDRichText_Renderer_paint))(c23_receiver, this, graphics, layer, x, y); })));
}


JAVA_REFS_OF(GDRichText_Renderer, nullptr, -1);

    

static void GDRichText_Renderer_staticInitBody(void) {
}

void GDRichText_Renderer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRichText$Renderer", GDRichText_Renderer_staticInitBody);
}

void GDRichText_Renderer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRichText_Renderer", nullptr);
    java_register_class_name("GDRichText_Renderer", "org.allbinary.game.layer.GDRichText$Renderer");
    java_register_method("GDRichText_Renderer", "<new>", (void*) GDRichText_Renderer_new);
    java_register_method("GDRichText_Renderer", "paint", (void*) GDRichText_Renderer_paint);
    java_register_method("GDRichText_Renderer", "paint(GDRichText|Graphics|GDGameLayer|int|int|)", (void*) GDRichText_Renderer_paint);
    java_register_method("GDRichText_Renderer", "paint@6", (void*) GDRichText_Renderer_paint);
    registered = true;
}

void GDRichText_Renderer_init(GDRichText_Renderer* this) {
    GDRichText_Renderer_register();
    GDRichText_Renderer_staticInit();
}

GDRichText_Renderer* GDRichText_Renderer_new(void) {
    GDRichText_Renderer* this = JAVA_NEW(GDRichText_Renderer);
    GDRichText_Renderer_init(this);
    return this;
}
    

    bool GDRichText_Renderer_paint(GDRichText_Renderer* this, GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) {
            return false;
    }

