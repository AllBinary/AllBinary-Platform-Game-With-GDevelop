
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
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/layout/GDUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


DestroyOutsideBehavior::DestroyOutsideBehavior() : DestroyOutsideBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto DestroyOutsideBehavior::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDBehavior>{this});
        (JavaTemps(), this->javaFields());
        }
        
DestroyOutsideBehavior::DestroyOutsideBehavior(JavaBlank javaBlank) : GDBehavior(javaBlank) {
            (void) javaBlank;
        }

        
    auto DestroyOutsideBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->process(gameLayerList, index, graphics, int32_t(0)));;
}


    auto DestroyOutsideBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->SceneWindowWidth())); return this->process(gameLayerList, index, graphics, border, std::move(javaOrdered1), JavaTemps().keep(this->SceneWindowHeight())); }());;
}


    auto DestroyOutsideBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border, int32_t sceneWidth, int32_t sceneHeight) -> bool{

    JavaFin<GDGameLayer*> gameLayer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(gameLayerList)->get(index)))));;
    

    JavaFin<GDObject*> gdObject = (JavaTemps(), javaFresh(gameLayer->gdObject));;
    

                        if(gdObject == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(gdObject->xP)); return javaOrdered1 > sceneWidth +gdObject->Width(graphics) +border; }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(gdObject->yP)); return javaOrdered1 > sceneHeight +gdObject->Height(graphics) +border; }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(gdObject->yP)); return javaOrdered1 +gdObject->Height(graphics); }() <  -border))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(gdObject->xP)); return javaOrdered1 +gdObject->Width(graphics); }() <  -border))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto DestroyOutsideBehavior::SceneWindowWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->gdUtil)->SceneWindowWidth());;
}


    auto DestroyOutsideBehavior::SceneWindowHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->gdUtil)->SceneWindowHeight());;
}


    auto DestroyOutsideBehavior::javaFields() -> void{
(JavaTemps(), this->gdUtil= javaFresh(GDUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_CPP
