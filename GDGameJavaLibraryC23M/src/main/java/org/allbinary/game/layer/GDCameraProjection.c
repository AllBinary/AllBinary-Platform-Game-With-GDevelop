// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDCameraProjection.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


static GDCameraProjection* GDCameraProjection_instance;
JAVA_REFS_OF(GDCameraProjection, nullptr, -1);






















static void GDCameraProjection_staticInitBody(void) {
    J_S(J_SET(GDCameraProjection_instance, J_X(GDCameraProjection_new())));
}

void GDCameraProjection_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDCameraProjection", GDCameraProjection_staticInitBody);
}

void GDCameraProjection_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDCameraProjection", nullptr);
    java_register_class_name("GDCameraProjection", "org.allbinary.game.layer.GDCameraProjection");
    java_register_method("GDCameraProjection", "<new>", (void*) GDCameraProjection_new);
    java_register_method("GDCameraProjection", "prepareSprite", (void*) GDCameraProjection_prepareSprite);
    java_register_method("GDCameraProjection", "prepareSprite(IndexedAnimation|)", (void*) GDCameraProjection_prepareSprite);
    java_register_method("GDCameraProjection", "prepareSprite@2", (void*) GDCameraProjection_prepareSprite);
    java_register_method("GDCameraProjection", "beginOpacity", (void*) GDCameraProjection_beginOpacity);
    java_register_method("GDCameraProjection", "beginOpacity(Graphics|float|)", (void*) GDCameraProjection_beginOpacity);
    java_register_method("GDCameraProjection", "beginOpacity@3", (void*) GDCameraProjection_beginOpacity);
    java_register_method("GDCameraProjection", "endOpacity", (void*) GDCameraProjection_endOpacity);
    java_register_method("GDCameraProjection", "endOpacity(Graphics|float|)", (void*) GDCameraProjection_endOpacity);
    java_register_method("GDCameraProjection", "endOpacity@3", (void*) GDCameraProjection_endOpacity);
    java_register_method("GDCameraProjection", "textBackdrop", (void*) GDCameraProjection_textBackdrop);
    java_register_method("GDCameraProjection", "textBackdrop(GDGameLayer|String|)", (void*) GDCameraProjection_textBackdrop);
    java_register_method("GDCameraProjection", "textBackdrop@3", (void*) GDCameraProjection_textBackdrop);
    java_register_method("GDCameraProjection", "labelButtons", (void*) GDCameraProjection_labelButtons);
    java_register_method("GDCameraProjection", "labelButtons(BasicArrayList|)", (void*) GDCameraProjection_labelButtons);
    java_register_method("GDCameraProjection", "labelButtons@2", (void*) GDCameraProjection_labelButtons);
    java_register_method("GDCameraProjection", "beginLighting", (void*) GDCameraProjection_beginLighting);
    java_register_method("GDCameraProjection", "beginLighting(Graphics|)", (void*) GDCameraProjection_beginLighting);
    java_register_method("GDCameraProjection", "beginLighting@2", (void*) GDCameraProjection_beginLighting);
    java_register_method("GDCameraProjection", "finishLighting", (void*) GDCameraProjection_finishLighting);
    java_register_method("GDCameraProjection", "finishLighting(Graphics|Graphics|)", (void*) GDCameraProjection_finishLighting);
    java_register_method("GDCameraProjection", "finishLighting@3", (void*) GDCameraProjection_finishLighting);
    java_register_method("GDCameraProjection", "publishFrame", (void*) GDCameraProjection_publishFrame);
    java_register_method("GDCameraProjection", "publishFrame(Graphics|)", (void*) GDCameraProjection_publishFrame);
    java_register_method("GDCameraProjection", "publishFrame@2", (void*) GDCameraProjection_publishFrame);
    java_register_method("GDCameraProjection", "readFrame", (void*) GDCameraProjection_readFrame);
    java_register_method("GDCameraProjection", "readFrame(Graphics|int[]|int|int|)", (void*) GDCameraProjection_readFrame);
    java_register_method("GDCameraProjection", "readFrame@5", (void*) GDCameraProjection_readFrame);
    java_register_method("GDCameraProjection", "clipViewport", (void*) GDCameraProjection_clipViewport);
    java_register_method("GDCameraProjection", "clipViewport(Graphics|int|int|int|int|)", (void*) GDCameraProjection_clipViewport);
    java_register_method("GDCameraProjection", "clipViewport@6", (void*) GDCameraProjection_clipViewport);
    java_register_method("GDCameraProjection", "restoreViewport", (void*) GDCameraProjection_restoreViewport);
    java_register_method("GDCameraProjection", "restoreViewport(Graphics|int|int|int|int|int|)", (void*) GDCameraProjection_restoreViewport);
    java_register_method("GDCameraProjection", "restoreViewport@7", (void*) GDCameraProjection_restoreViewport);
    java_register_method("GDCameraProjection", "viewport", (void*) GDCameraProjection_viewport);
    java_register_method("GDCameraProjection", "viewport(Graphics|int|int|float|float|)", (void*) GDCameraProjection_viewport);
    java_register_method("GDCameraProjection", "viewport@6", (void*) GDCameraProjection_viewport);
    java_register_method("GDCameraProjection", "supportsSliderRotation", (void*) GDCameraProjection_supportsSliderRotation);
    java_register_method("GDCameraProjection", "supportsSliderRotation()", (void*) GDCameraProjection_supportsSliderRotation);
    java_register_method("GDCameraProjection", "supportsSliderRotation@1", (void*) GDCameraProjection_supportsSliderRotation);
    java_register_method("GDCameraProjection", "rotateSlider", (void*) GDCameraProjection_rotateSlider);
    java_register_method("GDCameraProjection", "rotateSlider(Graphics|double|int|int|int|)", (void*) GDCameraProjection_rotateSlider);
    java_register_method("GDCameraProjection", "rotateSlider@6", (void*) GDCameraProjection_rotateSlider);
    java_register_method("GDCameraProjection", "supportsWidthScale", (void*) GDCameraProjection_supportsWidthScale);
    java_register_method("GDCameraProjection", "supportsWidthScale()", (void*) GDCameraProjection_supportsWidthScale);
    java_register_method("GDCameraProjection", "supportsWidthScale@1", (void*) GDCameraProjection_supportsWidthScale);
    java_register_method("GDCameraProjection", "scaleWidth", (void*) GDCameraProjection_scaleWidth);
    java_register_method("GDCameraProjection", "scaleWidth(Graphics|float|int|)", (void*) GDCameraProjection_scaleWidth);
    java_register_method("GDCameraProjection", "scaleWidth@4", (void*) GDCameraProjection_scaleWidth);
    java_register_method("GDCameraProjection", "reflect", (void*) GDCameraProjection_reflect);
    java_register_method("GDCameraProjection", "reflect(Graphics|double|int|int|)", (void*) GDCameraProjection_reflect);
    java_register_method("GDCameraProjection", "reflect@5", (void*) GDCameraProjection_reflect);
    java_register_method("GDCameraProjection", "transform", (void*) GDCameraProjection_transform);
    java_register_method("GDCameraProjection", "transform(Graphics|double|)", (void*) GDCameraProjection_transform);
    java_register_method("GDCameraProjection", "transform@3", (void*) GDCameraProjection_transform);
    registered = true;
}

