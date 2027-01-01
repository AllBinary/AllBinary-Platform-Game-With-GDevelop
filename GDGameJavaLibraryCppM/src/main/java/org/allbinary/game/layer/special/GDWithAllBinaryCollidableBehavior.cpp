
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/GDWithAllBinaryCollidableBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/collision/CollidableBaseBehavior.h>

      
#include <org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h>

      
#include <org/allbinary/game/identification/Group.h>

      
#include <org/allbinary/game/identification/GroupInterface.h>

      
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>

      
#include <org/allbinary/game/layout/GDNode.h>

      
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h")
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#elif __has_include("GDConditionWithGroupActions.h")
#include "GDConditionWithGroupActions.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#elif __has_include("CollidableDestroyableDamageableLayer.h")
#include "CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h")
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#elif __has_include("TempGameLayerUtil.h")
#include "TempGameLayerUtil.h"
#endif


GDWithAllBinaryCollidableBehavior::GDWithAllBinaryCollidableBehavior(JavaBlank javaBlank) : CollidableBaseBehavior(javaBlank) {
            (void) javaBlank;
        }

        
GDWithAllBinaryCollidableBehavior::GDWithAllBinaryCollidableBehavior(GDConditionWithGroupActions* collidableBehavior, bool collidable) : GDWithAllBinaryCollidableBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(collidableBehavior, collidable));
        }
        
auto GDWithAllBinaryCollidableBehavior::javaConstruct(GDConditionWithGroupActions* collidableBehavior, bool collidable) -> void
            {
        (JavaTemps(), JavaSuper<CollidableBaseBehavior>{this, collidable});


                            //For kotlin this is before the body of the constructor.
                    
this->conditionWIthGroupActions= collidableBehavior;
    
}


    auto GDWithAllBinaryCollidableBehavior::isCollision(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) -> bool{

    JavaFin<GDWithAllBinaryCollidableBehavior*> gdWithAllBinaryCollidableBehavior = (JavaTemps(), javaFresh((javaCast<GDWithAllBinaryCollidableBehavior*>(JavaTemps().keep(javaHere(collisionLayer)->getCollidableInferface())))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(gdWithAllBinaryCollidableBehavior->conditionWIthGroupActions))->groupWithActionsList))->size() > 0))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(ownerLayer)->getGroupInterface()[0] != javaHere(collisionLayer)->getGroupInterface()[0]))
                        
                                    {
                                    
                        if(ownerLayer != collisionLayer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(CollidableBaseBehavior::isCollision(ownerLayer, collisionLayer));;

                                    }
                                

                                    }
                                

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWithAllBinaryCollidableBehavior::collide(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) -> void{

                        if((JavaTemps(), javaHere(JavaTemps().keep((javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(collisionLayer)))))->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep((javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(ownerLayer)))))->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->conditionWIthGroupActions)->groupWithActionsList))->size() > 0))
                        
                                    {
                                    
    JavaArray<Group*> groupInterfaceArray = (JavaTemps(), javaHere(collisionLayer)->getGroupInterface());;
    

    int32_t size = (JavaTemps(), groupInterfaceArray.javaLength());;
    

    int32_t indexOfGroup= 0;;
    

    JavaVar<GDNode*> node;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), indexOfGroup= JavaString::indexOf(JavaTemps().keep(javaHere(this->conditionWIthGroupActions)->groupWithActionsList), JavaTemps().keep(groupInterfaceArray[index])));
    

                        if(indexOfGroup >= 0)
                        
                                    {
                                    (JavaTemps(), node= javaFresh((javaCast<GDNode*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->conditionWIthGroupActions)->actionForGroupsList))->get(indexOfGroup))))));
    

    JavaFin<TempGameLayerUtil*> tempGameLayerUtil = (JavaTemps(), javaFresh(TempGameLayerUtil::getInstance()));;
    
(JavaTemps(), tempGameLayerUtil->clear());
    
(JavaTemps(), tempGameLayerUtil->gameLayerArray[0]= ownerLayer);
    
(JavaTemps(), tempGameLayerUtil->gameLayerArray[1]= collisionLayer);
    
(JavaTemps(), tempGameLayerUtil->clear2());
    

                                    }
                                
}


                                    }
                                
                        else {
                            
                        }
                            
}


    auto GDWithAllBinaryCollidableBehavior::isCollisionInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) -> bool{
(JavaTemps(), ForcedLogUtil::log("No Longer Used", this));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWithAllBinaryCollidableBehavior::collideInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) -> void{
(JavaTemps(), ForcedLogUtil::log("No Longer Used", this));
    
}


    auto GDWithAllBinaryCollidableBehavior::toString(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder) -> std::string{

    JavaFin<StringUtil*> stringUtil = (JavaTemps(), javaFresh(StringUtil::getInstance()));;
    

    int32_t size = (JavaTemps(), javaHere(ownerLayer)->getGroupInterface().javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(stringUtil->toString(javaTemps([&] { return javaHere(ownerLayer)->getGroupInterface()[index]; })))));
    
}

(JavaTemps(), javaHere(stringBuilder)->append(" != "));
    
(JavaTemps(), size= javaHere(collisionLayer)->getGroupInterface().javaLength());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(stringUtil->toString(javaTemps([&] { return javaHere(collisionLayer)->getGroupInterface()[index]; })))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(stringBuilder));;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_CPP
