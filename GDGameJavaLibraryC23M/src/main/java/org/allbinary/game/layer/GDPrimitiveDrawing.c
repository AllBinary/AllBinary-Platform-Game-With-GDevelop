// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/animation/vector/ARectangleFilledAnimation.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/CircularIndexUtil.h"
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


typedef struct GDPrimitiveDrawing_Stroke GDPrimitiveDrawing_Stroke;
struct GDPrimitiveDrawing_Stroke {
    Animation base;
    int32_t x1;
    int32_t y1;
    int32_t x2;
    int32_t y2;
    int32_t size;
    int32_t fill;
    int32_t outline;
    int32_t thickness;
    int32_t opacity;
    bool circle;
    bool rectangle;
    int32_t outlineAlpha;
    int32_t* pixels;
};
extern const JavaRefs GDPrimitiveDrawing_Stroke_refs;


GDPrimitiveDrawing_Stroke* GDPrimitiveDrawing_Stroke_new(void);
void GDPrimitiveDrawing_Stroke_init(GDPrimitiveDrawing_Stroke* this);
#define GDPrimitiveDrawing_Stroke_new0 GDPrimitiveDrawing_Stroke_new
#define GDPrimitiveDrawing_Stroke_init0 GDPrimitiveDrawing_Stroke_init
    
    
    
    
void GDPrimitiveDrawing_Stroke_paintXY(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t x, int32_t y);
#ifndef GDPrimitiveDrawing_Stroke_setAlpha
#define GDPrimitiveDrawing_Stroke_setAlpha Animation_setAlpha
#endif
#ifndef GDPrimitiveDrawing_Stroke_nextFrame
#define GDPrimitiveDrawing_Stroke_nextFrame Animation_nextFrame
#endif
#ifndef GDPrimitiveDrawing_Stroke_paintThreedXYZ
#define GDPrimitiveDrawing_Stroke_paintThreedXYZ Animation_paintThreedXYZ
#endif
#ifndef GDPrimitiveDrawing_Stroke_isThreed
#define GDPrimitiveDrawing_Stroke_isThreed Animation_isThreed
#endif
#ifndef GDPrimitiveDrawing_Stroke_getBasicColorP
#define GDPrimitiveDrawing_Stroke_getBasicColorP Animation_getBasicColorP
#endif
#ifndef GDPrimitiveDrawing_Stroke_setBasicColorP
#define GDPrimitiveDrawing_Stroke_setBasicColorP Animation_setBasicColorP
#endif
#ifndef GDPrimitiveDrawing_Stroke_setBackgroundBasicColorP
#define GDPrimitiveDrawing_Stroke_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef GDPrimitiveDrawing_Stroke_getChangeBasicColor
#define GDPrimitiveDrawing_Stroke_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef GDPrimitiveDrawing_Stroke_changeBasicColor
#define GDPrimitiveDrawing_Stroke_changeBasicColor Animation_changeBasicColor
#endif
#ifndef GDPrimitiveDrawing_Stroke_getChangeColor
#define GDPrimitiveDrawing_Stroke_getChangeColor Animation_getChangeColor
#endif
#ifndef GDPrimitiveDrawing_Stroke_getColor
#define GDPrimitiveDrawing_Stroke_getColor Animation_getColor
#endif
#ifndef GDPrimitiveDrawing_Stroke_setScale
#define GDPrimitiveDrawing_Stroke_setScale Animation_setScale
#endif
#ifndef GDPrimitiveDrawing_Stroke_setMaxScale
#define GDPrimitiveDrawing_Stroke_setMaxScale Animation_setMaxScale
#endif
#ifndef GDPrimitiveDrawing_Stroke_set
#define GDPrimitiveDrawing_Stroke_set Animation_set
#endif
#ifndef GDPrimitiveDrawing_Stroke_setDx
#define GDPrimitiveDrawing_Stroke_setDx Animation_setDx
#endif
#ifndef GDPrimitiveDrawing_Stroke_getDx
#define GDPrimitiveDrawing_Stroke_getDx Animation_getDx
#endif
#ifndef GDPrimitiveDrawing_Stroke_setDy
#define GDPrimitiveDrawing_Stroke_setDy Animation_setDy
#endif
#ifndef GDPrimitiveDrawing_Stroke_getDy
#define GDPrimitiveDrawing_Stroke_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPrimitiveDrawing_Stroke_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPrimitiveDrawing_Stroke_register(void);

    
static void GDPrimitiveDrawing_Stroke_paintWithOutline(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by);
    
static void GDPrimitiveDrawing_Stroke_paintFill(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by);
    
static void GDPrimitiveDrawing_Stroke_raster(GDPrimitiveDrawing_Stroke* this, int32_t* buffer, int32_t minX, int32_t minY, int32_t width, int32_t height, int32_t originX, int32_t originY);
    
// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
typedef struct GDPrimitiveDrawing_Band GDPrimitiveDrawing_Band;
struct GDPrimitiveDrawing_Band {
    Animation base;
    int32_t* x;
    int32_t* upper;
    int32_t* lower;
    int32_t fill;
    int32_t outline;
    int32_t thickness;
};
extern const JavaRefs GDPrimitiveDrawing_Band_refs;


GDPrimitiveDrawing_Band* GDPrimitiveDrawing_Band_new(int32_t* x, int32_t* upper, int32_t* lower, GDPrimitiveDrawing* painter);
    
void GDPrimitiveDrawing_Band_init(GDPrimitiveDrawing_Band* this, int32_t* x, int32_t* upper, int32_t* lower, GDPrimitiveDrawing* painter);
    
