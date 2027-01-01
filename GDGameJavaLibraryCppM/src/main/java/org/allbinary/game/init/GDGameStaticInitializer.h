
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H
        #define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class ResourceInitialization;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/init/CommonGameInitialization.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameStaticInitializer: public CommonGameInitialization {

    public: using JavaTwoStep = void;
    public: explicit GDGameStaticInitializer(JavaBlank javaBlank);
        
public: GDGameStaticInitializer(JavaArray<ResourceInitialization*> resourceInitializationArray, int32_t portion);
public: void javaConstruct(JavaArray<ResourceInitialization*> resourceInitializationArray, int32_t portion);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void initGame();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_H_COMPLETE
        #if __has_include(<org/allbinary/game/resource/ResourceInitialization.h>)
#include <org/allbinary/game/resource/ResourceInitialization.h>
#endif
#if __has_include("org/allbinary/game/init/CommonGameInitialization.h")
#include "org/allbinary/game/init/CommonGameInitialization.h"
#endif

        #endif
    
