// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDChatBubble.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


GDChatBubble* GDChatBubble_NONE;
JAVA_REFS_OF(GDChatBubble, nullptr, JAVA_FIELD_OFFSET(GDChatBubble, background), JAVA_FIELD_OFFSET(GDChatBubble, tag), JAVA_FIELD_OFFSET(GDChatBubble, message), JAVA_FIELD_OFFSET(GDChatBubble, title), JAVA_FIELD_OFFSET(GDChatBubble, lines), JAVA_FIELD_OFFSET(GDChatBubble, x), JAVA_FIELD_OFFSET(GDChatBubble, y), JAVA_FIELD_OFFSET(GDChatBubble, width), JAVA_FIELD_OFFSET(GDChatBubble, height), JAVA_FIELD_OFFSET(GDChatBubble, style), JAVA_FIELD_OFFSET(GDChatBubble, nameStyle), JAVA_FIELD_OFFSET(GDChatBubble, nameLayers), JAVA_FIELD_OFFSET(GDChatBubble, pixels), JAVA_FIELD_OFFSET(GDChatBubble, heading), -1);






static void GDChatBubble_fallback(GDChatBubble* this, Graphics* graphics);

static void GDChatBubble_staticInitBody(void) {
    J_S(J_SET(GDChatBubble_NONE, J_X(GDChatBubble_new("255;255;255", ""))));
}

void GDChatBubble_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDChatBubble", GDChatBubble_staticInitBody);
}

void GDChatBubble_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDChatBubble", nullptr);
    java_register_class_name("GDChatBubble", "org.allbinary.game.layer.GDChatBubble");
    java_register_method("GDChatBubble", "update", (void*) GDChatBubble_update);
    java_register_method("GDChatBubble", "update(int|int|String|String|)", (void*) GDChatBubble_update);
    java_register_method("GDChatBubble", "update@5", (void*) GDChatBubble_update);
    java_register_method("GDChatBubble", "nameLayer", (void*) GDChatBubble_nameLayer);
    java_register_method("GDChatBubble", "nameLayer(GDGameLayer|)", (void*) GDChatBubble_nameLayer);
    java_register_method("GDChatBubble", "nameLayer@2", (void*) GDChatBubble_nameLayer);
    java_register_method("GDChatBubble", "paint", (void*) GDChatBubble_paint);
    java_register_method("GDChatBubble", "paint(Graphics|GDGameLayer|)", (void*) GDChatBubble_paint);
    java_register_method("GDChatBubble", "paint@3", (void*) GDChatBubble_paint);
    java_register_method("GDChatBubble", "fallback", (void*) GDChatBubble_fallback);
    java_register_method("GDChatBubble", "fallback(Graphics|)", (void*) GDChatBubble_fallback);
    java_register_method("GDChatBubble", "fallback@2", (void*) GDChatBubble_fallback);
    registered = true;
}