void GDPrimitiveDrawing_Band_paintXY(GDPrimitiveDrawing_Band* this, Graphics* graphics, int32_t left, int32_t top);
#define GDPrimitiveDrawing_Band_new4 GDPrimitiveDrawing_Band_new
#define GDPrimitiveDrawing_Band_init4 GDPrimitiveDrawing_Band_init
#ifndef GDPrimitiveDrawing_Band_setAlpha
#define GDPrimitiveDrawing_Band_setAlpha Animation_setAlpha
#endif
#ifndef GDPrimitiveDrawing_Band_nextFrame
#define GDPrimitiveDrawing_Band_nextFrame Animation_nextFrame
#endif
#ifndef GDPrimitiveDrawing_Band_paintThreedXYZ
#define GDPrimitiveDrawing_Band_paintThreedXYZ Animation_paintThreedXYZ
#endif
#ifndef GDPrimitiveDrawing_Band_isThreed
#define GDPrimitiveDrawing_Band_isThreed Animation_isThreed
#endif
#ifndef GDPrimitiveDrawing_Band_getBasicColorP
#define GDPrimitiveDrawing_Band_getBasicColorP Animation_getBasicColorP
#endif
#ifndef GDPrimitiveDrawing_Band_setBasicColorP
#define GDPrimitiveDrawing_Band_setBasicColorP Animation_setBasicColorP
#endif
#ifndef GDPrimitiveDrawing_Band_setBackgroundBasicColorP
#define GDPrimitiveDrawing_Band_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef GDPrimitiveDrawing_Band_getChangeBasicColor
#define GDPrimitiveDrawing_Band_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef GDPrimitiveDrawing_Band_changeBasicColor
#define GDPrimitiveDrawing_Band_changeBasicColor Animation_changeBasicColor
#endif
#ifndef GDPrimitiveDrawing_Band_getChangeColor
#define GDPrimitiveDrawing_Band_getChangeColor Animation_getChangeColor
#endif
#ifndef GDPrimitiveDrawing_Band_getColor
#define GDPrimitiveDrawing_Band_getColor Animation_getColor
#endif
#ifndef GDPrimitiveDrawing_Band_setScale
#define GDPrimitiveDrawing_Band_setScale Animation_setScale
#endif
#ifndef GDPrimitiveDrawing_Band_setMaxScale
#define GDPrimitiveDrawing_Band_setMaxScale Animation_setMaxScale
#endif
#ifndef GDPrimitiveDrawing_Band_set
#define GDPrimitiveDrawing_Band_set Animation_set
#endif
#ifndef GDPrimitiveDrawing_Band_setDx
#define GDPrimitiveDrawing_Band_setDx Animation_setDx
#endif
#ifndef GDPrimitiveDrawing_Band_getDx
#define GDPrimitiveDrawing_Band_getDx Animation_getDx
#endif
#ifndef GDPrimitiveDrawing_Band_setDy
#define GDPrimitiveDrawing_Band_setDy Animation_setDy
#endif
#ifndef GDPrimitiveDrawing_Band_getDy
#define GDPrimitiveDrawing_Band_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPrimitiveDrawing_Band_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPrimitiveDrawing_Band_register(void);

    
    
JAVA_REFS_OF(GDPrimitiveDrawing, &Animation_refs, JAVA_FIELD_OFFSET(GDPrimitiveDrawing, logUtil), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, animationListArray), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, circularIndexUtil), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, colorAnimationInUseList), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, colorAnimationCacheList), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, aRetangleFilledAnimationInUseList), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, aRetangleFilledAnimationCacheList), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, animationList), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, composite), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, fill), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, outline), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, clearBetweenFrames), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, strokes), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, strokeIndex), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, nextStroke), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, absolute), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, filled), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, fillOpacity), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, outlineSize), JAVA_FIELD_OFFSET(GDPrimitiveDrawing, outlineOpacity), -1);


static int32_t GDPrimitiveDrawing_over(int32_t foreground, int32_t background);

static int32_t GDPrimitiveDrawing_paintStrokes(GDPrimitiveDrawing* this, Graphics* graphics, BasicArrayList* list, int32_t start, int32_t x, int32_t y);











static void GDPrimitiveDrawing_staticInitBody(void) {
    Animation_staticInit();
}

void GDPrimitiveDrawing_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDPrimitiveDrawing", GDPrimitiveDrawing_staticInitBody);
}

void GDPrimitiveDrawing_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPrimitiveDrawing", "Animation");
    java_register_class_name("GDPrimitiveDrawing", "org.allbinary.game.layer.GDPrimitiveDrawing");
    java_register_method("GDPrimitiveDrawing", "<new>", (void*) GDPrimitiveDrawing_new);
    java_register_method("GDPrimitiveDrawing", "paintStrokes", (void*) GDPrimitiveDrawing_paintStrokes);
    java_register_method("GDPrimitiveDrawing", "paintStrokes(Graphics|BasicArrayList|int|int|int|)", (void*) GDPrimitiveDrawing_paintStrokes);
    java_register_method("GDPrimitiveDrawing", "paintStrokes@6", (void*) GDPrimitiveDrawing_paintStrokes);
    java_register_method("GDPrimitiveDrawing", "drawBand", (void*) GDPrimitiveDrawing_drawBand);
    java_register_method("GDPrimitiveDrawing", "drawBand(int[]|int[]|int[]|)", (void*) GDPrimitiveDrawing_drawBand);
    java_register_method("GDPrimitiveDrawing", "drawBand@4", (void*) GDPrimitiveDrawing_drawBand);
    java_register_method("GDPrimitiveDrawing", "clearShapes", (void*) GDPrimitiveDrawing_clearShapes);
    java_register_method("GDPrimitiveDrawing", "clearShapes()", (void*) GDPrimitiveDrawing_clearShapes);
    java_register_method("GDPrimitiveDrawing", "clearShapes@1", (void*) GDPrimitiveDrawing_clearShapes);
    java_register_method("GDPrimitiveDrawing", "rectangle", (void*) GDPrimitiveDrawing_rectangle);
    java_register_method("GDPrimitiveDrawing", "rectangle(int|int|int|int|)", (void*) GDPrimitiveDrawing_rectangle);
    java_register_method("GDPrimitiveDrawing", "rectangle@5", (void*) GDPrimitiveDrawing_rectangle);
    java_register_method("GDPrimitiveDrawing", "color", (void*) GDPrimitiveDrawing_color);
    java_register_method("GDPrimitiveDrawing", "color(boolean|int|)", (void*) GDPrimitiveDrawing_color);
    java_register_method("GDPrimitiveDrawing", "color@3", (void*) GDPrimitiveDrawing_color);
    java_register_method("GDPrimitiveDrawing", "draw", (void*) GDPrimitiveDrawing_draw);
    java_register_method("GDPrimitiveDrawing", "draw(boolean|int|int|int|int|int|)", (void*) GDPrimitiveDrawing_draw);
    java_register_method("GDPrimitiveDrawing", "draw@7", (void*) GDPrimitiveDrawing_draw);
    java_register_method("GDPrimitiveDrawing", "nextFrame", (void*) GDPrimitiveDrawing_nextFrame);
    java_register_method("GDPrimitiveDrawing", "nextFrame()", (void*) GDPrimitiveDrawing_nextFrame);
    java_register_method("GDPrimitiveDrawing", "nextFrame@1", (void*) GDPrimitiveDrawing_nextFrame);
    java_register_method("GDPrimitiveDrawing", "addFillColor", (void*) GDPrimitiveDrawing_addFillColor);
    java_register_method("GDPrimitiveDrawing", "addFillColor(BasicColor|)", (void*) GDPrimitiveDrawing_addFillColor);
    java_register_method("GDPrimitiveDrawing", "addFillColor@2", (void*) GDPrimitiveDrawing_addFillColor);
    java_register_method("GDPrimitiveDrawing", "addFillRectangle", (void*) GDPrimitiveDrawing_addFillRectangle);
    java_register_method("GDPrimitiveDrawing", "addFillRectangle(int|int|int|int|)", (void*) GDPrimitiveDrawing_addFillRectangle);
    java_register_method("GDPrimitiveDrawing", "addFillRectangle@5", (void*) GDPrimitiveDrawing_addFillRectangle);
    java_register_method("GDPrimitiveDrawing", "paintXY", (void*) GDPrimitiveDrawing_paintXY);
    java_register_method("GDPrimitiveDrawing", "paintXY(Graphics|int|int|)", (void*) GDPrimitiveDrawing_paintXY);
    java_register_method("GDPrimitiveDrawing", "paintXY@4", (void*) GDPrimitiveDrawing_paintXY);
    java_register_method("GDPrimitiveDrawing", "paintThreedXYZ", (void*) GDPrimitiveDrawing_paintThreedXYZ);
    java_register_method("GDPrimitiveDrawing", "paintThreedXYZ(Graphics|int|int|int|)", (void*) GDPrimitiveDrawing_paintThreedXYZ);
    java_register_method("GDPrimitiveDrawing", "paintThreedXYZ@5", (void*) GDPrimitiveDrawing_paintThreedXYZ);
    registered = true;
}

