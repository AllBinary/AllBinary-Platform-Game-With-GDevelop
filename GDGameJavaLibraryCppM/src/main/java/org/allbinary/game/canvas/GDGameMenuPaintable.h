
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/paint/GameScrollMenuPaintable.h>
class MainGameDemoStatePaintable;
class OwnershipPaintable;
class BasicColorFactory;
class Paintable;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameHelpPaintable.h") && __has_include("GDGameHelpPaintable.h")
#include "GDGameHelpPaintable.h"
#else
class GDGameHelpPaintable;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameMenuPaintable: public GameScrollMenuPaintable {

    public: using JavaTwoStep = void;
    public: explicit GDGameMenuPaintable(JavaBlank javaBlank);
        
public: GDGameMenuPaintable(Paintable* paintable);
public: void javaConstruct(Paintable* paintable);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEMENUPAINTABLE_H_COMPLETE
        #if __has_include(<org/allbinary/game/paint/GameScrollMenuPaintable.h>)
#include <org/allbinary/game/paint/GameScrollMenuPaintable.h>
#endif
#if __has_include(<org/allbinary/game/paint/MainGameDemoStatePaintable.h>)
#include <org/allbinary/game/paint/MainGameDemoStatePaintable.h>
#endif
#if __has_include(<org/allbinary/game/paint/OwnershipPaintable.h>)
#include <org/allbinary/game/paint/OwnershipPaintable.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/paint/Paintable.h>)
#include <org/allbinary/graphics/paint/Paintable.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDGameHelpPaintable.h")
#include "org/allbinary/game/canvas/GDGameHelpPaintable.h"
#endif

        #endif
    
