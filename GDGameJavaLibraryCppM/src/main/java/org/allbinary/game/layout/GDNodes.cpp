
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


GDNodes::GDNodes() : GDNodes(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDNodes::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDNodes::GDNodes(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDNodes::process() -> void{

    JavaVar<GDNode*> gdNode;;
    

    int32_t size2 = (JavaTemps(), javaHere(this->runnableList)->size());;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
(JavaTemps(), gdNode= javaFresh(javaCast<GDNode*>(JavaTemps().keep(javaHere(this->runnableList)->get(index)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(gdNode->currentRunnable))->run());
    
}

}


    auto GDNodes::clear() -> void{

    JavaVar<GDNode*> gdNode;;
    

    int32_t size2 = (JavaTemps(), javaHere(this->runnableList)->size());;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
(JavaTemps(), gdNode= javaFresh(javaCast<GDNode*>(JavaTemps().keep(javaHere(this->runnableList)->get(index)))));
    
(JavaTemps(), gdNode->currentRunnable= javaFresh(NullRunnable::getInstance()));
    
}

}


    auto GDNodes::javaFields() -> void{
(JavaTemps(), this->runnableList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODES_CPP
