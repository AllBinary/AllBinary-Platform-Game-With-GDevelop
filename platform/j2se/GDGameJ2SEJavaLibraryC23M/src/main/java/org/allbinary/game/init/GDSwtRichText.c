// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDSwtRichText.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDRichText.h"
#if __has_include("org/allbinary/game/init/WritableRaster.h")
#include "org/allbinary/game/init/WritableRaster.h"
#endif
#if __has_include("javax/microedition/lcdui/WritableRaster.h")
#include "javax/microedition/lcdui/WritableRaster.h"
#endif
#if __has_include("org/allbinary/game/layer/WritableRaster.h")
#include "org/allbinary/game/layer/WritableRaster.h"
#endif
#if __has_include("org/allbinary/game/layer/WritableRaster.h")
#include "org/allbinary/game/layer/WritableRaster.h"
#endif
#if __has_include("GDRichText/WritableRaster.h")
#include "GDRichText/WritableRaster.h"
#endif
#if __has_include("java/util/WritableRaster.h")
#include "java/util/WritableRaster.h"
#elif __has_include("java/io/WritableRaster.h")
#include "java/io/WritableRaster.h"
#elif __has_include("java/lang/reflect/WritableRaster.h")
#include "java/lang/reflect/WritableRaster.h"
#elif __has_include("java/net/WritableRaster.h")
#include "java/net/WritableRaster.h"
#endif


typedef struct GDSwtRichText_Span GDSwtRichText_Span;
struct GDSwtRichText_Span {
    int32_t begin;
    int32_t end;
    int32_t style;
    int32_t size;
    int32_t color;
    int32_t outline;
    int32_t shadow;
    float spacing;
    const char* family;
};
extern const JavaRefs GDSwtRichText_Span_refs;


GDSwtRichText_Span* GDSwtRichText_Span_new(GDRichText* base);
    
void GDSwtRichText_Span_init(GDSwtRichText_Span* this, GDRichText* base);
    
GDSwtRichText_Span* GDSwtRichText_Span_new1(GDSwtRichText_Span* source);
void GDSwtRichText_Span_init1(GDSwtRichText_Span* this, GDSwtRichText_Span* source);
    
    
bool GDSwtRichText_Span_apply(GDSwtRichText_Span* this, const char* tag);
    
void GDSwtRichText_Span_attribute(GDSwtRichText_Span* this, AttributedString* text);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtRichText_Span_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtRichText_Span_register(void);

    
    
    
static int32_t GDSwtRichText_Span_color(const char* value);
    
    
typedef struct GDSwtRichText_Line GDSwtRichText_Line;
struct GDSwtRichText_Line {
    TextLayout* layout;
    int32_t start;
    int32_t baseline;
};
extern const JavaRefs GDSwtRichText_Line_refs;


GDSwtRichText_Line* GDSwtRichText_Line_new(TextLayout* layout, int32_t start, int32_t baseline);
    
void GDSwtRichText_Line_init(GDSwtRichText_Line* this, TextLayout* layout, int32_t start, int32_t baseline);
#define GDSwtRichText_Line_new3 GDSwtRichText_Line_new
#define GDSwtRichText_Line_init3 GDSwtRichText_Line_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtRichText_Line_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtRichText_Line_register(void);

    
typedef struct GDSwtRichText_Frame GDSwtRichText_Frame;
struct GDSwtRichText_Frame {
    const char* source;
    int32_t signature;
    int32_t width;
    int32_t height;
    int32_t* pixels;
};
extern const JavaRefs GDSwtRichText_Frame_refs;


GDSwtRichText_Frame* GDSwtRichText_Frame_new(GDRichText* style, const char* source, int32_t signature);
    
void GDSwtRichText_Frame_init(GDSwtRichText_Frame* this, GDRichText* style, const char* source, int32_t signature);
#define GDSwtRichText_Frame_new3 GDSwtRichText_Frame_new
#define GDSwtRichText_Frame_init3 GDSwtRichText_Frame_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtRichText_Frame_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtRichText_Frame_register(void);

    
static FontRenderContext* GDSwtRichText_CONTEXT;
JAVA_REFS_OF(GDSwtRichText, &GDRichText_Renderer_refs, JAVA_FIELD_OFFSET(GDSwtRichText, cache), -1);