static void GDPrimitiveDrawing_initFields(GDPrimitiveDrawing* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->animationListArray, J_X(({ auto jo1 = J_X(J_X(BasicArrayListD_new())); auto jo2 = J_X(J_X(BasicArrayListD_new())); auto jo3 = J_X(J_X(BasicArrayListD_new())); auto jo4 = J_X(J_X(BasicArrayListD_new())); auto jo5 = J_X(J_X(BasicArrayListD_new())); auto jo6 = J_X(J_X(BasicArrayListD_new())); auto jo7 = J_X(J_X(BasicArrayListD_new())); auto jo8 = J_X(J_X(BasicArrayListD_new())); ((BasicArrayList**) JAVA_ARRAY_FROM(BasicArrayList*, 9, (BasicArrayList*[]){ jo1, jo2, jo3, jo4, jo5, jo6, jo7, jo8, J_X(BasicArrayListD_new()) })); }))));
    J_S(J_SET(this->circularIndexUtil, J_X(CircularIndexUtil_createInstance(J_X(java_array_length(J_F(this->animationListArray)))))));
    J_S(J_SET(this->colorAnimationInUseList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->colorAnimationCacheList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->aRetangleFilledAnimationInUseList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->aRetangleFilledAnimationCacheList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->animationList, J_L((*JAVA_AT(J_F(this->animationListArray), J_X(J_X(java_array_length(J_F(this->animationListArray))) - 1))))));
    J_S(J_SET(this->composite, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->fill, 0xffffff));
    
    J_S(J_SET(this->clearBetweenFrames, true));
    J_S(J_SET(this->strokes, J_X(ArrayList_new())));
    
    
    
    J_S(J_SET(this->filled, true));
    J_S(J_SET(this->fillOpacity, 255));
    J_S(J_SET(this->outlineSize, 1));
    J_S(J_SET(this->outlineOpacity, 255));
}

void GDPrimitiveDrawing_init(GDPrimitiveDrawing* this) {
    GDPrimitiveDrawing_register();
    GDPrimitiveDrawing_staticInit();
    Animation_init(&this->base);
    GDPrimitiveDrawing_initFields(this);
}

GDPrimitiveDrawing* GDPrimitiveDrawing_new(void) {
    GDPrimitiveDrawing* this = JAVA_NEW(GDPrimitiveDrawing);
    GDPrimitiveDrawing_init(this);
    return this;
}


static int32_t GDPrimitiveDrawing_over(int32_t foreground, int32_t background) {
    GDPrimitiveDrawing_staticInit();
        int32_t front = J_X(J_X(java_int32_unsigned_shift(foreground, (int32_t) (24))));
        int32_t back = J_X(J_X(J_X((J_X(java_int32_unsigned_shift(background, (int32_t) (24)))) * (255 - front)) / 255));
        if (back == 0) {
            return foreground;
        }
        int32_t alpha = front + back;
        int32_t result = alpha << 24;
        for (int32_t shift = 0; shift <= 16; shift += 8) {
            int32_t channel = J_X(J_X(java_int32_divide(((foreground >> ((shift) & 31) & 255) * front + (background >> ((shift) & 31) & 255) * back), alpha)));
            result |= channel << ((shift) & 31);
        }
        return result;
}


