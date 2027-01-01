// Generated Code Do Not Modify
#include "org/allbinary/game/StartRunnable.h"
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#include "org/allbinary/string/CommonLabels.h"
#if __has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h")
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#endif
#if __has_include("org/allbinary/string/CommonLabels.h")
#include "org/allbinary/string/CommonLabels.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/MyCommandsFactory.h")
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h")
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
#endif


JAVA_REFS_OF(StartRunnable, nullptr, JAVA_FIELD_OFFSET(StartRunnable, logUtil), JAVA_FIELD_OFFSET(StartRunnable, commonStrings), JAVA_FIELD_OFFSET(StartRunnable, demoGameMidlet), JAVA_FIELD_OFFSET(StartRunnable, startDemoGameMidletEvent), -1);




static void StartRunnable_staticInitBody(void) {
}

void StartRunnable_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.StartRunnable", StartRunnable_staticInitBody);
}

void StartRunnable_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("StartRunnable", nullptr);
    java_register_class_name("StartRunnable", "org.allbinary.game.StartRunnable");
    java_register_interfaces("StartRunnable", " Runnable ");
    java_register_method("StartRunnable", "run", (void*) StartRunnable_run);
    java_register_method("StartRunnable", "run()", (void*) StartRunnable_run);
    java_register_method("StartRunnable", "run@1", (void*) StartRunnable_run);
    registered = true;
}

static void StartRunnable_initFields(StartRunnable* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->commonStrings, J_X(CommonStrings_getInstance())));
    
    
}


void StartRunnable_init(StartRunnable* this, DemoGameMidlet* demoGameMidlet) {
    StartRunnable_register();
    StartRunnable_staticInit();
    StartRunnable_initFields(this);
        J_S(J_SET(this->demoGameMidlet, demoGameMidlet));
        J_S(J_SET(this->startDemoGameMidletEvent, J_X(({ DemoGameMidletEvent_staticInit(); DemoGameMidletEvent_new(J_F(this->demoGameMidlet), J_L(J_X(DemoGameMidletStateFactory_getInstance())->START_DEMO)); }))));
}

StartRunnable* StartRunnable_new(DemoGameMidlet* demoGameMidlet) {
    StartRunnable* this = JAVA_NEW(StartRunnable);
    StartRunnable_init(this, demoGameMidlet);
    return this;
}


void StartRunnable_run(StartRunnable* this) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat(J_L(J_X(CommonLabels_getInstance())->START_LABEL), "GameCanvasRunnableInterface")), this, J_L(J_F(this->commonStrings)->RUN)); }));
            J_S(({ auto jo1 = J_X(J_L(J_X(MyCommandsFactory_getInstance())->SET_DISPLAYABLE)); ({ void* c23_receiver = (void*) (J_F(this->demoGameMidlet)); ((typeof(&GameMidlet_commandAction)) java_virtual_method(c23_receiver, "commandAction", "commandAction(Command|Displayable|)", (void*) &GameMidlet_commandAction))(c23_receiver, jo1, J_X(ProgressCanvasFactory_getInstance())); }); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->demoGameMidlet)); ((typeof(&GameMidlet_setGameCanvasRunnableInterface)) java_virtual_method(c23_receiver, "setGameCanvasRunnableInterface", "setGameCanvasRunnableInterface(GameCanvasRunnableInterface|)", (void*) &GameMidlet_setGameCanvasRunnableInterface))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->demoGameMidlet)); ((typeof(&DemoGameMidlet_createDemoGameCanvasRunnableInterface)) java_virtual_method(c23_receiver, "createDemoGameCanvasRunnableInterface", "createDemoGameCanvasRunnableInterface()", (void*) &DemoGameMidlet_createDemoGameCanvasRunnableInterface))(c23_receiver); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->demoGameMidlet)); ((typeof(&DemoGameMidlet_demoSetup)) java_virtual_method(c23_receiver, "demoSetup", "demoSetup()", (void*) &DemoGameMidlet_demoSetup))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_X(DemoGameMidletEventHandler_getInstance())); ((typeof(&BasicEventHandler_fireEvent)) java_virtual_method(c23_receiver, "fireEvent", "fireEvent(AllBinaryEventObject|)", (void*) &BasicEventHandler_fireEvent))(c23_receiver, J_F(this->startDemoGameMidletEvent)); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->demoGameMidlet)); ((typeof(&GameMidlet_startGameCanvasRunnableInterface)) java_virtual_method(c23_receiver, "startGameCanvasRunnableInterface", "startGameCanvasRunnableInterface()", (void*) &GameMidlet_startGameCanvasRunnableInterface))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->demoGameMidlet)); ((typeof(&DemoGameMidlet_postDemoSetup)) java_virtual_method(c23_receiver, "postDemoSetup", "postDemoSetup()", (void*) &DemoGameMidlet_postDemoSetup))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_L(J_F(this->commonStrings)->END_RUNNABLE), this, J_L(J_F(this->commonStrings)->RUN)); }));
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->commonStrings)->EXCEPTION), this, J_L(J_F(this->commonStrings)->RUN), e); }));
        } else { java_throw_exception(jtry1.exception); } }
}

