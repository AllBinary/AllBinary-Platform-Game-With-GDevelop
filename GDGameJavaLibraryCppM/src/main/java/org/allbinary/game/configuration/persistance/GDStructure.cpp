
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_CPP
        #define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/configuration/persistance/GDStructure.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDStructure::GDStructure() : GDStructure(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDStructure::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDStructure::GDStructure(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDStructure::instance_owner() -> JavaVar<GDStructure*>& { static JavaOnce<JavaVar<GDStructure*>> value; return value.get([](JavaVar<GDStructure*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDStructure>().get())); }); }
/*final*/JavaFin<GDStructure*> GDStructure::instance = std::move(GDStructure::instance_owner());

    auto GDStructure::getInstance() -> GDStructure* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDStructure::getJSONType() -> int32_t{
throw (JavaTemps(), RuntimeException());
}


    auto GDStructure::toJSONAsString() -> std::string{
throw (JavaTemps(), RuntimeException());
}


    auto GDStructure::javaFields() -> void{
this->Size=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_CPP
