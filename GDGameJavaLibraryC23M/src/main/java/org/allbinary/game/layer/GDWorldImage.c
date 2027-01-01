// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDWorldImage.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"


    
static GDWorldImage_Source* GDWorldImage_loader;
JAVA_REFS_OF(GDWorldImage, nullptr, JAVA_FIELD_OFFSET(GDWorldImage, source), JAVA_FIELD_OFFSET(GDWorldImage, width), JAVA_FIELD_OFFSET(GDWorldImage, height), JAVA_FIELD_OFFSET(GDWorldImage, original), JAVA_FIELD_OFFSET(GDWorldImage, suppliedFrame), JAVA_FIELD_OFFSET(GDWorldImage, rotated), JAVA_FIELD_OFFSET(GDWorldImage, lastWidth), JAVA_FIELD_OFFSET(GDWorldImage, lastHeight), JAVA_FIELD_OFFSET(GDWorldImage, lastAngle), JAVA_FIELD_OFFSET(GDWorldImage, panelPixels), JAVA_FIELD_OFFSET(GDWorldImage, panelWidth), JAVA_FIELD_OFFSET(GDWorldImage, panelHeight), JAVA_FIELD_OFFSET(GDWorldImage, panelBorders), JAVA_FIELD_OFFSET(GDWorldImage, tiledPanel), JAVA_FIELD_OFFSET(GDWorldImage, lastAlpha), JAVA_FIELD_OFFSET(GDWorldImage, translucent), JAVA_FIELD_OFFSET(GDWorldImage, repeated), JAVA_FIELD_OFFSET(GDWorldImage, lastTint), -1);









static int32_t GDWorldImage_panelCoordinate(int32_t position, int32_t span, int32_t sourceSpan, int32_t start, int32_t end, bool tiled);


static Image* GDWorldImage_tileImage(GDWorldImage* this, int32_t opacity);

static Image* GDWorldImage_repeatedTile(GDWorldImage* this);



static int32_t GDWorldImage_tint(int32_t pixel, int32_t tint);



static void GDWorldImage_staticInitBody(void) {
    J_S(J_SET(GDWorldImage_loader, J_X(GDWorldImage_Source_new())));
}

void GDWorldImage_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDWorldImage", GDWorldImage_staticInitBody);
}

void GDWorldImage_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWorldImage", nullptr);
    java_register_class_name("GDWorldImage", "org.allbinary.game.layer.GDWorldImage");
    java_register_method("GDWorldImage", "setFrame", (void*) GDWorldImage_setFrame);
    java_register_method("GDWorldImage", "setFrame(int[]|)", (void*) GDWorldImage_setFrame);
    java_register_method("GDWorldImage", "setFrame@2", (void*) GDWorldImage_setFrame);
    java_register_method("GDWorldImage", "getSource", (void*) GDWorldImage_getSource);
    java_register_method("GDWorldImage", "getSource()", (void*) GDWorldImage_getSource);
    java_register_method("GDWorldImage", "getSource@1", (void*) GDWorldImage_getSource);
    java_register_method("GDWorldImage", "filter", (void*) GDWorldImage_filter);
    java_register_method("GDWorldImage", "filter(String|int|int|)", (void*) GDWorldImage_filter);
    java_register_method("GDWorldImage", "filter@4", (void*) GDWorldImage_filter);
    java_register_method("GDWorldImage", "panel", (void*) GDWorldImage_panel);
    java_register_method("GDWorldImage", "panel(Graphics|int|int|int|int|int[]|boolean|)", (void*) GDWorldImage_panel);
    java_register_method("GDWorldImage", "panel@8", (void*) GDWorldImage_panel);
    java_register_method("GDWorldImage", "tileImage", (void*) GDWorldImage_tileImage);
    java_register_method("GDWorldImage", "tileImage(int|)", (void*) GDWorldImage_tileImage);
    java_register_method("GDWorldImage", "tileImage@2", (void*) GDWorldImage_tileImage);
    java_register_method("GDWorldImage", "repeatedTile", (void*) GDWorldImage_repeatedTile);
    java_register_method("GDWorldImage", "repeatedTile()", (void*) GDWorldImage_repeatedTile);
    java_register_method("GDWorldImage", "repeatedTile@1", (void*) GDWorldImage_repeatedTile);
    java_register_method("GDWorldImage", "tile", (void*) GDWorldImage_tile);
    java_register_method("GDWorldImage", "tile(Graphics|int|int|int|int|int|int|int|)", (void*) GDWorldImage_tile);
    java_register_method("GDWorldImage", "tile@9", (void*) GDWorldImage_tile);
    java_register_method("GDWorldImage", "region", (void*) GDWorldImage_region);
    java_register_method("GDWorldImage", "region(Graphics|int|int|int|int|int|int|)", (void*) GDWorldImage_region);
    java_register_method("GDWorldImage", "region@8", (void*) GDWorldImage_region);
    java_register_method("GDWorldImage", "draw", (void*) GDWorldImage_draw7);
    java_register_method("GDWorldImage", "draw(Graphics|int|int|int|int|int|)", (void*) GDWorldImage_draw7);
    java_register_method("GDWorldImage", "draw@7", (void*) GDWorldImage_draw7);
    java_register_method("GDWorldImage", "draw(Graphics|int|int|int|int|int|int|)", (void*) GDWorldImage_draw8);
    java_register_method("GDWorldImage", "draw@8", (void*) GDWorldImage_draw8);
    registered = true;
}

