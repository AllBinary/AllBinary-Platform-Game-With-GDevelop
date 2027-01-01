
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


GDFlagLayerInterfaceFactory::GDFlagLayerInterfaceFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDFlagLayerInterfaceFactory::instance_owner() -> JavaVar<GDFlagLayerInterfaceFactory*>& { static JavaOnce<JavaVar<GDFlagLayerInterfaceFactory*>> value; return value.get([](JavaVar<GDFlagLayerInterfaceFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDFlagLayerInterfaceFactory>().get())); }); }
/*final*/JavaFin<GDFlagLayerInterfaceFactory*> GDFlagLayerInterfaceFactory::instance = std::move(GDFlagLayerInterfaceFactory::instance_owner());

    auto GDFlagLayerInterfaceFactory::getInstance() -> GDFlagLayerInterfaceFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


GDFlagLayerInterfaceFactory::GDFlagLayerInterfaceFactory() : GDFlagLayerInterfaceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDFlagLayerInterfaceFactory::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


                //@Throws(Exception.constructor)
            
    auto GDFlagLayerInterfaceFactory::getNextInstance(ABHashtable<Object*, Object*>* hashtable, int32_t x, int32_t y, int32_t z) -> AllBinaryLayer*{

    JavaFin<BasicArrayList*> gameLayerList = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    

    JavaFin<BasicArrayList*> gameLayerDestroyedList = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    

    JavaFin<BasicArrayList*> behaviorList = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    

    JavaArray<Group*> groupInterface = (JavaTemps(), JavaArray<Group*>(0));;
    

    JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray = (JavaTemps(), JavaArray<AnimationInterfaceFactoryInterface*>{
                                                            JavaTemps().keep(NullRotationAnimationFactory::getFactoryInstance())
                                                        });;
    

    JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray = (JavaTemps(), JavaArray<BasicAnimationInterfaceFactoryInterface*>{
                                                            JavaTemps().keep(NullRotationAnimationFactory::getFactoryInstance())
                                                        });;
    

    JavaFin<Rectangle*> layerInfo = RectangleFactory::SINGLETON;;
    

    JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays = RectangleFactory::ARRAY_OF_ARRAYS;;
    

    JavaFin<GDGameLayerFactory*> gameLayerFactory = (JavaTemps(), javaFresh(JavaNew<GDGameLayerFactory>(javaOrdered(javaRaw(gameLayerList)),javaOrdered( javaRaw(gameLayerDestroyedList)),javaOrdered( groupInterface),javaOrdered( javaRaw(behaviorList)),javaOrdered( animationInterfaceFactoryInterfaceArray),javaOrdered( proceduralAnimationInterfaceFactoryInterfaceArray),javaOrdered( javaRaw(layerInfo)),javaOrdered( rectangleArrayOfArrays), JavaTemps().keep(GDRotationBehaviorFactory::getInstance()), false).get()));;
    

    JavaFin<GDObject*> gdObject = (JavaTemps(), javaFresh(JavaNew<GDObject>(javaOrdered(int32_t(0)),javaOrdered( int32_t(0)),javaOrdered( javaRaw(GDFlagLayerInterfaceFactory::NAME)), JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING)).get()));;
    
(JavaTemps(), gdObject->set(JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING), x, y, z));
    

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(gameLayerFactory->create( -1, javaRaw(GDFlagLayerInterfaceFactory::NAME), javaRaw(gdObject), 0.0f, 0.0f, JavaTemps().keep(JavaNew<GDConditionWithGroupActions>().get()))));;
    
(JavaTemps(), layer->setAllBinaryGameLayerManager(JavaTemps().keep(javaCast<AllBinaryGameLayerManager*>(JavaTemps().keep(javaHere(hashtable)->get(javaRaw(AllBinaryGameLayerManager::ID)))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(layer);
}


    auto GDFlagLayerInterfaceFactory::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
this->index= 0;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDFLAGLAYERINTERFACEFACTORY_CPP