void GDCameraProjection_init(GDCameraProjection* this) {
    GDCameraProjection_register();
    GDCameraProjection_staticInit();
}

GDCameraProjection* GDCameraProjection_new(void) {
    GDCameraProjection* this = JAVA_NEW(GDCameraProjection);
    GDCameraProjection_init(this);
    return this;
}


GDCameraProjection* GDCameraProjection_getInstance(void) {
    GDCameraProjection_staticInit();
        return J_X(J_LS(GDCameraProjection_staticInit(), GDCameraProjection_instance));
}


void GDCameraProjection_install(GDCameraProjection* projection) {
    GDCameraProjection_staticInit();
        J_S(J_SET(GDCameraProjection_instance, projection));
}


void GDCameraProjection_prepareSprite(GDCameraProjection* this, IndexedAnimation* animation) {
}


float GDCameraProjection_beginOpacity(GDCameraProjection* this, Graphics* graphics, float fraction) {
        return 1.0f;
}


void GDCameraProjection_endOpacity(GDCameraProjection* this, Graphics* graphics, float previous) {
}


// throws Exception
void GDCameraProjection_textBackdrop(GDCameraProjection* this, GDGameLayer* layer, const char* resource) {
}


void GDCameraProjection_labelButtons(GDCameraProjection* this, BasicArrayList* buttons) {
}


Graphics* GDCameraProjection_beginLighting(GDCameraProjection* this, Graphics* graphics) {
        return J_X(graphics);
}


void GDCameraProjection_finishLighting(GDCameraProjection* this, Graphics* screen, Graphics* scene) {
}


void GDCameraProjection_publishFrame(GDCameraProjection* this, Graphics* scene) {
}


bool GDCameraProjection_readFrame(GDCameraProjection* this, Graphics* graphics, int32_t* pixels, int32_t width, int32_t height) {
        return false;
}


int32_t GDCameraProjection_clipViewport(GDCameraProjection* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) {
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_clipRect)) java_virtual_method(c23_receiver, "clipRect", "clipRect(int|int|int|int|)", (void*) &Graphics_clipRect))(c23_receiver, x, y, width, height); }));
        return 0;
}


void GDCameraProjection_restoreViewport(GDCameraProjection* this, Graphics* graphics, int32_t saved, int32_t x, int32_t y, int32_t width, int32_t height) {
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setClip)) java_virtual_method(c23_receiver, "setClip", "setClip(int|int|int|int|)", (void*) &Graphics_setClip))(c23_receiver, x, y, width, height); }));
}


bool GDCameraProjection_viewport(GDCameraProjection* this, Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY) {
        return false;
}


bool GDCameraProjection_supportsSliderRotation(GDCameraProjection* this) {
        return false;
}


void GDCameraProjection_rotateSlider(GDCameraProjection* this, Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY) {
}


bool GDCameraProjection_supportsWidthScale(GDCameraProjection* this) {
        return false;
}


Graphics* GDCameraProjection_scaleWidth(GDCameraProjection* this, Graphics* graphics, float widthScale, int32_t originX) {
        return J_X(graphics);
}


void GDCameraProjection_reflect(GDCameraProjection* this, Graphics* graphics, double zoom, int32_t y, int32_t height) {
        J_S(((typeof(&GDCameraProjection_transform)) java_virtual_method(this, "transform", "transform(Graphics|double|)", (void*) &GDCameraProjection_transform))(this, graphics, zoom));
}


void GDCameraProjection_transform(GDCameraProjection* this, Graphics* graphics, double zoom) {
}

