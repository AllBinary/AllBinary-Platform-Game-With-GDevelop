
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYEARLYRESOURCEINITIALIZATION_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYEARLYRESOURCEINITIALIZATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
        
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
        
#include <org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(){
}


                //@Throws(Exception.constructor)
            
    auto GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::init() -> void{

    FeaturedAnimationInterfaceFactoryInterfaceFactory* featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance();;
    
featuredAnimationInterfaceFactoryInterfaceFactory->add(new GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS));
    
featuredAnimationInterfaceFactoryInterfaceFactory->add(new GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYEARLYRESOURCEINITIALIZATION_CPP
