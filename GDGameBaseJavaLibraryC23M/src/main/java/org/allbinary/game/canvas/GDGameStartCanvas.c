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


JAVA_REFS_OF(GDGameStartCanvas, &DemoCanvas_refs, JAVA_FIELD_OFFSET(GDGameStartCanvas, WAIT), -1);







static void GDGameStartCanvas_staticInitBody(void) {
    DemoCanvas_staticInit();
}

void GDGameStartCanvas_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameStartCanvas", GDGameStartCanvas_staticInitBody);
}

void GDGameStartCanvas_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameStartCanvas", "DemoCanvas");
    java_register_class_name("GDGameStartCanvas", "org.allbinary.game.canvas.GDGameStartCanvas");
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
    registered = true;
}

static void GDGameStartCanvas_initFields(GDGameStartCanvas* this) {
    J_S(J_SET(this->WAIT, (J_X((J_X(J_X(({ void* c23_receiver = (void*) (J_X(GameSpeed_getInstance())); ((typeof(&GameSpeed_getDelay)) java_virtual_method(c23_receiver, "getDelay", "getDelay()", (void*) &GameSpeed_getDelay))(c23_receiver); })) * 3)) >> 1))));
}


void GDGameStartCanvas_init(GDGameStartCanvas* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) {
    GDGameStartCanvas_register();
    GDGameStartCanvas_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ BasicHighScoresFactory_staticInit(); BasicHighScoresFactory_new(abeClientInformation, J_X(GDGameSoftwareInfo_getInstance())); }))); auto jo2 = J_X(J_X(NullPaintable_getInstance())); auto jo3 = J_X(J_X(NullInitUpdatePaintable_getInstance())); DemoCanvas_init(&this->base, abeClientInformation, commandListener, jo1, jo2, jo3, J_X(GDGameStaticInitializerFactory_new()), false); }));
        GDGameStartCanvas_initFields(this);
        J_S(((typeof(&RunnableCanvas_setWait)) java_virtual_method(this, "setWait", "setWait(int|)", (void*) &RunnableCanvas_setWait))((void*) this, J_F(this->WAIT)));
        J_S(GD0SpecialAnimation_getInstance(this, J_X(AllBinaryGameLayerManager_getNullInstance())));
}

GDGameStartCanvas* GDGameStartCanvas_new(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) {
    GDGameStartCanvas* this = JAVA_NEW(GDGameStartCanvas);
    GDGameStartCanvas_init(this, abeClientInformation, commandListener);
    return this;
}


// throws Exception
void GDGameStartCanvas_initPostPaint(GDGameStartCanvas* this) {
        J_S(((typeof(&DemoCanvas_setBasicGameDemoPaintable)) java_virtual_method(this, "setBasicGameDemoPaintable", "setBasicGameDemoPaintable(StatePaintable|)", (void*) &DemoCanvas_setBasicGameDemoPaintable))((void*) this, J_X(({ GDGameMenuPaintable_staticInit(); GDGameMenuPaintable_new(J_X(({ FormPaintable_staticInit(); FormPaintable_new(J_X(((typeof(&DemoCanvas_getMenuForm)) java_virtual_method(this, "getMenuForm", "getMenuForm()", (void*) &DemoCanvas_getMenuForm))((void*) this))); }))); }))));
        J_S(((typeof(&DemoCanvas_setSpecialAnimationInterface)) java_virtual_method(this, "setSpecialAnimationInterface", "setSpecialAnimationInterface(SpecialAnimation|)", (void*) &DemoCanvas_setSpecialAnimationInterface))((void*) this, J_X(GD0SpecialAnimation_getInstance())));
        J_S(((typeof(&DemoCanvas_setDefaultPaintableInterface)) java_virtual_method(this, "setDefaultPaintableInterface", "setDefaultPaintableInterface(Paintable|)", (void*) &DemoCanvas_setDefaultPaintableInterface))((void*) this, J_X(({ void* c23_receiver = (void*) (J_X(ColorFillPaintableFactory_getInstance())); ((typeof(&ColorFillPaintableFactory_getInstance3)) java_virtual_method(c23_receiver, "getInstance@3", "getInstance(BasicColor|boolean|)", (void*) &ColorFillPaintableFactory_getInstance3))(c23_receiver, J_L(J_X(BasicColorFactory_getInstance())->RED), false); }))));
}


int32_t GDGameStartCanvas_getNextRandom(GDGameStartCanvas* this) {
        J_S(PreLogUtil_put("******************Demo Next Random Is Always 1", this, "getNextRandom"));
        return 1;
}


// throws Exception
AllBinaryGameLayerManager* GDGameStartCanvas_createGameLayerManager(GDGameStartCanvas* this, int32_t randomValue) {
        J_VAR(GameInfo*, gameInfo, J_X(({ GameInfo_staticInit(); GameInfo_new(J_L(J_X(GameTypeFactory_getInstance())->BOT), J_LS(GameMode_staticInit(), GameMode_SERVER), J_L(J_X(PlayerTypesFactory_getInstance())->PLAYER_TYPE_ONE), J_LS(GDGameLayerManager_staticInit(), GDGameLayerManager_MAX_LEVEL), randomValue); })));
        J_VAR(BasicColorFactory*, basicColorFactory, J_X(BasicColorFactory_getInstance()));
        return J_X(J_X(GDGameLayerManager_new(J_F(basicColorFactory->NULL_COLOR), J_F(basicColorFactory->NULL_COLOR), gameInfo)));
}


// throws Exception
GameCanvasRunnableInterface* GDGameStartCanvas_createRunnable(GDGameStartCanvas* this, int32_t randomValue) {
        return J_X(J_X(({ GDGameGameCanvas_staticInit(); auto jo1 = J_X(J_F(this->base.abeClientInformation)); GDGameGameCanvas_new(jo1, J_LS(NullCommandListener_staticInit(), NullCommandListener_NULL_COMMAND_LISTENER), J_X(((typeof(&GDGameStartCanvas_createGameLayerManager)) java_virtual_method(this, "createGameLayerManager", "createGameLayerManager(int|)", (void*) &GDGameStartCanvas_createGameLayerManager))(this, J_X(((typeof(&GDGameStartCanvas_getNextRandom)) java_virtual_method(this, "getNextRandom", "getNextRandom()", (void*) &GDGameStartCanvas_getNextRandom))(this))))); })));
}

