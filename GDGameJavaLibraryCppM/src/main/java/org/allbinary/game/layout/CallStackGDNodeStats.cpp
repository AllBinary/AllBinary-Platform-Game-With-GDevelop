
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_CALLSTACKGDNODESTATS_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_CALLSTACKGDNODESTATS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/CallStackGDNodeStats.h"
        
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
        

CallStackGDNodeStats::CallStackGDNodeStats() : logUtil(LogUtil::getInstance()), callStack(std::vector<std::vector<int32_t>>(this->SIZE, std::vector<int32_t>(6000))) {
        }
        
    auto CallStackGDNodeStats::reset() -> void{



        
                        for (
    int32_t index2 = 0;index2 < this->SIZE; index2++)
        {



        
                        for (
    int32_t index = 0;index < this->total; index++)
        {
this->callStack[index2][index]= 0;
    
}

}

this->total= 0;
    
}


    auto CallStackGDNodeStats::push(int32_t index, int32_t name) -> void{
this->callStack[index][this->total++]= name;
    
}


    auto CallStackGDNodeStats::log(StringMaker* stringBuilder, Object* anyType) -> void{

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    
stringBuilder->delete_(int32_t(0), stringBuilder->length());
    



        
                        for (
    int32_t index2 = 0;index2 < this->total; index2++)
        {



        
                        for (
    int32_t index = 0;index < this->SIZE; index++)
        {

                        if(this->callStack[index][index2] != 0)
                        
                                    {
                                    stringBuilder->appendint(index2);
    
stringBuilder->append(commonSeps->COLON);
    
stringBuilder->appendint(index);
    
stringBuilder->append(commonSeps->COLON);
    
stringBuilder->appendint(this->callStack[index][index2]);
    
stringBuilder->append(commonSeps->SEMICOLON);
    

                        if(stringBuilder->length() > 256)
                        
                                    {
                                    this->logUtil->putF(JavaString::valueOf(stringBuilder), anyType, commonStrings->PROCESS);
    
stringBuilder->delete_(int32_t(0), stringBuilder->length());
    

                                    }
                                

                                    }
                                
}

}


                        if(stringBuilder->length() > 0)
                        
                                    {
                                    this->logUtil->putF(JavaString::valueOf(stringBuilder), anyType, commonStrings->PROCESS);
    

                                    }
                                
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_CALLSTACKGDNODESTATS_CPP
