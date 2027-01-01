// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDSwtCameraProjection.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/eclipse/swt/graphics/Transform.h"
#include "org/eclipse/swt/graphics/ImageData.h"
#include "org/microemu/device/swt/SwtMutableImage.h"
#include "org/eclipse/swt/widgets/EclipseDisplay.h"
#include "org/microemu/device/swt/SwtDisplayGraphics.h"

#if __has_include("org/eclipse/swt/graphics/EclipseImage.h")
#include "org/eclipse/swt/graphics/EclipseImage.h"
#endif
#if __has_include("org/eclipse/swt/graphics/EclipseImage.h")
#include "org/eclipse/swt/graphics/EclipseImage.h"
#endif
#if __has_include("org/allbinary/game/init/org.h")
#include "org/allbinary/game/init/org.h"
#endif
#if __has_include("org/allbinary/game/init/org.h")
#include "org/allbinary/game/init/org.h"
#endif

typedef struct GDSwtCameraProjection_WidthGraphics GDSwtCameraProjection_WidthGraphics;
struct GDSwtCameraProjection_WidthGraphics {
    SwtDisplayGraphics base;
    float scale;
    int32_t origin;
};
extern const JavaRefs GDSwtCameraProjection_WidthGraphics_refs;


GDSwtCameraProjection_WidthGraphics* GDSwtCameraProjection_WidthGraphics_new(SwtDisplayGraphics* graphics, float scale, int32_t origin);
    
void GDSwtCameraProjection_WidthGraphics_init(GDSwtCameraProjection_WidthGraphics* this, SwtDisplayGraphics* graphics, float scale, int32_t origin);
    