static void GDChatBubble_initFields(GDChatBubble* this) {
    
    
    J_S(J_SET(this->message, ""));
    J_S(J_SET(this->title, ""));
    J_S(J_SET(this->lines, J_X(JAVA_ARRAY_NEW(const char*, 0))));
    
    
    
    
    J_S(J_SET(this->style, J_X(GDRichText_new())));
    J_S(J_SET(this->nameStyle, J_X(GDRichText_new())));
    J_S(J_SET(this->nameLayers, J_X(JAVA_ARRAY_NEW(GDGameLayer*, 0))));
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->heading, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDChatBubble_init(GDChatBubble* this, const char* background, const char* tag) {
    GDChatBubble_register();
    GDChatBubble_staticInit();
    GDChatBubble_initFields(this);
        J_S(J_SET(this->background, J_X(GDRichText_rgb(background))));
        J_S(J_SET(this->tag, J_X((J_X((tag[0] == '\0')) ? J_F(this->background) : J_X(GDRichText_rgb(tag))))));
}

GDChatBubble* GDChatBubble_new(const char* background, const char* tag) {
    GDChatBubble* this = JAVA_NEW(GDChatBubble);
    GDChatBubble_init(this, background, tag);
    return this;
}


void GDChatBubble_update(GDChatBubble* this, int32_t x, int32_t y, const char* message, const char* title) {
        J_S(J_SET(this->x, x));
        J_S(J_SET(this->y, y));
        J_S(J_SET(this->title, title));
        if (J_X(!J_X(java_string_equals(J_F(this->message), message)))) {
            J_S(J_SET(this->message, message));
            J_S(J_SET(this->lines, J_X(java_string_split(message, "\n", -1))));
        }
}


void GDChatBubble_nameLayer(GDChatBubble* this, GDGameLayer* layer) {
        if (J_X(J_X(J_X(java_array_length(J_F(this->nameLayers))) == 0) || J_X(J_L((*JAVA_AT(J_F(this->nameLayers), 0))) != layer))) {
            J_S(J_SET(this->nameLayers, J_X(((GDGameLayer**) JAVA_ARRAY_FROM(GDGameLayer*, 1, (GDGameLayer*[]){ layer })))));
        }
}


void GDChatBubble_paint(GDChatBubble* this, Graphics* graphics, GDGameLayer* layer) {
        J_S(J_SET(J_F(this->style)->size, J_X((J_X(J_X(java_array_length(J_F(this->lines))) > 4) ? 16 : 20))));
        J_S(J_SET(J_F(this->style)->color, 0));
        int32_t w = J_X(J_X(JAVA_MAX(100, J_X(J_L(J_F(layer->gdObject)->width) + 48))));
        int32_t h = J_X(J_X(JAVA_MAX(60, J_X(J_L(J_F(layer->gdObject)->height) + 36))));
        int32_t px = J_X(J_X(J_F(this->x) - 32));
        int32_t py = J_X(J_X(J_X(J_F(this->y) - 24) - h));
        if (J_X(J_X(w != J_F(this->width)) || J_X(h != J_F(this->height)))) {
            J_S(J_SET(this->width, w));
            J_S(J_SET(this->height, h));
            J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, w * (h + 24)))));
            for (int32_t row = 0; row < h + 24; row++) {
                int32_t radius = J_X(J_X(JAVA_MAX(0, J_X(10 - J_X(JAVA_MIN(row, h - 1 - row))))));
                int32_t inset = J_X(J_X((row < h ? J_X(10 - J_X(java_double_to_int32(J_X(sqrt(100 - radius * radius))))) : 0)));
                int32_t start = (row < h ? inset : 32);
                int32_t end = (row < h ? w - inset : 32 + h + 24 - row);
                for (int32_t col = start; col < end; col++) {
                    J_S(J_SET((*JAVA_AT(J_F(this->pixels), row * w + col)), J_X(((int32_t) 0xff000000u) | J_F(this->background))));
                }
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, w, px, py, w, h + 24, true); }));
        if (J_X(!J_X((J_F(this->title)[0] == '\0')))) {
            int32_t labelWidth = J_X(J_X(15 + J_X(J_X(((int32_t) strlen(J_F(this->title)))) * 10)));
            if (J_X(J_X(java_array_length(J_F(this->heading))) != labelWidth * 24)) {
                J_S(J_SET(this->heading, J_X(JAVA_ARRAY_NEW(int32_t, labelWidth * 24))));
                for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->heading)))); i++) {
                    J_S(J_SET((*JAVA_AT(J_F(this->heading), i)), J_X(((int32_t) 0xff000000u) | J_F(this->tag))));
                }
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->heading), 0, labelWidth, px - 3, py - 15, labelWidth, 24, true); }));
            if (J_X(J_X(java_array_length(J_F(this->nameLayers))) != 0)) {
                J_S(J_SET(J_F(this->nameStyle)->size, 15));
                J_S(J_SET(J_F(this->nameStyle)->color, 0xffffff));
                J_S(({ void* c23_receiver = (void*) (J_F(this->nameStyle)); ((typeof(&GDRichText_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GDGameLayer|int|int|)", (void*) &GDRichText_paint))(c23_receiver, graphics, J_L((*JAVA_AT(J_F(this->nameLayers), 0))), px + 4, py - 12); }));
            }
        }
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->style)); ((typeof(&GDRichText_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|GDGameLayer|int|int|)", (void*) &GDRichText_paint))(c23_receiver, graphics, layer, px + 24, py + 18); })))) {
            J_S(GDChatBubble_fallback(this, graphics));
        }
}


static void GDChatBubble_fallback(GDChatBubble* this, Graphics* graphics) {
        J_VAR(Font*, font, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t row = J_X(J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Font_getHeight))(c23_receiver); })));
        int32_t longest = J_X(J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, J_F(this->title)); })));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->lines)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, line, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            J_S(longest = J_X(JAVA_MAX(longest, J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, line); })))));
            }
        }
        int32_t left = J_X(J_X(J_F(this->x) - 32));
        int32_t top = J_X(J_X(J_X(J_F(this->y) - 24) - J_F(this->height)));
        int32_t previous = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_F(this->background)); }));
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRoundRect)) java_virtual_method(c23_receiver, "fillRoundRect", "fillRoundRect(int|int|int|int|int|int|)", (void*) &Graphics_fillRoundRect))(c23_receiver, left, top, longest + 48, J_X(J_X(row * J_X(java_array_length(J_F(this->lines)))) + 36), 20, 20); }));
        for (int32_t index = 0; index < 25; index++) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, J_F(this->x), J_X(J_F(this->y) - index), J_X(J_F(this->x) + index), J_X(J_F(this->y) - index)); }));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, 0); }));
        for (int32_t index = 0; J_X(index < J_X(java_array_length(J_F(this->lines)))); index++) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, J_L((*JAVA_AT(J_F(this->lines), index))), left + 24, top + 18 + index * row, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
        }
        if (J_X(!J_X((J_F(this->title)[0] == '\0')))) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_F(this->tag)); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillRoundRect)) java_virtual_method(c23_receiver, "fillRoundRect", "fillRoundRect(int|int|int|int|int|int|)", (void*) &Graphics_fillRoundRect))(c23_receiver, left - 3, top - row / 2, J_X(J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, J_F(this->title)); })) + 16), row + 6, 10, 10); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, 0xffffff); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, J_F(this->title), left + 4, top - row / 2 + 3, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, previous); }));
}

