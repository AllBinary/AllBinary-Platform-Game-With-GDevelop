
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
        

CallStackGDNodeStats::CallStackGDNodeStats() : CallStackGDNodeStats(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto CallStackGDNodeStats::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
CallStackGDNodeStats::CallStackGDNodeStats(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto CallStackGDNodeStats::reset() -> void{



        
                        for (
    int32_t index2 = 0;index2 < this->SIZE; index2++)
        {



        
                        for (
    int32_t index = 0;index < this->total; index++)
        {
(JavaTemps(), this->callStack[index2][index]= 0);
    
}

}

this->total= 0;
    
}


    auto CallStackGDNodeStats::push(int32_t index, int32_t name) -> void{
(JavaTemps(), this->callStack[index][this->total++]= name);
    
}


    auto CallStackGDNodeStats::log(StringMaker* stringBuilder, Object* anyType) -> void{

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    

    JavaFin<CommonSeps*> commonSeps = (JavaTemps(), javaFresh(CommonSeps::getInstance()));;
    
(JavaTemps(), javaHere(stringBuilder)->delete_(int32_t(0), JavaTemps().keep(javaHere(stringBuilder)->length())));
    



        
                        for (
    int32_t index2 = 0;index2 < this->total; index2++)
        {



        
                        for (
    int32_t index = 0;index < this->SIZE; index++)
        {

                        if((JavaTemps(), this->callStack[index][index2] != 0))
                        
                                    {
                                    (JavaTemps(), javaHere(stringBuilder)->appendint(index2));
    
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(commonSeps->COLON)));
    
(JavaTemps(), javaHere(stringBuilder)->appendint(index));
    
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(commonSeps->COLON)));
    
(JavaTemps(), javaHere(stringBuilder)->appendint(JavaTemps().keep(this->callStack[index][index2])));
    
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(commonSeps->SEMICOLON)));
    

                        if((JavaTemps(), javaHere(stringBuilder)->length() > 256))
                        
                                    {
                                    (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf(stringBuilder)), anyType, JavaTemps().keep(commonStrings->PROCESS)));
    
(JavaTemps(), javaHere(stringBuilder)->delete_(int32_t(0), JavaTemps().keep(javaHere(stringBuilder)->length())));
    

                                    }
                                

                                    }
                                
}

}


                        if((JavaTemps(), javaHere(stringBuilder)->length() > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf(stringBuilder)), anyType, JavaTemps().keep(commonStrings->PROCESS)));
    

                                    }
                                
}


    auto CallStackGDNodeStats::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->callStack= javaFresh(JavaArray<JavaArray<int32_t>>(javaRaw(this->SIZE), JavaTemps().keep(JavaArray<int32_t>(6000)))));
    
this->total= 0;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_CALLSTACKGDNODESTATS_CPP
