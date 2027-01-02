
        /* Generated Code Do Not Modify */
        


        #ifndef _GDGAMEDESKTOPMIDLET_H
        #define _GDGAMEDESKTOPMIDLET_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class LogUtil;
class ResourceUtil;
class GDGameSoftwareInfo;
class GameConfigurationCentral;
class Features;
class GameFeatureFactory;
class GraphicsFeatureFactory;
class InputFeatureFactory;
class SensorFeatureFactory;
class AllMotionRecognizer;
class BasicMotionGesturesHandler;
class GDGameMotionGestureListener;
class MotionGestureReceiveInterfaceFactory;
class SmallIntegerSingletonFactory;
class EarlySoundsFactory;
class Sounds;
class DefaultGameInitializationListener;
class GameMotionGestureListener;
class GDGameClientInformationInterfaceFactory;
class GDGameSoundsFactory;
#include <org/microemu/app/MidletJOGLInterface.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include(<org/allbinary/game/GDGameMIDlet.h>)
#include <org/allbinary/game/GDGameMIDlet.h>
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameDesktopMIDlet: public GDGameMIDlet, public virtual MidletJOGLInterface {

    public: using JavaTwoStep = void;
    public: explicit GDGameDesktopMIDlet(JavaBlank javaBlank);
        
    private: const /*final*/int32_t DEVICE_ID = 0;

    private: /*final*/JavaFin<AllMotionRecognizer*> motionRecognizer = {};

public: GDGameDesktopMIDlet();
public: void javaConstruct();

    /*protected*/ public: virtual void init();

    public: virtual void stopAll();

    public: virtual void mouseClicked(int32_t x, int32_t y, int32_t button);

    public: virtual void mousePressed(int32_t x, int32_t y, int32_t button);

    public: virtual void mouseReleased(int32_t x, int32_t y, int32_t button);

    public: virtual void mouseMoved(int32_t x, int32_t y, int32_t button);

    private: bool dragged = {};

    public: virtual void mouseDragged(int32_t x, int32_t y, int32_t button);

    public: virtual void mouseWheelMoved(int32_t x, int32_t y, int32_t button);

    private: void javaFields();

    public: using GDGameMIDlet::initView;
    public: void initView() override { (JavaTemps(), GDGameMIDlet::initView()); } //inherited interface method

};

            


        #endif //_GDGAMEDESKTOPMIDLET_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(_GDGAMEDESKTOPMIDLET_H_COMPLETE)
        #define _GDGAMEDESKTOPMIDLET_H_COMPLETE
        #if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/data/resource/ResourceUtil.h>)
#include <org/allbinary/data/resource/ResourceUtil.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDGameSoftwareInfo.h>)
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>
#endif
#if __has_include(<org/allbinary/game/configuration/GameConfigurationCentral.h>)
#include <org/allbinary/game/configuration/GameConfigurationCentral.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GameFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/InputFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/InputFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/SensorFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/SensorFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/input/motion/AllMotionRecognizer.h>)
#include <org/allbinary/input/motion/AllMotionRecognizer.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>)
#include <org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h>)
#include <org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.h>)
#include <org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/logic/math/SmallIntegerSingletonFactory.h>)
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>
#endif
#if __has_include(<org/allbinary/media/audio/EarlySoundsFactory.h>)
#include <org/allbinary/media/audio/EarlySoundsFactory.h>
#endif
#if __has_include(<org/allbinary/media/audio/Sounds.h>)
#include <org/allbinary/media/audio/Sounds.h>
#endif
#if __has_include(<org/allbinary/game/init/DefaultGameInitializationListener.h>)
#include <org/allbinary/game/init/DefaultGameInitializationListener.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.h>)
#include <org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>)
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/media/audio/GDGameSoundsFactory.h>)
#include <org/allbinary/media/audio/GDGameSoundsFactory.h>
#endif
#if __has_include(<org/microemu/app/MidletJOGLInterface.h>)
#include <org/microemu/app/MidletJOGLInterface.h>
#endif

        #endif
    
