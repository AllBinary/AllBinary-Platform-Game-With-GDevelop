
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
class AnimationInterfaceFactoryInterface;
class BasicAnimationInterfaceFactoryInterface;
class NullRotationAnimationFactory;
class GroupFactory;
class GDObject;
class RectangleFactory;
class BasicArrayListUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDGameLayerFactory.h"
#if !__has_include("org/allbinary/game/layer/GDRotationBehaviorFactory.h") && __has_include("GDRotationBehaviorFactory.h")
#include "GDRotationBehaviorFactory.h"
#else
class GDRotationBehaviorFactory;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/layer/Object.h") && __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class NullGDGameLayerFactory: public GDGameLayerFactory {

    private: static JavaVar<NullGDGameLayerFactory*>& NULL_GD_GAME_LAYER_FACTORY_owner();
    public: static JavaOwned<JavaVar<NullGDGameLayerFactory*>, &NULL_GD_GAME_LAYER_FACTORY_owner> NULL_GD_GAME_LAYER_FACTORY;

    public: using JavaTwoStep = void;
    public: explicit NullGDGameLayerFactory(JavaBlank javaBlank);
        
private: NullGDGameLayerFactory();
public: void javaConstruct();

    public: virtual GDGameLayer* create(GDObject* gdObject);


    public: using GDGameLayerFactory::create;
};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/NullRotationAnimationFactory.h>)
#include <org/allbinary/animation/NullRotationAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/game/identification/GroupFactory.h>)
#include <org/allbinary/game/identification/GroupFactory.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/graphics/RectangleFactory.h>)
#include <org/allbinary/graphics/RectangleFactory.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListUtil.h>)
#include <org/allbinary/util/BasicArrayListUtil.h>
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRotationBehaviorFactory.h")
#include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#endif

        #endif
    
