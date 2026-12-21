
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H

        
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

        
class GDTypeFactory
            : public virtual Object
             {

    private: static GDTypeFactory* instance_owner();
    private: static GDTypeFactory* instance;

    public: static GDTypeFactory* getInstance();


            
    public: GDTypeFactory();
        
    public: const std::string STRING = "String";

    public: const std::string NUMBER = "Number";

    public: const std::string BOOLEAN = "Boolean";

    public: const std::string STRUCTURE = "Structure";

    public: const std::string ARRAY = "Array";

    public: std::string get(std::string type);

    public: bool isPrimitive(std::string type);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif

        #endif
    