static void GDWorldImage_initFields(GDWorldImage* this) {
    
    
    
    J_S(J_SET(this->original, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    J_S(J_SET(this->rotated, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    J_S(J_SET(this->lastAngle, -1));
    J_S(J_SET(this->panelPixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    J_S(J_SET(this->panelBorders, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    J_S(J_SET(this->lastAlpha, 255));
    J_S(J_SET(this->translucent, J_X(JAVA_ARRAY_NEW(Image*, 0))));
    J_S(J_SET(this->repeated, J_X(JAVA_ARRAY_NEW(Image*, 0))));
    J_S(J_SET(this->lastTint, ((int32_t) 0xffffffffu)));
}


// synchronized
void GDWorldImage_setFrame(GDWorldImage* this, int32_t* pixels) {
    const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = this; java_monitor_enter(c23_monitor);
        if (J_X(J_X(java_array_length(pixels)) != J_X(J_F(this->width) * J_F(this->height)))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Incorrect frame dimensions")));
        }
        if (J_X(J_X(java_array_length(J_F(this->original))) != J_X(java_array_length(pixels)))) {
            J_S(J_SET(this->original, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(pixels))))));
        }
        J_S(java_array_copy(pixels, 0, J_F(this->original), 0, J_X(java_array_length(pixels))));
        J_S(J_SET(this->suppliedFrame, true));
        J_S(J_SET(this->lastAngle, -1));
}


void GDWorldImage_install(GDWorldImage_Source* loader) {
    GDWorldImage_staticInit();
        J_S(J_SET(GDWorldImage_loader, loader));
}


// throws Exception
Image* GDWorldImage_load(const char* resource) {
    GDWorldImage_staticInit();
        return J_X(J_X(({ void* c23_receiver = (void*) (J_LS(GDWorldImage_staticInit(), GDWorldImage_loader)); ((typeof(&GDWorldImage_Source_load)) java_virtual_method(c23_receiver, "load", "load(String|)", (void*) &GDWorldImage_Source_load))(c23_receiver, resource); })));
}


void GDWorldImage_init(GDWorldImage* this, const char* resource) {
    GDWorldImage_register();
    GDWorldImage_staticInit();
    GDWorldImage_initFields(this);
        J_S(J_SET(this->source, J_X(GDWorldImage_load(resource))));
        J_S(J_SET(this->width, J_X(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->height, J_X(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))));
}

GDWorldImage* GDWorldImage_new(const char* resource) {
    GDWorldImage* this = JAVA_NEW(GDWorldImage);
    GDWorldImage_init(this, resource);
    return this;
}


Image* GDWorldImage_getSource(GDWorldImage* this) {
        return J_X(J_F(this->source));
}


void GDWorldImage_init1(GDWorldImage* this, Image* image) {
    GDWorldImage_register();
    GDWorldImage_staticInit();
    GDWorldImage_initFields(this);
        J_S(J_SET(this->source, image));
        J_S(J_SET(this->width, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->height, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))));
}

GDWorldImage* GDWorldImage_new1(Image* image) {
    GDWorldImage* this = JAVA_NEW(GDWorldImage);
    GDWorldImage_init1(this, image);
    return this;
}


GDWorldImage* GDWorldImage_filter(GDWorldImage* this, const char* type, int32_t amount, int32_t color) {
        J_VAR(int32_t*, pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height)))));
        J_VAR(int32_t*, result, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(pixels)))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, pixels, 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
        int32_t size = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MIN(amount, J_X(JAVA_MAX(J_F(this->width), J_F(this->height))))))));
        bool pixelate = J_X(J_X(java_string_equals(type, "Pixelate")));
        for (int32_t y = 0; J_X(y < J_F(this->height)); y++) {
            for (int32_t x = 0; J_X(x < J_F(this->width)); x++) {
                int32_t index = J_X(J_X(J_X(y * J_F(this->width)) + x));
                if (pixelate) {
                    int32_t sx = J_X(J_X(JAVA_MIN(J_X(J_F(this->width) - 1), J_X(J_X(J_X(java_int32_divide(x, size)) * size) + size / 2))));
                    int32_t sy = J_X(J_X(JAVA_MIN(J_X(J_F(this->height) - 1), J_X(J_X(J_X(java_int32_divide(y, size)) * size) + size / 2))));
                    J_S(J_SET((*JAVA_AT(result, index)), J_L((*JAVA_AT(pixels, J_X(J_X(sy * J_F(this->width)) + sx))))));
                } else {
                    J_S(J_SET((*JAVA_AT(result, index)), J_F((*JAVA_AT(pixels, index)))));
                    if (J_X((J_X(java_int32_unsigned_shift(J_F((*JAVA_AT(pixels, index))), (int32_t) (24)))) > 0)) {
                        continue;
                    }
                    for (int32_t row = J_X(J_X(JAVA_MAX(0, y - size))); J_X(row <= J_X(JAVA_MIN(J_X(J_F(this->height) - 1), y + size))); row++) {
                        for (int32_t col = J_X(J_X(JAVA_MAX(0, x - size))); J_X(col <= J_X(JAVA_MIN(J_X(J_F(this->width) - 1), x + size))); col++) {
                            if (J_X((col - x) * (col - x) + (row - y) * (row - y) <= size * size && J_X((J_X(java_int32_unsigned_shift(J_L((*JAVA_AT(pixels, J_X(J_X(row * J_F(this->width)) + col)))), (int32_t) (24)))) > 0))) {
                                J_S(J_SET((*JAVA_AT(result, index)), color));
                                break;
                            }
                        }
                        if (J_X(J_F((*JAVA_AT(result, index))) == color)) {
                            break;
                        }
                    }
                }
            }
        }
        return J_X(J_X(GDWorldImage_new1(J_X(Image_createRGBImage(result, J_F(this->width), J_F(this->height), true)))));
}


