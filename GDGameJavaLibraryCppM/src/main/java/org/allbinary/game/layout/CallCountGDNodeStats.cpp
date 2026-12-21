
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/CallCountGDNodeStats.h"
        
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

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

CallCountGDNodeStats::CallCountGDNodeStats() : logUtil(LogUtil::getInstance()), totalCalls(std::vector<std::vector<int64_t>>(this->SIZE, std::vector<int64_t>(15000))) {
        }
        
    auto CallCountGDNodeStats::reset() -> void{



        
                        for (
    int32_t index2 = 0;index2 < this->SIZE; index2++)
        {



        
                        for (
    int32_t index = 0;index < 15000; index++)
        {
this->totalCalls[index2][index]= 0;
    
}

}

}


    auto CallCountGDNodeStats::push(int32_t index, int32_t name) -> void{
this->totalCalls[index][name]++;
    
}


    auto CallCountGDNodeStats::log(StringMaker* stringBuilder) -> void{

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    
stringBuilder->delete_(int32_t(0), stringBuilder->length());
    
stringBuilder->append(this->TOTAL_CALLS);
    



        
                        for (
    int32_t index = 0;index < this->SIZE; index++)
        {



        
                        for (
    int32_t index2 = 0;index2 < 15000; index2++)
        {

                        if(this->totalCalls[index][index2] > 20)
                        
                                    {
                                    stringBuilder->appendint(index);
    
stringBuilder->append(commonSeps->COLON);
    
stringBuilder->appendint(index2);
    
stringBuilder->append(commonSeps->COLON);
    
stringBuilder->appendlong(this->totalCalls[index][index2]);
    

                                    }
                                
}

}

stringBuilder->append(commonSeps->NEW_LINE);
    

                        if(stringBuilder->length() > JavaString::length(this->TOTAL_CALLS) +1)
                        
                                    {
                                    this->logUtil->putF(JavaString::valueOf(stringBuilder), this, commonStrings->PROCESS);
    

                                    }
                                
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_CPP
