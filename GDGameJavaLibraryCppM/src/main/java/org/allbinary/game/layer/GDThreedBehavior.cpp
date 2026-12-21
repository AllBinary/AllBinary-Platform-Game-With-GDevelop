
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDThreedBehavior.h"
        
#include <org/allbinary/game/layer/GDThreedBehavior.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/RotationAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#elif __has_include("GDTwodBehavior.h")
#include "GDTwodBehavior.h"
#endif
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


GDThreedBehavior::GDThreedBehavior(GDAnimationBehaviorBase* animationBehavior, std::vector<RotationAnimation*> rotationAnimationInterfaceArray) : GDTwodBehavior(animationBehavior){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->rotationAnimationInterfaceArray= rotationAnimationInterfaceArray;
    
}


                //@Throws(Exception.constructor)
            
    auto GDThreedBehavior::reset(GDGameLayer* gameLayer, GDObject* gdObject) -> void{
GDTwodBehavior::reset(gameLayer, gdObject);
    
this->rotationRemainderZ= 0;
    
}


    auto GDThreedBehavior::updateRotation(GDGameLayer* gameLayer, int64_t timeDelta) -> void{
GDTwodBehavior::updateRotation(gameLayer, timeDelta);
    

    GDObject* gdObject = gameLayer->gdObject;;
    

    float newPortion = (gdObject->rotationZP *timeDelta /1000);;
    
this->rotationRemainderZ= this->rotationRemainderZ +newPortion;
    

    int16_t angleAdjustment = static_cast<int16_t>(this->rotationRemainderZ);;
    

                        if(angleAdjustment != 0)
                        
                                    {
                                    gdObject->angleP= static_cast<int16_t>((gdObject->angleP +angleAdjustment));
    
this->setRotationZ(gdObject, angleAdjustment);
    
this->rotationRemainderZ -= angleAdjustment;
    

                                    }
                                
                        else {
                            
                        }
                            
}


    auto GDThreedBehavior::setRotationZ(GDObject* gdObject, int16_t angleAdjustment) -> void{

    RotationAnimation* rotationAnimation = this->rotationAnimationInterfaceArray[gdObject->animation];;
    

                        if(angleAdjustment > 0)
                        
                                    {
                                    
    int16_t value = angleAdjustment;;
    

        while(value > 0)
        {
rotationAnimation->nextRotationZ();
    
value--;
    
}


                                    }
                                
                        else {
                            
    int16_t value = angleAdjustment;;
    

        while(value < 0)
        {
rotationAnimation->previousRotationZ();
    
value++;
    
}


                        }
                            
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_CPP