static const char* GDSwtRichText_parse(const char* source, GDRichText* base, ArrayList* spans);


static void GDSwtRichText_staticInitBody(void) {
    GDRichText_Renderer_staticInit();
    J_S(J_SET(GDSwtRichText_CONTEXT, J_X(FontRenderContext_new(J_X(AffineTransform_new()), true, true))));
}

void GDSwtRichText_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtRichText", GDSwtRichText_staticInitBody);
}

void GDSwtRichText_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtRichText", "GDRichText_Renderer");
    java_register_class_name("GDSwtRichText", "org.allbinary.game.init.GDSwtRichText");
    java_register_method("GDSwtRichText", "<new>", (void*) GDSwtRichText_new);
    java_register_method("GDSwtRichText", "paint", (void*) GDSwtRichText_paint);
    java_register_method("GDSwtRichText", "paint(GDRichText|Graphics|GDGameLayer|int|int|)", (void*) GDSwtRichText_paint);
    java_register_method("GDSwtRichText", "paint@6", (void*) GDSwtRichText_paint);
    registered = true;
}

static void GDSwtRichText_initFields(GDSwtRichText* this) {
    J_S(J_SET(this->cache, J_X(WeakHashMap_new())));
}

void GDSwtRichText_init(GDSwtRichText* this) {
    GDSwtRichText_register();
    GDSwtRichText_staticInit();
    GDRichText_Renderer_init(&this->base);
    GDSwtRichText_initFields(this);
}

GDSwtRichText* GDSwtRichText_new(void) {
    GDSwtRichText* this = JAVA_NEW(GDSwtRichText);
    GDSwtRichText_init(this);
    return this;
}


static const char* GDSwtRichText_parse(const char* source, GDRichText* base, ArrayList* spans) {
    GDSwtRichText_staticInit();
        J_VAR(ArrayList*, stack, J_X(ArrayList_new()));
        J_VAR(StringBuilder*, plain, J_X(StringBuilder_new()));
        J_VAR(GDSwtRichText_Span*, current, J_X(GDSwtRichText_Span_new(base)));
        for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(source)))); i++) {
            uint16_t ch = J_X(J_X(java_string_charAt(source, i)));
            if (J_X(J_F(base->markup) && ch == u'[')) {
                int32_t end = J_X(J_X(java_string_indexOf(source, u']', i + 1)));
                if (end > i) {
                    J_VAR(const char*, tag, J_X(java_substring(source, i + 1, end)));
                    bool close = J_X(J_X(J_X(java_string_startsWith(tag, "/")) && J_X(!J_X(ArrayList_isEmpty(stack)))));
                    J_VAR(GDSwtRichText_Span*, next, J_X((close ? J_X(({ GDSwtRichText_Span_staticInit(); GDSwtRichText_Span_new1(J_X(ArrayList_get(stack, J_X(J_X(ArrayList_size(stack)) - 1)))); })) : J_X(GDSwtRichText_Span_new1(current)))));
                    if (J_X(close || J_X(({ void* c23_receiver = (void*) (next); ((typeof(&GDSwtRichText_Span_apply)) java_virtual_method(c23_receiver, "apply", "apply(String|)", (void*) &GDSwtRichText_Span_apply))(c23_receiver, tag); })))) {
                        J_S(J_SET(current->end, J_X(AbstractStringBuilder_length(plain))));
                        if (J_X(J_F(current->end) > J_F(current->begin))) {
                            J_S(ArrayList_add(spans, current));
                        }
                        if (close) {
                            J_S(ArrayList_remove(stack, J_X(J_X(ArrayList_size(stack)) - 1)));
                        } else {
                            J_S(ArrayList_add(stack, current));
                        }
                        J_S(J_SETV(current, next));
                        J_S(J_SET(current->begin, J_X(AbstractStringBuilder_length(plain))));
                        i = end;
                        continue;
                    }
                }
            }
            if (ch != u'\r') {
                J_S(StringBuilder_append(plain, ch));
            }
        }
        J_S(J_SET(current->end, J_X(AbstractStringBuilder_length(plain))));
        if (J_X(J_F(current->end) > J_F(current->begin))) {
            J_S(ArrayList_add(spans, current));
        }
        return J_X(J_X(java_to_string(plain)));
}