static int32_t GDPrimitiveDrawing_paintStrokes(GDPrimitiveDrawing* this, Graphics* graphics, BasicArrayList* list, int32_t start, int32_t x, int32_t y) {
        int32_t end = start;
        int32_t left = J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)));
        int32_t top = J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)));
        int32_t right = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
        int32_t bottom = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
        while (J_X(J_X(end < J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))) && J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, end); })), "GDPrimitiveDrawing_Stroke")))) {
            J_VAR(GDPrimitiveDrawing_Stroke*, stroke, J_X(((GDPrimitiveDrawing_Stroke*) J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, end); })))));
            if (J_X(J_X(J_X(J_X(J_F(stroke->rectangle) || J_X(J_F(stroke->outlineAlpha) < 255)) || (J_X(J_X(J_F(stroke->opacity) == 255) && J_F(this->clearBetweenFrames)))) || J_X(J_F(stroke->thickness) > 0)) || J_X(J_F(stroke->fill) < 0))) {
                break;
            }
            int32_t radius = J_X(J_X((J_F(stroke->circle) ? J_F(stroke->size) : J_X((J_X(J_F(stroke->size) + 1)) / 2))));
            int32_t bx = J_X(J_X((J_F(stroke->circle) ? J_F(stroke->x1) : J_F(stroke->x2))));
            int32_t by = J_X(J_X((J_F(stroke->circle) ? J_F(stroke->y1) : J_F(stroke->y2))));
            J_S(left = J_X(JAVA_MIN(left, J_X(J_X(x + J_X(JAVA_MIN(J_F(stroke->x1), bx))) - radius))));
            J_S(right = J_X(JAVA_MAX(right, J_X(J_X(J_X(x + J_X(JAVA_MAX(J_F(stroke->x1), bx))) + radius) + 1))));
            J_S(top = J_X(JAVA_MIN(top, J_X(J_X(y + J_X(JAVA_MIN(J_F(stroke->y1), by))) - radius))));
            J_S(bottom = J_X(JAVA_MAX(bottom, J_X(J_X(J_X(y + J_X(JAVA_MAX(J_F(stroke->y1), by))) + radius) + 1))));
            end++;
        }
        if (end <= start + 1) {
            return start;
        }
        J_S(left = J_X(JAVA_MAX(left, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })))));
        J_S(top = J_X(JAVA_MAX(top, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })))));
        J_S(right = J_X(JAVA_MIN(right, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo1 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); })))));
        J_S(bottom = J_X(JAVA_MIN(bottom, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); })))));
        int32_t width = right - left;
        int32_t height = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (J_X(J_X(java_array_length(J_F(this->composite))) < width * height)) {
            J_S(J_SET(this->composite, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
        }
        J_S(Arrays_fill(J_F(this->composite), 0, width * height, 0));
        for (int32_t i = start; i < end; i++) {
            J_VAR(GDPrimitiveDrawing_Stroke*, stroke, J_X(((GDPrimitiveDrawing_Stroke*) J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            J_S(GDPrimitiveDrawing_Stroke_raster(JAVA_RECEIVER(stroke), J_F(this->composite), left, top, width, height, x, y));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->composite), 0, width, left, top, width, height, true); }));
        return end;
}


void GDPrimitiveDrawing_drawBand(GDPrimitiveDrawing* this, int32_t* x, int32_t* upper, int32_t* lower) {
        if (J_X(J_X(J_X(J_X(java_array_length(x)) < 2) || J_X(J_X(java_array_length(x)) != J_X(java_array_length(upper)))) || J_X(J_X(java_array_length(x)) != J_X(java_array_length(lower))))) {
            return;
        }
        J_S(({ auto jo1 = J_X(J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(GDPrimitiveDrawing_Band_new(x, upper, lower, this))); }); }));
}


void GDPrimitiveDrawing_clearShapes(GDPrimitiveDrawing* this) {
        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        J_S(J_SET(this->strokeIndex, J_F(this->nextStroke)));
}


void GDPrimitiveDrawing_rectangle(GDPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2) {
        J_S(((typeof(&GDPrimitiveDrawing_draw)) java_virtual_method(this, "draw", "draw(boolean|int|int|int|int|int|)", (void*) &GDPrimitiveDrawing_draw))(this, false, x, y, x2, y2, 1));
        J_S(J_SET((J_X(((GDPrimitiveDrawing_Stroke*) J_X(ArrayList_get(J_F(this->strokes), J_X(J_F(this->strokeIndex) - 2))))))->rectangle, true));
}


void GDPrimitiveDrawing_color(GDPrimitiveDrawing* this, bool changeFill, int32_t value) {
        if (changeFill) {
            J_S(J_SET(this->fill, value));
        } else {
            J_S(J_SET(this->outline, value));
        }
}


void GDPrimitiveDrawing_draw(GDPrimitiveDrawing* this, bool circle, int32_t x, int32_t y, int32_t endX, int32_t endY, int32_t size) {
        while (J_X(({ auto jo1 = J_X(J_X(ArrayList_size(J_F(this->strokes)))); (bool) (jo1 <= J_F(this->strokeIndex)); }))) {
            J_S(ArrayList_add(J_F(this->strokes), J_X(GDPrimitiveDrawing_Stroke_new())));
        }
        J_VAR(GDPrimitiveDrawing_Stroke*, stroke, J_X(ArrayList_get(J_F(this->strokes), J_F(this->strokeIndex))));
        this->strokeIndex += 2;
        J_S(J_SET(stroke->circle, circle));
        J_S(J_SET(stroke->rectangle, false));
        J_S(J_SET(stroke->outlineAlpha, J_F(this->outlineOpacity)));
        J_S(J_SET(stroke->x1, x));
        J_S(J_SET(stroke->y1, y));
        J_S(J_SET(stroke->x2, endX));
        J_S(J_SET(stroke->y2, endY));
        J_S(J_SET(stroke->size, J_X(JAVA_MAX(1, size))));
        J_S(J_SET(stroke->fill, J_X((J_F(this->filled) ? J_F(this->fill) : -1))));
        J_S(J_SET(stroke->opacity, J_F(this->fillOpacity)));
        J_S(J_SET(stroke->outline, J_F(this->outline)));
        J_S(J_SET(stroke->thickness, J_F(this->outlineSize)));
        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, stroke); }));
}


void GDPrimitiveDrawing_nextFrame(GDPrimitiveDrawing* this) {
        if (J_X(!J_F(this->clearBetweenFrames))) {
            J_S(J_SET(this->animationList, J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))));
            return;
        }
        this->nextStroke ^= 1;
        J_S(J_SET(this->strokeIndex, J_F(this->nextStroke)));
        J_S(J_SET(this->animationList, J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))));
        J_S(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_next)) java_virtual_method(c23_receiver, "next", "next()", (void*) &CircularIndexUtil_next))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->colorAnimationCacheList)); ((typeof(&BasicArrayList_addAllList)) java_virtual_method(c23_receiver, "addAllList", "addAllList(BasicArrayList|)", (void*) &BasicArrayList_addAllList))(c23_receiver, J_F(this->colorAnimationInUseList)); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->colorAnimationInUseList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationCacheList)); ((typeof(&BasicArrayList_addAllList)) java_virtual_method(c23_receiver, "addAllList", "addAllList(BasicArrayList|)", (void*) &BasicArrayList_addAllList))(c23_receiver, J_F(this->aRetangleFilledAnimationInUseList)); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationInUseList)); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
}


