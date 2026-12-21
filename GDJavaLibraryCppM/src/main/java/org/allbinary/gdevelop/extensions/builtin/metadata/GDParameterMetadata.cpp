
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDParameterMetadata::GDParameterMetadata(std::string type, std::string supplementaryInformation, bool optional, std::string description, bool codeOnly) : longDescription(StringUtil::getInstance()->EMPTY_STRING), defaultValue(StringUtil::getInstance()->EMPTY_STRING), name(StringUtil::getInstance()->EMPTY_STRING){
this->type= type;
    
this->supplementaryInformation= supplementaryInformation;
    
this->optional= optional;
    
this->description= description;
    
this->codeOnly= codeOnly;
    
}


    auto GDParameterMetadata::setLongDescription(std::string longDescription) -> GDParameterMetadata*{
this->longDescription= longDescription;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDParameterMetadata::setDefaultValue(std::string defaultValue) -> GDParameterMetadata*{
this->defaultValue= defaultValue;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_CPP