static int32_t GDWorldImage_panelCoordinate(int32_t position, int32_t span, int32_t sourceSpan, int32_t start, int32_t end, bool tiled) {
    GDWorldImage_staticInit();
        int32_t first = J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(start, J_X(JAVA_MIN(sourceSpan, span)))))));
        int32_t last = J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(end, J_X(J_X(JAVA_MIN(sourceSpan, span)) - first))))));
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        int32_t center = sourceSpan - first - last;
        if (center <= 0) {
            return J_X(J_X(JAVA_MIN(first, sourceSpan - 1)));
        }
        return J_X(J_X(first + (J_X((tiled ? J_X(java_int32_remainder((position - first), center)) : J_X(java_int32_divide((position - first) * center, (span - first - last))))))));
}


void GDWorldImage_panel(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, int32_t* borders, bool tiled) {
        if (w <= 0 || h <= 0 || ((int64_t) w) * ((int64_t) h) > 4194304LL) {
            return;
        }
        if (J_X(J_X(J_X(J_X(J_F(this->panelWidth) != w) || J_X(J_F(this->panelHeight) != h)) || J_X(J_F(this->panelBorders) != borders)) || J_X(J_F(this->tiledPanel) != tiled))) {
            if (J_X(J_X(java_array_length(J_F(this->original))) == 0)) {
                J_S(J_SET(this->original, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
                J_S(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, J_F(this->original), 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
            }
            if (J_X(J_X(java_array_length(J_F(this->panelPixels))) != w * h)) {
                J_S(J_SET(this->panelPixels, J_X(JAVA_ARRAY_NEW(int32_t, w * h))));
            }
            for (int32_t row = 0; row < h; row++) {
                int32_t sy = J_X(J_X(GDWorldImage_panelCoordinate(row, h, J_F(this->height), J_F((*JAVA_AT(borders, 1))), J_F((*JAVA_AT(borders, 3))), tiled)));
                for (int32_t col = 0; col < w; col++) {
                    int32_t sx = J_X(J_X(GDWorldImage_panelCoordinate(col, w, J_F(this->width), J_F((*JAVA_AT(borders, 0))), J_F((*JAVA_AT(borders, 2))), tiled)));
                    J_S(J_SET((*JAVA_AT(J_F(this->panelPixels), row * w + col)), J_L((*JAVA_AT(J_F(this->original), J_X(J_X(sy * J_F(this->width)) + sx))))));
                }
            }
            J_S(J_SET(this->panelWidth, w));
            J_S(J_SET(this->panelHeight, h));
            J_S(J_SET(this->panelBorders, borders));
            J_S(J_SET(this->tiledPanel, tiled));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->panelPixels), 0, w, x, y, w, h, true); }));
}


