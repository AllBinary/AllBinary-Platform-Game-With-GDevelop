
        /*
                *  
                *  To change this template, choose Tools | Templates  and open the template in the editor.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H

        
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
class LogUtil;
class NullRotationAnimationFactory;
class Group;
class GDConditionWithGroupActions;
class GDObject;
class Rectangle;
class RectangleFactory;
class AllBinaryLayer;
#include <org/allbinary/layer/LayerInterfaceFactoryInterface.h>
class StringUtil;
template<typename T1, typename T2> class ABHashtable;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDGameLayerFactory.h") && __has_include("GDGameLayerFactory.h")
#include "GDGameLayerFactory.h"
#else
class GDGameLayerFactory;
#endif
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
#if !__has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h") && __has_include("AllBinaryGameLayerManager.h")
#include "AllBinaryGameLayerManager.h"
#else
class AllBinaryGameLayerManager;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDFlagLayerInterfaceFactory
            : public virtual Object
            , public virtual LayerInterfaceFactoryInterface {

    private: static JavaVar<GDFlagLayerInterfaceFactory*>& instance_owner();
    private: static /*final*/JavaFin<GDFlagLayerInterfaceFactory*> instance;

    public: static GDFlagLayerInterfaceFactory* getInstance();

    private: static inline const /*final*/std::string NAME = "GDFlagLayerInterfaceFactory";

    public: using JavaTwoStep = void;
    public: explicit GDFlagLayerInterfaceFactory(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: int32_t index = {};

private: GDFlagLayerInterfaceFactory();
public: void javaConstruct();

                //@Throws(Exception.constructor)
            
    public: virtual AllBinaryLayer* getNextInstance(ABHashtable<Object*, Object*>* hashtable, int32_t x, int32_t y, int32_t z);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/animation/NullRotationAnimationFactory.h>)
#include <org/allbinary/animation/NullRotationAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/game/identification/Group.h>)
#include <org/allbinary/game/identification/Group.h>
#endif
#if __has_include(<org/allbinary/game/layer/special/GDConditionWithGroupActions.h>)
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/graphics/Rectangle.h>)
#include <org/allbinary/graphics/Rectangle.h>
#endif
#if __has_include(<org/allbinary/graphics/RectangleFactory.h>)
#include <org/allbinary/graphics/RectangleFactory.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayer.h>)
#include <org/allbinary/layer/AllBinaryLayer.h>
#endif
#if __has_include(<org/allbinary/layer/LayerInterfaceFactoryInterface.h>)
#include <org/allbinary/layer/LayerInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/util/ABHashtable.h>)
#include <org/allbinary/util/ABHashtable.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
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
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif

        #endif
    