bool GDSwtRichText_paint(GDSwtRichText* this, GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) {
        J_VAR(const char*, content, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_Text)) java_virtual_method(c23_receiver, "Text", "Text()", (void*) &GDGameLayer_Text))(c23_receiver); })));
        int32_t signature = J_X(J_X(Objects_hash(J_F(style->family), J_F(style->align), J_X(JAVA_BOX(J_F(style->size))), J_X(JAVA_BOX(J_F(style->color))), J_X(JAVA_BOX(J_F(style->wrap))), J_X(JAVA_BOX(J_F(style->shadow))), J_X(JAVA_BOX(J_F(style->shadowColor))), J_X(JAVA_BOX(J_F(style->outline))), J_X(JAVA_BOX(J_F(style->outlineWidth))), J_X(JAVA_BOX(J_F(style->distance))), J_X(JAVA_BOX(J_F(style->direction))))));
        J_VAR(GDSwtRichText_Frame*, frame, J_X(WeakHashMap_get(J_F(this->cache), style)));
        if (J_X(J_X(frame == nullptr || J_X(J_F(frame->signature) != signature)) || J_X(!J_X(java_object_equals(J_F(frame->source), JAVA_BOX(content)))))) {
            J_S(J_SETV(frame, J_X(GDSwtRichText_Frame_new(style, content, signature))));
            J_S(WeakHashMap_put(J_F(this->cache), style, frame));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setTextGeometry)) java_virtual_method(c23_receiver, "setTextGeometry", "setTextGeometry(int|int|)", (void*) &GDGameLayer_setTextGeometry))(c23_receiver, J_F(frame->width), J_F(frame->height)); }));
        }
        int32_t alpha = J_X(J_X(JAVA_MIN(255, J_X(JAVA_MAX(0, J_X(JAVA_TO_INT32(J_L(J_F(layer->gdObject)->opacity))))))));
        if (alpha > 0) {
            J_VAR0(int32_t*, pixels);
            if (alpha == 255) {
                J_S(J_SETV(pixels, J_F(frame->pixels)));
            } else {
                J_S(J_SETV(pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(J_F(frame->pixels)))))));
                for (int32_t i = 0; J_X(i < J_X(java_array_length(pixels))); i++) {
                    int32_t rgba = J_X(J_L((*JAVA_AT(J_F(frame->pixels), i))));
                    J_S(J_SET((*JAVA_AT(pixels, i)), J_X((J_X((J_X((J_X((J_X(java_int32_unsigned_shift(rgba, (int32_t) (24)))) * alpha)) / 255)) << 24)) | (rgba & 0xffffff))));
                }
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, pixels, 0, J_F(frame->width), x, y, J_F(frame->width), J_F(frame->height), true); }));
        }
        return true;
}


JAVA_REFS_OF(GDSwtRichText_Span, nullptr, JAVA_FIELD_OFFSET(GDSwtRichText_Span, begin), JAVA_FIELD_OFFSET(GDSwtRichText_Span, end), JAVA_FIELD_OFFSET(GDSwtRichText_Span, style), JAVA_FIELD_OFFSET(GDSwtRichText_Span, size), JAVA_FIELD_OFFSET(GDSwtRichText_Span, color), JAVA_FIELD_OFFSET(GDSwtRichText_Span, outline), JAVA_FIELD_OFFSET(GDSwtRichText_Span, shadow), JAVA_FIELD_OFFSET(GDSwtRichText_Span, spacing), JAVA_FIELD_OFFSET(GDSwtRichText_Span, family), -1);

    
    
    
static int32_t GDSwtRichText_Span_color(const char* value);
    
    

static void GDSwtRichText_Span_staticInitBody(void) {
}

void GDSwtRichText_Span_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtRichText$Span", GDSwtRichText_Span_staticInitBody);
}

