// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDBitmapText.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


GDBitmapText* GDBitmapText_EMPTY;
JAVA_REFS_OF(GDBitmapText, nullptr, JAVA_FIELD_OFFSET(GDBitmapText, glyphs), JAVA_FIELD_OFFSET(GDBitmapText, lineHeight), JAVA_FIELD_OFFSET(GDBitmapText, wrap), JAVA_FIELD_OFFSET(GDBitmapText, atlasWidth), JAVA_FIELD_OFFSET(GDBitmapText, scale), JAVA_FIELD_OFFSET(GDBitmapText, atlas), JAVA_FIELD_OFFSET(GDBitmapText, pixels), JAVA_FIELD_OFFSET(GDBitmapText, mask), JAVA_FIELD_OFFSET(GDBitmapText, width), JAVA_FIELD_OFFSET(GDBitmapText, height), JAVA_FIELD_OFFSET(GDBitmapText, tint), JAVA_FIELD_OFFSET(GDBitmapText, text), JAVA_FIELD_OFFSET(GDBitmapText, recolor), JAVA_FIELD_OFFSET(GDBitmapText, outlined), JAVA_FIELD_OFFSET(GDBitmapText, buttonThickness), JAVA_FIELD_OFFSET(GDBitmapText, buttonColor), JAVA_FIELD_OFFSET(GDBitmapText, buttonPixels), -1);










static int32_t GDBitmapText_wordWidth(GDBitmapText* this, int32_t start);



static void GDBitmapText_drawGlyph(GDBitmapText* this, int32_t* glyph, int32_t dx, int32_t dy);

static void GDBitmapText_outline(GDBitmapText* this, int32_t* glyph, int32_t dx, int32_t dy);


static void GDBitmapText_staticInitBody(void) {
    J_S(J_SET(GDBitmapText_EMPTY, J_X(GDBitmapText_new())));
}

void GDBitmapText_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDBitmapText", GDBitmapText_staticInitBody);
}

void GDBitmapText_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDBitmapText", nullptr);
    java_register_class_name("GDBitmapText", "org.allbinary.game.layer.GDBitmapText");
    java_register_method("GDBitmapText", "<new>", (void*) GDBitmapText_new);
    java_register_method("GDBitmapText", "buttonOutline", (void*) GDBitmapText_buttonOutline);
    java_register_method("GDBitmapText", "buttonOutline(int|String|)", (void*) GDBitmapText_buttonOutline);
    java_register_method("GDBitmapText", "buttonOutline@3", (void*) GDBitmapText_buttonOutline);
    java_register_method("GDBitmapText", "text", (void*) GDBitmapText_text);
    java_register_method("GDBitmapText", "text()", (void*) GDBitmapText_text);
    java_register_method("GDBitmapText", "text@1", (void*) GDBitmapText_text);
    java_register_method("GDBitmapText", "tint", (void*) GDBitmapText_tint);
    java_register_method("GDBitmapText", "tint()", (void*) GDBitmapText_tint);
    java_register_method("GDBitmapText", "tint@1", (void*) GDBitmapText_tint);
    java_register_method("GDBitmapText", "width", (void*) GDBitmapText_width);
    java_register_method("GDBitmapText", "width()", (void*) GDBitmapText_width);
    java_register_method("GDBitmapText", "width@1", (void*) GDBitmapText_width);
    java_register_method("GDBitmapText", "height", (void*) GDBitmapText_height);
    java_register_method("GDBitmapText", "height()", (void*) GDBitmapText_height);
    java_register_method("GDBitmapText", "height@1", (void*) GDBitmapText_height);
    java_register_method("GDBitmapText", "setTint", (void*) GDBitmapText_setTint);
    java_register_method("GDBitmapText", "setTint(int|)", (void*) GDBitmapText_setTint);
    java_register_method("GDBitmapText", "setTint@2", (void*) GDBitmapText_setTint);
    java_register_method("GDBitmapText", "wordWidth", (void*) GDBitmapText_wordWidth);
    java_register_method("GDBitmapText", "wordWidth(int|)", (void*) GDBitmapText_wordWidth);
    java_register_method("GDBitmapText", "wordWidth@2", (void*) GDBitmapText_wordWidth);
    java_register_method("GDBitmapText", "colorGlyphs", (void*) GDBitmapText_colorGlyphs);
    java_register_method("GDBitmapText", "colorGlyphs(String|int|)", (void*) GDBitmapText_colorGlyphs);
    java_register_method("GDBitmapText", "colorGlyphs@3", (void*) GDBitmapText_colorGlyphs);
    java_register_method("GDBitmapText", "setText", (void*) GDBitmapText_setText);
    java_register_method("GDBitmapText", "setText(String|)", (void*) GDBitmapText_setText);
    java_register_method("GDBitmapText", "setText@2", (void*) GDBitmapText_setText);
    java_register_method("GDBitmapText", "drawGlyph", (void*) GDBitmapText_drawGlyph);
    java_register_method("GDBitmapText", "drawGlyph(int[]|int|int|)", (void*) GDBitmapText_drawGlyph);
    java_register_method("GDBitmapText", "drawGlyph@4", (void*) GDBitmapText_drawGlyph);
    java_register_method("GDBitmapText", "outline", (void*) GDBitmapText_outline);
    java_register_method("GDBitmapText", "outline(int[]|int|int|)", (void*) GDBitmapText_outline);
    java_register_method("GDBitmapText", "outline@4", (void*) GDBitmapText_outline);
    java_register_method("GDBitmapText", "paint", (void*) GDBitmapText_paint);
    java_register_method("GDBitmapText", "paint(Graphics|int|int|)", (void*) GDBitmapText_paint);
    java_register_method("GDBitmapText", "paint@4", (void*) GDBitmapText_paint);
    registered = true;
}