void GDPrimitiveDrawing_addFillColor(GDPrimitiveDrawing* this, BasicColor* basicColor) {
        if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->colorAnimationCacheList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0)) {
            J_VAR(Animation*, colorAnimation, J_X(Animation_new()));
            J_S(({ void* c23_receiver = (void*) (colorAnimation); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); }));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->colorAnimationInUseList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); }));
        } else {
            J_VAR(Animation*, colorAnimation, J_X(((Animation*) J_X(({ void* c23_receiver = (void*) (J_F(this->colorAnimationCacheList)); ((typeof(&BasicArrayList_removeAt)) java_virtual_method(c23_receiver, "removeAt", "removeAt(int|)", (void*) &BasicArrayList_removeAt))(c23_receiver, J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->colorAnimationCacheList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1)); })))));
            J_S(({ void* c23_receiver = (void*) (colorAnimation); ((typeof(&Animation_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(BasicColor|)", (void*) &Animation_setBasicColorP))(c23_receiver, basicColor); }));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->colorAnimationInUseList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, colorAnimation); }));
        }
}


void GDPrimitiveDrawing_addFillRectangle(GDPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2) {
        if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationCacheList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0)) {
            J_VAR(ARectangleFilledAnimation*, rectangleFilledAnimation, J_X(ARectangleFilledAnimation_new()));
            J_S(J_SET(rectangleFilledAnimation->x, x));
            J_S(J_SET(rectangleFilledAnimation->y, y));
            J_S(({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setWidth)) java_virtual_method(c23_receiver, "setWidth", "setWidth(int|)", (void*) &RectangleFilledAnimation_setWidth))(c23_receiver, x2 - x); }));
            J_S(({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setHeight)) java_virtual_method(c23_receiver, "setHeight", "setHeight(int|)", (void*) &RectangleFilledAnimation_setHeight))(c23_receiver, y2 - y); }));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationInUseList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); }));
        } else {
            J_VAR(ARectangleFilledAnimation*, rectangleFilledAnimation, J_X(((ARectangleFilledAnimation*) J_X(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationCacheList)); ((typeof(&BasicArrayList_removeAt)) java_virtual_method(c23_receiver, "removeAt", "removeAt(int|)", (void*) &BasicArrayList_removeAt))(c23_receiver, J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationCacheList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1)); })))));
            J_S(J_SET(rectangleFilledAnimation->x, x));
            J_S(J_SET(rectangleFilledAnimation->y, y));
            J_S(({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setWidth)) java_virtual_method(c23_receiver, "setWidth", "setWidth(int|)", (void*) &RectangleFilledAnimation_setWidth))(c23_receiver, x2 - x); }));
            J_S(({ void* c23_receiver = (void*) (rectangleFilledAnimation); ((typeof(&RectangleFilledAnimation_setHeight)) java_virtual_method(c23_receiver, "setHeight", "setHeight(int|)", (void*) &RectangleFilledAnimation_setHeight))(c23_receiver, y2 - y); }));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationListArray), J_X(({ void* c23_receiver = (void*) (J_F(this->circularIndexUtil)); ((typeof(&CircularIndexUtil_getIndex)) java_virtual_method(c23_receiver, "getIndex", "getIndex()", (void*) &CircularIndexUtil_getIndex))(c23_receiver); })))))); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->aRetangleFilledAnimationInUseList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, rectangleFilledAnimation); }));
        }
}


void GDPrimitiveDrawing_paintXY(GDPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y) {
        J_VAR(BasicArrayList*, animationList, J_F(this->animationList));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            if (J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })), "GDPrimitiveDrawing_Stroke"))) {
                int32_t end = J_X(J_X(GDPrimitiveDrawing_paintStrokes(this, graphics, animationList, index, x, y)));
                if (end > index) {
                    index = end - 1;
                    continue;
                }
            }
            J_S(({ void* c23_receiver = (void*) ((J_X(((Animation*) J_X(({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); }));
        }
}


void GDPrimitiveDrawing_paintThreedXYZ(GDPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
        J_VAR(BasicArrayList*, animationList, J_F(this->animationList));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        J_VAR0(Animation*, animation);
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(animation, J_X(((Animation*) J_X(({ void* c23_receiver = (void*) (animationList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); }));
        }
}


JAVA_REFS_OF(GDPrimitiveDrawing_Stroke, &Animation_refs, JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, x1), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, y1), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, x2), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, y2), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, size), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, fill), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, outline), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, thickness), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, opacity), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, circle), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, rectangle), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, outlineAlpha), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Stroke, pixels), -1);

    
static void GDPrimitiveDrawing_Stroke_paintWithOutline(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by);
    
static void GDPrimitiveDrawing_Stroke_paintFill(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by);
    
static void GDPrimitiveDrawing_Stroke_raster(GDPrimitiveDrawing_Stroke* this, int32_t* buffer, int32_t minX, int32_t minY, int32_t width, int32_t height, int32_t originX, int32_t originY);
    

static void GDPrimitiveDrawing_Stroke_staticInitBody(void) {
    Animation_staticInit();
}

void GDPrimitiveDrawing_Stroke_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDPrimitiveDrawing$Stroke", GDPrimitiveDrawing_Stroke_staticInitBody);
}