void GDSwtRichText_Span_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtRichText_Span", nullptr);
    java_register_class_name("GDSwtRichText_Span", "org.allbinary.game.init.GDSwtRichText$Span");
    java_register_method("GDSwtRichText_Span", "apply", (void*) GDSwtRichText_Span_apply);
    java_register_method("GDSwtRichText_Span", "apply(String|)", (void*) GDSwtRichText_Span_apply);
    java_register_method("GDSwtRichText_Span", "apply@2", (void*) GDSwtRichText_Span_apply);
    java_register_method("GDSwtRichText_Span", "attribute", (void*) GDSwtRichText_Span_attribute);
    java_register_method("GDSwtRichText_Span", "attribute(AttributedString|)", (void*) GDSwtRichText_Span_attribute);
    java_register_method("GDSwtRichText_Span", "attribute@2", (void*) GDSwtRichText_Span_attribute);
    registered = true;
}

static void GDSwtRichText_Span_initFields(GDSwtRichText_Span* this) {
        
        
        
        
        
        
        
        
        
}
    

    void GDSwtRichText_Span_init(GDSwtRichText_Span* this, GDRichText* base) {
    GDSwtRichText_Span_register();
    GDSwtRichText_Span_staticInit();
        GDSwtRichText_Span_initFields(this);
            J_S(J_SET(this->size, J_F(base->size)));
            J_S(J_SET(this->color, J_F(base->color)));
            J_S(J_SET(this->outline, J_X((J_X(J_F(base->outlineWidth) > 0) ? J_F(base->outline) : -1))));
            J_S(J_SET(this->shadow, J_X((J_F(base->shadow) ? J_F(base->shadowColor) : -1))));
            J_S(J_SET(this->family, J_F(base->family)));
    }

    GDSwtRichText_Span* GDSwtRichText_Span_new(GDRichText* base) {
        GDSwtRichText_Span* this = JAVA_NEW(GDSwtRichText_Span);
        GDSwtRichText_Span_init(this, base);
        return this;
    }
    

    void GDSwtRichText_Span_init1(GDSwtRichText_Span* this, GDSwtRichText_Span* source) {
    GDSwtRichText_Span_register();
    GDSwtRichText_Span_staticInit();
        GDSwtRichText_Span_initFields(this);
            J_S(J_SET(this->style, J_F(source->style)));
            J_S(J_SET(this->size, J_F(source->size)));
            J_S(J_SET(this->family, J_F(source->family)));
            J_S(J_SET(this->color, J_F(source->color)));
            J_S(J_SET(this->spacing, J_F(source->spacing)));
            J_S(J_SET(this->outline, J_F(source->outline)));
            J_S(J_SET(this->shadow, J_F(source->shadow)));
    }

    GDSwtRichText_Span* GDSwtRichText_Span_new1(GDSwtRichText_Span* source) {
        GDSwtRichText_Span* this = JAVA_NEW(GDSwtRichText_Span);
        GDSwtRichText_Span_init1(this, source);
        return this;
    }
    

    static int32_t GDSwtRichText_Span_color(const char* value) {
    GDSwtRichText_Span_staticInit();
            {
                J_VAR(const char*, c23Text2, J_X(java_string_toLowerCase(value, J_X((Locale_staticInit(), Locale_ROOT)))));
                switch (J_X((J_X(java_string_equals(c23Text2, "red")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "blue")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "green")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "yellow")) ? 3 : J_X((J_X(java_string_equals(c23Text2, "white")) ? 4 : J_X((J_X(java_string_equals(c23Text2, "black")) ? 5 : -1))))))))))))) {
                    case 0:
                        return 0xff0000;
                    case 1:
                        return 0x0000ff;
                    case 2:
                        return 0x008000;
                    case 3:
                        return 0xffff00;
                    case 4:
                        return 0xffffff;
                    case 5:
                        return 0;
                    default:
                        return J_X(J_X(GDRichText_rgb(value)));
                }
            }
    }
    

    bool GDSwtRichText_Span_apply(GDSwtRichText_Span* this, const char* tag) {
            int32_t equal = J_X(J_X(java_string_indexOf(tag, u'=')));
            J_VAR(const char*, token, J_X((equal < 0 ? tag : J_X(java_substring(tag, 0, equal)))));
            J_VAR(const char*, value, J_X(java_substring_from(tag, equal + 1)));
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                {
                    J_VAR(const char*, c23Text1, token);
                    switch (J_X((J_X(java_string_equals(c23Text1, "b")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "i")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "color")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "outline")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "shadow")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "font")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "size")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "spacing")) ? 7 : -1))))))))))))))))) {
                        case 0:
                            J_S(this->style |= J_X((Font_staticInit(), Font_BOLD)));
                            break;
                        case 1:
                            J_S(this->style |= J_X((Font_staticInit(), Font_ITALIC)));
                            break;
                        case 2:
                            J_S(J_SET(this->color, J_X(GDSwtRichText_Span_color(value))));
                            break;
                        case 3:
                            J_S(J_SET(this->outline, J_X(GDSwtRichText_Span_color(value))));
                            break;
                        case 4:
                            J_S(J_SET(this->shadow, J_X(GDSwtRichText_Span_color(value))));
                            break;
                        case 5:
                            J_S(J_SET(this->family, J_X((J_X(java_string_equalsIgnoreCase("times", value)) ? "Serif" : value))));
                            break;
                        case 6:
                            J_S(J_SET(this->size, J_X(JAVA_MIN(512, J_X(JAVA_MAX(1, J_X(java_parse_int32(value, 10))))))));
                            break;
                        case 7:
                            J_S(J_SET(this->spacing, J_X(J_X(java_parse_float(value)) / J_X(JAVA_MAX(1, J_F(this->size))))));
                            break;
                        default:
                            return false;
                    }
                }
                return true;
            } else if (java_catches(&jtry1, "IllegalArgumentException")) { JAVA_CATCH_BEGIN(invalid, jtry1);
                return false;
            } else { java_throw_exception(jtry1.exception); } }
    }
    

    void GDSwtRichText_Span_attribute(GDSwtRichText_Span* this, AttributedString* text) {
            J_VAR(Font*, font, J_X(Font_new(J_F(this->family), J_F(this->style), J_F(this->size))));
            J_S(({ auto jo1 = J_X(J_X(Font_getFamily(font))); AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_FAMILY)), jo1, J_F(this->begin), J_F(this->end)); }));
            J_S(AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_SIZE)), JAVA_BOX(J_X(((float) J_F(this->size)))), J_F(this->begin), J_F(this->end)));
            J_S(({ auto jo2 = J_X(J_X(Color_new(J_F(this->color)))); AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_FOREGROUND)), jo2, J_F(this->begin), J_F(this->end)); }));
            if (J_X(Font_isBold(font))) {
                J_S(AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_WEIGHT)), JAVA_BOX(J_X((TextAttribute_staticInit(), TextAttribute_WEIGHT_BOLD))), J_F(this->begin), J_F(this->end)));
            }
            if (J_X(Font_isItalic(font))) {
                J_S(AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_POSTURE)), JAVA_BOX(J_X((TextAttribute_staticInit(), TextAttribute_POSTURE_OBLIQUE))), J_F(this->begin), J_F(this->end)));
            }
            if (J_X(J_F(this->spacing) != 0.0f)) {
                J_S(AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_TRACKING)), JAVA_BOX(J_F(this->spacing)), J_F(this->begin), J_F(this->end)));
            }
    }


