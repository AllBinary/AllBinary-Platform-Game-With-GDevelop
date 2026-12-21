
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringMaker;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class BaseGDNodeStats
            : public virtual Object
             {


            
    public: BaseGDNodeStats();
        
    public: void reset();

    public: void push(int32_t index, int32_t name);

    public: void log(StringMaker* stringBuilder, Object* anyType);
    public: void log(StringMaker* stringBuilder, const std::string& anyType) { return log(stringBuilder, JavaString::box(anyType)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void log(StringMaker* stringBuilder, BoxValue anyType) { return log(stringBuilder, JavaBoxes::toObject(anyType)); }
    public: template<typename BoxElement> void log(StringMaker* stringBuilder, const std::vector<BoxElement>& anyType) { return log(stringBuilder, JavaBoxes::toObject(anyType)); }

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif

        #endif
    
