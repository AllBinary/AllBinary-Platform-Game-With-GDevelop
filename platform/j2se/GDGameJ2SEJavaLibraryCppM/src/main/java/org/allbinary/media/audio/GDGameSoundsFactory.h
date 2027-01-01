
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
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H
        #define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class SoundsFactoryInterface;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/media/audio/GDGameSounds.h") && __has_include("GDGameSounds.h")
#include "GDGameSounds.h"
#else
class GDGameSounds;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameSoundsFactory
            : public virtual Object
             {

    private: static JavaVar<SoundsFactoryInterface*> STATIC;

    public: static SoundsFactoryInterface* getInstance();


            
    public: GDGameSoundsFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameSoundsFactory(JavaBlank javaBlank);
        
};

            


        #endif //ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_MEDIA_AUDIO_GDGAMESOUNDSFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/media/audio/SoundsFactoryInterface.h>)
#include <org/allbinary/media/audio/SoundsFactoryInterface.h>
#endif
#if __has_include("org/allbinary/media/audio/GDGameSounds.h")
#include "org/allbinary/media/audio/GDGameSounds.h"
#endif

        #endif
    
