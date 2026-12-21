
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#elif __has_include("GDExpressionMetadata.h")
#include "GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#elif __has_include("GDInstructionMetadata.h")
#include "GDInstructionMetadata.h"
#endif


GDMultipleInstructionMetadata::GDMultipleInstructionMetadata(GDExpressionMetadata* expression, GDInstructionMetadata* conditionInstructionMetadata, GDInstructionMetadata* actionInstructionMetadata){
this->expression= expression;
    
this->conditionInstructionMetadata= conditionInstructionMetadata;
    
this->actionInstructionMetadata= actionInstructionMetadata;
    
}


    auto GDMultipleInstructionMetadata::addParameter(std::string type, std::string label, std::string optionalObjectType, bool parameterIsOptional) -> GDMultipleInstructionMetadata*{
this->expression->addParameter(type, label, optionalObjectType, parameterIsOptional);
    
this->conditionInstructionMetadata->addParameter(type, label, optionalObjectType, parameterIsOptional);
    
this->actionInstructionMetadata->addParameter(type, label, optionalObjectType, parameterIsOptional);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDMultipleInstructionMetadata::useStandardParameters(std::string type) -> GDMultipleInstructionMetadata*{
this->conditionInstructionMetadata->useStandardRelationalOperatorParameters(type);
    
this->actionInstructionMetadata->useStandardOperatorParameters(type);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_CPP
