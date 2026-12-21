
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDTwodBehavior.h"
        
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/GDRotationBehavior.h>
#include <org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/RotationAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDTwodBehavior::GDTwodBehavior(GDAnimationBehaviorBase* animationBehavior){
this->animationBehavior= animationBehavior;
    
}


    auto GDTwodBehavior::process(GDObject* gdObject, RotationAnimation* rotationAnimation) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDTwodBehavior::reset(GDGameLayer* gameLayer, GDObject* gdObject) -> void{
this->rotationRemainder= 0;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->set(values...)) { if (auto* widget = dynamic_cast<GDRotationBehavior*>(receiver)) return widget->GDRotationBehavior::set(values...); if (auto* widget = dynamic_cast<GDSoftJoystickAnimationBehavior*>(receiver)) return widget->GDSoftJoystickAnimationBehavior::set(values...); return receiver->set(values...); }(this->animationBehavior, gameLayer, gdObject));;
    
}


    auto GDTwodBehavior::updateRotation(GDGameLayer* gameLayer, int64_t timeDelta) -> void{

    GDObject* gdObject = gameLayer->gdObject;;
    

    float newPortion = (gdObject->rotationP *timeDelta /1000);;
    
this->rotationRemainder= this->rotationRemainder +newPortion;
    

    int16_t angleAdjustment = static_cast<int16_t>(this->rotationRemainder);;
    

                        if(angleAdjustment != 0)
                        
                                    {
                                    
    int32_t adjustedAngle2 = gdObject->angleP +angleAdjustment;;
    

        while(adjustedAngle2 > 359)
        {
adjustedAngle2 -= 360;
    
}


        while(adjustedAngle2 < 0)
        {
adjustedAngle2 += 360;
    
}

gdObject->setAngle(static_cast<int16_t>(adjustedAngle2));
    
gdObject->angleP= static_cast<int16_t>(adjustedAngle2);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setRotation(values...)) { if (auto* widget = dynamic_cast<GDRotationBehavior*>(receiver)) return widget->GDRotationBehavior::setRotation(values...); return receiver->setRotation(values...); }(this->getAnimationBehavior(), gameLayer, angleAdjustment));;
    
this->rotationRemainder -= angleAdjustment;
    

                                    }
                                
                        else {
                            
                        }
                            
}


    auto GDTwodBehavior::getAnimationBehavior() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->animationBehavior;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR_CPP