static Image* GDWorldImage_tileImage(GDWorldImage* this, int32_t opacity) {
        if (opacity >= 255) {
            return J_X(J_F(this->source));
        }
        if (J_X(J_F(this->lastAlpha) != opacity)) {
            J_VAR(int32_t*, tinted, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height)))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, tinted, 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
            for (int32_t i = 0; J_X(i < J_X(java_array_length(tinted))); i++) {
                int32_t alpha = J_X(J_X(J_X((J_X(java_int32_unsigned_shift(J_F((*JAVA_AT(tinted, i))), (int32_t) (24)))) * opacity) / 255));
                J_S(J_SET((*JAVA_AT(tinted, i)), J_X((J_X(J_F((*JAVA_AT(tinted, i))) & 0xffffff)) | (alpha << 24))));
            }
            J_S(J_SET(this->translucent, J_X(((Image**) JAVA_ARRAY_FROM(Image*, 1, (Image*[]){ J_X(Image_createRGBImage(tinted, J_F(this->width), J_F(this->height), true)) })))));
            J_S(J_SET(this->lastAlpha, opacity));
        }
        return J_X(J_L((*JAVA_AT(J_F(this->translucent), 0))));
}


static Image* GDWorldImage_repeatedTile(GDWorldImage* this) {
        if (J_X(J_X(java_array_length(J_F(this->repeated))) == 0)) {
            int32_t width = J_X(J_X(J_X(java_int32_divide(256, J_F(this->width))) * J_F(this->width)));
            int32_t height = J_X(J_X(J_X(java_int32_divide(256, J_F(this->height))) * J_F(this->height)));
            J_VAR(int32_t*, sourcePixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height)))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, sourcePixels, 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
            J_VAR(int32_t*, pixels, J_X(JAVA_ARRAY_NEW(int32_t, width * height)));
            for (int32_t y = 0; y < height; y++) {
                for (int32_t x = 0; x < width; J_S(x += J_F(this->width))) {
                    J_S(java_array_copy(sourcePixels, J_X((J_X(java_int32_remainder(y, J_F(this->height)))) * J_F(this->width)), pixels, y * width + x, J_F(this->width)));
                }
            }
            J_S(J_SET(this->repeated, J_X(((Image**) JAVA_ARRAY_FROM(Image*, 1, (Image*[]){ J_X(Image_createRGBImage(pixels, width, height, true)) })))));
        }
        return J_X(J_L((*JAVA_AT(J_F(this->repeated), 0))));
}


