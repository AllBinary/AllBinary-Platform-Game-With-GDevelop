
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
        

GDGameLayerStrings::GDGameLayerStrings() : GDGameLayerStrings(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameLayerStrings::javaConstruct() -> void {
        }
        
GDGameLayerStrings::GDGameLayerStrings(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDGameLayerStrings::instance_owner() -> JavaVar<GDGameLayerStrings*>& { static JavaOnce<JavaVar<GDGameLayerStrings*>> value; return value.get([](JavaVar<GDGameLayerStrings*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDGameLayerStrings>().get())); }); }
/*final*/JavaFin<GDGameLayerStrings*> GDGameLayerStrings::instance = std::move(GDGameLayerStrings::instance_owner());

    auto GDGameLayerStrings::getInstance() -> GDGameLayerStrings* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_CPP
