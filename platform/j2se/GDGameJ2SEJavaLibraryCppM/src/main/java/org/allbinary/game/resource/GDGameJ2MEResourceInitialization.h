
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
        



        #ifndef ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H
        #define ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/init/GDGameResourceInitialization.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameJ2MEResourceInitialization: public GDGameResourceInitialization {


            
    public: GDGameJ2MEResourceInitialization();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameJ2MEResourceInitialization(JavaBlank javaBlank);
        
                //@Throws(Exception.constructor)
            
    public: virtual void init();


};

            


        #endif //ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_H_COMPLETE
        #if __has_include(<org/allbinary/game/init/GDGameResourceInitialization.h>)
#include <org/allbinary/game/init/GDGameResourceInitialization.h>
#endif

        #endif
    