void GDWorldImage_tile(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, int32_t offsetX, int32_t offsetY, int32_t opacity) {
        if (opacity <= 0) {
            return;
        }
        bool repeat = J_X(J_X(J_X(J_X(J_X(J_X(J_X(J_X(!J_F(this->suppliedFrame)) && opacity >= 255) && J_X(J_F(this->width) > 0)) && J_X(J_F(this->height) > 0)) && J_X(J_F(this->width) <= 128)) && J_X(J_F(this->height) <= 128)) && ((int64_t) w) * ((int64_t) h) > 256LL * 256LL));
        J_VAR(Image*, tile, J_X((J_F(this->suppliedFrame) ? J_F(this->source) : J_X((repeat ? J_X(GDWorldImage_repeatedTile(this)) : J_X(GDWorldImage_tileImage(this, opacity)))))));
        int32_t tileWidth = J_X(J_X(({ void* c23_receiver = (void*) (tile); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); })));
        int32_t tileHeight = J_X(J_X(({ void* c23_receiver = (void*) (tile); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })));
        int32_t left = J_X(J_X(JAVA_MAX(x, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })))));
        int32_t top = J_X(J_X(JAVA_MAX(y, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })))));
        int32_t right = J_X(J_X(JAVA_MIN(x + w, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo1 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); })))));
        int32_t bottom = J_X(J_X(JAVA_MIN(y + h, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); })))));
        for (int32_t row = top; row < bottom; ) {
            int32_t sy = J_X(J_X(java_math_floorMod(row - y + offsetY, tileHeight)));
            int32_t rows = J_X(J_X(JAVA_MIN(tileHeight - sy, bottom - row)));
            for (int32_t col = left; col < right; ) {
                int32_t sx = J_X(J_X(java_math_floorMod(col - x + offsetX, tileWidth)));
                int32_t columns = J_X(J_X(JAVA_MIN(tileWidth - sx, right - col)));
                if (J_F(this->suppliedFrame)) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->original), sy * tileWidth + sx, tileWidth, col, row, columns, rows, true); }));
                } else {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRegion)) java_virtual_method(c23_receiver, "drawRegion", "drawRegion(Image|int|int|int|int|int|int|int|int|)", (void*) &Graphics_drawRegion))(c23_receiver, tile, sx, sy, columns, rows, 0, col, row, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
                }
                col += columns;
            }
            row += rows;
        }
}


void GDWorldImage_region(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t maskX, int32_t maskY, int32_t maskWidth, int32_t maskHeight) {
        int32_t left = J_X(J_X(JAVA_MAX(x, maskX)));
        int32_t top = J_X(J_X(JAVA_MAX(y, maskY)));
        int32_t right = J_X(J_X(JAVA_MIN(J_X(x + J_F(this->width)), maskX + maskWidth)));
        int32_t bottom = J_X(J_X(JAVA_MIN(J_X(y + J_F(this->height)), maskY + maskHeight)));
        if (left < right && top < bottom) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRegion)) java_virtual_method(c23_receiver, "drawRegion", "drawRegion(Image|int|int|int|int|int|int|int|int|)", (void*) &Graphics_drawRegion))(c23_receiver, J_F(this->source), left - x, top - y, right - left, bottom - top, 0, left, top, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
        }
}


