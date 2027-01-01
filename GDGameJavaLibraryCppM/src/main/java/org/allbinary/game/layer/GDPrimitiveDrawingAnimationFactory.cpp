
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/media/ScaleProperties.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#elif __has_include("GDPrimitiveDrawing.h")
#include "GDPrimitiveDrawing.h"
#endif


GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory() : GDPrimitiveDrawingAnimationFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPrimitiveDrawingAnimationFactory::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<GDPrimitiveDrawingAnimationFactory>{this,javaOrdered( false),javaOrdered( true),javaOrdered( 1), int32_t(0), 0xffffff});


                            //For kotlin this is before the body of the constructor.
                    
}


GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor) : GDPrimitiveDrawingAnimationFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(absolute, filled, outlineSize, outlineColor, fillColor));
        }
        
auto GDPrimitiveDrawingAnimationFactory::javaConstruct(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor) -> void
            {
        (JavaTemps(), JavaSuper<GDPrimitiveDrawingAnimationFactory>{this, absolute, filled, outlineSize, outlineColor, fillColor, true});


                            //For kotlin this is before the body of the constructor.
                    
}


GDPrimitiveDrawingAnimationFactory::GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames) : GDPrimitiveDrawingAnimationFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames));
        }
        
auto GDPrimitiveDrawingAnimationFactory::javaConstruct(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames) -> void
            {
this->clearBetweenFrames= clearBetweenFrames;
    
this->absolute= absolute;
    
this->filled= filled;
    
(JavaTemps(), this->outlineSize= javaFresh(Math::max(int32_t(0), outlineSize)));
    
this->outlineColor= outlineColor;
    
this->fillColor= fillColor;
    
}


    auto GDPrimitiveDrawingAnimationFactory::drawing() -> GDPrimitiveDrawing*{

    JavaFin<GDPrimitiveDrawing*> drawing = (JavaTemps(), javaFresh(JavaNew<GDPrimitiveDrawing>().get()));;
    
(JavaTemps(), drawing->clearBetweenFrames= this->clearBetweenFrames);
    
(JavaTemps(), drawing->absolute= this->absolute);
    
(JavaTemps(), drawing->filled= this->filled);
    
(JavaTemps(), drawing->outlineSize= this->outlineSize);
    
(JavaTemps(), drawing->color(false, javaRaw(this->outlineColor)));
    
(JavaTemps(), drawing->color(true, javaRaw(this->fillColor)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(drawing);
}


                //@Throws(Exception.constructor)
            
    auto GDPrimitiveDrawingAnimationFactory::getInstance(int32_t instanceId) -> Animation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->drawing());;
}


                //@Throws(Exception.constructor)
            
    auto GDPrimitiveDrawingAnimationFactory::getInstanceAnimation(Animation* animationInterface) -> Animation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->drawing());;
}


    auto GDPrimitiveDrawingAnimationFactory::setInitialScale(ScaleProperties* scaleProperties) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_CPP
