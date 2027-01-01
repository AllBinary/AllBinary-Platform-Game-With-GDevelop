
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayerFactory.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/NullAnimationFactory.h>

      
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/identification/Group.h>

      
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>

      
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>

      
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>

      
#include <org/allbinary/graphics/PointFactory.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/view/ViewPosition.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#elif __has_include("GDAnimationBehaviorBaseFactory.h")
#include "GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDGameLayerFactory::GDGameLayerFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDGameLayerFactory::GDGameLayerFactory(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, JavaArray<Group*> groupInterface, BasicArrayList* behaviorList, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) : GDGameLayerFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior));
        }
        
auto GDGameLayerFactory::javaConstruct(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, JavaArray<Group*> groupInterface, BasicArrayList* behaviorList, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) -> void
            {
        (JavaTemps(), this->javaFields());
this->groupInterface= groupInterface;
    
this->behaviorList= behaviorList;
    
this->animationInterfaceFactoryInterfaceArray= animationInterfaceFactoryInterfaceArray;
    
this->proceduralAnimationInterfaceFactoryInterfaceArray= proceduralAnimationInterfaceFactoryInterfaceArray;
    
this->layerInfo= layerInfo;
    
this->rectangleArrayOfArrays= rectangleArrayOfArrays;
    
this->animationBehaviorFactory= animationBehaviorFactory;
    
this->gameLayerList= gameLayerList;
    
this->gameLayerDestroyedList= gameLayerDestroyedList;
    
this->resetAnimationBehavior= resetAnimationBehavior;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayerFactory::create(int32_t layoutIndex, std::string name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior) -> GDGameLayer*{

                        if((JavaTemps(), !JavaString::startsWith(name, JavaTemps().keep(javaHere(gdObject)->name))))
                        
                                    {
                                    
    std::string animationName = (JavaTemps(), this->animationInterfaceFactoryInterfaceArray.javaLength() > 0
                        ?
                                JavaString::valueOf(JavaTemps().keep(this->animationInterfaceFactoryInterfaceArray[0]))
                                :

                            "empty");;
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<StringMaker>().get())))->append(name)))->append(" GDObject name: ")))->append(JavaTemps().keep(javaHere(gdObject)->name))))->append(" animationInterfaceFactoryInterfaceArray size: ")))->appendint(JavaTemps().keep(this->animationInterfaceFactoryInterfaceArray.javaLength()))))->append(" animationInterfaceFactoryInterfaceArray[0]: ")))->append(animationName)))), this, "create", JavaTemps().keep(JavaNew<Exception>().get())));
    

                                    }
                                

    JavaFin<Rectangle*> rectangle = (JavaTemps(), javaFresh(JavaNew<Rectangle>(JavaTemps().keep(javaHere(JavaTemps().keep(PointFactory::getInstance()))->ZERO_ZERO), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->layerInfo)->getWidth() *scaleX)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->layerInfo)->getHeight() *scaleY))))).get()));;
    
(JavaTemps(), javaHere(gdObject)->updateScale(scaleX, scaleY));
    

    JavaFin<GDGameLayer*> gameLayer = (JavaTemps(), javaFresh(JavaNew<GDGameLayer>{JavaTemps().keep(javaHere(JavaTemps().keep(NullAnimationFactory::getFactoryInstance()))->getInstance(int32_t(0))),javaOrdered( javaRaw(this->gameLayerList)),javaOrdered( javaRaw(this->gameLayerDestroyedList)),javaOrdered( javaRaw(this->behaviorList)), JavaTemps().keep(JavaNew<VelocityProperties>(9600, 9600).get()),javaOrdered( javaRaw(RemoteInfo::REMOTE_INFO)),javaOrdered( javaRaw(this->groupInterface)),javaOrdered( name),javaOrdered( javaRaw(this->animationInterfaceFactoryInterfaceArray)),javaOrdered( javaRaw(this->proceduralAnimationInterfaceFactoryInterfaceArray)),javaOrdered( javaRaw(rectangle)),javaOrdered( javaRaw(this->rectangleArrayOfArrays)), JavaTemps().keep(ViewPosition::getInstanceD()),javaOrdered( gdObject), JavaTemps().keep(javaHere(this->animationBehaviorFactory)->create()), javaRaw(this->resetAnimationBehavior)}.get()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(gameLayer);
}


    auto GDGameLayerFactory::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_CPP
