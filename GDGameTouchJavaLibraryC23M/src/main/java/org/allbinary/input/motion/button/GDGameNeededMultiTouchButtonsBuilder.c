// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/util/BasicArrayListUtil.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/NullAnimationFactory.h"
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
#if __has_include("org/allbinary/input/motion/button/TouchButtonGenericActionResource.h")
#include "org/allbinary/input/motion/button/TouchButtonGenericActionResource.h"
#endif
#if __has_include("org/allbinary/animation/NullAnimationFactory.h")
#include "org/allbinary/animation/NullAnimationFactory.h"
#endif
#if __has_include("org/allbinary/graphics/CellPositionFactory.h")
#include "org/allbinary/graphics/CellPositionFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif




void GDGameNeededMultiTouchButtonsBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameNeededMultiTouchButtonsBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameNeededMultiTouchButtonsBuilder", "BaseTouchInput");
    java_register_method("GDGameNeededMultiTouchButtonsBuilder", "<new>", (void*) GDGameNeededMultiTouchButtonsBuilder_new);
    java_register_method("GDGameNeededMultiTouchButtonsBuilder", "getList", (void*) GDGameNeededMultiTouchButtonsBuilder_getList);
    java_register_method("GDGameNeededMultiTouchButtonsBuilder", "getList()", (void*) GDGameNeededMultiTouchButtonsBuilder_getList);
    java_register_method("GDGameNeededMultiTouchButtonsBuilder", "getList@1", (void*) GDGameNeededMultiTouchButtonsBuilder_getList);
}

static void GDGameNeededMultiTouchButtonsBuilder_initFields(GDGameNeededMultiTouchButtonsBuilder* this) {
    this->logUtil = LogUtil_getInstance();
}

void GDGameNeededMultiTouchButtonsBuilder_init(GDGameNeededMultiTouchButtonsBuilder* this) {
    GDGameNeededMultiTouchButtonsBuilder_register();
    GDGameNeededMultiTouchButtonsBuilder_staticInit();
    BaseTouchInput_init(&this->base);
    GDGameNeededMultiTouchButtonsBuilder_initFields(this);
}

GDGameNeededMultiTouchButtonsBuilder* GDGameNeededMultiTouchButtonsBuilder_new(void) {
    GDGameNeededMultiTouchButtonsBuilder* this = java_object_alloc(sizeof(GDGameNeededMultiTouchButtonsBuilder), "GDGameNeededMultiTouchButtonsBuilder");
    GDGameNeededMultiTouchButtonsBuilder_init(this);
    return this;
}


BasicArrayList* GDGameNeededMultiTouchButtonsBuilder_getList(GDGameNeededMultiTouchButtonsBuilder* this) {
        JAVA_TRY_NAMED(c23_frame_N68404) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->base.commonStrings->START, this, this->base.commonStrings->CONSTRUCTOR); });
            BasicArrayList* list = BasicArrayListD_new();
            TouchButtonLocationHelper* touchButtonLocationHelper = TouchButtonLocationHelper_new();
            BasicTouchButtonCellPositionFactory* basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory_new();
            Animation* animationInterface = ({ void* c23_receiver = (void*) (NullAnimationFactory_getFactoryInstance()); ((typeof(&NullAnimationFactory_getInstance)) java_virtual_method(c23_receiver, "getInstance", "getInstance(int|)", (void*) &NullAnimationFactory_getInstance))(c23_receiver, 0); });
            Animation* hintAnimationInterface = animationInterface;
            CommonButtons* commonButtons = CommonButtons_getInstance();
            BasicTouchInputFactory* basicTouchInputFactory = BasicTouchInputFactory_getInstance();
            TouchButton* UP = TouchButton_new(basicTouchInputFactory->UP, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* DOWN = TouchButton_new(basicTouchInputFactory->DOWN, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* LEFT = TouchButton_new(basicTouchInputFactory->LEFT, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* RIGHT = TouchButton_new(basicTouchInputFactory->RIGHT, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* LEFT_STRAFE = TouchButton_new(basicTouchInputFactory->SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* RIGHT_STRAFE = TouchButton_new(basicTouchInputFactory->SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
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
            TouchButton* ZOOM_IN = TouchButton_new(basicTouchInputFactory->SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_RIGHT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
            TouchButton* ZOOM_OUT = TouchButton_new(basicTouchInputFactory->SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_LEFT, ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); }), ({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }));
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

