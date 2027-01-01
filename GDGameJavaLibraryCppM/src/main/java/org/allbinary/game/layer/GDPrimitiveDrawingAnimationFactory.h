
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
class Animation;
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>
class ScaleProperties;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h") && __has_include("GDPrimitiveDrawing.h")
#include "GDPrimitiveDrawing.h"
#else
class GDPrimitiveDrawing;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPrimitiveDrawingAnimationFactory
            : public virtual Object
            , public virtual AnimationInterfaceFactoryInterface, public virtual ProceduralAnimationInterfaceFactoryInterface {

    public: using JavaTwoStep = void;
    public: explicit GDPrimitiveDrawingAnimationFactory(JavaBlank javaBlank);
        
    private: /*final*/bool clearBetweenFrames = {};

    private: /*final*/bool absolute = {};

    private: /*final*/bool filled = {};

    private: /*final*/int32_t outlineSize = {};

    private: /*final*/int32_t outlineColor = {};

    private: /*final*/int32_t fillColor = {};

public: GDPrimitiveDrawingAnimationFactory();
public: void javaConstruct();

public: GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor);
public: void javaConstruct(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor);

public: GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames);
public: void javaConstruct(bool absolute, bool filled, int32_t outlineSize, int32_t outlineColor, int32_t fillColor, bool clearBetweenFrames);

    private: GDPrimitiveDrawing* drawing();

                //@Throws(Exception.constructor)
            
    public: virtual Animation* getInstance(int32_t instanceId);

                //@Throws(Exception.constructor)
            
    public: virtual Animation* getInstanceAnimation(Animation* animationInterface);

    public: virtual void setInitialScale(ScaleProperties* scaleProperties);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGANIMATIONFACTORY_H_COMPLETE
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
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#endif

        #endif
    
