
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <string>
#include <type_traits>
#include <vector>
template<class T, class A> static bool cppDesktopNull(const std::vector<T,A>& value) { return value.empty(); }
template<class T> static bool cppDesktopNull(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) return value.empty();
    else if constexpr (std::is_pointer_v<T>) return value == nullptr;
    else return false;
}


            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


DestroyOutsideBehavior::DestroyOutsideBehavior() : gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()) {
        }
        
    auto DestroyOutsideBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) -> bool{

    GDGameLayer* gameLayer = dynamic_cast<GDGameLayer*>(gameLayerList->get(index));;
    

    GDObject* gdObject = gameLayer->gdObject;;
    

                        if(gdObject == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(gdObject->xP > this->SceneWindowWidth() +gdObject->Width(graphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(gdObject->yP > this->SceneWindowHeight() +gdObject->Width(graphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(gdObject->yP <  -gdObject->Width(graphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(gdObject->xP <  -gdObject->Height(graphics))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto DestroyOutsideBehavior::SceneWindowWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameTickDisplayInfoSingleton->getLastWidth();;
}


    auto DestroyOutsideBehavior::SceneWindowHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameTickDisplayInfoSingleton->getLastHeight();;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_CPP