static int32_t GDWorldImage_tint(int32_t pixel, int32_t tint) {
    GDWorldImage_staticInit();
        if (tint == ((int32_t) 0xffffffffu)) {
            return pixel;
        }
        int32_t alpha = J_X(J_X(J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (24)))) * (J_X(java_int32_unsigned_shift(tint, (int32_t) (24))))) / 255));
        int32_t red = (pixel >> 16 & 255) * (tint >> 16 & 255) / 255;
        int32_t green = (pixel >> 8 & 255) * (tint >> 8 & 255) / 255;
        int32_t blue = (pixel & 255) * (tint & 255) / 255;
        return alpha << 24 | red << 16 | green << 8 | blue;
}


void GDWorldImage_draw7(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h) {
        J_S(((typeof(&GDWorldImage_draw8)) java_virtual_method(this, "draw@8", "draw(Graphics|int|int|int|int|int|int|)", (void*) &GDWorldImage_draw8))(this, graphics, x, y, angle, w, h, ((int32_t) 0xffffffffu)));
}


// Java overloaded method: C needs a different name
// synchronized
void GDWorldImage_draw8(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h, int32_t tint) {
    const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = this; java_monitor_enter(c23_monitor);
        if (w <= 0 || h <= 0) {
            return;
        }
        int32_t heading = J_X(J_X(java_math_floorMod(angle, 360)));
        if (J_X(J_X(J_X(J_X(J_F(this->suppliedFrame) && heading == 0) && J_X(w == J_F(this->width))) && J_X(h == J_F(this->height))) && tint == ((int32_t) 0xffffffffu))) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->original), 0, w, x, y, w, h, true); }));
            return;
        }
        if (J_X(J_X(!J_F(this->suppliedFrame)) && (J_X((J_X(J_X(tint == ((int32_t) 0xffffffffu) && heading == 0 && J_X(w == J_F(this->width))) && J_X(h == J_F(this->height)))) || ((int64_t) w) * ((int64_t) h) > 1048576LL)))) {
            int32_t left = J_X(J_X(JAVA_MAX(x, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })))));
            int32_t top = J_X(J_X(JAVA_MAX(y, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })))));
            int32_t right = J_X(J_X(JAVA_MIN(J_X(x + J_F(this->width)), J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo1 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); })))));
            int32_t bottom = J_X(J_X(JAVA_MIN(J_X(y + J_F(this->height)), J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); })))));
            if (left < right && top < bottom) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRegion)) java_virtual_method(c23_receiver, "drawRegion", "drawRegion(Image|int|int|int|int|int|int|int|int|)", (void*) &Graphics_drawRegion))(c23_receiver, J_F(this->source), left - x, top - y, right - left, bottom - top, 0, left, top, J_X(J_LS(Graphics_staticInit(), Graphics_LEFT) | J_LS(Graphics_staticInit(), Graphics_TOP))); }));
            }
            return;
        }
        int32_t columns = J_X(J_X((heading == 0 ? w : J_X(java_double_to_int32(J_X(ceil(J_X(hypot(w, h)))))))));
        int32_t rows = (heading == 0 ? h : columns);
        int32_t drawX = x + (w - columns) / 2;
        int32_t drawY = y + (h - rows) / 2;
        if (J_X(J_X(J_X(J_X(drawX + columns <= J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))) || J_X(drawY + rows <= J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })))) || J_X(drawX >= J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo3 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); })))) || J_X(drawY >= J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo4 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); }))))) {
            return;
        }
        if (J_X(J_X(java_array_length(J_F(this->original))) == 0)) {
            J_S(J_SET(this->original, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->source)); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, J_F(this->original), 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height)); }));
        }
        if (J_X(J_X(java_array_length(J_F(this->rotated))) != columns * rows)) {
            J_S(J_SET(this->rotated, J_X(JAVA_ARRAY_NEW(int32_t, columns * rows))));
        }
        if (J_X(J_X(J_X(J_X(J_F(this->lastAngle) != heading) || J_X(J_F(this->lastWidth) != w)) || J_X(J_F(this->lastHeight) != h)) || J_X(J_F(this->lastTint) != tint))) {
            double cos = J_X(J_X(__builtin_cos(J_X(((heading) * 3.14159265358979323846 / 180.0)))));
            double sin = J_X(J_X(__builtin_sin(J_X(((heading) * 3.14159265358979323846 / 180.0)))));
            for (int32_t row = 0; row < rows; row++) {
                double dy = ((double) row) + 0.5 - ((double) rows) * 0.5;
                for (int32_t col = 0; col < columns; col++) {
                    double dx = ((double) col) + 0.5 - ((double) columns) * 0.5;
                    int32_t sx = J_X(J_X(java_double_to_int32(J_X(floor(J_X(J_X(((double) J_F(this->width)) * 0.5) + J_X(J_X((cos * dx + sin * dy) * ((double) J_F(this->width))) / ((double) w))))))));
                    int32_t sy = J_X(J_X(java_double_to_int32(J_X(floor(J_X(J_X(((double) J_F(this->height)) * 0.5) + J_X(J_X((-sin * dx + cos * dy) * ((double) J_F(this->height))) / ((double) h))))))));
                    J_S(({ auto jo5 = J_X(J_F(this->rotated)); J_SET((*JAVA_AT(jo5, row * columns + col)), J_X((J_X(J_X(sx < 0 || sy < 0 || J_X(sx >= J_F(this->width))) || J_X(sy >= J_F(this->height))) ? 0 : J_X(GDWorldImage_tint(J_L((*JAVA_AT(J_F(this->original), J_X(J_X(sy * J_F(this->width)) + sx)))), tint))))); }));
                }
            }
            J_S(J_SET(this->lastWidth, w));
            J_S(J_SET(this->lastHeight, h));
            J_S(J_SET(this->lastAngle, heading));
            J_S(J_SET(this->lastTint, tint));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->rotated), 0, columns, drawX, drawY, columns, rows, true); }));
}


