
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

    /*protected*/ public: LogUtil* logUtil;

    /*protected*/ public: BasicArrayList* behaviorList = {};

    /*protected*/ public: std::vector<Group*> groupInterface;

    /*protected*/ public: std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray;

    /*protected*/ public: std::vector<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray;

    /*protected*/ public: Rectangle* layerInfo = {};

    /*protected*/ public: std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays;

    /*protected*/ public: GDAnimationBehaviorBaseFactory* animationBehaviorFactory = {};

    /*protected*/ public: BasicArrayList* gameLayerList = {};

    /*protected*/ public: BasicArrayList* gameLayerDestroyedList = {};

    /*protected*/ public: bool resetAnimationBehavior= false;

public: GDGameLayerFactory(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, std::vector<Group*> groupInterface, BasicArrayList* behaviorList, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, std::vector<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior);

                //@Throws(Exception.constructor)
            
    public: GDGameLayer* create(int32_t layoutIndex, std::string name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior);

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
    
