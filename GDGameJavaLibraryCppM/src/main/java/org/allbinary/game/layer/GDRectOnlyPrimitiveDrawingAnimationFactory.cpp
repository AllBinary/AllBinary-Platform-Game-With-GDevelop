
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWINGANIMATIONFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWINGANIMATIONFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/media/ScaleProperties.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h"
#elif __has_include("GDRectOnlyPrimitiveDrawing.h")
#include "GDRectOnlyPrimitiveDrawing.h"
#endif


GDRectOnlyPrimitiveDrawingAnimationFactory::GDRectOnlyPrimitiveDrawingAnimationFactory() : GDRectOnlyPrimitiveDrawingAnimationFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRectOnlyPrimitiveDrawingAnimationFactory::javaConstruct() -> void {
        }
        
GDRectOnlyPrimitiveDrawingAnimationFactory::GDRectOnlyPrimitiveDrawingAnimationFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDRectOnlyPrimitiveDrawingAnimationFactory::getInstance(int32_t instanceId) -> Animation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDRectOnlyPrimitiveDrawing>().get());
}


                //@Throws(Exception.constructor)
            
    auto GDRectOnlyPrimitiveDrawingAnimationFactory::getInstanceAnimation(Animation* animationInterface) -> Animation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDRectOnlyPrimitiveDrawing>().get());
}


    auto GDRectOnlyPrimitiveDrawingAnimationFactory::setInitialScale(ScaleProperties* scaleProperties) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWINGANIMATIONFACTORY_CPP
