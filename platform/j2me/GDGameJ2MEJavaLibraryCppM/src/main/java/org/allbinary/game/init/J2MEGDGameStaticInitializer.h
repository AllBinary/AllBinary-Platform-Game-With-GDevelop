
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
        
class ResourceInitialization;
class ProgressCanvasFactory;
class CommandListener;
class GDGameGameFeatures;
class AbeClientInformationInterface;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/init/GDGameStaticInitializer.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class J2MEGDGameStaticInitializer: public GDGameStaticInitializer {

    private: bool platformGameInitialized= false;

public: J2MEGDGameStaticInitializer(std::vector<ResourceInitialization*> resourceInitializationArray, int32_t portion);

                //@Throws(Exception.constructor)
            
    public: void initKey(int32_t portion);

                //@Throws(Exception.constructor)
            
    public: void init(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, int32_t level);

    /*protected*/ public: void setPlatformGameInitialized(bool platformGameInitialized);

    /*protected*/ public: bool isPlatformGameInitialized();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_H_COMPLETE
        #if __has_include(<org/allbinary/game/resource/ResourceInitialization.h>)
#include <org/allbinary/game/resource/ResourceInitialization.h>
#endif
#if __has_include(<org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>)
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>
#endif
#if __has_include(<javax/microedition/lcdui/CommandListener.h>)
#include <javax/microedition/lcdui/CommandListener.h>
#endif
#if __has_include(<org/allbinary/game/configuration/GDGameGameFeatures.h>)
#include <org/allbinary/game/configuration/GDGameGameFeatures.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include("org/allbinary/game/init/GDGameStaticInitializer.h")
#include "org/allbinary/game/init/GDGameStaticInitializer.h"
#endif

        #endif
    