JAVA_REFS_OF(GDWorldImage_Source, nullptr, -1);

    

static void GDWorldImage_Source_staticInitBody(void) {
}

void GDWorldImage_Source_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDWorldImage$Source", GDWorldImage_Source_staticInitBody);
}

void GDWorldImage_Source_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWorldImage_Source", nullptr);
    java_register_class_name("GDWorldImage_Source", "org.allbinary.game.layer.GDWorldImage$Source");
    java_register_method("GDWorldImage_Source", "<new>", (void*) GDWorldImage_Source_new);
    java_register_method("GDWorldImage_Source", "load", (void*) GDWorldImage_Source_load);
    java_register_method("GDWorldImage_Source", "load(String|)", (void*) GDWorldImage_Source_load);
    java_register_method("GDWorldImage_Source", "load@2", (void*) GDWorldImage_Source_load);
    registered = true;
}

void GDWorldImage_Source_init(GDWorldImage_Source* this) {
    GDWorldImage_Source_register();
    GDWorldImage_Source_staticInit();
}

GDWorldImage_Source* GDWorldImage_Source_new(void) {
    GDWorldImage_Source* this = JAVA_NEW(GDWorldImage_Source);
    GDWorldImage_Source_init(this);
    return this;
}
    

    // throws Exception
    Image* GDWorldImage_Source_load(GDWorldImage_Source* this, const char* resource) {
            return J_X(J_X(Image_createImage(J_X(java_concat("/", resource)))));
    }

