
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
        

GDStructure::GDStructure() {
        }
        auto GDStructure::instance_owner() -> GDStructure* { static std::unique_ptr<GDStructure> value(new GDStructure()); return value.get(); }
GDStructure* GDStructure::instance = nullptr;

    auto GDStructure::getInstance() -> GDStructure* { return instance_owner(); }


    auto GDStructure::getJSONType() -> int32_t{



                            throw RuntimeException();
                    
}


    auto GDStructure::toJSONAsString() -> std::string{



                            throw RuntimeException();
                    
}




        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_CPP
