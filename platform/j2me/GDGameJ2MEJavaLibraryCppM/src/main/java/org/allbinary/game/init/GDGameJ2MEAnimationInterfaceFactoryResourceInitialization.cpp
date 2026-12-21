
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
#include <org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization(){
}


                //@Throws(Exception.constructor)
            
    auto GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::init() -> void{
FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()->add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory::createFactory());
    
FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()->add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS));
    
FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()->add(new TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory());
    
FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()->add(new GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_CPP