void GDSwtCameraProjection_WidthGraphics_drawImage(GDSwtCameraProjection_WidthGraphics* this, Image* image, int32_t x, int32_t y, int32_t anchor);
#define GDSwtCameraProjection_WidthGraphics_new3 GDSwtCameraProjection_WidthGraphics_new
#define GDSwtCameraProjection_WidthGraphics_init3 GDSwtCameraProjection_WidthGraphics_init
#ifndef GDSwtCameraProjection_WidthGraphics_reset
#define GDSwtCameraProjection_WidthGraphics_reset SwtDisplayGraphics_reset
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_initG
#define GDSwtCameraProjection_WidthGraphics_initG SwtDisplayGraphics_initG
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getImage
#define GDSwtCameraProjection_WidthGraphics_getImage SwtDisplayGraphics_getImage
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getColor
#define GDSwtCameraProjection_WidthGraphics_getColor SwtDisplayGraphics_getColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setColor
#define GDSwtCameraProjection_WidthGraphics_setColor SwtDisplayGraphics_setColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_filteredColor
#define GDSwtCameraProjection_WidthGraphics_filteredColor SwtDisplayGraphics_filteredColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getFont
#define GDSwtCameraProjection_WidthGraphics_getFont SwtDisplayGraphics_getFont
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setFont
#define GDSwtCameraProjection_WidthGraphics_setFont SwtDisplayGraphics_setFont
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_clipRect
#define GDSwtCameraProjection_WidthGraphics_clipRect SwtDisplayGraphics_clipRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setClip
#define GDSwtCameraProjection_WidthGraphics_setClip SwtDisplayGraphics_setClip
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipX
#define GDSwtCameraProjection_WidthGraphics_getClipX SwtDisplayGraphics_getClipX
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipY
#define GDSwtCameraProjection_WidthGraphics_getClipY SwtDisplayGraphics_getClipY
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipHeight
#define GDSwtCameraProjection_WidthGraphics_getClipHeight SwtDisplayGraphics_getClipHeight
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipWidth
#define GDSwtCameraProjection_WidthGraphics_getClipWidth SwtDisplayGraphics_getClipWidth
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawArc
#define GDSwtCameraProjection_WidthGraphics_drawArc SwtDisplayGraphics_drawArc
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawLine
#define GDSwtCameraProjection_WidthGraphics_drawLine SwtDisplayGraphics_drawLine
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRect
#define GDSwtCameraProjection_WidthGraphics_drawRect SwtDisplayGraphics_drawRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRegion
#define GDSwtCameraProjection_WidthGraphics_drawRegion SwtDisplayGraphics_drawRegion
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRGB
#define GDSwtCameraProjection_WidthGraphics_drawRGB SwtDisplayGraphics_drawRGB
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillTriangle
#define GDSwtCameraProjection_WidthGraphics_fillTriangle SwtDisplayGraphics_fillTriangle
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRoundRect
#define GDSwtCameraProjection_WidthGraphics_drawRoundRect SwtDisplayGraphics_drawRoundRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawString
#define GDSwtCameraProjection_WidthGraphics_drawString SwtDisplayGraphics_drawString
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawSubstring
#define GDSwtCameraProjection_WidthGraphics_drawSubstring SwtDisplayGraphics_drawSubstring
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillArc
#define GDSwtCameraProjection_WidthGraphics_fillArc SwtDisplayGraphics_fillArc
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillRect
#define GDSwtCameraProjection_WidthGraphics_fillRect SwtDisplayGraphics_fillRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillRoundRect
#define GDSwtCameraProjection_WidthGraphics_fillRoundRect SwtDisplayGraphics_fillRoundRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_translate
#define GDSwtCameraProjection_WidthGraphics_translate SwtDisplayGraphics_translate
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_clipRect
#define GDSwtCameraProjection_WidthGraphics_clipRect Graphics_clipRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawArc
#define GDSwtCameraProjection_WidthGraphics_drawArc Graphics_drawArc
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawChar
#define GDSwtCameraProjection_WidthGraphics_drawChar Graphics_drawChar
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawChars
#define GDSwtCameraProjection_WidthGraphics_drawChars Graphics_drawChars
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawLine
#define GDSwtCameraProjection_WidthGraphics_drawLine Graphics_drawLine
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRect
#define GDSwtCameraProjection_WidthGraphics_drawRect Graphics_drawRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRoundRect
#define GDSwtCameraProjection_WidthGraphics_drawRoundRect Graphics_drawRoundRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawString
#define GDSwtCameraProjection_WidthGraphics_drawString Graphics_drawString
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawSubstring
#define GDSwtCameraProjection_WidthGraphics_drawSubstring Graphics_drawSubstring
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillArc
#define GDSwtCameraProjection_WidthGraphics_fillArc Graphics_fillArc
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillRect
#define GDSwtCameraProjection_WidthGraphics_fillRect Graphics_fillRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillRoundRect
#define GDSwtCameraProjection_WidthGraphics_fillRoundRect Graphics_fillRoundRect
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getBlueComponent
#define GDSwtCameraProjection_WidthGraphics_getBlueComponent Graphics_getBlueComponent
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipHeight
#define GDSwtCameraProjection_WidthGraphics_getClipHeight Graphics_getClipHeight
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipWidth
#define GDSwtCameraProjection_WidthGraphics_getClipWidth Graphics_getClipWidth
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipX
#define GDSwtCameraProjection_WidthGraphics_getClipX Graphics_getClipX
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getClipY
#define GDSwtCameraProjection_WidthGraphics_getClipY Graphics_getClipY
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getColor
#define GDSwtCameraProjection_WidthGraphics_getColor Graphics_getColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getFont
#define GDSwtCameraProjection_WidthGraphics_getFont Graphics_getFont
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getGreenComponent
#define GDSwtCameraProjection_WidthGraphics_getGreenComponent Graphics_getGreenComponent
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getRedComponent
#define GDSwtCameraProjection_WidthGraphics_getRedComponent Graphics_getRedComponent
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getStrokeStyle
#define GDSwtCameraProjection_WidthGraphics_getStrokeStyle Graphics_getStrokeStyle
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getTranslateX
#define GDSwtCameraProjection_WidthGraphics_getTranslateX Graphics_getTranslateX
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getTranslateY
#define GDSwtCameraProjection_WidthGraphics_getTranslateY Graphics_getTranslateY
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setClip
#define GDSwtCameraProjection_WidthGraphics_setClip Graphics_setClip
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setColor
#define GDSwtCameraProjection_WidthGraphics_setColor Graphics_setColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setColor
#define GDSwtCameraProjection_WidthGraphics_setColor Graphics_setColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setFont
#define GDSwtCameraProjection_WidthGraphics_setFont Graphics_setFont
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setGrayScale
#define GDSwtCameraProjection_WidthGraphics_setGrayScale Graphics_setGrayScale
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_setStrokeStyle
#define GDSwtCameraProjection_WidthGraphics_setStrokeStyle Graphics_setStrokeStyle
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_translate
#define GDSwtCameraProjection_WidthGraphics_translate Graphics_translate
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRegion
#define GDSwtCameraProjection_WidthGraphics_drawRegion Graphics_drawRegion
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_drawRGB
#define GDSwtCameraProjection_WidthGraphics_drawRGB Graphics_drawRGB
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_fillTriangle
#define GDSwtCameraProjection_WidthGraphics_fillTriangle Graphics_fillTriangle
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_copyArea
#define GDSwtCameraProjection_WidthGraphics_copyArea Graphics_copyArea
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getDisplayColor
#define GDSwtCameraProjection_WidthGraphics_getDisplayColor Graphics_getDisplayColor
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_implementationError
#define GDSwtCameraProjection_WidthGraphics_implementationError Graphics_implementationError
#endif
#ifndef GDSwtCameraProjection_WidthGraphics_getGrayScale
#define GDSwtCameraProjection_WidthGraphics_getGrayScale Graphics_getGrayScale
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtCameraProjection_WidthGraphics_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtCameraProjection_WidthGraphics_register(void);

    
    