void GDPrimitiveDrawing_Stroke_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPrimitiveDrawing_Stroke", "Animation");
    java_register_class_name("GDPrimitiveDrawing_Stroke", "org.allbinary.game.layer.GDPrimitiveDrawing$Stroke");
    java_register_method("GDPrimitiveDrawing_Stroke", "<new>", (void*) GDPrimitiveDrawing_Stroke_new);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintWithOutline", (void*) GDPrimitiveDrawing_Stroke_paintWithOutline);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintWithOutline(Graphics|int|int|int|int|)", (void*) GDPrimitiveDrawing_Stroke_paintWithOutline);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintWithOutline@6", (void*) GDPrimitiveDrawing_Stroke_paintWithOutline);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintFill", (void*) GDPrimitiveDrawing_Stroke_paintFill);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintFill(Graphics|int|int|int|int|)", (void*) GDPrimitiveDrawing_Stroke_paintFill);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintFill@6", (void*) GDPrimitiveDrawing_Stroke_paintFill);
    java_register_method("GDPrimitiveDrawing_Stroke", "raster", (void*) GDPrimitiveDrawing_Stroke_raster);
    java_register_method("GDPrimitiveDrawing_Stroke", "raster(int[]|int|int|int|int|int|int|)", (void*) GDPrimitiveDrawing_Stroke_raster);
    java_register_method("GDPrimitiveDrawing_Stroke", "raster@8", (void*) GDPrimitiveDrawing_Stroke_raster);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintXY", (void*) GDPrimitiveDrawing_Stroke_paintXY);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintXY(Graphics|int|int|)", (void*) GDPrimitiveDrawing_Stroke_paintXY);
    java_register_method("GDPrimitiveDrawing_Stroke", "paintXY@4", (void*) GDPrimitiveDrawing_Stroke_paintXY);
    registered = true;
}

static void GDPrimitiveDrawing_Stroke_initFields(GDPrimitiveDrawing_Stroke* this) {
        
        
        
        
        
        
        
        
        
        
        
        
        J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}

void GDPrimitiveDrawing_Stroke_init(GDPrimitiveDrawing_Stroke* this) {
    GDPrimitiveDrawing_Stroke_register();
    GDPrimitiveDrawing_Stroke_staticInit();
    Animation_init(&this->base);
    GDPrimitiveDrawing_Stroke_initFields(this);
}

