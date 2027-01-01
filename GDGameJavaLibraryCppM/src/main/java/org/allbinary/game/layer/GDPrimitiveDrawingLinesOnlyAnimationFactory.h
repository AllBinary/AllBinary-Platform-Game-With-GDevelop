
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class Animation;
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>
class ScaleProperties;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h") && __has_include("GDPrimitiveDrawingLinesOnly.h")
#include "GDPrimitiveDrawingLinesOnly.h"
#else
class GDPrimitiveDrawingLinesOnly;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPrimitiveDrawingLinesOnlyAnimationFactory
            : public virtual Object
            , public virtual AnimationInterfaceFactoryInterface, public virtual ProceduralAnimationInterfaceFactoryInterface {


            
    public: GDPrimitiveDrawingLinesOnlyAnimationFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPrimitiveDrawingLinesOnlyAnimationFactory(JavaBlank javaBlank);
        
                //@Throws(Exception.constructor)
            
    public: virtual Animation* getInstance(int32_t instanceId);

                //@Throws(Exception.constructor)
            
    public: virtual Animation* getInstanceAnimation(Animation* animationInterface);

    public: virtual void setInitialScale(ScaleProperties* scaleProperties);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLYANIMATIONFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/media/ScaleProperties.h>)
#include <org/allbinary/media/ScaleProperties.h>
#endif
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h"
#endif

        #endif
    
