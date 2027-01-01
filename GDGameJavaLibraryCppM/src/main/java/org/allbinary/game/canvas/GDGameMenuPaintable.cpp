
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameMenuPaintable.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/paint/GameScrollMenuPaintable.h>

      
#include <org/allbinary/game/paint/MainGameDemoStatePaintable.h>

      
#include <org/allbinary/game/paint/OwnershipPaintable.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/graphics/paint/Paintable.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameHelpPaintable.h")
#include "org/allbinary/game/canvas/GDGameHelpPaintable.h"
#elif __has_include("GDGameHelpPaintable.h")
#include "GDGameHelpPaintable.h"
#endif


GDGameMenuPaintable::GDGameMenuPaintable(JavaBlank javaBlank) : GameScrollMenuPaintable(javaBlank) {
            (void) javaBlank;
        }

        
GDGameMenuPaintable::GDGameMenuPaintable(Paintable* paintable) : GDGameMenuPaintable(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(paintable));
        }
        
auto GDGameMenuPaintable::javaConstruct(Paintable* paintable) -> void
            {
        (JavaTemps(), JavaSuper<GameScrollMenuPaintable>{this, JavaTemps().keep(JavaNew<MainGameDemoStatePaintable>(JavaTemps().keep(OwnershipPaintable::getInstance()), paintable).get()), JavaTemps().keep(OwnershipPaintable::getInstance()), JavaTemps().keep(GDGameHelpPaintable::getInstance()), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->YELLOW)});


                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_CPP