GDPrimitiveDrawing_Stroke* GDPrimitiveDrawing_Stroke_new(void) {
    GDPrimitiveDrawing_Stroke* this = JAVA_NEW(GDPrimitiveDrawing_Stroke);
    GDPrimitiveDrawing_Stroke_init(this);
    return this;
}
    

    static void GDPrimitiveDrawing_Stroke_paintWithOutline(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by) {
            double sizeRadius = J_X(J_X((J_F(this->rectangle) ? 0 : (J_X((J_F(this->circle) ? J_F(this->size) : J_X(((double) J_F(this->size)) * 0.5)))))));
            int32_t extent = J_X(J_X(J_X(java_double_to_int32(J_X(ceil(sizeRadius)))) + J_F(this->thickness)));
            int32_t minX = J_X(J_X(JAVA_MIN(ax, bx)));
            int32_t minY = J_X(J_X(JAVA_MIN(ay, by)));
            int32_t maxX = J_X(J_X(JAVA_MAX(ax, bx)));
            int32_t maxY = J_X(J_X(JAVA_MAX(ay, by)));
            int32_t left = J_X(J_X(JAVA_MAX(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })), minX - extent)));
            int32_t top = J_X(J_X(JAVA_MAX(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })), minY - extent)));
            int32_t right = J_X(J_X(JAVA_MIN(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo1 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); })), maxX + extent + 1)));
            int32_t bottom = J_X(J_X(JAVA_MIN(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); })), maxY + extent + 1)));
            int32_t width = right - left;
            int32_t height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (J_X(J_X(java_array_length(J_F(this->pixels))) < width * height)) {
                J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
            }
            int32_t inside = J_X(J_X((J_X(J_F(this->fill) < 0) ? 0 : J_X((J_X(J_F(this->opacity) << 24)) | (J_X(J_F(this->fill) & 0xffffff))))));
            int32_t outside = J_X(J_X((J_X(J_F(this->outline) < 0) ? 0 : J_X((J_X(J_F(this->outlineAlpha) << 24)) | (J_X(J_F(this->outline) & 0xffffff))))));
            double dx = ((double) (bx - ax));
            double dy = ((double) (by - ay));
            double length = dx * dx + dy * dy;
            double edge = J_X(J_X(sizeRadius + ((double) J_F(this->thickness))));
            int32_t index = 0;
            for (int32_t row = top; row < bottom; row++) {
                for (int32_t col = left; col < right; col++) {
                    if (J_F(this->rectangle)) {
                        int32_t distance = J_X(J_X(JAVA_MAX(J_X(JAVA_MAX(minX - col, col - maxX + 1)), J_X(JAVA_MAX(minY - row, row - maxY + 1)))));
                        J_S(J_SET((*JAVA_AT(J_F(this->pixels), index++)), J_X((distance <= 0 ? inside : J_X((J_X(distance <= J_F(this->thickness)) ? outside : 0))))));
                    } else {
                        double s = J_X(J_X((length == 0.0 ? 0 : J_X(JAVA_MIN(1, J_X(JAVA_MAX(0, (((double) (col - ax)) * dx + ((double) (row - ay)) * dy) / length)))))));
                        double x = ((double) (col - ax)) - s * dx;
                        double y = ((double) (row - ay)) - s * dy;
                        double square = x * x + y * y;
                        J_S(J_SET((*JAVA_AT(J_F(this->pixels), index++)), (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0))));
                    }
                }
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, width, left, top, width, height, true); }));
    }
    

    static void GDPrimitiveDrawing_Stroke_paintFill(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by) {
            if (J_X(J_X(J_F(this->opacity) == 0) || J_X(J_F(this->fill) < 0))) {
                return;
            }
            int32_t radius = J_X(J_X((J_F(this->circle) ? J_F(this->size) : J_X((J_X(J_F(this->size) + 1)) / 2))));
            int32_t left = J_X(J_X(JAVA_MAX(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })), J_X(J_X(JAVA_MIN(ax, bx)) - radius))));
            int32_t top = J_X(J_X(JAVA_MAX(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })), J_X(J_X(JAVA_MIN(ay, by)) - radius))));
            int32_t right = J_X(J_X(JAVA_MIN(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo1 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); })), J_X(J_X(J_X(JAVA_MAX(ax, bx)) + radius) + 1))));
            int32_t bottom = J_X(J_X(JAVA_MIN(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); })), J_X(J_X(J_X(JAVA_MAX(ay, by)) + radius) + 1))));
            int32_t width = right - left;
            int32_t height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (J_X(J_X(java_array_length(J_F(this->pixels))) < width * height)) {
                J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
            }
            J_S(Arrays_fill(J_F(this->pixels), 0, width * height, 0));
            J_S(GDPrimitiveDrawing_Stroke_raster(this, J_F(this->pixels), left, top, width, height, J_X(ax - J_F(this->x1)), J_X(ay - J_F(this->y1))));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, width, left, top, width, height, true); }));
    }
    

    static void GDPrimitiveDrawing_Stroke_raster(GDPrimitiveDrawing_Stroke* this, int32_t* buffer, int32_t minX, int32_t minY, int32_t width, int32_t height, int32_t originX, int32_t originY) {
            if (J_X(J_X(J_F(this->opacity) == 0) || J_X(J_F(this->fill) < 0))) {
                return;
            }
            int32_t ax = J_X(J_X(originX + J_F(this->x1)));
            int32_t ay = J_X(J_X(originY + J_F(this->y1)));
            int32_t bx = J_X(J_X((J_F(this->circle) ? ax : J_X(originX + J_F(this->x2)))));
            int32_t by = J_X(J_X((J_F(this->circle) ? ay : J_X(originY + J_F(this->y2)))));
            int32_t radius = J_X(J_X((J_F(this->circle) ? J_F(this->size) : J_X((J_X(J_F(this->size) + 1)) / 2))));
            int32_t left = J_X(J_X(JAVA_MAX(minX, J_X(J_X(JAVA_MIN(ax, bx)) - radius))));
            int32_t top = J_X(J_X(JAVA_MAX(minY, J_X(J_X(JAVA_MIN(ay, by)) - radius))));
            int32_t right = J_X(J_X(JAVA_MIN(minX + width, J_X(J_X(J_X(JAVA_MAX(ax, bx)) + radius) + 1))));
            int32_t bottom = J_X(J_X(JAVA_MIN(minY + height, J_X(J_X(J_X(JAVA_MAX(ay, by)) + radius) + 1))));
            int32_t color = J_X(J_X((J_X(J_F(this->opacity) << 24)) | (J_X(J_F(this->fill) & 0xffffff))));
            double dx = ((double) (bx - ax));
            double dy = ((double) (by - ay));
            double length = dx * dx + dy * dy;
            double extent = J_X(J_X((J_F(this->circle) ? J_F(this->size) : J_X(((double) J_F(this->size)) * 0.5))));
            for (int32_t row = top; row < bottom; row++) {
                int32_t index = (row - minY) * width + left - minX;
                for (int32_t col = left; col < right; col++) {
                    double t = J_X(J_X((length == 0.0 ? 0 : J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, (((double) (col - ax)) * dx + ((double) (row - ay)) * dy) / length)))))));
                    double x = ((double) (col - ax)) - t * dx;
                    double y = ((double) (row - ay)) - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        J_S(J_SET((*JAVA_AT(buffer, index)), J_X(GDPrimitiveDrawing_over(color, J_F((*JAVA_AT(buffer, index)))))));
                    }
                    index++;
                }
            }
    }
    

    void GDPrimitiveDrawing_Stroke_paintXY(GDPrimitiveDrawing_Stroke* this, Graphics* graphics, int32_t x, int32_t y) {
            int32_t ax = J_X(J_X(x + J_F(this->x1)));
            int32_t ay = J_X(J_X(y + J_F(this->y1)));
            if (J_X(J_F(this->rectangle) || J_X(J_F(this->outlineAlpha) < 255))) {
                J_S(GDPrimitiveDrawing_Stroke_paintWithOutline(this, graphics, ax, ay, J_X((J_F(this->circle) ? ax : J_X(x + J_F(this->x2)))), J_X((J_F(this->circle) ? ay : J_X(y + J_F(this->y2))))));
                return;
            }
            if (J_X(J_F(this->opacity) < 255)) {
                J_S(GDPrimitiveDrawing_Stroke_paintFill(this, graphics, ax, ay, J_X((J_F(this->circle) ? ax : J_X(x + J_F(this->x2)))), J_X((J_F(this->circle) ? ay : J_X(y + J_F(this->y2))))));
            }
            if (J_F(this->circle)) {
                if (J_X(J_X(J_F(this->fill) >= 0) && J_X(J_F(this->opacity) == 255))) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_X(((int32_t) 0xff000000u) | J_F(this->fill))); }));
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillArc)) java_virtual_method(c23_receiver, "fillArc", "fillArc(int|int|int|int|int|int|)", (void*) &Graphics_fillArc))(c23_receiver, J_X(ax - J_F(this->size)), J_X(ay - J_F(this->size)), J_X(2 * J_F(this->size)), J_X(2 * J_F(this->size)), 0, 360); }));
                }
                if (J_X(J_F(this->outline) >= 0)) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_X(((int32_t) 0xff000000u) | J_F(this->outline))); }));
                    for (int32_t i = 0; J_X(i < J_F(this->thickness)); i++) {
                        int32_t radius = J_X(J_X(J_F(this->size) + i));
                        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawArc)) java_virtual_method(c23_receiver, "drawArc", "drawArc(int|int|int|int|int|int|)", (void*) &Graphics_drawArc))(c23_receiver, ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360); }));
                    }
                }
                return;
            }
            int32_t bx = J_X(J_X(x + J_F(this->x2)));
            int32_t by = J_X(J_X(y + J_F(this->y2)));
            bool horizontal = J_X(J_X(J_X(JAVA_ABS(bx - ax)) >= J_X(JAVA_ABS(by - ay))));
            int32_t first = J_X(J_X(-(J_X(J_F(this->size) / 2))));
            for (int32_t index = J_X(J_X(-J_F(this->thickness))); J_X(index < J_X(J_F(this->size) + J_F(this->thickness))); index++) {
                if (J_X(J_X(index >= 0 && J_X(index < J_F(this->size))) && J_X(J_F(this->opacity) < 255))) {
                    continue;
                }
                int32_t color = J_X(J_X((J_X(index < 0 || J_X(index >= J_F(this->size))) ? J_F(this->outline) : J_F(this->fill))));
                if (color < 0) {
                    continue;
                }
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, ((int32_t) 0xff000000u) | color); }));
                int32_t dx = (horizontal ? 0 : first + index);
                int32_t dy = (horizontal ? first + index : 0);
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, ax + dx, ay + dy, bx + dx, by + dy); }));
            }
    }


