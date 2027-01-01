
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
        

CallCountGDNodeStats::CallCountGDNodeStats() : CallCountGDNodeStats(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto CallCountGDNodeStats::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
CallCountGDNodeStats::CallCountGDNodeStats(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto CallCountGDNodeStats::reset() -> void{



        
                        for (
    int32_t index2 = 0;index2 < this->SIZE; index2++)
        {



        
                        for (
    int32_t index = 0;index < 15000; index++)
        {
(JavaTemps(), this->totalCalls[index2][index]= 0);
    
}

}

}


    auto CallCountGDNodeStats::push(int32_t index, int32_t name) -> void{
(JavaTemps(), this->totalCalls[index][name]++);
    
}


    auto CallCountGDNodeStats::log(StringMaker* stringBuilder) -> void{

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    

    JavaFin<CommonSeps*> commonSeps = (JavaTemps(), javaFresh(CommonSeps::getInstance()));;
    
(JavaTemps(), javaHere(stringBuilder)->delete_(int32_t(0), JavaTemps().keep(javaHere(stringBuilder)->length())));
    
(JavaTemps(), javaHere(stringBuilder)->append(javaRaw(this->TOTAL_CALLS)));
    



        
                        for (
    int32_t index = 0;index < this->SIZE; index++)
        {



        
                        for (
    int32_t index2 = 0;index2 < 15000; index2++)
        {

                        if((JavaTemps(), this->totalCalls[index][index2] > 20))
                        
                                    {
                                    (JavaTemps(), javaHere(stringBuilder)->appendint(index));
    
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(commonSeps->COLON)));
    
(JavaTemps(), javaHere(stringBuilder)->appendint(index2));
    
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(commonSeps->COLON)));
    
(JavaTemps(), javaHere(stringBuilder)->appendlong(JavaTemps().keep(this->totalCalls[index][index2])));
    

                                    }
                                
}

}

(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(commonSeps->NEW_LINE)));
    

                        if((JavaTemps(), javaHere(stringBuilder)->length() > JavaString::length(javaRaw(this->TOTAL_CALLS)) +1))
                        
                                    {
                                    (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf(stringBuilder)), this, JavaTemps().keep(commonStrings->PROCESS)));
    

                                    }
                                
}


    auto CallCountGDNodeStats::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->totalCalls= javaFresh(JavaArray<JavaArray<int64_t>>(javaRaw(this->SIZE), JavaTemps().keep(JavaArray<int64_t>(15000)))));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_CPP