JAVA_REFS_OF(GDSwtCameraProjection, &GDCameraProjection_refs, -1);










static void GDSwtCameraProjection_staticInitBody(void) {
    GDCameraProjection_staticInit();
}

void GDSwtCameraProjection_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtCameraProjection", GDSwtCameraProjection_staticInitBody);
}

void GDSwtCameraProjection_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtCameraProjection", "GDCameraProjection");
    java_register_class_name("GDSwtCameraProjection", "org.allbinary.game.init.GDSwtCameraProjection");
    java_register_method("GDSwtCameraProjection", "<new>", (void*) GDSwtCameraProjection_new);
    java_register_method("GDSwtCameraProjection", "readFrame", (void*) GDSwtCameraProjection_readFrame);
    java_register_method("GDSwtCameraProjection", "readFrame(Graphics|int[]|int|int|)", (void*) GDSwtCameraProjection_readFrame);
    java_register_method("GDSwtCameraProjection", "readFrame@5", (void*) GDSwtCameraProjection_readFrame);
    java_register_method("GDSwtCameraProjection", "viewport", (void*) GDSwtCameraProjection_viewport);
    java_register_method("GDSwtCameraProjection", "viewport(Graphics|int|int|float|float|)", (void*) GDSwtCameraProjection_viewport);
    java_register_method("GDSwtCameraProjection", "viewport@6", (void*) GDSwtCameraProjection_viewport);
    java_register_method("GDSwtCameraProjection", "supportsSliderRotation", (void*) GDSwtCameraProjection_supportsSliderRotation);
    java_register_method("GDSwtCameraProjection", "supportsSliderRotation()", (void*) GDSwtCameraProjection_supportsSliderRotation);
    java_register_method("GDSwtCameraProjection", "supportsSliderRotation@1", (void*) GDSwtCameraProjection_supportsSliderRotation);
    java_register_method("GDSwtCameraProjection", "rotateSlider", (void*) GDSwtCameraProjection_rotateSlider);
    java_register_method("GDSwtCameraProjection", "rotateSlider(Graphics|double|int|int|int|)", (void*) GDSwtCameraProjection_rotateSlider);
    java_register_method("GDSwtCameraProjection", "rotateSlider@6", (void*) GDSwtCameraProjection_rotateSlider);
    java_register_method("GDSwtCameraProjection", "supportsWidthScale", (void*) GDSwtCameraProjection_supportsWidthScale);
    java_register_method("GDSwtCameraProjection", "supportsWidthScale()", (void*) GDSwtCameraProjection_supportsWidthScale);
    java_register_method("GDSwtCameraProjection", "supportsWidthScale@1", (void*) GDSwtCameraProjection_supportsWidthScale);
    java_register_method("GDSwtCameraProjection", "scaleWidth", (void*) GDSwtCameraProjection_scaleWidth);
    java_register_method("GDSwtCameraProjection", "scaleWidth(Graphics|float|int|)", (void*) GDSwtCameraProjection_scaleWidth);
    java_register_method("GDSwtCameraProjection", "scaleWidth@4", (void*) GDSwtCameraProjection_scaleWidth);
    java_register_method("GDSwtCameraProjection", "reflect", (void*) GDSwtCameraProjection_reflect);
    java_register_method("GDSwtCameraProjection", "reflect(Graphics|double|int|int|)", (void*) GDSwtCameraProjection_reflect);
    java_register_method("GDSwtCameraProjection", "reflect@5", (void*) GDSwtCameraProjection_reflect);
    java_register_method("GDSwtCameraProjection", "transform", (void*) GDSwtCameraProjection_transform);
    java_register_method("GDSwtCameraProjection", "transform(Graphics|double|)", (void*) GDSwtCameraProjection_transform);
    java_register_method("GDSwtCameraProjection", "transform@3", (void*) GDSwtCameraProjection_transform);
    registered = true;
}

