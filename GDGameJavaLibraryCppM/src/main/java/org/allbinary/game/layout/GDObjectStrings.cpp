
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDObjectStrings.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDObjectStrings::GDObjectStrings() : GDObjectStrings(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDObjectStrings::javaConstruct() -> void {
        }
        
GDObjectStrings::GDObjectStrings(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDObjectStrings::instance_owner() -> JavaVar<GDObjectStrings*>& { static JavaOnce<JavaVar<GDObjectStrings*>> value; return value.get([](JavaVar<GDObjectStrings*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDObjectStrings>().get())); }); }
/*final*/JavaFin<GDObjectStrings*> GDObjectStrings::instance = std::move(GDObjectStrings::instance_owner());

    auto GDObjectStrings::getInstance() -> GDObjectStrings* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_CPP
