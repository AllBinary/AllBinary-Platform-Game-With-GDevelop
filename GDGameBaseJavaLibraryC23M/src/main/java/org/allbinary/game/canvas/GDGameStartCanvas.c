// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameStartCanvas.h"
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#include "org/allbinary/game/canvas/GDGameMenuPaintable.h"
#include "javax/microedition/lcdui/CommandListener.h"
#include "javax/microedition/lcdui/NullCommandListener.h"
#include "org/allbinary/game/init/GDGameStaticInitializerFactory.h"
#include "org/allbinary/game/layer/GDGameLayerManager.h"
#include "org/allbinary/logic/communication/log/PreLogUtil.h"
#include "org/allbinary/game/GameInfo.h"
#include "org/allbinary/game/GameMode.h"
#include "org/allbinary/game/GameTypeFactory.h"
#include "org/allbinary/game/PlayerTypesFactory.h"
#include "org/allbinary/game/configuration/GameSpeed.h"
#include "org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/paint/ColorFillPaintableFactory.h"
#include "org/allbinary/game/score/BasicHighScoresFactory.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/form/FormPaintable.h"
#include "org/allbinary/graphics/paint/NullInitUpdatePaintable.h"
#include "org/allbinary/graphics/paint/NullPaintable.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGameCanvas.h")
#include "org/allbinary/game/canvas/GDGameGameCanvas.h"
#endif
#if __has_include("org/allbinary/game/configuration/GameSpeed.h")
#include "org/allbinary/game/configuration/GameSpeed.h"
#endif
#if __has_include("org/allbinary/game/paint/ColorFillPaintableFactory.h")
#include "org/allbinary/game/paint/ColorFillPaintableFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/GameTypeFactory.h")
#include "org/allbinary/game/GameTypeFactory.h"
#endif
#if __has_include("org/allbinary/game/PlayerTypesFactory.h")
#include "org/allbinary/game/PlayerTypesFactory.h"
#endif








void GDGameStartCanvas_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameStartCanvas_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameStartCanvas", "DemoCanvas");
    java_register_method("GDGameStartCanvas", "initPostPaint", (void*) GDGameStartCanvas_initPostPaint);
    java_register_method("GDGameStartCanvas", "initPostPaint()", (void*) GDGameStartCanvas_initPostPaint);
    java_register_method("GDGameStartCanvas", "initPostPaint@1", (void*) GDGameStartCanvas_initPostPaint);
    java_register_method("GDGameStartCanvas", "getNextRandom", (void*) GDGameStartCanvas_getNextRandom);
    java_register_method("GDGameStartCanvas", "getNextRandom()", (void*) GDGameStartCanvas_getNextRandom);
    java_register_method("GDGameStartCanvas", "getNextRandom@1", (void*) GDGameStartCanvas_getNextRandom);
    java_register_method("GDGameStartCanvas", "createGameLayerManager", (void*) GDGameStartCanvas_createGameLayerManager);
    java_register_method("GDGameStartCanvas", "createGameLayerManager(int|)", (void*) GDGameStartCanvas_createGameLayerManager);
    java_register_method("GDGameStartCanvas", "createGameLayerManager@2", (void*) GDGameStartCanvas_createGameLayerManager);
    java_register_method("GDGameStartCanvas", "createRunnable", (void*) GDGameStartCanvas_createRunnable);
    java_register_method("GDGameStartCanvas", "createRunnable(int|)", (void*) GDGameStartCanvas_createRunnable);
    java_register_method("GDGameStartCanvas", "createRunnable@2", (void*) GDGameStartCanvas_createRunnable);
}

static void GDGameStartCanvas_initFields(GDGameStartCanvas* this) {
    this->WAIT = ((({ void* c23_receiver = (void*) (GameSpeed_getInstance()); ((typeof(&GameSpeed_getDelay)) java_virtual_method(c23_receiver, "getDelay", "getDelay()", (void*) &GameSpeed_getDelay))(c23_receiver); }) * 3) >> 1);
}


