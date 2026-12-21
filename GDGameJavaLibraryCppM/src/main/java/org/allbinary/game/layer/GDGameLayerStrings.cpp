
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayerStrings.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameLayerStrings::GDGameLayerStrings() {
        }
        auto GDGameLayerStrings::instance_owner() -> GDGameLayerStrings* { static std::unique_ptr<GDGameLayerStrings> value(new GDGameLayerStrings()); return value.get(); }
GDGameLayerStrings* GDGameLayerStrings::instance = nullptr;

    auto GDGameLayerStrings::getInstance() -> GDGameLayerStrings* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_CPP
