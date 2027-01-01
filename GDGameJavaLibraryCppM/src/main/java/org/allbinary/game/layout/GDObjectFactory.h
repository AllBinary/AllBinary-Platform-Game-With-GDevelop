
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layout/GDObject.h") && __has_include("GDObject.h")
#include "GDObject.h"
#else
class GDObject;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDObjectFactory
            : public virtual Object
             {


            
    public: GDObjectFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDObjectFactory(JavaBlank javaBlank);
        
    public: virtual GDObject* get(int32_t width, int32_t height, std::string name);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_H_COMPLETE
        #if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif

        #endif
    
