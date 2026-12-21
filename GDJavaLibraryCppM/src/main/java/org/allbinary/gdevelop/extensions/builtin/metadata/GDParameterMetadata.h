
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H

        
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

        
class GDParameterMetadata
            : public virtual Object
             {

    public: std::string type = {};

    public: std::string supplementaryInformation = {};

    public: bool optional= false;

    public: std::string description = {};

    public: bool codeOnly= false;

    private: std::string longDescription;

    private: std::string defaultValue;

    private: std::string name;

public: GDParameterMetadata(std::string type, std::string supplementaryInformation, bool optional, std::string description, bool codeOnly);

    public: GDParameterMetadata* setLongDescription(std::string longDescription);

    public: GDParameterMetadata* setDefaultValue(std::string defaultValue);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif

        #endif
    