static void GDBitmapText_initFields(GDBitmapText* this) {
    J_S(J_SET(this->glyphs, J_X(HashMap_new())));
    
    
    
    
    J_S(J_SET(this->atlas, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->mask, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    J_S(J_SET(this->text, ""));
    J_S(J_SET(this->recolor, true));
    J_S(J_SET(this->outlined, ""));
    
    
    J_S(J_SET(this->buttonPixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDBitmapText_buttonOutline(GDBitmapText* this, int32_t thickness, const char* color) {
        if (J_X(this == J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY))) {
            return;
        }
        int32_t edge = J_X(J_X((J_X(thickness > 0 && J_X(!J_X((color[0] == '\0')))) ? J_X(GDRichText_rgb(color)) : 0)));
        if (J_X(J_X(J_F(this->buttonThickness) == thickness) && J_X(J_F(this->buttonColor) == edge))) {
            return;
        }
        J_S(J_SET(this->buttonThickness, thickness));
        J_S(J_SET(this->buttonColor, edge));
        J_S(J_SET(this->recolor, true));
}


void GDBitmapText_init(GDBitmapText* this) {
    GDBitmapText_register();
    GDBitmapText_staticInit();
    GDBitmapText_initFields(this);
}

GDBitmapText* GDBitmapText_new(void) {
    GDBitmapText* this = JAVA_NEW(GDBitmapText);
    GDBitmapText_init(this);
    return this;
}


void GDBitmapText_init6(GDBitmapText* this, const char* asset, const char* metrics, double scale, int32_t wrap, int32_t tint, const char* initial) {
    GDBitmapText_register();
    GDBitmapText_staticInit();
    GDBitmapText_initFields(this);
        J_VAR(Image*, image, J_X(GDWorldImage_load(asset)));
        J_S(J_SET(this->atlasWidth, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->atlas, J_X(JAVA_ARRAY_NEW(int32_t, J_X(({ auto jo1 = J_X(J_F(this->atlasWidth)); jo1 * J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })); }))))));
        J_S(({ auto jo2 = J_X(J_F(this->atlas)); auto jo3 = J_X(J_F(this->atlasWidth)); auto jo4 = J_X(J_F(this->atlasWidth)); ({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, jo2, 0, jo3, 0, 0, jo4, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); }); }));
        J_S(J_SET(this->scale, scale));
        J_S(J_SET(this->wrap, wrap));
        J_S(J_SET(this->tint, tint));
        J_VAR(const char**, fields, J_X(java_string_split(metrics, ",")));
        J_S(J_SET(this->lineHeight, J_X(java_parse_int32(J_F((*JAVA_AT(fields, 0))), 10))));
        for (int32_t i = 1; J_X(i + 7 < J_X(java_array_length(fields))); i += 8) {
            J_VAR(int32_t*, glyph, J_X(JAVA_ARRAY_NEW(int32_t, 7)));
            for (int32_t k = 0; k < 7; k++) {
                J_S(J_SET((*JAVA_AT(glyph, k)), J_X(java_parse_int32(J_F((*JAVA_AT(fields, i + k + 1))), 10))));
            }
            J_S(HashMap_put(J_F(this->glyphs), J_X(java_parse_int32(J_F((*JAVA_AT(fields, i))), 10)), glyph));
        }
        J_VAR(StringBuilder*, value, J_X(StringBuilder_new()));
        if (J_X(!J_X((initial[0] == '\0')))) {
            {
                J_VAR(void*, java_iterable_10, (void*) (J_X(java_string_split(initial, ","))));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(const char*, code, java_iterator_10 == nullptr ? J_F(((const char**) java_iterable_10)[java_index_10]) : (const char*) java_iterator_next(java_iterator_10));
                J_S(StringBuilder_append(value, J_X(((uint16_t) J_X(java_parse_int32(code, 10))))));
                }
            }
        }
        J_S(((typeof(&GDBitmapText_setText)) java_virtual_method(this, "setText", "setText(String|)", (void*) &GDBitmapText_setText))(this, J_X(java_to_string(value))));
}