JAVA_REFS_OF(GDPrimitiveDrawing_Band, &Animation_refs, JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Band, x), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Band, upper), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Band, lower), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Band, fill), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Band, outline), JAVA_FIELD_OFFSET(GDPrimitiveDrawing_Band, thickness), -1);

    
    

static void GDPrimitiveDrawing_Band_staticInitBody(void) {
    Animation_staticInit();
}

void GDPrimitiveDrawing_Band_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDPrimitiveDrawing$Band", GDPrimitiveDrawing_Band_staticInitBody);
}

void GDPrimitiveDrawing_Band_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPrimitiveDrawing_Band", "Animation");
    java_register_class_name("GDPrimitiveDrawing_Band", "org.allbinary.game.layer.GDPrimitiveDrawing$Band");
    java_register_method("GDPrimitiveDrawing_Band", "paintXY", (void*) GDPrimitiveDrawing_Band_paintXY);
    java_register_method("GDPrimitiveDrawing_Band", "paintXY(Graphics|int|int|)", (void*) GDPrimitiveDrawing_Band_paintXY);
    java_register_method("GDPrimitiveDrawing_Band", "paintXY@4", (void*) GDPrimitiveDrawing_Band_paintXY);
    registered = true;
}

static void GDPrimitiveDrawing_Band_initFields(GDPrimitiveDrawing_Band* this) {
        
        
        
        
        
        
}
    

    void GDPrimitiveDrawing_Band_init(GDPrimitiveDrawing_Band* this, int32_t* x, int32_t* upper, int32_t* lower, GDPrimitiveDrawing* painter) {
    GDPrimitiveDrawing_Band_register();
    GDPrimitiveDrawing_Band_staticInit();
    Animation_init(&this->base);
        GDPrimitiveDrawing_Band_initFields(this);
            J_S(J_SET(this->x, x));
            J_S(J_SET(this->upper, upper));
            J_S(J_SET(this->lower, lower));
            J_S(J_SET(this->fill, J_X((J_X(J_F(painter->filled) && J_X(J_F(painter->fillOpacity) > 0)) ? J_F(painter->fill) : -1))));
            J_S(J_SET(this->outline, J_X((J_X(J_F(painter->outlineOpacity) > 0) ? J_F(painter->outline) : -1))));
            J_S(J_SET(this->thickness, J_F(painter->outlineSize)));
    }

    GDPrimitiveDrawing_Band* GDPrimitiveDrawing_Band_new(int32_t* x, int32_t* upper, int32_t* lower, GDPrimitiveDrawing* painter) {
        GDPrimitiveDrawing_Band* this = JAVA_NEW(GDPrimitiveDrawing_Band);
        GDPrimitiveDrawing_Band_init(this, x, upper, lower, painter);
        return this;
    }
    

    void GDPrimitiveDrawing_Band_paintXY(GDPrimitiveDrawing_Band* this, Graphics* graphics, int32_t left, int32_t top) {
            if (J_X(J_F(this->fill) >= 0)) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_X(((int32_t) 0xff000000u) | J_F(this->fill))); }));
                int32_t min = J_X(J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })) - left));
                int32_t max = J_X(J_X(min + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); }))));
                for (int32_t i = 1; J_X(i < J_X(java_array_length(J_F(this->x)))); i++) {
                    int32_t start = J_X(J_L((*JAVA_AT(J_F(this->x), i - 1))));
                    int32_t width = J_X(J_X(J_L((*JAVA_AT(J_F(this->x), i))) - start));
                    int32_t end = J_X(J_X(JAVA_MIN(max, J_L((*JAVA_AT(J_F(this->x), i))))));
                    for (int32_t column = J_X(J_X(JAVA_MAX(min, start))); column < end; column++) {
                        double fraction = ((double) (column - start)) / ((double) width);
                        int32_t a = J_X(J_X(J_L((*JAVA_AT(J_F(this->upper), i - 1))) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(fraction * ((double) (J_X(J_L((*JAVA_AT(J_F(this->upper), i))) - J_L((*JAVA_AT(J_F(this->upper), i - 1)))))))))))));
                        int32_t b = J_X(J_X(J_L((*JAVA_AT(J_F(this->lower), i - 1))) + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(fraction * ((double) (J_X(J_L((*JAVA_AT(J_F(this->lower), i))) - J_L((*JAVA_AT(J_F(this->lower), i - 1)))))))))))));
                        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, left + column, top + a, left + column, top + b); }));
                    }
                }
            }
            if (J_X(J_F(this->outline) < 0)) {
                return;
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, J_X(((int32_t) 0xff000000u) | J_F(this->outline))); }));
            for (int32_t offset = 0; J_X(offset < J_F(this->thickness)); offset++) {
                for (int32_t i = 1; J_X(i < J_X(java_array_length(J_F(this->x)))); i++) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, J_X(left + J_L((*JAVA_AT(J_F(this->x), i - 1)))), J_X(J_X(top + J_L((*JAVA_AT(J_F(this->upper), i - 1)))) - offset), J_X(left + J_L((*JAVA_AT(J_F(this->x), i)))), J_X(J_X(top + J_L((*JAVA_AT(J_F(this->upper), i)))) - offset)); }));
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, J_X(left + J_L((*JAVA_AT(J_F(this->x), i - 1)))), J_X(J_X(top + J_L((*JAVA_AT(J_F(this->lower), i - 1)))) + offset), J_X(left + J_L((*JAVA_AT(J_F(this->x), i)))), J_X(J_X(top + J_L((*JAVA_AT(J_F(this->lower), i)))) + offset)); }));
                }
                int32_t last = J_X(J_X(J_X(java_array_length(J_F(this->x))) - 1));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, J_X(J_X(left + J_L((*JAVA_AT(J_F(this->x), last)))) + offset), J_X(top + J_L((*JAVA_AT(J_F(this->upper), last)))), J_X(J_X(left + J_L((*JAVA_AT(J_F(this->x), last)))) + offset), J_X(top + J_L((*JAVA_AT(J_F(this->lower), last))))); }));
            }
    }

