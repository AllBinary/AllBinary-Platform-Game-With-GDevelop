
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/behavior/PathFindingBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


PathFindingBehavior::PathFindingBehavior(JavaBlank javaBlank) : GDBehavior(javaBlank) {
            (void) javaBlank;
        }

        auto PathFindingBehavior::instance_owner() -> JavaVar<PathFindingBehavior*>& { static JavaOnce<JavaVar<PathFindingBehavior*>> value; return value.get([](JavaVar<PathFindingBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<PathFindingBehavior>().get())); }); }
/*final*/JavaFin<PathFindingBehavior*> PathFindingBehavior::instance = std::move(PathFindingBehavior::instance_owner());

    auto PathFindingBehavior::getInstance() -> PathFindingBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


PathFindingBehavior::PathFindingBehavior() : PathFindingBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto PathFindingBehavior::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<GDBehavior>{this});
}


    auto PathFindingBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) -> bool{

    JavaFin<GDGameLayer*> gameLayer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(gameLayerList)->get(index)))));;
    

    JavaFin<GDObject*> gdObject = (JavaTemps(), javaFresh(gameLayer->gdObject));;
    

                        if(gdObject == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto PathFindingBehavior::setTarget(GDGameLayer* sourceGameLayer, GDGameLayer* targetGameLayer, int32_t x, int32_t y) -> void{
(JavaTemps(), javaHere(targetGameLayer)->setAllBinaryGameLayerManager(JavaTemps().keep(javaHere(sourceGameLayer)->allBinaryGameLayerManagerP)));
    

    JavaFin<PathFindingLayerInterface*> pathFindingLayerInterface = (JavaTemps(), javaFresh((javaCast<PathFindingLayerInterface*>(javaRaw(sourceGameLayer)))));;
    
(JavaTemps(), pathFindingLayerInterface->setTarget(JavaTemps().keep(javaCast<PathFindingLayerInterface*>(javaRaw(targetGameLayer)))));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_CPP
