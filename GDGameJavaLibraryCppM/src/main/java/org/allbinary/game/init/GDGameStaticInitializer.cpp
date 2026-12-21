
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameStaticInitializer.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/init/CommonGameInitialization.h")
#include "org/allbinary/game/init/CommonGameInitialization.h"
#elif __has_include("CommonGameInitialization.h")
#include "CommonGameInitialization.h"
#endif


GDGameStaticInitializer::GDGameStaticInitializer(std::vector<ResourceInitialization*> resourceInitializationArray, int32_t portion) : CommonGameInitialization(resourceInitializationArray, portion){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameStaticInitializer::initGame() -> void{
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZER_CPP