JAVA_REFS_OF(GDSwtRichText_Line, nullptr, JAVA_FIELD_OFFSET(GDSwtRichText_Line, layout), JAVA_FIELD_OFFSET(GDSwtRichText_Line, start), JAVA_FIELD_OFFSET(GDSwtRichText_Line, baseline), -1);

    

static void GDSwtRichText_Line_staticInitBody(void) {
}

void GDSwtRichText_Line_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtRichText$Line", GDSwtRichText_Line_staticInitBody);
}

void GDSwtRichText_Line_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtRichText_Line", nullptr);
    java_register_class_name("GDSwtRichText_Line", "org.allbinary.game.init.GDSwtRichText$Line");
    registered = true;
}

static void GDSwtRichText_Line_initFields(GDSwtRichText_Line* this) {
        
        
        
}
    

    void GDSwtRichText_Line_init(GDSwtRichText_Line* this, TextLayout* layout, int32_t start, int32_t baseline) {
    GDSwtRichText_Line_register();
    GDSwtRichText_Line_staticInit();
        GDSwtRichText_Line_initFields(this);
            J_S(J_SET(this->layout, layout));
            J_S(J_SET(this->start, start));
            J_S(J_SET(this->baseline, baseline));
    }

    GDSwtRichText_Line* GDSwtRichText_Line_new(TextLayout* layout, int32_t start, int32_t baseline) {
        GDSwtRichText_Line* this = JAVA_NEW(GDSwtRichText_Line);
        GDSwtRichText_Line_init(this, layout, start, baseline);
        return this;
    }


