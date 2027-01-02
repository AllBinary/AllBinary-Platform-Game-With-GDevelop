
        /* Generated Code Do Not Modify */
        


        #ifndef _GDGAMEDESKTOPMIDLET_CPP
        #define _GDGAMEDESKTOPMIDLET_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "GDGameDesktopMIDlet.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Class.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/data/resource/ResourceUtil.h>

      
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>

      
#include <org/allbinary/game/configuration/GameConfigurationCentral.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>

      
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>

      
#include <org/allbinary/game/configuration/feature/InputFeatureFactory.h>

      
#include <org/allbinary/game/configuration/feature/SensorFeatureFactory.h>

      
#include <org/allbinary/input/motion/AllMotionRecognizer.h>

      
#include <org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>

      
#include <org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h>

      
#include <org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.h>

      
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>

      
#include <org/allbinary/media/audio/EarlySoundsFactory.h>

      
#include <org/allbinary/media/audio/Sounds.h>

      
#include <org/allbinary/game/init/DefaultGameInitializationListener.h>

      
#include <org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.h>

      
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

      
#include <org/allbinary/media/audio/GDGameSoundsFactory.h>

      
#include <org/microemu/app/MidletJOGLInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("GDGameMIDlet.h")
#include "GDGameMIDlet.h"
#elif __has_include("GDGameMIDlet.h")
#include "GDGameMIDlet.h"
#endif


GDGameDesktopMIDlet::GDGameDesktopMIDlet(JavaBlank javaBlank) : GDGameMIDlet(javaBlank) {
            (void) javaBlank;
        }

        
GDGameDesktopMIDlet::GDGameDesktopMIDlet() : GDGameDesktopMIDlet(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameDesktopMIDlet::javaConstruct() -> void
            {

        static JavaOverrideCache javaCache1;
        using JavaOverride1 = JavaConstructionOverride<GDGameDesktopMIDlet, void ()>;
        JavaOverride1 javaOverride1{this, "init", &GDGameDesktopMIDlet::init, javaCache1};

        static JavaOverrideCache javaCache2;
        using JavaOverride2 = JavaConstructionOverride<GDGameDesktopMIDlet, void ()>;
        JavaOverride2 javaOverride2{this, "stopAll", &GDGameDesktopMIDlet::stopAll, javaCache2};
        (JavaTemps(), JavaSuper<GDGameMIDlet>{this, JavaTemps().keep(GDGameClientInformationInterfaceFactory::getFactoryInstance())});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
(JavaTemps(), GDGameSoftwareInfo::setTempClientInformation(JavaTemps().keep(javaHere(JavaTemps().keep(GDGameClientInformationInterfaceFactory::getFactoryInstance()))->getInstance())));
    

    JavaFin<BasicMotionGesturesHandler*> motionGesturesHandler = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->motionRecognizer)->getMotionGestureRecognizer()))->getMotionGesturesHandler()));;
    
(JavaTemps(), motionGesturesHandler->addListenerInterface(JavaTemps().keep(JavaNew<GameMotionGestureListener>(JavaTemps().keep(MotionGestureReceiveInterfaceFactory::getInstance())).get())));
    
(JavaTemps(), motionGesturesHandler->addListenerInterface(JavaTemps().keep(JavaNew<GDGameMotionGestureListener>().get())));
    
