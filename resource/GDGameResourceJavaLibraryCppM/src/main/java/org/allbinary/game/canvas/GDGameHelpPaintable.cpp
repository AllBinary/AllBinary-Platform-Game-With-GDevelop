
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameHelpPaintable.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/paint/help/HelpPaintable.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDGameHelpPaintable::GDGameHelpPaintable(JavaBlank javaBlank) : HelpPaintable(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDGameHelpPaintable::SINGLETON) GDGameHelpPaintable::SINGLETON = (JavaTemps(), JavaNew<GDGameHelpPaintable>().get());

    auto GDGameHelpPaintable::getInstance() -> HelpPaintable*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameHelpPaintable::SINGLETON;
}


GDGameHelpPaintable::GDGameHelpPaintable() : GDGameHelpPaintable(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameHelpPaintable::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<HelpPaintable>{this,javaOrdered( "Help Screen"), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->BLACK), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->RED)});


                            //For kotlin this is before the body of the constructor.
                    
(JavaTemps(), this->setInputInfoP(JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    "Line 1","Line 2"
                                                }))));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEHELPPAINTABLE_CPP
