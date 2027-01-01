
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringMaker;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layout/BaseGDNodeStats.h"
#if !__has_include("org/allbinary/game/layout/CallCountGDNodeStats.h") && __has_include("CallCountGDNodeStats.h")
#include "CallCountGDNodeStats.h"
#else
class CallCountGDNodeStats;
#endif
#if !__has_include("org/allbinary/game/layout/CallStackGDNodeStats.h") && __has_include("CallStackGDNodeStats.h")
#include "CallStackGDNodeStats.h"
#else
class CallStackGDNodeStats;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDNodeStatsFactory: public BaseGDNodeStats {

    private: static JavaVar<BaseGDNodeStats*>& instance_owner();
    private: static /*final*/JavaFin<BaseGDNodeStats*> instance;

    public: static BaseGDNodeStats* getInstance();


            
    public: GDNodeStatsFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDNodeStatsFactory(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<CallCountGDNodeStats*> callCountGDNodeStats = {};

    private: /*final*/JavaFin<CallStackGDNodeStats*> callStackGDNodeStats = {};

    public: virtual void reset();

    public: virtual void push(int32_t index, int32_t name);

    public: virtual void log(StringMaker* stringBuilder, Object* anyType);
    public: void log(StringMaker* stringBuilder, const std::string& anyType) { (JavaTemps(), log(stringBuilder, JavaTemps().keep(JavaString::box(anyType)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void log(StringMaker* stringBuilder, BoxValue anyType) { (JavaTemps(), log(stringBuilder, JavaTemps().keep(JavaBoxes::toObject(anyType)))); }
    public: template<typename BoxElement> void log(StringMaker* stringBuilder, JavaArray<BoxElement> anyType) { (JavaTemps(), log(stringBuilder, JavaTemps().keep(JavaBoxes::toObject(anyType)))); }

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallCountGDNodeStats.h")
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallStackGDNodeStats.h")
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#endif

        #endif
    
