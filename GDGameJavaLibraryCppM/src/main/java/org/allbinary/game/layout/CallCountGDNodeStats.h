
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H
        #define ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class CommonStrings;
class LogUtil;
class StringMaker;
class CommonSeps;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class CallCountGDNodeStats
            : public virtual Object
             {


            
    public: CallCountGDNodeStats();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit CallCountGDNodeStats(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: const /*final*/std::string TOTAL_CALLS = "total calls: ";

    private: const /*final*/int32_t SIZE = 16;

    private: /*final*/JavaFin<JavaArray<JavaArray<int64_t>>> totalCalls = {};

    public: virtual void reset();

    public: virtual void push(int32_t index, int32_t name);

    public: virtual void log(StringMaker* stringBuilder);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_CALLCOUNTGDNODESTATS_H_COMPLETE
        #if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif

        #endif
    
