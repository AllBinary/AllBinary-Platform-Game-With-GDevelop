
        /*
                *  
                *  To change this template, choose Tools | Templates  and open the template in the editor.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDFlagLayerInterfaceFactory.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/layer/GDCustomGameLayerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/animation/NullRotationAnimationFactory.h>

      
#include <org/allbinary/game/identification/Group.h>

      
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/graphics/RectangleFactory.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/layer/LayerInterfaceFactoryInterface.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/util/ABHashtable.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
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
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#elif __has_include("AllBinaryGameLayerManager.h")
#include "AllBinaryGameLayerManager.h"
#endif

auto GDFlagLayerInterfaceFactory::instance_owner() -> GDFlagLayerInterfaceFactory* { static std::unique_ptr<GDFlagLayerInterfaceFactory> value(new GDFlagLayerInterfaceFactory()); return value.get(); }
GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory::instance = nullptr;

    auto GDFlagLayerInterfaceFactory::getInstance() -> GDFlagLayerInterfaceFactory* { return instance_owner(); }


GDFlagLayerInterfaceFactory::GDFlagLayerInterfaceFactory() : logUtil(LogUtil::getInstance()){
}


                //@Throws(Exception.constructor)
            
    auto GDFlagLayerInterfaceFactory::getNextInstance(ABHashtable<Object*, Object*>* hashtable, int32_t x, int32_t y, int32_t z) -> AllBinaryLayer*{

    BasicArrayList* gameLayerList = new BasicArrayListD();;
    

    BasicArrayList* gameLayerDestroyedList = new BasicArrayListD();;
    

    BasicArrayList* behaviorList = new BasicArrayListD();;
    

    std::vector<Group*> groupInterface = 
                                                        {
                                                            
                                                        };;
    

    std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray = 
                                                        {
                                                            NullRotationAnimationFactory::getFactoryInstance()
                                                        };;
    

    std::vector<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray = 
                                                        {
                                                            NullRotationAnimationFactory::getFactoryInstance()
                                                        };;
    

    Rectangle* layerInfo = RectangleFactory::cppStatic_SINGLETON();;
    

    std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays = RectangleFactory::ARRAY_OF_ARRAYS;;
    

    GDGameLayerFactory* gameLayerFactory = new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance(), false);;
    

    GDObject* gdObject = new GDObject(int32_t(0), int32_t(0), GDFlagLayerInterfaceFactory::NAME, StringUtil::getInstance()->EMPTY_STRING);;
    
gdObject->set(StringUtil::getInstance()->EMPTY_STRING, x, y, z);
    

    GDGameLayer* layer = ([](auto* receiver, auto&&... values) -> decltype(receiver->create(values...)) { if (auto* widget = dynamic_cast<GDCustomGameLayerFactory*>(receiver)) return widget->GDCustomGameLayerFactory::create(values...); return receiver->create(values...); }(gameLayerFactory,  -1, GDFlagLayerInterfaceFactory::NAME, gdObject, 0.0, 0.0, new GDConditionWithGroupActions()));;
    
layer->setAllBinaryGameLayerManager(dynamic_cast<AllBinaryGameLayerManager*>(hashtable->get(AllBinaryGameLayerManager::ID)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return layer;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_CPP
