
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h") && __has_include("GDExpressionMetadata.h")
#include "GDExpressionMetadata.h"
#else
class GDExpressionMetadata;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h") && __has_include("GDInstructionMetadata.h")
#include "GDInstructionMetadata.h"
#else
class GDInstructionMetadata;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDMultipleInstructionMetadata
            : public virtual Object
             {

    public: GDExpressionMetadata* expression = {};

    public: GDInstructionMetadata* conditionInstructionMetadata = {};

    public: GDInstructionMetadata* actionInstructionMetadata = {};

public: GDMultipleInstructionMetadata(GDExpressionMetadata* expression, GDInstructionMetadata* conditionInstructionMetadata, GDInstructionMetadata* actionInstructionMetadata);

    public: GDMultipleInstructionMetadata* addParameter(std::string type, std::string label, std::string optionalObjectType, bool parameterIsOptional);

    public: GDMultipleInstructionMetadata* useStandardParameters(std::string type);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H_COMPLETE
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#endif

        #endif
    
