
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDAnimationBehaviorBase::GDAnimationBehaviorBase() : GDAnimationBehaviorBase(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDAnimationBehaviorBase::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDAnimationBehaviorBase::GDAnimationBehaviorBase(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDAnimationBehaviorBase::instance_owner() -> JavaVar<GDAnimationBehaviorBase*>& { static JavaOnce<JavaVar<GDAnimationBehaviorBase*>> value; return value.get([](JavaVar<GDAnimationBehaviorBase*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDAnimationBehaviorBase>().get())); }); }
/*final*/JavaFin<GDAnimationBehaviorBase*> GDAnimationBehaviorBase::instance = std::move(GDAnimationBehaviorBase::instance_owner());

    auto GDAnimationBehaviorBase::getInstance() -> GDAnimationBehaviorBase* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDAnimationBehaviorBase::init(GDObject* gdObject, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> JavaArray<IndexedAnimation*>{

    int32_t size = (JavaTemps(), animationInterfaceFactoryInterfaceArray.javaLength());;
    

    JavaArray<IndexedAnimation*> initIndexedAnimationInterfaceArray = (JavaTemps(), JavaArray<IndexedAnimation*>(size));;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

        try {
            (JavaTemps(), initIndexedAnimationInterfaceArray[index]= javaFresh(javaCast<IndexedAnimation*>(JavaTemps().keep(javaHere(JavaTemps().keep(animationInterfaceFactoryInterfaceArray[index]))->getInstance(JavaTemps().keep(javaHere(gdObject)->hashCode()))))));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<StringMaker>().get())))->append(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(animationInterfaceFactoryInterfaceArray[index]))))))->append(" index: ")))->appendint(index)))), this, JavaTemps().keep(commonStrings->CONSTRUCTOR), &e));
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(gdObject)), this, JavaTemps().keep(commonStrings->CONSTRUCTOR), &e));
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return initIndexedAnimationInterfaceArray;
}


    auto GDAnimationBehaviorBase::setAnimationArray(JavaArray<IndexedAnimation*> rotationAnimationInterfaceArray) -> void{
}


    auto GDAnimationBehaviorBase::hasFocus() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDAnimationBehaviorBase::setFocus(bool focused) -> void{
}


    auto GDAnimationBehaviorBase::add(GDGameLayer* gameLayer) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDAnimationBehaviorBase::set(GDGameLayer* gameLayer, GDObject* gdObject) -> void{
}


    auto GDAnimationBehaviorBase::setRotation(GDGameLayer* gameLayer, int16_t angleAdjustment) -> void{
}


    auto GDAnimationBehaviorBase::animate(GDObject* gdObject, JavaArray<IndexedAnimation*> initIndexedAnimationInterfaceArray, int64_t timeDelta) -> void{
}


    auto GDAnimationBehaviorBase::toString(GDObject* gdObject, StringMaker* stringBuffer) -> void{
}


    auto GDAnimationBehaviorBase::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_CPP
