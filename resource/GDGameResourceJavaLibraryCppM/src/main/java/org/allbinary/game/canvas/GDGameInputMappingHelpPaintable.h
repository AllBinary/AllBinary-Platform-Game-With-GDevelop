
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class Graphics;
class GDGameGameInputMappingFactory;
#include <org/allbinary/animation/AnimationInterface.h>
class HelpPaintable;
#include <org/allbinary/game/paint/help/InputMappingHelpPaintable.h>
class BasicColorFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/Object.h") && __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameInputMappingHelpPaintable: public InputMappingHelpPaintable, public virtual AnimationInterface {

    private: static JavaVar<HelpPaintable*> SINGLETON;

    public: static HelpPaintable* getInstance();

    public: using JavaTwoStep = void;
    public: explicit GDGameInputMappingHelpPaintable(JavaBlank javaBlank);
        
private: GDGameInputMappingHelpPaintable();
public: void javaConstruct();

    public: virtual void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: virtual void paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z);

                //@Throws(Exception.constructor)
            
    public: virtual void nextFrame();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h>)
#include <org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationInterface.h>)
#include <org/allbinary/animation/AnimationInterface.h>
#endif
#if __has_include(<org/allbinary/game/paint/help/HelpPaintable.h>)
#include <org/allbinary/game/paint/help/HelpPaintable.h>
#endif
#if __has_include(<org/allbinary/game/paint/help/InputMappingHelpPaintable.h>)
#include <org/allbinary/game/paint/help/InputMappingHelpPaintable.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#endif

        #endif
    
