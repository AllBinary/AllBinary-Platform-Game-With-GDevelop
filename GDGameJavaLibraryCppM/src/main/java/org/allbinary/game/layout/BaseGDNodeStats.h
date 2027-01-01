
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
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit BaseGDNodeStats(JavaBlank javaBlank);
        
    public: virtual void reset();

    public: virtual void push(int32_t index, int32_t name);

    public: virtual void log(StringMaker* stringBuilder, Object* anyType);
    public: void log(StringMaker* stringBuilder, const std::string& anyType) { (JavaTemps(), log(stringBuilder, JavaTemps().keep(JavaString::box(anyType)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void log(StringMaker* stringBuilder, BoxValue anyType) { (JavaTemps(), log(stringBuilder, JavaTemps().keep(JavaBoxes::toObject(anyType)))); }
    public: template<typename BoxElement> void log(StringMaker* stringBuilder, JavaArray<BoxElement> anyType) { (JavaTemps(), log(stringBuilder, JavaTemps().keep(JavaBoxes::toObject(anyType)))); }

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEGDNODESTATS_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif

        #endif
    
