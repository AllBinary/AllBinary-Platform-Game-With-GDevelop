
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_H
        #define ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
class GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
class FeaturedAnimationInterfaceFactoryInterfaceFactory;
#include <org/allbinary/game/resource/ResourceInitialization.h>


















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization: public ResourceInitialization {

    public: using JavaTwoStep = void;
    public: explicit GDGameJ2MEAnimationInterfaceFactoryResourceInitialization(JavaBlank javaBlank);
        
public: GDGameJ2MEAnimationInterfaceFactoryResourceInitialization();
public: void javaConstruct();

                //@Throws(Exception.constructor)
            
    public: virtual void init();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_H_COMPLETE
        #if __has_include(<org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/game/resource/ResourceInitialization.h>)
#include <org/allbinary/game/resource/ResourceInitialization.h>
#endif



        #endif
    