GDBitmapText* GDBitmapText_new6(const char* asset, const char* metrics, double scale, int32_t wrap, int32_t tint, const char* initial) {
    GDBitmapText* this = JAVA_NEW(GDBitmapText);
    GDBitmapText_init6(this, asset, metrics, scale, wrap, tint, initial);
    return this;
}


const char* GDBitmapText_text(GDBitmapText* this) {
        return J_X(J_F(this->text));
}


int32_t GDBitmapText_tint(GDBitmapText* this) {
        return J_X(J_F(this->tint));
}


int32_t GDBitmapText_width(GDBitmapText* this) {
        return J_X(J_F(this->width));
}


int32_t GDBitmapText_height(GDBitmapText* this) {
        return J_X(J_F(this->height));
}


void GDBitmapText_setTint(GDBitmapText* this, int32_t color) {
        if (J_X(J_X(this != J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY)) && J_X(J_F(this->tint) != color))) {
            J_S(J_SET(this->tint, color));
            J_S(J_SET(this->recolor, true));
        }
}


static int32_t GDBitmapText_wordWidth(GDBitmapText* this, int32_t start) {
        int32_t length = 0;
        for (int32_t i = start; J_X(J_X(i < J_X(((int32_t) strlen(J_F(this->text))))) && J_X(!J_X(isspace(J_X(java_string_charAt(J_F(this->text), i)))))); i++) {
            J_VAR(int32_t*, glyph, J_X(HashMap_get(J_F(this->glyphs), JAVA_BOX(J_X(((int32_t) J_X(java_string_charAt(J_F(this->text), i))))))));
            if (glyph != nullptr) {
                J_S(length += J_F((*JAVA_AT(glyph, 6))));
            }
        }
        return length;
}


void GDBitmapText_colorGlyphs(GDBitmapText* this, const char* symbols, int32_t rgb) {
        J_S(J_SET(this->outlined, ((rgb & 0xffffff) == 0xffffff ? symbols : "")));
        for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(symbols)))); i++) {
            J_VAR(int32_t*, glyph, J_X(HashMap_get(J_F(this->glyphs), JAVA_BOX(J_X(((int32_t) J_X(java_string_charAt(symbols, i))))))));
            if (glyph == nullptr) {
                continue;
            }
            for (int32_t y = 0; J_X(y < J_F((*JAVA_AT(glyph, 3)))); y++) {
                int32_t start = J_X(J_X(J_X((J_X(J_F((*JAVA_AT(glyph, 1))) + y)) * J_F(this->atlasWidth)) + J_F((*JAVA_AT(glyph, 0)))));
                for (int32_t x = 0; J_X(x < J_F((*JAVA_AT(glyph, 2)))); x++) {
                    J_S(J_SET((*JAVA_AT(J_F(this->atlas), start + x)), J_X((J_X(J_L((*JAVA_AT(J_F(this->atlas), start + x))) & ((int32_t) 0xff000000u))) | (rgb & 0xffffff))));
                }
            }
        }
}