(JavaTemps(), JavaNew<DefaultGameInitializationListener>().get());
    
}


    auto GDGameDesktopMIDlet::init() -> void{

        try {
            
    JavaFin<LogUtil*> logUtil = (JavaTemps(), javaFresh(LogUtil::getInstance()));;
    
(JavaTemps(), logUtil->putF(JavaTemps().keep(javaHere(this->commonStrings)->START), this, JavaTemps().keep(javaHere(this->commonStrings)->INIT)));
    
(JavaTemps(), javaHere(JavaTemps().keep(ResourceUtil::getInstance()))->setClassLoader(JavaTemps().keep(javaHere(JavaTemps().keep(this->getClass()))->getClassLoader())));
    

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

    JavaFin<GameFeatureFactory*> gameFeatureFactory = (JavaTemps(), javaFresh(GameFeatureFactory::getInstance()));;
    

    JavaFin<InputFeatureFactory*> inputFeatureFactory = (JavaTemps(), javaFresh(InputFeatureFactory::getInstance()));;
    

    JavaFin<GraphicsFeatureFactory*> graphicsFeatureFactory = (JavaTemps(), javaFresh(GraphicsFeatureFactory::getInstance()));;
    

    JavaFin<SensorFeatureFactory*> sensorFeatureFactory = (JavaTemps(), javaFresh(SensorFeatureFactory::getInstance()));;
    
(JavaTemps(), features->removeDefault(JavaTemps().keep(sensorFeatureFactory->ORIENTATION_SENSORS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(sensorFeatureFactory->NO_ORIENTATION)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(graphicsFeatureFactory->IMAGE_GRAPHICS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(graphicsFeatureFactory->SPRITE_FULL_GRAPHICS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(gameFeatureFactory->HEALTH_BARS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(gameFeatureFactory->DAMAGE_FLOATERS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(gameFeatureFactory->DROPPED_ITEMS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(gameFeatureFactory->SOUND)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(inputFeatureFactory->MULTI_KEY_PRESS)));
    
(JavaTemps(), features->addDefault(JavaTemps().keep(inputFeatureFactory->REMOVE_DUPLICATE_KEY_PRESSES)));
    

    JavaFin<GameConfigurationCentral*> gameConfigurationCentral = (JavaTemps(), javaFresh(GameConfigurationCentral::getInstance()));;
    

    JavaFin<SmallIntegerSingletonFactory*> smallIntegerSingletonFactory = (JavaTemps(), javaFresh(SmallIntegerSingletonFactory::getInstance()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->VIBRATION))->setDefaultValue(JavaTemps().keep(smallIntegerSingletonFactory->getAt(int32_t(0)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->VIBRATION))->setDefault());
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->SPEED_CHALLENGE_LEVEL))->setDefaultValue(JavaTemps().keep(smallIntegerSingletonFactory->getAt(4))));
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->SPEED_CHALLENGE_LEVEL))->setDefault());
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->SPEED))->setDefaultValue(JavaTemps().keep(smallIntegerSingletonFactory->getAt(9))));
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->SPEED))->setDefault());
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->PLAYER_INPUT_WAIT))->setDefaultValue(JavaTemps().keep(smallIntegerSingletonFactory->getAt(int32_t(0)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->PLAYER_INPUT_WAIT))->setDefault());
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->SCALE))->setDefaultValue(JavaTemps().keep(smallIntegerSingletonFactory->getAt(3))));
    
(JavaTemps(), javaHere(JavaTemps().keep(gameConfigurationCentral->SCALE))->setDefault());
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, JavaTemps().keep(javaHere(this->commonStrings)->CONSTRUCTOR), &e));
    
}

}


    auto GDGameDesktopMIDlet::stopAll() -> void{

        try {
            (JavaTemps(), javaHere(JavaTemps().keep((JavaNew<Sounds>(JavaTemps().keep(EarlySoundsFactory::getInstance())).get())))->stopAll());
    
(JavaTemps(), javaHere(JavaTemps().keep((JavaNew<Sounds>(JavaTemps().keep(GDGameSoundsFactory::getInstance())).get())))->stopAll());
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "stopAll", &e));
    
}

}


    auto GDGameDesktopMIDlet::mouseClicked(int32_t x, int32_t y, int32_t button) -> void{
}


    auto GDGameDesktopMIDlet::mousePressed(int32_t x, int32_t y, int32_t button) -> void{

        try {
            (JavaTemps(), javaHere(this->motionRecognizer)->processStartMotionEvent(x, y, javaRaw(this->DEVICE_ID), button));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "mousePressed", &e));
    
}

}


    auto GDGameDesktopMIDlet::mouseReleased(int32_t x, int32_t y, int32_t button) -> void{

        try {
            this->dragged= false;
    
(JavaTemps(), javaHere(this->motionRecognizer)->processEndMotionEvent(x, y, javaRaw(this->DEVICE_ID), button));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "mouseReleased", &e));
    
}

}


    auto GDGameDesktopMIDlet::mouseMoved(int32_t x, int32_t y, int32_t button) -> void{

        try {
            
                        if(this->dragged)
                        
                                    {
                                    (JavaTemps(), javaHere(this->motionRecognizer)->processDraggedMotionEvent(x, y, javaRaw(this->DEVICE_ID), button));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->motionRecognizer)->processMovedMotionEvent(x, y, javaRaw(this->DEVICE_ID), button));
    

                        }
                            

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "mouseMoved", &e));
    
}

}


    auto GDGameDesktopMIDlet::mouseDragged(int32_t x, int32_t y, int32_t button) -> void{

        try {
            this->dragged= true;
    
(JavaTemps(), javaHere(this->motionRecognizer)->processDraggedMotionEvent(x, y, javaRaw(this->DEVICE_ID), button));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "mouseDragged", &e));
    
}

}


    auto GDGameDesktopMIDlet::mouseWheelMoved(int32_t x, int32_t y, int32_t button) -> void{

        try {
            (JavaTemps(), javaHere(this->motionRecognizer)->processScrolledMotionEvent(x, y, javaRaw(this->DEVICE_ID), button));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "mouseWheelMoved", &e));
    
}

}


    auto GDGameDesktopMIDlet::javaFields() -> void{
(JavaTemps(), this->motionRecognizer= javaFresh(JavaNew<AllMotionRecognizer>().get()));
    


                            {
                            
                            }
                    


                            {
                            
                            }
                    
this->dragged= false;
    
}




        #endif //_GDGAMEDESKTOPMIDLET_CPP
