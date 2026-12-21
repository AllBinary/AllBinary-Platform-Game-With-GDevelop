
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringUtil;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h") && __has_include("GDParameterFactory.h")
#include "GDParameterFactory.h"
#else
class GDParameterFactory;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h") && __has_include("GDParameterMetadata.h")
#include "GDParameterMetadata.h"
#else
class GDParameterMetadata;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDExpressionMetadata
            : public virtual Object
             {

    private: StringUtil* stringUtil;

    private: GDParameterFactory* parameterFactory;

    public: std::string returnType = {};

    public: std::string fullname = {};

    public: std::string description = {};

    public: std::string group = {};

    public: std::string smallIconFilename = {};

    public: std::string extensionNamespace = {};

    public: bool isPrivate= false;

    public: BasicArrayList* parameterMetadataList;

    public: bool shown= false;

    public: std::string helpPath;

public: GDExpressionMetadata(std::string returnType, std::string extensionNamespace, std::string name, std::string fullname, std::string description, std::string group, std::string smallicon);

    public: GDExpressionMetadata* addParameter(std::string type, std::string description, std::string optionalObjectType, bool parameterIsOptional);

    public: GDExpressionMetadata* addCodeOnlyParameter(std::string type, std::string supplementaryInformation);

    public: GDExpressionMetadata* setHidden();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#endif

        #endif
    
