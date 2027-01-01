
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing() : GDRectOnlyPrimitiveDrawing(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRectOnlyPrimitiveDrawing::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<Animation>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing(JavaBlank javaBlank) : Animation(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDRectOnlyPrimitiveDrawing::nextFrame() -> void{
}


    auto GDRectOnlyPrimitiveDrawing::addFillColor(BasicColor* basicColor) -> void{
(JavaTemps(), javaHere(this->rectangleFilledAnimation)->setBasicColorP(basicColor));
    
}


    auto GDRectOnlyPrimitiveDrawing::addFillRectangle(int32_t x, int32_t y, int32_t x2, int32_t y2) -> void{
(JavaTemps(), javaHere(this->rectangleFilledAnimation)->x= x);
    
(JavaTemps(), javaHere(this->rectangleFilledAnimation)->y= y);
    
(JavaTemps(), javaHere(this->rectangleFilledAnimation)->setWidth(x2 -x));
    
(JavaTemps(), javaHere(this->rectangleFilledAnimation)->setHeight(y2 -y));
    
}


    auto GDRectOnlyPrimitiveDrawing::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{
(JavaTemps(), javaHere(this->rectangleFilledAnimation)->paintXY(graphics, javaRaw(this->x), javaRaw(this->y)));
    
}


    auto GDRectOnlyPrimitiveDrawing::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{
}


    auto GDRectOnlyPrimitiveDrawing::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->rectangleFilledAnimation= javaFresh(JavaNew<ARectangleFilledAnimation>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_CPP