void GDGameStartCanvas_init(GDGameStartCanvas* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) {
    GDGameStartCanvas_register();
    GDGameStartCanvas_staticInit();
        DemoCanvas_init(&this->base, abeClientInformation, commandListener, BasicHighScoresFactory_new(abeClientInformation, GDGameSoftwareInfo_getInstance()), NullPaintable_getInstance(), NullInitUpdatePaintable_getInstance(), GDGameStaticInitializerFactory_new(), false);
        GDGameStartCanvas_initFields(this);
        ((typeof(&RunnableCanvas_setWait)) java_virtual_method(this, "setWait", "setWait(int|)", (void*) &RunnableCanvas_setWait))((void*) this, this->WAIT);
        GD0SpecialAnimation_getInstance(this, AllBinaryGameLayerManager_getNullInstance());
}

GDGameStartCanvas* GDGameStartCanvas_new(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) {
    GDGameStartCanvas* this = java_object_alloc(sizeof(GDGameStartCanvas), "GDGameStartCanvas");
    GDGameStartCanvas_init(this, abeClientInformation, commandListener);
    return this;
}


// throws Exception
void GDGameStartCanvas_initPostPaint(GDGameStartCanvas* this) {
        ((typeof(&DemoCanvas_setBasicGameDemoPaintable)) java_virtual_method(this, "setBasicGameDemoPaintable", "setBasicGameDemoPaintable(StatePaintable|)", (void*) &DemoCanvas_setBasicGameDemoPaintable))((void*) this, GDGameMenuPaintable_new(FormPaintable_new(((typeof(&DemoCanvas_getMenuForm)) java_virtual_method(this, "getMenuForm", "getMenuForm()", (void*) &DemoCanvas_getMenuForm))((void*) this))));
        ((typeof(&DemoCanvas_setSpecialAnimationInterface)) java_virtual_method(this, "setSpecialAnimationInterface", "setSpecialAnimationInterface(SpecialAnimation|)", (void*) &DemoCanvas_setSpecialAnimationInterface))((void*) this, GD0SpecialAnimation_getInstance());
        ((typeof(&DemoCanvas_setDefaultPaintableInterface)) java_virtual_method(this, "setDefaultPaintableInterface", "setDefaultPaintableInterface(Paintable|)", (void*) &DemoCanvas_setDefaultPaintableInterface))((void*) this, ({ void* c23_receiver = (void*) (ColorFillPaintableFactory_getInstance()); ((typeof(&ColorFillPaintableFactory_getInstance3)) java_virtual_method(c23_receiver, "getInstance@3", "getInstance(BasicColor|boolean|)", (void*) &ColorFillPaintableFactory_getInstance3))(c23_receiver, BasicColorFactory_getInstance()->RED, false); }));
}


int32_t GDGameStartCanvas_getNextRandom(GDGameStartCanvas* this) {
        PreLogUtil_put("******************Demo Next Random Is Always 1", this, "getNextRandom");
        return 1;
}


// throws Exception
AllBinaryGameLayerManager* GDGameStartCanvas_createGameLayerManager(GDGameStartCanvas* this, int32_t randomValue) {
        GameInfo* gameInfo = GameInfo_new(GameTypeFactory_getInstance()->BOT, (GameMode_staticInit(), GameMode_SERVER), PlayerTypesFactory_getInstance()->PLAYER_TYPE_ONE, (GDGameLayerManager_staticInit(), GDGameLayerManager_MAX_LEVEL), randomValue);
        BasicColorFactory* basicColorFactory = BasicColorFactory_getInstance();
        return GDGameLayerManager_new(basicColorFactory->NULL_COLOR, basicColorFactory->NULL_COLOR, gameInfo);
}


// throws Exception
GameCanvasRunnableInterface* GDGameStartCanvas_createRunnable(GDGameStartCanvas* this, int32_t randomValue) {
        return GDGameGameCanvas_new(this->base.abeClientInformation, (NullCommandListener_staticInit(), NullCommandListener_NULL_COMMAND_LISTENER), ((typeof(&GDGameStartCanvas_createGameLayerManager)) java_virtual_method(this, "createGameLayerManager", "createGameLayerManager(int|)", (void*) &GDGameStartCanvas_createGameLayerManager))(this, ((typeof(&GDGameStartCanvas_getNextRandom)) java_virtual_method(this, "getNextRandom", "getNextRandom()", (void*) &GDGameStartCanvas_getNextRandom))(this)));
}

