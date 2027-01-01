// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h"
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
#if __has_include("org/allbinary/input/motion/button/FullTouchButton.h")
#include "org/allbinary/input/motion/button/FullTouchButton.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButton.h")
#include "org/allbinary/input/motion/button/TouchButton.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnRightResource.h"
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


JAVA_REFS_OF(GDGameWithSensorTouchButtonsBuilder, &BaseTouchInput_refs, JAVA_FIELD_OFFSET(GDGameWithSensorTouchButtonsBuilder, logUtil), -1);



static void GDGameWithSensorTouchButtonsBuilder_staticInitBody(void) {
    BaseTouchInput_staticInit();
}

void GDGameWithSensorTouchButtonsBuilder_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.button.GDGameWithSensorTouchButtonsBuilder", GDGameWithSensorTouchButtonsBuilder_staticInitBody);
}

void GDGameWithSensorTouchButtonsBuilder_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameWithSensorTouchButtonsBuilder", "BaseTouchInput");
    java_register_class_name("GDGameWithSensorTouchButtonsBuilder", "org.allbinary.input.motion.button.GDGameWithSensorTouchButtonsBuilder");
    java_register_method("GDGameWithSensorTouchButtonsBuilder", "<new>", (void*) GDGameWithSensorTouchButtonsBuilder_new);
    java_register_method("GDGameWithSensorTouchButtonsBuilder", "getList", (void*) GDGameWithSensorTouchButtonsBuilder_getList);
    java_register_method("GDGameWithSensorTouchButtonsBuilder", "getList()", (void*) GDGameWithSensorTouchButtonsBuilder_getList);
    java_register_method("GDGameWithSensorTouchButtonsBuilder", "getList@1", (void*) GDGameWithSensorTouchButtonsBuilder_getList);
    registered = true;
}

static void GDGameWithSensorTouchButtonsBuilder_initFields(GDGameWithSensorTouchButtonsBuilder* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
}

void GDGameWithSensorTouchButtonsBuilder_init(GDGameWithSensorTouchButtonsBuilder* this) {
    GDGameWithSensorTouchButtonsBuilder_register();
    GDGameWithSensorTouchButtonsBuilder_staticInit();
    BaseTouchInput_init(&this->base);
    GDGameWithSensorTouchButtonsBuilder_initFields(this);
}

GDGameWithSensorTouchButtonsBuilder* GDGameWithSensorTouchButtonsBuilder_new(void) {
    GDGameWithSensorTouchButtonsBuilder* this = JAVA_NEW(GDGameWithSensorTouchButtonsBuilder);
    GDGameWithSensorTouchButtonsBuilder_init(this);
    return this;
}


BasicArrayList* GDGameWithSensorTouchButtonsBuilder_getList(GDGameWithSensorTouchButtonsBuilder* this) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_L(J_F(this->base.commonStrings)->START), this, J_L(J_F(this->base.commonStrings)->CONSTRUCTOR)); }));
            J_VAR(BasicArrayList*, list, J_X(BasicArrayListD_new()));
            J_VAR(TouchButtonLocationHelper*, touchButtonLocationHelper, J_X(TouchButtonLocationHelper_new()));
            J_VAR(BasicTouchButtonCellPositionFactory*, basicTouchButtonCellPositionFactory, J_X(BasicTouchButtonCellPositionFactory_new()));
            J_VAR(CommonButtons*, commonButtons, J_X(CommonButtons_getInstance()));
            J_VAR(Animation*, animationInterface, J_X(({ void* c23_receiver = (void*) (J_X(NullAnimationFactory_getFactoryInstance())); ((typeof(&NullAnimationFactory_getInstance)) java_virtual_method(c23_receiver, "getInstance", "getInstance(int|)", (void*) &NullAnimationFactory_getInstance))(c23_receiver, 0); })));
            J_VAR(Animation*, hintAnimationInterface, animationInterface);
            J_VAR(BasicTouchInputFactory*, basicTouchInputFactory, J_X(BasicTouchInputFactory_getInstance()));
            J_VAR(TouchButton*, LEFT, J_X(FullTouchButton_createButton(J_F(basicTouchInputFactory->LEFT), J_X(TouchButtonTurnLeftResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, LEFT2, J_X(({ FullTouchButton_staticInit(); FullTouchButton_new(J_F(basicTouchInputFactory->LEFT), animationInterface, hintAnimationInterface, J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }))); })));
            J_VAR(TouchButton*, LEFT3, J_X(({ FullTouchButton_staticInit(); FullTouchButton_new(J_F(basicTouchInputFactory->LEFT), animationInterface, hintAnimationInterface, J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }))); })));
            J_VAR(TouchButton*, LEFT4, J_X(({ FullTouchButton_staticInit(); FullTouchButton_new(J_F(basicTouchInputFactory->LEFT), animationInterface, hintAnimationInterface, J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }))); })));
            J_VAR(TouchButton*, RIGHT, J_X(FullTouchButton_createButton(J_F(basicTouchInputFactory->RIGHT), J_X(TouchButtonTurnRightResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, RIGHT2, J_X(({ FullTouchButton_staticInit(); FullTouchButton_new(J_F(basicTouchInputFactory->RIGHT), animationInterface, hintAnimationInterface, J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }))); })));
            J_VAR(TouchButton*, RIGHT3, J_X(({ FullTouchButton_staticInit(); FullTouchButton_new(J_F(basicTouchInputFactory->RIGHT), animationInterface, hintAnimationInterface, J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }))); })));
            J_VAR(TouchButton*, RIGHT4, J_X(({ FullTouchButton_staticInit(); FullTouchButton_new(J_F(basicTouchInputFactory->RIGHT), animationInterface, hintAnimationInterface, J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); }))); })));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT2); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT3); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, LEFT4); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT2); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT3); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, RIGHT4); }));
            if (J_X(J_F(basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT) != J_L(J_X(CellPositionFactory_getInstance())->NONE))) {
                J_VAR(TouchButton*, WEAPON, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_FIVE), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
                J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, WEAPON); }));
            }
            J_VAR(TouchButton*, SPECIAL3, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_SIX), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->TOP_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_VAR(TouchButton*, SPECIAL4, J_X(TouchButton_createButton(J_F(basicTouchInputFactory->SPECIAL_BUTTON_SEVEN_TESTING_ONLY), J_X(TouchButtonGenericActionResource_getInstance()), J_F(commonButtons->NORMAL_BUTTON), J_F(basicTouchButtonCellPositionFactory->TOP_SECOND_FROM_LEFT), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getColumnsRemainderHalf)) java_virtual_method(c23_receiver, "getColumnsRemainderHalf", "getColumnsRemainderHalf()", (void*) &TouchButtonLocationHelper_getColumnsRemainderHalf))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (touchButtonLocationHelper); ((typeof(&TouchButtonLocationHelper_getRowsRemainderHalf)) java_virtual_method(c23_receiver, "getRowsRemainderHalf", "getRowsRemainderHalf()", (void*) &TouchButtonLocationHelper_getRowsRemainderHalf))(c23_receiver); })))));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, SPECIAL3); }));
            J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, SPECIAL4); }));
            return J_X(list);
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.commonStrings)->EXCEPTION), this, J_L(J_F(this->base.commonStrings)->GET_LIST), e); }));
            return J_X(J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })));
        } else { java_throw_exception(jtry1.exception); } }
}

