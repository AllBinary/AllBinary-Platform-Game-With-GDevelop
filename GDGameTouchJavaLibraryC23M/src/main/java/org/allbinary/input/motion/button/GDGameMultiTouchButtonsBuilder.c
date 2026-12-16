// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/BasicArrayListUtil.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/graphics/CellPositionFactory.h"
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonLocationHelper.h")
#include "org/allbinary/input/motion/button/TouchButtonLocationHelper.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h")
#include "org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/CommonButtons.h")
#include "org/allbinary/input/motion/button/CommonButtons.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BasicTouchInputFactory.h")
#include "org/allbinary/input/motion/button/BasicTouchInputFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButton.h")
#include "org/allbinary/input/motion/button/TouchButton.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonUpResource.h")
#include "org/allbinary/input/motion/button/TouchButtonUpResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonDownResource.h")
#include "org/allbinary/input/motion/button/TouchButtonDownResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnRightResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonGenericActionResource.h")
#include "org/allbinary/input/motion/button/TouchButtonGenericActionResource.h"
#endif
#if __has_include("org/allbinary/graphics/CellPositionFactory.h")
#include "org/allbinary/graphics/CellPositionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif




void GDGameMultiTouchButtonsBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameMultiTouchButtonsBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameMultiTouchButtonsBuilder", "BaseTouchInput");
    java_register_method("GDGameMultiTouchButtonsBuilder", "<new>", (void*) GDGameMultiTouchButtonsBuilder_new);
    java_register_method("GDGameMultiTouchButtonsBuilder", "getList", (void*) GDGameMultiTouchButtonsBuilder_getList);
    java_register_method("GDGameMultiTouchButtonsBuilder", "getList()", (void*) GDGameMultiTouchButtonsBuilder_getList);
    java_register_method("GDGameMultiTouchButtonsBuilder", "getList@1", (void*) GDGameMultiTouchButtonsBuilder_getList);
}

static void GDGameMultiTouchButtonsBuilder_initFields(GDGameMultiTouchButtonsBuilder* this) {
    this->logUtil = LogUtil_getInstance();
}

void GDGameMultiTouchButtonsBuilder_init(GDGameMultiTouchButtonsBuilder* this) {
    GDGameMultiTouchButtonsBuilder_register();
    GDGameMultiTouchButtonsBuilder_staticInit();
    BaseTouchInput_init(&this->base);
    GDGameMultiTouchButtonsBuilder_initFields(this);
}

GDGameMultiTouchButtonsBuilder* GDGameMultiTouchButtonsBuilder_new(void) {
    GDGameMultiTouchButtonsBuilder* this = java_object_alloc(sizeof(GDGameMultiTouchButtonsBuilder), "GDGameMultiTouchButtonsBuilder");
    GDGameMultiTouchButtonsBuilder_init(this);
    return this;
}


BasicArrayList* GDGameMultiTouchButtonsBuilder_getList(GDGameMultiTouchButtonsBuilder* this) {
        JAVA_TRY_NAMED(c23_frame_N68501) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->base.commonStrings->START, this, this->base.commonStrings->CONSTRUCTOR); });
            BasicArrayList* list = BasicArrayListD_new();
            TouchButtonLocationHelper* touchButtonLocationHelper = TouchButtonLocationHelper_new();
            BasicTouchButtonCellPositionFactory* basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory_new();
            FeaturedAnimationInterfaceFactoryInterfaceFactory* featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
            CommonButtons* commonButtons = CommonButtons_getInstance();
            BasicTouchInputFactory* basicTouchInputFactory = BasicTouchInputFactory_getInstance();
            TouchButton* UP = TouchButton_createButton(basicTouchInputFactory->UP, TouchButtonUpResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* DOWN = TouchButton_createButton(basicTouchInputFactory->DOWN, TouchButtonDownResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* LEFT = TouchButton_createButton(basicTouchInputFactory->LEFT, TouchButtonTurnLeftResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* RIGHT = TouchButton_createButton(basicTouchInputFactory->RIGHT, TouchButtonTurnRightResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* LEFT_STRAFE = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_FOUR, TouchButtonStrafeLeftResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* RIGHT_STRAFE = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_THREE, TouchButtonStrafeRightResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, UP); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, DOWN); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT_STRAFE); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT_STRAFE); });
            if (basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT != CellPositionFactory_getInstance()->NONE) {
                TouchButton* WEAPON = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
                ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, WEAPON); });
            }
            TouchButton* ZOOM_IN = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_ONE, TouchButtonGenericActionResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* ZOOM_OUT = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* SPECIAL3 = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* SPECIAL4 = TouchButton_createButton(basicTouchInputFactory->SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource_getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_SECOND_FROM_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ZOOM_IN); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ZOOM_OUT); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, SPECIAL3); });
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, SPECIAL4); });
            return list;
        } JAVA_CATCH(Exception, e) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, this->base.commonStrings->EXCEPTION, this, this->base.commonStrings->GET_LIST, e); });
            return ({ void* c23_receiver = (void*) (BasicArrayListUtil_getInstance()); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); });
        } JAVA_END_TRY;
}

