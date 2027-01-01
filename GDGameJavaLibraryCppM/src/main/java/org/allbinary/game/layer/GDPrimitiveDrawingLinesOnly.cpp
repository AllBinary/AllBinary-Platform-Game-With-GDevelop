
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/PointFactory.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/LinePathAnimation.h")
#include "org/allbinary/game/layer/LinePathAnimation.h"
#elif __has_include("LinePathAnimation.h")
#include "LinePathAnimation.h"
#endif


GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly() : GDPrimitiveDrawingLinesOnly(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPrimitiveDrawingLinesOnly::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<Animation>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly(JavaBlank javaBlank) : Animation(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPrimitiveDrawingLinesOnly::nextFrame() -> void{
}


    auto GDPrimitiveDrawingLinesOnly::clear() -> void{
(JavaTemps(), javaHere(this->pointList)->clear());
    
}


    auto GDPrimitiveDrawingLinesOnly::addFillColor(BasicColor* basicColor) -> void{
(JavaTemps(), javaHere(this->colorAnimation)->setBasicColorP(basicColor));
    
}


    auto GDPrimitiveDrawingLinesOnly::addLineV2(int32_t x, int32_t y, int32_t x2, int32_t y2, int32_t thickness) -> void{
(JavaTemps(), javaHere(this->pointList)->add(JavaTemps().keep(javaHere(this->pointFactory)->createXY(x, y))));
    
(JavaTemps(), javaHere(this->pointList)->add(JavaTemps().keep(javaHere(this->pointFactory)->createXY(x2, y2))));
    
}


    auto GDPrimitiveDrawingLinesOnly::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{
(JavaTemps(), javaHere(this->colorAnimation)->paintXY(graphics, x, y));
    

    int32_t size = (JavaTemps(), javaHere(this->pointList)->size());;
    

    JavaVar<GPoint*> point;;
    

    JavaVar<GPoint*> nextPoint;;
    



        
                        for (
    int32_t index = 1;index < size; index += 2)
        {
(JavaTemps(), point= javaFresh(javaCast<GPoint*>(JavaTemps().keep(javaHere(this->pointList)->get(index -1)))));
    
(JavaTemps(), nextPoint= javaFresh(javaCast<GPoint*>(JavaTemps().keep(javaHere(this->pointList)->get(index)))));
    
(JavaTemps(), javaHere(this->linePathAnimation)->paint(graphics, javaRaw(point), javaRaw(nextPoint), javaRaw(this->NULL_ALLBINARY_LAYER)));
    
}

}


    auto GDPrimitiveDrawingLinesOnly::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{
}


    auto GDPrimitiveDrawingLinesOnly::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->pointFactory= javaFresh(PointFactory::getInstance()));
    
this->NULL_ALLBINARY_LAYER= AllBinaryLayer::NULL_ALLBINARY_LAYER;
    
(JavaTemps(), this->colorAnimation= javaFresh(JavaNew<Animation>().get()));
    
(JavaTemps(), this->linePathAnimation= javaFresh(JavaNew<LinePathAnimation>().get()));
    
(JavaTemps(), this->pointList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_CPP
