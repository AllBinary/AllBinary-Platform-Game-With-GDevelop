
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDEventTypeFactory
            : public virtual Object
             {

    private: static JavaVar<GDEventTypeFactory*>& instance_owner();
    private: static /*final*/JavaFin<GDEventTypeFactory*> instance;

    public: static GDEventTypeFactory* getInstance();


            
    public: GDEventTypeFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDEventTypeFactory(JavaBlank javaBlank);
        
    public: const /*final*/std::string COMMENT = "BuiltinCommonInstructions::Comment";

    public: const /*final*/std::string FOR_EACH = "BuiltinCommonInstructions::ForEach";

    public: const /*final*/std::string FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";

    public: const /*final*/std::string GROUP = "BuiltinCommonInstructions::Group";

    public: const /*final*/std::string LINK = "BuiltinCommonInstructions::Link";

    public: const /*final*/std::string REPEAT = "BuiltinCommonInstructions::Repeat";

    public: const /*final*/std::string STANDARD = "BuiltinCommonInstructions::Standard";

    public: const /*final*/std::string WHILE = "BuiltinCommonInstructions::While";

    public: virtual std::string get(std::string type);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif

        #endif
    