JAVA_REFS_OF(GDSwtRichText_Frame, nullptr, JAVA_FIELD_OFFSET(GDSwtRichText_Frame, source), JAVA_FIELD_OFFSET(GDSwtRichText_Frame, signature), JAVA_FIELD_OFFSET(GDSwtRichText_Frame, width), JAVA_FIELD_OFFSET(GDSwtRichText_Frame, height), JAVA_FIELD_OFFSET(GDSwtRichText_Frame, pixels), -1);

    

static void GDSwtRichText_Frame_staticInitBody(void) {
}

void GDSwtRichText_Frame_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtRichText$Frame", GDSwtRichText_Frame_staticInitBody);
}

void GDSwtRichText_Frame_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtRichText_Frame", nullptr);
    java_register_class_name("GDSwtRichText_Frame", "org.allbinary.game.init.GDSwtRichText$Frame");
    registered = true;
}

static void GDSwtRichText_Frame_initFields(GDSwtRichText_Frame* this) {
        
        
        
        
        
}
    

    void GDSwtRichText_Frame_init(GDSwtRichText_Frame* this, GDRichText* style, const char* source, int32_t signature) {
    GDSwtRichText_Frame_register();
    GDSwtRichText_Frame_staticInit();
        GDSwtRichText_Frame_initFields(this);
            J_S(J_SET(this->source, source));
            J_S(J_SET(this->signature, signature));
            J_VAR(ArrayList*, spans, J_X(ArrayList_new()));
            J_VAR(const char*, plain, J_X(GDSwtRichText_parse(source, style, spans)));
            J_S(({ auto jo1 = J_X(style); J_SET(jo1->drawnStyles, J_X(ArrayList_size(spans))); }));
            J_VAR(AttributedString*, text, J_X(AttributedString_new(J_X((J_X((plain[0] == '\0')) ? " " : plain)))));
            {
                J_VAR(void*, java_iterable_9, (void*) (spans));
                J_VAR(void*, java_iterator_9, java_is_array(java_iterable_9) ? nullptr : java_iterator_of(java_iterable_9));
                const int32_t java_length_9 = java_iterator_9 == nullptr ? java_array_length(java_iterable_9) : 0;
                for (int32_t java_index_9 = 0; java_iterator_9 == nullptr ? java_index_9 < java_length_9 : java_iterator_hasNext(java_iterator_9); java_index_9++) {
                    J_VAR(GDSwtRichText_Span*, span, java_iterator_9 == nullptr ? J_F(((GDSwtRichText_Span**) java_iterable_9)[java_index_9]) : (GDSwtRichText_Span*) java_iterator_next(java_iterator_9));
                J_S(({ void* c23_receiver = (void*) (span); ((typeof(&GDSwtRichText_Span_attribute)) java_virtual_method(c23_receiver, "attribute", "attribute(AttributedString|)", (void*) &GDSwtRichText_Span_attribute))(c23_receiver, text); }));
                }
            }
            if (J_X((plain[0] == '\0'))) {
                J_S(AttributedString_addAttribute(text, J_X((TextAttribute_staticInit(), TextAttribute_FONT)), J_X(Font_new(J_F(style->family), J_X((Font_staticInit(), Font_PLAIN)), J_F(style->size)))));
            }
            J_VAR(ArrayList*, lines, J_X(ArrayList_new()));
            J_VAR(LineBreakMeasurer*, measure, J_X(LineBreakMeasurer_new(J_X(AttributedString_getIterator(text)), J_LS(GDSwtRichText_staticInit(), GDSwtRichText_CONTEXT))));
            int32_t top = 2;
            int32_t widest = 1;
            int32_t widthLimit = J_X(J_X((J_X(J_F(style->wrap) > 0) ? J_X(JAVA_MIN(J_F(style->wrap), 4096)) : 4096)));
            while (J_X(J_X(({ auto jo3 = J_X(J_X(LineBreakMeasurer_getPosition(measure))); (bool) (jo3 < J_X(((int32_t) strlen(plain)))); })) && top < 4096)) {
                int32_t first = J_X(J_X(LineBreakMeasurer_getPosition(measure)));
                if (J_X(J_X(java_string_charAt(plain, first)) == u'\n')) {
                    J_S(LineBreakMeasurer_setPosition(measure, first + 1));
                    J_S(top += J_F(style->size));
                    continue;
                }
                int32_t next = J_X(J_X(java_string_indexOf(plain, u'\n', first)));
                J_VAR(TextLayout*, layout, J_X(LineBreakMeasurer_nextLayout(measure, widthLimit, J_X((next < 0 ? J_X(((int32_t) strlen(plain))) : next)), false)));
                J_S(top += J_X(java_double_to_int32(J_X(ceil(J_X(TextLayout_getAscent(layout)))))));
                J_S(ArrayList_add(lines, J_X(GDSwtRichText_Line_new(layout, first, top))));
                J_S(widest = J_X(JAVA_MAX(widest, J_X(java_double_to_int32(J_X(ceil(J_X(TextLayout_getAdvance(layout)))))))));
                J_S(top += J_X(java_double_to_int32(J_X(ceil(J_X(({ auto jo2 = J_X(J_X(TextLayout_getDescent(layout))); jo2 + J_X(TextLayout_getLeading(layout)); })))))));
                if (J_X(next == J_X(LineBreakMeasurer_getPosition(measure)))) {
                    J_S(LineBreakMeasurer_setPosition(measure, next + 1));
                }
            }
            J_S(({ auto jo4 = J_X(style); J_SET(jo4->drawnLines, J_X(ArrayList_size(lines))); }));
            J_S(J_SET(this->width, J_X(JAVA_MIN(4104, J_X((J_X((J_X(J_F(style->wrap) > 0) ? widthLimit : widest))) + 8)))));
            J_S(J_SET(this->height, J_X(JAVA_MIN(4104, top + 6))));
            J_VAR(BufferedImage*, image, J_X(BufferedImage_new(J_F(this->width), J_F(this->height), J_X((BufferedImage_staticInit(), BufferedImage_TYPE_INT_ARGB)))));
            J_VAR(Graphics2D*, g, J_X(BufferedImage_createGraphics(image)));
            {
            JAVA_TRY_BEGIN(jtry2);
            if (setjmp(jtry2.jumpBuffer) == 0) {
                J_S(Graphics2D_setRenderingHint(g, J_X((RenderingHints_staticInit(), RenderingHints_KEY_ANTIALIASING)), J_X((RenderingHints_staticInit(), RenderingHints_VALUE_ANTIALIAS_ON))));
                J_S(Graphics2D_setRenderingHint(g, J_X((RenderingHints_staticInit(), RenderingHints_KEY_TEXT_ANTIALIASING)), J_X((RenderingHints_staticInit(), RenderingHints_VALUE_TEXT_ANTIALIAS_ON))));
                {
                    J_VAR(void*, java_iterable_12, (void*) (lines));
                    J_VAR(void*, java_iterator_12, java_is_array(java_iterable_12) ? nullptr : java_iterator_of(java_iterable_12));
                    const int32_t java_length_12 = java_iterator_12 == nullptr ? java_array_length(java_iterable_12) : 0;
                    for (int32_t java_index_12 = 0; java_iterator_12 == nullptr ? java_index_12 < java_length_12 : java_iterator_hasNext(java_iterator_12); java_index_12++) {
                        J_VAR(GDSwtRichText_Line*, line, java_iterator_12 == nullptr ? J_F(((GDSwtRichText_Line**) java_iterable_12)[java_index_12]) : (GDSwtRichText_Line*) java_iterator_next(java_iterator_12));
                    J_VAR(TextLayout*, layout, J_F(line->layout));
                    float spare = J_X(J_X(((float) (J_X(J_F(this->width) - 8))) - J_X(TextLayout_getAdvance(layout))));
                    float x = J_X(J_X(2 + (J_X((J_X(java_string_equals("center", J_F(style->align))) ? spare / 2.0f : J_X((J_X(java_string_equals("right", J_F(style->align))) ? spare : 0)))))));
                    J_VAR(AffineTransform*, position, J_X(AffineTransform_getTranslateInstance(x, J_F(line->baseline))));
                    {
                        J_VAR(void*, java_iterable_15, (void*) (spans));
                        J_VAR(void*, java_iterator_15, java_is_array(java_iterable_15) ? nullptr : java_iterator_of(java_iterable_15));
                        const int32_t java_length_15 = java_iterator_15 == nullptr ? java_array_length(java_iterable_15) : 0;
                        for (int32_t java_index_15 = 0; java_iterator_15 == nullptr ? java_index_15 < java_length_15 : java_iterator_hasNext(java_iterator_15); java_index_15++) {
                            J_VAR(GDSwtRichText_Span*, span, java_iterator_15 == nullptr ? J_F(((GDSwtRichText_Span**) java_iterable_15)[java_index_15]) : (GDSwtRichText_Span*) java_iterator_next(java_iterator_15));
                        if (J_X(J_X(J_F(span->shadow) < 0) && J_X(J_F(span->outline) < 0))) {
                            continue;
                        }
                        int32_t start = J_X(J_X(JAVA_MAX(0, J_X(J_F(span->begin) - J_F(line->start)))));
                        int32_t end = J_X(J_X(({ auto jo5 = J_X(J_X(TextLayout_getCharacterCount(layout))); JAVA_MIN(jo5, J_X(J_F(span->end) - J_F(line->start))); })));
                        if (start >= end) {
                            continue;
                        }
                        J_VAR(Shape*, glyphs, J_X(TextLayout_getOutline(layout, position)));
                        J_VAR(Shape*, selection, J_X(AffineTransform_createTransformedShape(position, J_X(TextLayout_getLogicalHighlightShape(layout, start, end)))));
                        J_S(Graphics_setClip((void*) g, selection));
                        if (J_X(J_F(span->shadow) >= 0)) {
                            int32_t distance = J_X(J_X((J_F(style->markup) ? 2 : J_F(style->distance))));
                            double angle = J_X(J_X((J_F(style->markup) ? J_X(J_X((Math_staticInit(), Math_PI)) / 4.0) : J_X(((J_F(style->direction)) * 3.14159265358979323846 / 180.0)))));
                            J_VAR(AffineTransform*, shadow, J_X(AffineTransform_getTranslateInstance(J_X(((double) distance) * J_X(cos(angle))), J_X(((double) distance) * J_X(sin(angle))))));
                            J_S(Graphics_setColor((void*) g, J_X(Color_new(J_F(span->shadow)))));
                            J_S(Graphics2D_fill(g, J_X(AffineTransform_createTransformedShape(shadow, glyphs))));
                        }
                        if (J_X(J_F(span->outline) >= 0)) {
                            J_S(Graphics_setColor((void*) g, J_X(Color_new(J_F(span->outline)))));
                            J_S(Graphics2D_setStroke(g, J_X(BasicStroke_new(J_X(J_X(JAVA_MAX(1, J_F(style->outlineWidth))) * 2.0f)))));
                            J_S(Graphics2D_draw(g, glyphs));
                        }
                        J_S(Graphics_setClip((void*) g, nullptr));
                        }
                    }
                    J_S(TextLayout_draw(layout, g, x, J_F(line->baseline)));
                    }
                }
            }
            java_try_leave(&jtry2);
            {
                J_S(Graphics_dispose((void*) g));
            }
            java_try_rethrow(&jtry2);
            }
            J_S(J_SET(this->pixels, J_X(DataBufferInt_getData((J_X(((DataBufferInt*) J_X(WritableRaster_getDataBuffer(J_X(BufferedImage_getRaster(image)))))))))));
    }

    GDSwtRichText_Frame* GDSwtRichText_Frame_new(GDRichText* style, const char* source, int32_t signature) {
        GDSwtRichText_Frame* this = JAVA_NEW(GDSwtRichText_Frame);
        GDSwtRichText_Frame_init(this, style, source, signature);
        return this;
    }

