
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h>

      
#include <org/allbinary/animation/AnimationInterface.h>

      
#include <org/allbinary/game/paint/help/HelpPaintable.h>

      
#include <org/allbinary/game/paint/help/InputMappingHelpPaintable.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif

decltype(GDGameInputMappingHelpPaintable::SINGLETON) GDGameInputMappingHelpPaintable::SINGLETON = new GDGameInputMappingHelpPaintable();

    auto GDGameInputMappingHelpPaintable::getInstance() -> HelpPaintable*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameInputMappingHelpPaintable::SINGLETON;
}


GDGameInputMappingHelpPaintable::GDGameInputMappingHelpPaintable() : InputMappingHelpPaintable(GDGameGameInputMappingFactory::getInstance()->get(), BasicColorFactory::getInstance()->BLACK, BasicColorFactory::getInstance()->YELLOW){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto GDGameInputMappingHelpPaintable::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{
}


    auto GDGameInputMappingHelpPaintable::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDGameInputMappingHelpPaintable::nextFrame() -> void{
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTMAPPINGHELPPAINTABLE_CPP