void GDBitmapText_setText(GDBitmapText* this, const char* value) {
        if (J_X(J_X(this == J_LS(GDBitmapText_staticInit(), GDBitmapText_EMPTY)) || J_X(java_string_equals(J_F(this->text), value)))) {
            return;
        }
        J_S(J_SET(this->text, value));
        int32_t maxWidth = 0;
        for (int32_t pass = 0; pass < 2; pass++) {
            int32_t x = 0;
            int32_t y = 0;
            for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(value)))); i++) {
                uint16_t letter = J_X(J_X(java_string_charAt(value, i)));
                if (letter == u'\n') {
                    x = 0;
                    J_S(y += J_F(this->lineHeight));
                    continue;
                }
                J_VAR(int32_t*, glyph, J_X(HashMap_get(J_F(this->glyphs), JAVA_BOX(((int32_t) letter)))));
                if (glyph == nullptr) {
                    continue;
                }
                if (J_X(J_X(J_X(J_X(J_X(J_F(this->wrap) > 0) && x > 0) && i > 0) && J_X(isspace(J_X(java_string_charAt(value, i - 1))))) && J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X((J_X(x + J_X(GDBitmapText_wordWidth(this, i))))); ((double) jo2) * J_F(this->scale); }))); (bool) (jo1 > ((double) J_F(this->wrap))); })))) {
                    x = 0;
                    J_S(y += J_F(this->lineHeight));
                }
                if (pass == 1) {
                    if (J_X(J_X(java_string_indexOf(J_F(this->outlined), letter)) >= 0)) {
                        J_S(GDBitmapText_outline(this, glyph, J_X(x + J_F((*JAVA_AT(glyph, 4)))), J_X(y + J_F((*JAVA_AT(glyph, 5))))));
                    }
                    J_S(GDBitmapText_drawGlyph(this, glyph, J_X(x + J_F((*JAVA_AT(glyph, 4)))), J_X(y + J_F((*JAVA_AT(glyph, 5))))));
                }
                J_S(maxWidth = J_X(JAVA_MAX(maxWidth, J_X(J_X(x + J_F((*JAVA_AT(glyph, 4)))) + J_F((*JAVA_AT(glyph, 2)))))));
                J_S(x += J_F((*JAVA_AT(glyph, 6))));
            }
            if (pass == 0) {
                J_S(J_SET(this->width, J_X(JAVA_MAX(1, J_X(java_double_to_int32(J_X(ceil(J_X(((double) maxWidth) * J_F(this->scale))))))))));
                J_S(J_SET(this->height, J_X(JAVA_MAX(1, J_X(java_double_to_int32(J_X(ceil(J_X(((double) (J_X(y + J_F(this->lineHeight)))) * J_F(this->scale))))))))));
                J_S(J_SET(this->mask, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
                J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(J_F(this->mask)))))));
            }
        }
        J_S(J_SET(this->recolor, true));
}


static void GDBitmapText_drawGlyph(GDBitmapText* this, int32_t* glyph, int32_t dx, int32_t dy) {
        int32_t left = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) dx) * J_F(this->scale)))))));
        int32_t top = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) dy) * J_F(this->scale)))))));
        for (int32_t y = 0; J_X(J_X(((double) y) < J_X(((double) J_F((*JAVA_AT(glyph, 3)))) * J_F(this->scale))) && J_X(top + y < J_F(this->height))); y++) {
            if (top + y < 0) {
                continue;
            }
            for (int32_t x = 0; J_X(J_X(((double) x) < J_X(((double) J_F((*JAVA_AT(glyph, 2)))) * J_F(this->scale))) && J_X(left + x < J_F(this->width))); x++) {
                if (left + x < 0) {
                    continue;
                }
                int32_t pixel = J_X(J_L((*JAVA_AT(J_F(this->atlas), J_X(J_X(J_X((J_X(J_F((*JAVA_AT(glyph, 1))) + J_X(java_double_to_int32((J_X(((double) y) / J_F(this->scale))))))) * J_F(this->atlasWidth)) + J_F((*JAVA_AT(glyph, 0)))) + J_X(java_double_to_int32((J_X(((double) x) / J_F(this->scale))))))))));
                if (J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (24)))) != 0)) {
                    J_S(J_SET((*JAVA_AT(J_F(this->mask), J_X(J_X(J_X((top + y) * J_F(this->width)) + left) + x))), pixel));
                }
            }
        }
}


