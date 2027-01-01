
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
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_CPP
        #define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/media/audio/GDGameSoundsFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/media/audio/SoundsFactoryInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/media/audio/GDGameSounds.h")
#include "org/allbinary/media/audio/GDGameSounds.h"
#elif __has_include("GDGameSounds.h")
#include "GDGameSounds.h"
#endif


GDGameSoundsFactory::GDGameSoundsFactory() : GDGameSoundsFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameSoundsFactory::javaConstruct() -> void {
        }
        
GDGameSoundsFactory::GDGameSoundsFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        decltype(GDGameSoundsFactory::STATIC) GDGameSoundsFactory::STATIC = (JavaTemps(), JavaNew<GDGameSounds>().get());

    auto GDGameSoundsFactory::getInstance() -> SoundsFactoryInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameSoundsFactory::STATIC;
}




        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_CPP