void GDSwtCameraProjection_init(GDSwtCameraProjection* this) {
    GDSwtCameraProjection_register();
    GDSwtCameraProjection_staticInit();
    GDCameraProjection_init(&this->base);
}

GDSwtCameraProjection* GDSwtCameraProjection_new(void) {
    GDSwtCameraProjection* this = JAVA_NEW(GDSwtCameraProjection);
    GDSwtCameraProjection_init(this);
    return this;
}


bool GDSwtCameraProjection_readFrame(GDSwtCameraProjection* this, Graphics* graphics, int32_t* pixels, int32_t width, int32_t height) {
        if (J_X(!(J_X(java_instanceof(graphics, "SwtDisplayGraphics"))))) {
            return false;
        }
        J_VAR(SwtDisplayGraphics*, display, ((SwtDisplayGraphics*) graphics));
        if (J_X(!(J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (display); ((typeof(&SwtDisplayGraphics_getImage)) java_virtual_method(c23_receiver, "getImage", "getImage()", (void*) &SwtDisplayGraphics_getImage))(c23_receiver); })), "SwtMutableImage"))))) {
            return false;
        }
        J_VAR(SwtMutableImage*, image, J_X(((SwtMutableImage*) J_X(({ void* c23_receiver = (void*) (display); ((typeof(&SwtDisplayGraphics_getImage)) java_virtual_method(c23_receiver, "getImage", "getImage()", (void*) &SwtDisplayGraphics_getImage))(c23_receiver); })))));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&SwtMutableImage_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &SwtMutableImage_getWidth))(c23_receiver); })) < width) || J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&SwtMutableImage_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &SwtMutableImage_getHeight))(c23_receiver); })) < height))) {
            return false;
        }
        J_VAR(ImageData*, data, J_X(({ void* c23_receiver = (void*) ((J_X(((EclipseImage*) J_X(({ void* c23_receiver = (void*) (image); ((typeof(&SwtMutableImage_getImage)) java_virtual_method(c23_receiver, "getImage", "getImage()", (void*) &SwtMutableImage_getImage))(c23_receiver); })))))); ((typeof(&EclipseImage_getImageData)) java_virtual_method(c23_receiver, "getImageData", "getImageData()", (void*) &EclipseImage_getImageData))(c23_receiver); })));
        if (J_X(!J_L(J_F(data->palette)->isDirect))) {
            return false;
        }
        for (int32_t y = 0; y < height; y++) {
            J_S(ImageData_getPixels(data, 0, y, width, pixels, y * width));
        }
        int32_t red = J_X(J_L(J_F(data->palette)->redMask));
        int32_t green = J_X(J_L(J_F(data->palette)->greenMask));
        int32_t blue = J_X(J_L(J_F(data->palette)->blueMask));
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            int32_t r = J_X(J_X(Integer_numberOfTrailingZeros(red)));
            int32_t g = J_X(J_X(Integer_numberOfTrailingZeros(green)));
            int32_t b = J_X(J_X(Integer_numberOfTrailingZeros(blue)));
            for (int32_t i = 0; i < width * height; i++) {
                int32_t pixel = J_X(J_F((*JAVA_AT(pixels, i))));
                J_S(J_SET((*JAVA_AT(pixels, i)), J_X(J_X((J_X((J_X(java_int32_unsigned_shift((pixel & red), (int32_t) (r)))) << 16)) | (J_X((J_X(java_int32_unsigned_shift((pixel & green), (int32_t) (g)))) << 8))) | (J_X(java_int32_unsigned_shift((pixel & blue), (int32_t) (b)))))));
            }
        }
        return true;
}


