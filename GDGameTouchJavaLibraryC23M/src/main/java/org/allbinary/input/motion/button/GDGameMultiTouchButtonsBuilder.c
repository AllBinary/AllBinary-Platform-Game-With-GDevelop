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


JAVA_REFS_OF(GDGameMultiTouchButtonsBuilder, &BaseTouchInput_refs, JAVA_FIELD_OFFSET(GDGameMultiTouchButtonsBuilder, logUtil), -1);



static void GDGameMultiTouchButtonsBuilder_staticInitBody(void) {
    BaseTouchInput_staticInit();
}

void GDGameMultiTouchButtonsBuilder_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.button.GDGameMultiTouchButtonsBuilder", GDGameMultiTouchButtonsBuilder_staticInitBody);
}

void GDGameMultiTouchButtonsBuilder_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameMultiTouchButtonsBuilder", "BaseTouchInput");
    java_register_class_name("GDGameMultiTouchButtonsBuilder", "org.allbinary.input.motion.button.GDGameMultiTouchButtonsBuilder");
    java_register_method("GDGameMultiTouchButtonsBuilder", "<new>", (void*) GDGameMultiTouchButtonsBuilder_new);
    java_register_method("GDGameMultiTouchButtonsBuilder", "getList", (void*) GDGameMultiTouchButtonsBuilder_getList);
    java_register_method("GDGameMultiTouchButtonsBuilder", "getList()", (void*) GDGameMultiTouchButtonsBuilder_getList);
    java_register_method("GDGameMultiTouchButtonsBuilder", "getList@1", (void*) GDGameMultiTouchButtonsBuilder_getList);
    registered = true;
}

static void GDGameMultiTouchButtonsBuilder_initFields(GDGameMultiTouchButtonsBuilder* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
}

void GDGameMultiTouchButtonsBuilder_init(GDGameMultiTouchButtonsBuilder* this) {
    GDGameMultiTouchButtonsBuilder_register();
    GDGameMultiTouchButtonsBuilder_staticInit();
    BaseTouchInput_init(&this->base);
    GDGameMultiTouchButtonsBuilder_initFields(this);
}

GDGameMultiTouchButtonsBuilder* GDGameMultiTouchButtonsBuilder_new(void) {
    GDGameMultiTouchButtonsBuilder* this = JAVA_NEW(GDGameMultiTouchButtonsBuilder);
    GDGameMultiTouchButtonsBuilder_init(this);
    return this;
}


BasicArrayList* GDGameMultiTouchButtonsBuilder_getList(GDGameMultiTouchButtonsBuilder* this) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_L(J_F(this->base.commonStrings)->START), this, J_L(J_F(this->base.commonStrings)->CONSTRUCTOR)); }));
            J_VAR(BasicArrayList*, list, J_X(BasicArrayListD_new()));
            J_VAR(TouchButtonLocationHelper*, touchButtonLocationHelper, J_X(TouchButtonLocationHelper_new()));
            J_VAR(BasicTouchButtonCellPositionFactory*, basicTouchButtonCellPositionFactory, J_X(BasicTouchButtonCellPositionFactory_new()));
            J_VAR(FeaturedAnimationInterfaceFactoryInterfaceFactory*, featuredAnimationInterfaceFactoryInterfaceFactory, J_X(FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()));
            J_VAR(CommonButtons*, commonButtons, J_X(CommonButtons_getInstance()));
            J_VAR(BasicTouchInputFactory*, basicTouchInputFactory, J_X(BasicTouchInputFactory_getInstance()));
            J_VAR(TouchButton*, UP, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->UP), J_X(TouchButtonUpResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, DOWN, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->DOWN), J_X(TouchButtonDownResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, LEFT, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->LEFT), J_X(TouchButtonTurnLeftResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, RIGHT, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->RIGHT), J_X(TouchButtonTurnRightResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, LEFT_STRAFE, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_FOUR), J_X(TouchButtonStrafeLeftResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, RIGHT_STRAFE, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_THREE), J_X(TouchButtonStrafeRightResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, UP); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, DOWN); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT_STRAFE); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT_STRAFE); }));
            if (J_X(J_F(basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT) != J_L(J_X(CellPositionFactory_getInstance())->NONE))) {
                J_VAR(TouchButton*, WEAPON, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_TWO), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
                J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, WEAPON); }));
            }
            J_VAR(TouchButton*, ZOOM_IN, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_ONE), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->TOP_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, ZOOM_OUT, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_FIVE), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->TOP_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, SPECIAL3, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_SIX), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->TOP_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, SPECIAL4, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_SEVEN_TESTING_ONLY), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->TOP_SECOND_FROM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ZOOM_IN); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ZOOM_OUT); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, SPECIAL3); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, SPECIAL4); }));
            return J_X(list);
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.commonStrings)->EXCEPTION), this, J_L(J_F(this->base.commonStrings)->GET_LIST), e); }));
            return J_X(J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })));
        } else { java_throw_exception(jtry1.exception); } }
}

