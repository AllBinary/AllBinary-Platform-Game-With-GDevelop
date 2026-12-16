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





void StartRunnable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void StartRunnable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("StartRunnable", nullptr);
    java_register_method("StartRunnable", "run", (void*) StartRunnable_run);
    java_register_method("StartRunnable", "run()", (void*) StartRunnable_run);
    java_register_method("StartRunnable", "run@1", (void*) StartRunnable_run);
}

static void StartRunnable_initFields(StartRunnable* this) {
    this->logUtil = LogUtil_getInstance();
    this->commonStrings = CommonStrings_getInstance();
    
    
}


void StartRunnable_init(StartRunnable* this, DemoGameMidlet* demoGameMidlet) {
    StartRunnable_register();
    StartRunnable_staticInit();
    StartRunnable_initFields(this);
        this->demoGameMidlet = demoGameMidlet;
        this->startDemoGameMidletEvent = DemoGameMidletEvent_new(this->demoGameMidlet, DemoGameMidletStateFactory_getInstance()->START_DEMO);
}

StartRunnable* StartRunnable_new(DemoGameMidlet* demoGameMidlet) {
    StartRunnable* this = java_object_alloc(sizeof(StartRunnable), "StartRunnable");
    StartRunnable_init(this, demoGameMidlet);
    return this;
}


void StartRunnable_run(StartRunnable* this) {
        JAVA_TRY_NAMED(c23_frame_N72691) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(CommonLabels_getInstance()->START_LABEL, "GameCanvasRunnableInterface"), this, this->commonStrings->RUN); });
            ({ void* c23_receiver = (void*) (this->demoGameMidlet); ((typeof(&GameMidlet_commandAction)) java_virtual_method(c23_receiver, "commandAction", "commandAction(Command|Displayable|)", (void*) &GameMidlet_commandAction))(c23_receiver, MyCommandsFactory_getInstance()->SET_DISPLAYABLE, ProgressCanvasFactory_getInstance()); });
            ({ void* c23_receiver = (void*) (this->demoGameMidlet); ((typeof(&GameMidlet_setGameCanvasRunnableInterface)) java_virtual_method(c23_receiver, "setGameCanvasRunnableInterface", "setGameCanvasRunnableInterface(GameCanvasRunnableInterface|)", (void*) &GameMidlet_setGameCanvasRunnableInterface))(c23_receiver, ({ void* c23_receiver = (void*) (this->demoGameMidlet); ((typeof(&DemoGameMidlet_createDemoGameCanvasRunnableInterface)) java_virtual_method(c23_receiver, "createDemoGameCanvasRunnableInterface", "createDemoGameCanvasRunnableInterface()", (void*) &DemoGameMidlet_createDemoGameCanvasRunnableInterface))(c23_receiver); })); });
            ({ void* c23_receiver = (void*) (this->demoGameMidlet); ((typeof(&DemoGameMidlet_demoSetup)) java_virtual_method(c23_receiver, "demoSetup", "demoSetup()", (void*) &DemoGameMidlet_demoSetup))(c23_receiver); });
            ({ void* c23_receiver = (void*) (DemoGameMidletEventHandler_getInstance()); ((typeof(&BasicEventHandler_fireEvent)) java_virtual_method(c23_receiver, "fireEvent", "fireEvent(AllBinaryEventObject|)", (void*) &BasicEventHandler_fireEvent))(c23_receiver, this->startDemoGameMidletEvent); });
            ({ void* c23_receiver = (void*) (this->demoGameMidlet); ((typeof(&GameMidlet_startGameCanvasRunnableInterface)) java_virtual_method(c23_receiver, "startGameCanvasRunnableInterface", "startGameCanvasRunnableInterface()", (void*) &GameMidlet_startGameCanvasRunnableInterface))(c23_receiver); });
            ({ void* c23_receiver = (void*) (this->demoGameMidlet); ((typeof(&DemoGameMidlet_postDemoSetup)) java_virtual_method(c23_receiver, "postDemoSetup", "postDemoSetup()", (void*) &DemoGameMidlet_postDemoSetup))(c23_receiver); });
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->commonStrings->END_RUNNABLE, this, this->commonStrings->RUN); });
        } JAVA_CATCH(Exception, e) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, this->commonStrings->EXCEPTION, this, this->commonStrings->RUN, e); });
        } JAVA_END_TRY;
}

