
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
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/pickup/PickupLayer.h>
#include <org/allbinary/game/layer/weapon/WeaponLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/game/layer/weapon/CollidableDamageWeaponBehavior.h>
#include <org/allbinary/game/layer/weapon/CollidableWeaponBehavior.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/collision/CollidableNeverCollideBehavior.h>
#include <org/allbinary/game/collision/Collision2DProcessor.h>
#include <org/allbinary/game/collision/CollisionThreedProcessor.h>
#include <org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.h>
#include <org/allbinary/game/layer/special/GDCustomCollidableBehavior.h>
#include <org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h>
#include <org/allbinary/game/layer/special/GDWithAllBinaryCollidableBehavior.h>
#include <org/allbinary/game/layout/GDNodeStatsFactory.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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


GDWithAllBinaryCollidableBehavior::GDWithAllBinaryCollidableBehavior(GDConditionWithGroupActions* collidableBehavior, bool collidable) : CollidableBaseBehavior(collidable){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->conditionWIthGroupActions= collidableBehavior;
    
}


    auto GDWithAllBinaryCollidableBehavior::isCollision(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) -> bool{

    GDWithAllBinaryCollidableBehavior* gdWithAllBinaryCollidableBehavior = (dynamic_cast<GDWithAllBinaryCollidableBehavior*>(collisionLayer->getCollidableInferface()));;
    

                        if(gdWithAllBinaryCollidableBehavior->conditionWIthGroupActions->groupWithActionsList->size() > 0)
                        
                                    {
                                    
                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->getGroupInterface(values...)) { if (auto* widget = dynamic_cast<CollidableDestroyableDamageableLayer*>(receiver)) return widget->CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver->getGroupInterface(values...); }(ownerLayer))[0] != ([](auto* receiver, auto&&... values) -> decltype(receiver->getGroupInterface(values...)) { if (auto* widget = dynamic_cast<CollidableDestroyableDamageableLayer*>(receiver)) return widget->CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver->getGroupInterface(values...); }(collisionLayer))[0])
                        
                                    {
                                    
                        if(ownerLayer != collisionLayer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return CollidableBaseBehavior::isCollision(ownerLayer, collisionLayer);;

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

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<GDGameLayer*>(receiver)) return widget->GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<PickupLayer*>(receiver)) return widget->PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<WeaponLayer*>(receiver)) return widget->WeaponLayer::isDestroyed(values...); return receiver->isDestroyed(values...); }((dynamic_cast<CollidableDestroyableDamageableLayer*>(collisionLayer)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<GDGameLayer*>(receiver)) return widget->GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<PickupLayer*>(receiver)) return widget->PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<WeaponLayer*>(receiver)) return widget->WeaponLayer::isDestroyed(values...); return receiver->isDestroyed(values...); }((dynamic_cast<CollidableDestroyableDamageableLayer*>(ownerLayer)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->conditionWIthGroupActions->groupWithActionsList->size() > 0)
                        
                                    {
                                    
    std::vector<Group*> groupInterfaceArray = ([](auto* receiver, auto&&... values) -> decltype(receiver->getGroupInterface(values...)) { if (auto* widget = dynamic_cast<CollidableDestroyableDamageableLayer*>(receiver)) return widget->CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver->getGroupInterface(values...); }(collisionLayer));;
    

    int32_t size = static_cast<int32_t>(groupInterfaceArray.size());;
    

    int32_t indexOfGroup= 0;;
    

    GDNode* node;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
indexOfGroup= JavaString::indexOf(this->conditionWIthGroupActions->groupWithActionsList, groupInterfaceArray[index]);
    

                        if(indexOfGroup >= 0)
                        
                                    {
                                    node= (dynamic_cast<GDNode*>(this->conditionWIthGroupActions->actionForGroupsList->get(indexOfGroup)));
    

    TempGameLayerUtil* tempGameLayerUtil = TempGameLayerUtil::getInstance();;
    
tempGameLayerUtil->clear();
    
tempGameLayerUtil->gameLayerArray[0]= ownerLayer;
    
tempGameLayerUtil->gameLayerArray[1]= collisionLayer;
    
tempGameLayerUtil->clear2();
    

                                    }
                                
}


                                    }
                                
                        else {
                            
                        }
                            
}


    auto GDWithAllBinaryCollidableBehavior::isCollisionInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) -> bool{
ForcedLogUtil::log("No Longer Used", this);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWithAllBinaryCollidableBehavior::collideInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) -> void{
ForcedLogUtil::log("No Longer Used", this);
    
}


    auto GDWithAllBinaryCollidableBehavior::toString(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder) -> std::string{

    StringUtil* stringUtil = StringUtil::getInstance();;
    

    int32_t size = ownerLayer->getGroupInterface().size();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
stringBuilder->append(stringUtil->toString(([](auto* receiver, auto&&... values) -> decltype(receiver->getGroupInterface(values...)) { if (auto* widget = dynamic_cast<CollidableDestroyableDamageableLayer*>(receiver)) return widget->CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver->getGroupInterface(values...); }(ownerLayer))[index]));
    
}

stringBuilder->append(" != ");
    
size= collisionLayer->getGroupInterface().size();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
stringBuilder->append(stringUtil->toString(([](auto* receiver, auto&&... values) -> decltype(receiver->getGroupInterface(values...)) { if (auto* widget = dynamic_cast<CollidableDestroyableDamageableLayer*>(receiver)) return widget->CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver->getGroupInterface(values...); }(collisionLayer))[index]));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuilder);;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_CPP
