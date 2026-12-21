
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODES_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDNodes.h"
        
#include <org/allbinary/game/displayable/canvas/NullGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>
#include <org/allbinary/game/displayable/canvas/StartCanvas.h>
#include <org/allbinary/game/displayable/canvas/DemoGameRunnable.h>
#include <org/allbinary/game/displayable/canvas/DemoGameStartupRunnable.h>
#include <org/allbinary/game/displayable/canvas/GameCanvasPauseRunnable.h>
#include <org/allbinary/game/displayable/canvas/GameCanvasRunnable.h>
#include <org/allbinary/game/displayable/canvas/GameFrameRunnable.h>
#include <org/allbinary/game/displayable/canvas/RunnableCanvasSingleThreadStartRunnable.h>
#include <org/allbinary/game/displayable/RepaintRunnable.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/score/displayable/HighScoreRunnable.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/thread/NullRunnable.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#elif __has_include("GDNode.h")
#include "GDNode.h"
#endif


GDNodes::GDNodes() : runnableList(new BasicArrayListD()) {
        }
        
    auto GDNodes::process() -> void{

    GDNode* gdNode;;
    

    int32_t size2 = this->runnableList->size();;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
gdNode= dynamic_cast<GDNode*>(this->runnableList->get(index));
    
gdNode->currentRunnable->run();
    
}

}


    auto GDNodes::clear() -> void{

    GDNode* gdNode;;
    

    int32_t size2 = this->runnableList->size();;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
gdNode= dynamic_cast<GDNode*>(this->runnableList->get(index));
    
gdNode->currentRunnable= NullRunnable::getInstance();
    
}

}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODES_CPP
