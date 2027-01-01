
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class AnimationInterfaceFactoryInterface;
class BasicAnimationInterfaceFactoryInterface;
class NullAnimationFactory;

class GDObject;
class Group;
class GDConditionWithGroupActions;
class RemoteInfo;
class VelocityProperties;
class PointFactory;
class Rectangle;
class LogUtil;
class StringMaker;
class BasicArrayList;
class ViewPosition;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h") && __has_include("GDAnimationBehaviorBaseFactory.h")
#include "GDAnimationBehaviorBaseFactory.h"
#else
class GDAnimationBehaviorBaseFactory;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameLayerFactory
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDGameLayerFactory(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> behaviorList = {};

    /*protected*/ public: /*final*/JavaFin<JavaArray<Group*>> groupInterface = {};

    /*protected*/ public: /*final*/JavaFin<JavaArray<AnimationInterfaceFactoryInterface*>> animationInterfaceFactoryInterfaceArray = {};

    /*protected*/ public: /*final*/JavaFin<JavaArray<BasicAnimationInterfaceFactoryInterface*>> proceduralAnimationInterfaceFactoryInterfaceArray = {};

    /*protected*/ public: /*final*/JavaFin<Rectangle*> layerInfo = {};

    /*protected*/ public: /*final*/JavaFin<JavaArray<JavaArray<Rectangle*>>> rectangleArrayOfArrays = {};

    /*protected*/ public: /*final*/JavaFin<GDAnimationBehaviorBaseFactory*> animationBehaviorFactory = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> gameLayerList = {};

    /*protected*/ public: /*final*/JavaFin<BasicArrayList*> gameLayerDestroyedList = {};

    /*protected*/ public: /*final*/bool resetAnimationBehavior = {};

public: GDGameLayerFactory(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, JavaArray<Group*> groupInterface, BasicArrayList* behaviorList, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior);
public: void javaConstruct(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, JavaArray<Group*> groupInterface, BasicArrayList* behaviorList, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual GDGameLayer* create(int32_t layoutIndex, std::string name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/NullAnimationFactory.h>)
#include <org/allbinary/animation/NullAnimationFactory.h>
#endif

#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/identification/Group.h>)
#include <org/allbinary/game/identification/Group.h>
#endif
#if __has_include(<org/allbinary/game/layer/special/GDConditionWithGroupActions.h>)
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>
#endif
#if __has_include(<org/allbinary/game/multiplayer/layer/RemoteInfo.h>)
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/VelocityProperties.h>)
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>
#endif
#if __has_include(<org/allbinary/graphics/PointFactory.h>)
#include <org/allbinary/graphics/PointFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/Rectangle.h>)
#include <org/allbinary/graphics/Rectangle.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/view/ViewPosition.h>)
#include <org/allbinary/view/ViewPosition.h>
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
