
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDStrings.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDStrings::GDStrings() : GDStrings(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDStrings::javaConstruct() -> void {
        }
        
GDStrings::GDStrings(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDStrings::instance_owner() -> JavaVar<GDStrings*>& { static JavaOnce<JavaVar<GDStrings*>> value; return value.get([](JavaVar<GDStrings*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDStrings>().get())); }); }
/*final*/JavaFin<GDStrings*> GDStrings::instance = std::move(GDStrings::instance_owner());

    auto GDStrings::getInstance() -> GDStrings* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_CPP
