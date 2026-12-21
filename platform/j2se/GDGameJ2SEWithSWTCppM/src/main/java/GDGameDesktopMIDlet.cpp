
        /* Generated Code Do Not Modify */
        


        #ifndef _GDGAMEDESKTOPMIDLET_CPP
        #define _GDGAMEDESKTOPMIDLET_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "GDGameDesktopMIDlet.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/AllMotionRecognizer.h>
#include <org/allbinary/input/motion/GestureOnlyMotionRecognizer.h>
#include <org/allbinary/input/motion/OnlyTouchButtonRecognizer.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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


GDGameDesktopMIDlet::GDGameDesktopMIDlet() : GDGameMIDlet(GDGameClientInformationInterfaceFactory::getFactoryInstance()), motionRecognizer(new AllMotionRecognizer()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
GDGameSoftwareInfo::setTempClientInformation(([](auto* receiver, auto&&... values) -> decltype(receiver->getInstance(values...)) { if (auto* widget = dynamic_cast<GDGameClientInformationInterfaceFactory*>(receiver)) return widget->GDGameClientInformationInterfaceFactory::getInstance(values...); return receiver->getInstance(values...); }(GDGameClientInformationInterfaceFactory::getFactoryInstance())));
    

    BasicMotionGesturesHandler* motionGesturesHandler = this->motionRecognizer->getMotionGestureRecognizer()->getMotionGesturesHandler();;
    
motionGesturesHandler->addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory::getInstance()));
    
motionGesturesHandler->addListenerInterface(new GDGameMotionGestureListener());
    
new DefaultGameInitializationListener();
    
}


    auto GDGameDesktopMIDlet::init() -> void{

        try {
            
    LogUtil* logUtil = LogUtil::getInstance();;
    
logUtil->putF(this->commonStrings->START, this, this->commonStrings->INIT);
    
ResourceUtil::getInstance()->setClassLoader(this->getClass()->getClassLoader());
    

    Features* features = Features::getInstance();;
    

    GameFeatureFactory* gameFeatureFactory = GameFeatureFactory::getInstance();;
    

    InputFeatureFactory* inputFeatureFactory = InputFeatureFactory::getInstance();;
    

    GraphicsFeatureFactory* graphicsFeatureFactory = GraphicsFeatureFactory::getInstance();;
    

    SensorFeatureFactory* sensorFeatureFactory = SensorFeatureFactory::getInstance();;
    
features->removeDefault(sensorFeatureFactory->ORIENTATION_SENSORS);
    
features->addDefault(sensorFeatureFactory->NO_ORIENTATION);
    
features->addDefault(graphicsFeatureFactory->IMAGE_GRAPHICS);
    
features->addDefault(graphicsFeatureFactory->SPRITE_FULL_GRAPHICS);
    
features->addDefault(gameFeatureFactory->HEALTH_BARS);
    
features->addDefault(gameFeatureFactory->DAMAGE_FLOATERS);
    
features->addDefault(gameFeatureFactory->DROPPED_ITEMS);
    
features->addDefault(gameFeatureFactory->SOUND);
    
features->addDefault(inputFeatureFactory->MULTI_KEY_PRESS);
    
features->addDefault(inputFeatureFactory->REMOVE_DUPLICATE_KEY_PRESSES);
    

    GameConfigurationCentral* gameConfigurationCentral = GameConfigurationCentral::getInstance();;
    

    SmallIntegerSingletonFactory* smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();;
    
gameConfigurationCentral->VIBRATION->setDefaultValue(smallIntegerSingletonFactory->getAt(int32_t(0)));
    
gameConfigurationCentral->VIBRATION->setDefault();
    
gameConfigurationCentral->SPEED_CHALLENGE_LEVEL->setDefaultValue(smallIntegerSingletonFactory->getAt(4));
    
gameConfigurationCentral->SPEED_CHALLENGE_LEVEL->setDefault();
    
gameConfigurationCentral->SPEED->setDefaultValue(smallIntegerSingletonFactory->getAt(9));
    
gameConfigurationCentral->SPEED->setDefault();
    
gameConfigurationCentral->PLAYER_INPUT_WAIT->setDefaultValue(smallIntegerSingletonFactory->getAt(int32_t(0)));
    
gameConfigurationCentral->PLAYER_INPUT_WAIT->setDefault();
    
gameConfigurationCentral->SCALE->setDefaultValue(smallIntegerSingletonFactory->getAt(3));
    
gameConfigurationCentral->SCALE->setDefault();
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, this->commonStrings->CONSTRUCTOR, &e);
    
}

}


    auto GDGameDesktopMIDlet::stopAll() -> void{

        try {
            (new Sounds(EarlySoundsFactory::getInstance()))->stopAll();
    
(new Sounds(GDGameSoundsFactory::getInstance()))->stopAll();
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "stopAll", &e);
    
}

}


    auto GDGameDesktopMIDlet::mouseClicked(int32_t x, int32_t y, int32_t button) -> void{
}


    auto GDGameDesktopMIDlet::mousePressed(int32_t x, int32_t y, int32_t button) -> void{

        try {
            this->motionRecognizer->processStartMotionEvent(x, y, this->DEVICE_ID, button);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "mousePressed", &e);
    
}

}


    auto GDGameDesktopMIDlet::mouseReleased(int32_t x, int32_t y, int32_t button) -> void{

        try {
            this->dragged= false;
    
this->motionRecognizer->processEndMotionEvent(x, y, this->DEVICE_ID, button);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "mouseReleased", &e);
    
}

}

int32_t GDGameDesktopMIDlet::javaStaticInitResult = GDGameDesktopMIDlet::javaStaticInit();auto GDGameDesktopMIDlet::javaStaticInit() -> int32_t {
                    


                    return 0;
        }
                int32_t GDGameDesktopMIDlet::javaStaticInitResult1 = GDGameDesktopMIDlet::javaStaticInit1();auto GDGameDesktopMIDlet::javaStaticInit1() -> int32_t {
                    


                    return 0;
        }
                
    auto GDGameDesktopMIDlet::mouseMoved(int32_t x, int32_t y, int32_t button) -> void{

        try {
            
                        if(this->dragged)
                        
                                    {
                                    this->motionRecognizer->processDraggedMotionEvent(x, y, this->DEVICE_ID, button);
    

                                    }
                                
                        else {
                            this->motionRecognizer->processMovedMotionEvent(x, y, this->DEVICE_ID, button);
    

                        }
                            

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "mouseMoved", &e);
    
}

}


    auto GDGameDesktopMIDlet::mouseDragged(int32_t x, int32_t y, int32_t button) -> void{

        try {
            this->dragged= true;
    
this->motionRecognizer->processDraggedMotionEvent(x, y, this->DEVICE_ID, button);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "mouseDragged", &e);
    
}

}


    auto GDGameDesktopMIDlet::mouseWheelMoved(int32_t x, int32_t y, int32_t button) -> void{

        try {
            this->motionRecognizer->processScrolledMotionEvent(x, y, this->DEVICE_ID, button);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "mouseWheelMoved", &e);
    
}

}




        #endif //_GDGAMEDESKTOPMIDLET_CPP
