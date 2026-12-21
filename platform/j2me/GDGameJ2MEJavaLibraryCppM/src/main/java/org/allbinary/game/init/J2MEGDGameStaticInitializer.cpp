
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_CPP
        #define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
        
#include <org/allbinary/game/init/J2MEGDGameStaticInitializer.h>
#include <org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h>
#include <org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h>
#include <org/allbinary/game/init/GDGameResourceInitialization.h>
#include <org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>
#include <org/allbinary/physics/movement/DelayedConstantVelocityMovement.h>
#include <org/allbinary/physics/movement/PreciseConstantVelocityMovement.h>
#include <org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h>
#include <org/allbinary/game/configuration/InGameFeatures.h>
#include <org/allbinary/game/displayable/canvas/BaseGameBehavior.h>
#include <org/allbinary/game/init/CommonGameInitialization.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/KeyFactoryInitializer.h>
#include <org/allbinary/logic/system/security/licensing/AbeClientInformation.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/audio/CompositeSound.h>
#include <org/allbinary/media/audio/GDGameSounds.h>
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h>
#include <org/allbinary/physics/movement/BasicConstantVelocityMovement.h>
#include <org/allbinary/physics/movement/ConstantVelocityNotifyViewChangeMovement.h>
#include <org/allbinary/physics/movement/NoZBasicConstantVelocityMovement.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>

      
#include <javax/microedition/lcdui/CommandListener.h>

      
#include <org/allbinary/game/configuration/GDGameGameFeatures.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/init/GDGameStaticInitializer.h")
#include "org/allbinary/game/init/GDGameStaticInitializer.h"
#elif __has_include("GDGameStaticInitializer.h")
#include "GDGameStaticInitializer.h"
#endif


J2MEGDGameStaticInitializer::J2MEGDGameStaticInitializer(std::vector<ResourceInitialization*> resourceInitializationArray, int32_t portion) : GDGameStaticInitializer(resourceInitializationArray, portion){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto J2MEGDGameStaticInitializer::initKey(int32_t portion) -> void{
GDGameStaticInitializer::initKey(portion);
    
}


                //@Throws(Exception.constructor)
            
    auto J2MEGDGameStaticInitializer::init(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, int32_t level) -> void{
GDGameStaticInitializer::init(abeClientInformation, commandListener, level);
    

                        if(this->isPlatformGameInitialized())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->setPlatformGameInitialized(true);
    
ProgressCanvasFactory::getInstance()->addNormalPortion(50, "Game Options");
    
(new GDGameGameFeatures())->init();
    
}


    auto J2MEGDGameStaticInitializer::setPlatformGameInitialized(bool platformGameInitialized) -> void{
this->platformGameInitialized= platformGameInitialized;
    
}


    auto J2MEGDGameStaticInitializer::isPlatformGameInitialized() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->platformGameInitialized;
}




        #endif //ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_CPP
