
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class CommonSeps;
class StringUtil;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h") && __has_include("GDParameterFactory.h")
#include "GDParameterFactory.h"
#else
class GDParameterFactory;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h") && __has_include("GDExtraInformation.h")
#include "GDExtraInformation.h"
#else
class GDExtraInformation;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h") && __has_include("GDParameterMetadata.h")
#include "GDParameterMetadata.h"
#else
class GDParameterMetadata;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDInstructionMetadata
            : public virtual Object
             {

    private: static inline const std::string _PARAM = "_PARAM";

    private: static inline const std::string _OF_PARAM0_ = " of _PARAM0_ ";

    private: GDParameterFactory* parameterFactory;

    private: CommonSeps* commonSeps;

    private: StringUtil* stringUtil;

    public: std::string name = {};

    public: std::string fullname = {};

    public: std::string description = {};

    public: std::string sentence = {};

    public: std::string group = {};

    public: std::string icon = {};

    public: std::string smallIcon = {};

    public: std::string extensionNamespace = {};

    public: std::string helpPath = {};

    public: bool canHaveSubInstructions= false;

    public: bool isPrivate= false;

    public: bool objectInstruction= false;

    public: bool behaviorInstruction= false;

    public: GDExtraInformation* codeExtraInformation;

    public: BasicArrayList* parameterList;

    public: bool hidden= false;

    public: int32_t usageComplexity = 5;

public: GDInstructionMetadata(std::string extensionNamespace, std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallIcon);

    public: GDInstructionMetadata* addParameter(std::string type, std::string description, std::string optionalObjectType, bool parameterIsOptional);

    public: GDInstructionMetadata* addCodeOnlyParameter(std::string type, std::string supplementaryInformation);

    public: GDInstructionMetadata* useStandardRelationalOperatorParameters(std::string type);

    public: GDInstructionMetadata* setParameterLongDescription(std::string longDescription);

    public: GDInstructionMetadata* setDefaultValue(std::string defaultValue);

    public: GDInstructionMetadata* setHidden();

    public: GDInstructionMetadata* useStandardOperatorParameters(std::string type);

    public: GDInstructionMetadata* markAsSimple();

    public: GDInstructionMetadata* markAsAdvanced();

    public: GDInstructionMetadata* markAsComplex();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H_COMPLETE
        #if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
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
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h"
#endif

        #endif
    