bool GDSwtCameraProjection_viewport(GDSwtCameraProjection* this, Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY) {
        if (J_X(!(J_X(java_instanceof(graphics, "SwtDisplayGraphics"))))) {
            return false;
        }
        J_VAR(Transform*, transform, J_X(({ Transform_staticInit(); Transform_new(J_X(EclipseDisplay_getDefault())); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (transform); ((typeof(&Transform_setElements)) java_virtual_method(c23_receiver, "setElements", "setElements(float|float|float|float|float|float|)", (void*) &Transform_setElements))(c23_receiver, scaleX, 0, 0, scaleY, x, y); }));
            J_S(({ void* c23_receiver = (void*) (J_F((((SwtDisplayGraphics*) graphics))->g)); ((typeof(&SwtGraphics_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Transform|)", (void*) &SwtGraphics_setTransform))(c23_receiver, transform); }));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (transform); ((typeof(&Resource_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Resource_dispose))(c23_receiver); }));
        }
        java_try_rethrow(&jtry1);
        }
        return true;
}


bool GDSwtCameraProjection_supportsSliderRotation(GDSwtCameraProjection* this) {
        return true;
}


void GDSwtCameraProjection_rotateSlider(GDSwtCameraProjection* this, Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY) {
        if (J_X(!(J_X(java_instanceof(graphics, "SwtDisplayGraphics"))))) {
            return;
        }
        J_VAR(Transform*, matrix, J_X(({ Transform_staticInit(); Transform_new(J_X(EclipseDisplay_getDefault())); })));
        {
        JAVA_TRY_BEGIN(jtry2);
        if (setjmp(jtry2.jumpBuffer) == 0) {
            J_VAR(SwtDisplayGraphics*, swt, ((SwtDisplayGraphics*) graphics));
            J_VAR(GDUtil*, util, J_X(GDUtil_getInstance()));
            float scale = ((float) zoom);
            J_S(({ auto jo1 = J_X(J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); }))) * (1.0f - scale)) / 2.0f)); ({ void* c23_receiver = (void*) (matrix); ((typeof(&Transform_setElements)) java_virtual_method(c23_receiver, "setElements", "setElements(float|float|float|float|float|float|)", (void*) &Transform_setElements))(c23_receiver, scale, 0, 0, scale, jo1, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))) * (1.0f - scale)) / 2.0f)); }); }));
            J_S(({ void* c23_receiver = (void*) (matrix); ((typeof(&Transform_translate)) java_virtual_method(c23_receiver, "translate", "translate(float|float|)", (void*) &Transform_translate))(c23_receiver, centerX, centerY); }));
            J_S(({ void* c23_receiver = (void*) (matrix); ((typeof(&Transform_rotate)) java_virtual_method(c23_receiver, "rotate", "rotate(float|)", (void*) &Transform_rotate))(c23_receiver, angle); }));
            J_S(({ void* c23_receiver = (void*) (matrix); ((typeof(&Transform_translate)) java_virtual_method(c23_receiver, "translate", "translate(float|float|)", (void*) &Transform_translate))(c23_receiver, -centerX, -centerY); }));
            J_S(({ void* c23_receiver = (void*) (J_F(swt->g)); ((typeof(&SwtGraphics_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Transform|)", (void*) &SwtGraphics_setTransform))(c23_receiver, matrix); }));
        }
        java_try_leave(&jtry2);
        {
            J_S(({ void* c23_receiver = (void*) (matrix); ((typeof(&Resource_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Resource_dispose))(c23_receiver); }));
        }
        java_try_rethrow(&jtry2);
        }
}


bool GDSwtCameraProjection_supportsWidthScale(GDSwtCameraProjection* this) {
        return true;
}


Graphics* GDSwtCameraProjection_scaleWidth(GDSwtCameraProjection* this, Graphics* graphics, float widthScale, int32_t originX) {
        if (J_X(!(J_X(java_instanceof(graphics, "SwtDisplayGraphics"))))) {
            return J_X(graphics);
        }
        return J_X(J_X(GDSwtCameraProjection_WidthGraphics_new(((SwtDisplayGraphics*) graphics), widthScale, originX)));
}


void GDSwtCameraProjection_reflect(GDSwtCameraProjection* this, Graphics* graphics, double zoom, int32_t y, int32_t height) {
        if (J_X(!(J_X(java_instanceof(graphics, "SwtDisplayGraphics"))))) {
            return;
        }
        J_VAR(Transform*, matrix, J_X(({ Transform_staticInit(); Transform_new(J_X(EclipseDisplay_getDefault())); })));
        {
        JAVA_TRY_BEGIN(jtry3);
        if (setjmp(jtry3.jumpBuffer) == 0) {
            J_VAR(GDUtil*, util, J_X(GDUtil_getInstance()));
            float scale = ((float) zoom);
            J_S(({ auto jo1 = J_X(J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); }))) * (1.0f - scale)) / 2.0f)); ({ void* c23_receiver = (void*) (matrix); ((typeof(&Transform_setElements)) java_virtual_method(c23_receiver, "setElements", "setElements(float|float|float|float|float|float|)", (void*) &Transform_setElements))(c23_receiver, scale, 0, 0, -scale, jo1, J_X(J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))) * (1.0f - scale)) / 2.0f) + ((float) (2 * y + height)) * scale)); }); }));
            J_S(({ void* c23_receiver = (void*) (J_F((((SwtDisplayGraphics*) graphics))->g)); ((typeof(&SwtGraphics_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Transform|)", (void*) &SwtGraphics_setTransform))(c23_receiver, matrix); }));
        }
        java_try_leave(&jtry3);
        {
            J_S(({ void* c23_receiver = (void*) (matrix); ((typeof(&Resource_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Resource_dispose))(c23_receiver); }));
        }
        java_try_rethrow(&jtry3);
        }
}


void GDSwtCameraProjection_transform(GDSwtCameraProjection* this, Graphics* graphics, double zoom) {
        if (J_X(!(J_X(java_instanceof(graphics, "SwtDisplayGraphics"))))) {
            return;
        }
        J_VAR(Transform*, matrix, J_X(({ Transform_staticInit(); Transform_new(J_X(EclipseDisplay_getDefault())); })));
        {
        JAVA_TRY_BEGIN(jtry4);
        if (setjmp(jtry4.jumpBuffer) == 0) {
            J_VAR(GDUtil*, util, J_X(GDUtil_getInstance()));
            float scale = ((float) zoom);
            J_S(({ auto jo1 = J_X(J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); }))) * (1.0f - scale)) / 2.0f)); ({ void* c23_receiver = (void*) (matrix); ((typeof(&Transform_setElements)) java_virtual_method(c23_receiver, "setElements", "setElements(float|float|float|float|float|float|)", (void*) &Transform_setElements))(c23_receiver, scale, 0, 0, scale, jo1, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); }))) * (1.0f - scale)) / 2.0f)); }); }));
            J_S(({ void* c23_receiver = (void*) (J_F((((SwtDisplayGraphics*) graphics))->g)); ((typeof(&SwtGraphics_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Transform|)", (void*) &SwtGraphics_setTransform))(c23_receiver, matrix); }));
        }
        java_try_leave(&jtry4);
        {
            J_S(({ void* c23_receiver = (void*) (matrix); ((typeof(&Resource_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Resource_dispose))(c23_receiver); }));
        }
        java_try_rethrow(&jtry4);
        }
}


JAVA_REFS_OF(GDSwtCameraProjection_WidthGraphics, &SwtDisplayGraphics_refs, JAVA_FIELD_OFFSET(GDSwtCameraProjection_WidthGraphics, scale), JAVA_FIELD_OFFSET(GDSwtCameraProjection_WidthGraphics, origin), -1);

    
    

static void GDSwtCameraProjection_WidthGraphics_staticInitBody(void) {
    SwtDisplayGraphics_staticInit();
}

void GDSwtCameraProjection_WidthGraphics_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtCameraProjection$WidthGraphics", GDSwtCameraProjection_WidthGraphics_staticInitBody);
}

void GDSwtCameraProjection_WidthGraphics_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtCameraProjection_WidthGraphics", "SwtDisplayGraphics");
    java_register_class_name("GDSwtCameraProjection_WidthGraphics", "org.allbinary.game.init.GDSwtCameraProjection$WidthGraphics");
    java_register_method("GDSwtCameraProjection_WidthGraphics", "drawImage", (void*) GDSwtCameraProjection_WidthGraphics_drawImage);
    java_register_method("GDSwtCameraProjection_WidthGraphics", "drawImage(Image|int|int|int|)", (void*) GDSwtCameraProjection_WidthGraphics_drawImage);
    java_register_method("GDSwtCameraProjection_WidthGraphics", "drawImage@5", (void*) GDSwtCameraProjection_WidthGraphics_drawImage);
    registered = true;
}

static void GDSwtCameraProjection_WidthGraphics_initFields(GDSwtCameraProjection_WidthGraphics* this) {
        
        
}
    

    void GDSwtCameraProjection_WidthGraphics_init(GDSwtCameraProjection_WidthGraphics* this, SwtDisplayGraphics* graphics, float scale, int32_t origin) {
    GDSwtCameraProjection_WidthGraphics_register();
    GDSwtCameraProjection_WidthGraphics_staticInit();
            J_S(({ auto jo1 = J_X(J_F(graphics->g)); SwtDisplayGraphics_init(&this->base, jo1, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&SwtDisplayGraphics_getImage)) java_virtual_method(c23_receiver, "getImage", "getImage()", (void*) &SwtDisplayGraphics_getImage))(c23_receiver); }))); }));
            GDSwtCameraProjection_WidthGraphics_initFields(this);
            J_S(J_SET(this->scale, scale));
            J_S(J_SET(this->origin, origin));
    }

    GDSwtCameraProjection_WidthGraphics* GDSwtCameraProjection_WidthGraphics_new(SwtDisplayGraphics* graphics, float scale, int32_t origin) {
        GDSwtCameraProjection_WidthGraphics* this = JAVA_NEW(GDSwtCameraProjection_WidthGraphics);
        GDSwtCameraProjection_WidthGraphics_init(this, graphics, scale, origin);
        return this;
    }
    

    void GDSwtCameraProjection_WidthGraphics_drawImage(GDSwtCameraProjection_WidthGraphics* this, Image* image, int32_t x, int32_t y, int32_t anchor) {
            int32_t sourceWidth = J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); })));
            int32_t height = J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })));
            int32_t width = J_X(J_X(JAVA_ROUND(J_X(((float) sourceWidth) * J_F(this->scale)))));
            if (width <= 0) {
                return;
            }
            int32_t left = J_X(J_X(J_F(this->origin) + J_X(JAVA_ROUND(J_X(((float) (J_X(x - J_F(this->origin)))) * J_F(this->scale))))));
            int32_t dx = J_X(J_X((J_X((J_X(anchor & J_LS(Graphics_staticInit(), Graphics_RIGHT))) != 0) ? width : J_X((J_X((J_X(anchor & J_LS(Graphics_staticInit(), Graphics_HCENTER))) != 0) ? width / 2 : 0)))));
            int32_t dy = J_X(J_X((J_X((J_X(anchor & J_LS(Graphics_staticInit(), Graphics_BOTTOM))) != 0) ? height : J_X((J_X((J_X(anchor & J_LS(Graphics_staticInit(), Graphics_VCENTER))) != 0) ? height / 2 : 0)))));
            J_S(({ auto jo1 = J_X(J_F(this->base.g)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&SwtGraphics_drawImage10)) java_virtual_method(c23_receiver, "drawImage@10", "drawImage(EclipseImage|int|int|int|int|int|int|int|int|)", (void*) &SwtGraphics_drawImage10))(c23_receiver, J_X(((EclipseImage*) J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getImage)) java_virtual_method(c23_receiver, "getImage", "getImage()", (void*) &Image_getImage))(c23_receiver); })))), 0, 0, sourceWidth, height, left - dx, y - dy, width, height); }); }));
    }

