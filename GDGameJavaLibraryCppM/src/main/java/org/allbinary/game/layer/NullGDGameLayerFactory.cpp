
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/NullGDGameLayerFactory.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/NullRotationAnimationFactory.h>

      
#include <org/allbinary/game/identification/GroupFactory.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/graphics/RectangleFactory.h>

      
#include <org/allbinary/util/BasicArrayListUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#elif __has_include("GDGameLayerFactory.h")
#include "GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRotationBehaviorFactory.h")
#include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
#elif __has_include("GDRotationBehaviorFactory.h")
#include "GDRotationBehaviorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


NullGDGameLayerFactory::NullGDGameLayerFactory(JavaBlank javaBlank) : GDGameLayerFactory(javaBlank) {
            (void) javaBlank;
        }

        auto NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY_owner() -> JavaVar<NullGDGameLayerFactory*>& { static JavaOnce<JavaVar<NullGDGameLayerFactory*>> value; return value.get([](JavaVar<NullGDGameLayerFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<NullGDGameLayerFactory>().get())); }); }
decltype(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY) NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY = std::move(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY_owner());

NullGDGameLayerFactory::NullGDGameLayerFactory() : NullGDGameLayerFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto NullGDGameLayerFactory::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<GDGameLayerFactory>{this, JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance()), JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance()), JavaTemps().keep(javaHere(JavaTemps().keep(GroupFactory::getInstance()))->NULL_GROUP_ARRAY), JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance()), JavaTemps().keep((JavaArray<AnimationInterfaceFactoryInterface*>
                                                {
                                                    JavaTemps().keep(NullRotationAnimationFactory::getFactoryInstance())
                                                })), JavaTemps().keep((JavaArray<BasicAnimationInterfaceFactoryInterface*>
                                                {
                                                    JavaTemps().keep(NullRotationAnimationFactory::getFactoryInstance())
                                                })),javaOrdered( javaRaw(RectangleFactory::SINGLETON)),javaOrdered( javaRaw(RectangleFactory::ARRAY_OF_ARRAYS)), JavaTemps().keep(GDRotationBehaviorFactory::getInstance()), false});


                            //For kotlin this is before the body of the constructor.
                    
}


    auto NullGDGameLayerFactory::create(GDObject* gdObject) -> GDGameLayer*{
throw (JavaTemps(), RuntimeException());
}




        #endif //ORG_ALLBINARY_GAME_LAYER_NULLGDGAMELAYERFACTORY_CPP
