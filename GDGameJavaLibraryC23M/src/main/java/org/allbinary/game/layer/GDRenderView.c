// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRenderView.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/canvas/GDProjectEditor.h"
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDProjectEditor.h")
#include "org/allbinary/game/canvas/GDProjectEditor.h"
#endif


GDRenderView* GDRenderView_EMPTY;
JAVA_REFS_OF(GDRenderView, nullptr, JAVA_FIELD_OFFSET(GDRenderView, layers), JAVA_FIELD_OFFSET(GDRenderView, left), JAVA_FIELD_OFFSET(GDRenderView, top), JAVA_FIELD_OFFSET(GDRenderView, width), JAVA_FIELD_OFFSET(GDRenderView, height), JAVA_FIELD_OFFSET(GDRenderView, excluded), JAVA_FIELD_OFFSET(GDRenderView, projectPart), -1);





static void GDRenderView_staticInitBody(void) {
    J_S(J_SET(GDRenderView_EMPTY, J_X(GDRenderView_new())));
}

void GDRenderView_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRenderView", GDRenderView_staticInitBody);
}

void GDRenderView_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRenderView", nullptr);
    java_register_class_name("GDRenderView", "org.allbinary.game.layer.GDRenderView");
    java_register_method("GDRenderView", "<new>", (void*) GDRenderView_new);
    java_register_method("GDRenderView", "showProject", (void*) GDRenderView_showProject);
    java_register_method("GDRenderView", "showProject(String|int|int|)", (void*) GDRenderView_showProject);
    java_register_method("GDRenderView", "showProject@4", (void*) GDRenderView_showProject);
    java_register_method("GDRenderView", "capture", (void*) GDRenderView_capture);
    java_register_method("GDRenderView", "capture(AllBinaryGameLayerManager|int|int|int|int|String|)", (void*) GDRenderView_capture);
    java_register_method("GDRenderView", "capture@7", (void*) GDRenderView_capture);
    java_register_method("GDRenderView", "paint", (void*) GDRenderView_paint);
    java_register_method("GDRenderView", "paint(Graphics|int|int|int|int|)", (void*) GDRenderView_paint);
    java_register_method("GDRenderView", "paint@6", (void*) GDRenderView_paint);
    registered = true;
}

static void GDRenderView_initFields(GDRenderView* this) {
    J_S(J_SET(this->layers, J_X(AllBinaryGameLayerManager_getNullInstance())));
    
    
    
    
    J_S(J_SET(this->excluded, ""));
    J_S(J_SET(this->projectPart, ""));
}

void GDRenderView_init(GDRenderView* this) {
    GDRenderView_register();
    GDRenderView_staticInit();
    GDRenderView_initFields(this);
}

GDRenderView* GDRenderView_new(void) {
    GDRenderView* this = JAVA_NEW(GDRenderView);
    GDRenderView_init(this);
    return this;
}


void GDRenderView_showProject(GDRenderView* this, const char* part, int32_t width, int32_t height) {
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->projectPart, part));
}


void GDRenderView_capture(GDRenderView* this, AllBinaryGameLayerManager* layers, int32_t left, int32_t top, int32_t width, int32_t height, const char* excluded) {
        J_S(J_SET(this->layers, layers));
        J_S(J_SET(this->left, left));
        J_S(J_SET(this->top, top));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->excluded, excluded));
}


// throws Exception
bool GDRenderView_paint(GDRenderView* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) {
        if (J_X(J_X(((int32_t) strlen(J_F(this->projectPart)))) > 0)) {
            int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
            J_S(({ void* c23_receiver = (void*) (J_X(GDProjectEditor_getInstance())); ((typeof(&GDProjectEditor_paintPart)) java_virtual_method(c23_receiver, "paintPart", "paintPart(Graphics|String|int|int|int|int|)", (void*) &GDProjectEditor_paintPart))(c23_receiver, graphics, J_F(this->projectPart), x, y, J_F(this->width), J_F(this->height)); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
            return true;
        }
        if (J_X(J_X(J_X(J_X(J_F(this->width) <= 0) || J_X(J_F(this->height) <= 0)) || width <= 0) || height <= 0)) {
            return false;
        }
        int32_t clipX = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })));
        int32_t clipY = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })));
        int32_t clipW = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })));
        int32_t clipH = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })));
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true;
        }
        J_VAR(GDCameraProjection*, projection, J_X(GDCameraProjection_getInstance()));
        int32_t saved = J_X(J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_clipViewport)) java_virtual_method(c23_receiver, "clipViewport", "clipViewport(Graphics|int|int|int|int|)", (void*) &GDCameraProjection_clipViewport))(c23_receiver, graphics, x, y, width, height); })));
        bool volatile mapped = false;
        {
        JAVA_TRY_BEGIN(jtry1);
        volatile int32_t jexit1 = 0;
        J_VAR0(bool volatile, jresult1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(mapped = J_X(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_viewport)) java_virtual_method(c23_receiver, "viewport", "viewport(Graphics|int|int|float|float|)", (void*) &GDCameraProjection_viewport))(c23_receiver, graphics, x, y, J_X(((float) width) / ((float) J_F(this->width))), J_X(((float) height) / ((float) J_F(this->height)))); })));
            if (!mapped) {
                { J_S(J_SETV(jresult1, false)); jexit1 = 1; goto jfinally1; }
            }
            for (int32_t i = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layers)); ((typeof(&LayerManager_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &LayerManager_getSize))(c23_receiver); })) - 1)); i >= 0; i--) {
                if (J_X(!(J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (J_F(this->layers)); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, i); })), "GDGameLayer"))))) {
                    continue;
                }
                J_VAR(GDGameLayer*, item, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(this->layers)); ((typeof(&LayerManager_getLayerAt)) java_virtual_method(c23_receiver, "getLayerAt", "getLayerAt(int|)", (void*) &LayerManager_getLayerAt))(c23_receiver, i); })))));
                if (J_X(J_X(J_X(J_X(!J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))) || J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) || J_X(J_F(item->renderView) != J_LS(GDRenderView_staticInit(), GDRenderView_EMPTY))) || J_X(java_string_equals(J_F(this->excluded), J_L(J_F(item->gdObject)->name))))) {
                    continue;
                }
                J_S(({ void* c23_receiver = (void*) (item); ((typeof(&GDGameLayer_paintView)) java_virtual_method(c23_receiver, "paintView", "paintView(Graphics|int|int|boolean|)", (void*) &GDGameLayer_paintView))(c23_receiver, graphics, J_F(this->left), J_F(this->top), true); }));
            }
        }
        jfinally1:
        java_try_leave(&jtry1);
        {
            if (mapped) {
                J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_transform)) java_virtual_method(c23_receiver, "transform", "transform(Graphics|double|)", (void*) &GDCameraProjection_transform))(c23_receiver, graphics, 1.0); }));
            }
            J_S(({ void* c23_receiver = (void*) (projection); ((typeof(&GDCameraProjection_restoreViewport)) java_virtual_method(c23_receiver, "restoreViewport", "restoreViewport(Graphics|int|int|int|int|int|)", (void*) &GDCameraProjection_restoreViewport))(c23_receiver, graphics, saved, clipX, clipY, clipW, clipH); }));
        }
        java_try_rethrow(&jtry1);
        if (jexit1 == 1) { return J_X(jresult1); }
        }
        return true;
}