static void GDBitmapText_outline(GDBitmapText* this, int32_t* glyph, int32_t dx, int32_t dy) {
        int32_t left = J_X(J_X(java_double_to_int32((J_X(((double) dx) * J_F(this->scale))))));
        int32_t top = J_X(J_X(java_double_to_int32((J_X(((double) dy) * J_F(this->scale))))));
        for (int32_t y = 0; J_X(((double) y) < J_X(((double) J_F((*JAVA_AT(glyph, 3)))) * J_F(this->scale))); y++) {
            for (int32_t x = 0; J_X(((double) x) < J_X(((double) J_F((*JAVA_AT(glyph, 2)))) * J_F(this->scale))); x++) {
                int32_t pixel = J_X(J_L((*JAVA_AT(J_F(this->atlas), J_X(J_X(J_X((J_X(J_F((*JAVA_AT(glyph, 1))) + J_X(java_double_to_int32((J_X(((double) y) / J_F(this->scale))))))) * J_F(this->atlasWidth)) + J_F((*JAVA_AT(glyph, 0)))) + J_X(java_double_to_int32((J_X(((double) x) / J_F(this->scale))))))))));
                if (J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (24)))) < 128)) {
                    continue;
                }
                for (int32_t row = J_X(J_X(JAVA_MAX(0, top + y - 1))); J_X(row <= J_X(JAVA_MIN(J_X(J_F(this->height) - 1), top + y + 1))); row++) {
                    for (int32_t col = J_X(J_X(JAVA_MAX(0, left + x - 1))); J_X(col <= J_X(JAVA_MIN(J_X(J_F(this->width) - 1), left + x + 1))); col++) {
                        int32_t index = J_X(J_X(J_X(row * J_F(this->width)) + col));
                        if (J_X(J_L((*JAVA_AT(J_F(this->mask), index))) == 0)) {
                            J_S(J_SET((*JAVA_AT(J_F(this->mask), index)), ((int32_t) 0xff202020u)));
                        }
                    }
                }
            }
        }
}


void GDBitmapText_paint(GDBitmapText* this, Graphics* graphics, int32_t x, int32_t y) {
        if (J_X(J_X(java_array_length(J_F(this->pixels))) == 0)) {
            return;
        }
        if (J_F(this->recolor)) {
            if (J_X(J_X(J_F(this->buttonThickness) > 0) && J_X(J_X(java_array_length(J_F(this->buttonPixels))) != J_X(java_array_length(J_F(this->mask)))))) {
                J_S(J_SET(this->buttonPixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(J_F(this->mask)))))));
            }
            for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->mask)))); i++) {
                int32_t pixel = J_X(J_L((*JAVA_AT(J_F(this->mask), i))));
                if (J_X(J_F(this->buttonThickness) > 0)) {
                    J_S(J_SET((*JAVA_AT(J_F(this->buttonPixels), i)), J_X((pixel & ((int32_t) 0xff000000u)) | (J_X(J_F(this->buttonColor) & 0xffffff)))));
                }
                int32_t red = J_X(J_X(J_X((J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (16)))) & 255)) * (J_X((J_X(java_int32_unsigned_shift(J_F(this->tint), (int32_t) (16)))) & 255))) / 255));
                int32_t green = J_X(J_X(J_X((J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (8)))) & 255)) * (J_X((J_X(java_int32_unsigned_shift(J_F(this->tint), (int32_t) (8)))) & 255))) / 255));
                int32_t blue = J_X(J_X(J_X((pixel & 255) * (J_X(J_F(this->tint) & 255))) / 255));
                J_S(J_SET((*JAVA_AT(J_F(this->pixels), i)), (pixel & ((int32_t) 0xff000000u)) | (red << 16) | (green << 8) | blue));
            }
            J_S(J_SET(this->recolor, false));
        }
        if (J_X(J_F(this->buttonThickness) > 0)) {
            for (int32_t step = 0; step < 16; step++) {
                int32_t dx = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->buttonThickness)) * J_X(cos(J_X(J_X(((double) step) * J_X((Math_staticInit(), Math_PI))) / 8.0)))))))));
                int32_t dy = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->buttonThickness)) * J_X(sin(J_X(J_X(((double) step) * J_X((Math_staticInit(), Math_PI))) / 8.0)))))))));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->buttonPixels), 0, J_F(this->width), x + dx, y + dy, J_F(this->width), J_F(this->height), true); }));
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, J_F(this->width), x, y, J_F(this->width), J_F(this->height), true); }));
}

