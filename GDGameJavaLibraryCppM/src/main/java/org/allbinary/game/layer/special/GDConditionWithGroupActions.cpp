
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS_owner() -> GDConditionWithGroupActions* { static std::unique_ptr<GDConditionWithGroupActions> value(new GDConditionWithGroupActions()); return value.get(); }
GDConditionWithGroupActions* GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS_owner();

GDConditionWithGroupActions::GDConditionWithGroupActions() : groupWithActionsList(new BasicArrayListD()), actionForGroupsList(new BasicArrayListD()){
}


    auto GDConditionWithGroupActions::append(StringMaker* stringBuilder) -> void{
stringBuilder->append("GDConditionWithGroupActions: ");
    

    int32_t size = this->groupWithActionsList->size();;
    
stringBuilder->appendint(size);
    
stringBuilder->append(CommonSeps::getInstance()->SPACE);
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
stringBuilder->append(JavaString::valueOf(this->groupWithActionsList->get(index)));
    
}

}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_CPP
