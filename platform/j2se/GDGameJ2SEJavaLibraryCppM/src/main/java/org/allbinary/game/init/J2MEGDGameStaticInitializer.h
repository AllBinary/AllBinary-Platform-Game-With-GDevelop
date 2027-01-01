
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H
        #define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
class FeaturedAnimationInterfaceFactoryInterfaceFactory;
class ResourceInitialization;
#include <org/allbinary/game/init/GDGameStaticInitializer.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class J2MEGDGameStaticInitializer: public GDGameStaticInitializer {

    public: using JavaTwoStep = void;
    public: explicit J2MEGDGameStaticInitializer(JavaBlank javaBlank);
        
public: J2MEGDGameStaticInitializer(JavaArray<ResourceInitialization*> resourceInitializationArray, int32_t portion);
public: void javaConstruct(JavaArray<ResourceInitialization*> resourceInitializationArray, int32_t portion);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void initFeatureResources();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_COMPLETE
        #if __has_include(<org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/game/resource/ResourceInitialization.h>)
#include <org/allbinary/game/resource/ResourceInitialization.h>
#endif
#if __has_include(<org/allbinary/game/init/GDGameStaticInitializer.h>)
#include <org/allbinary/game/init/GDGameStaticInitializer.h>
#endif

        #endif
    
