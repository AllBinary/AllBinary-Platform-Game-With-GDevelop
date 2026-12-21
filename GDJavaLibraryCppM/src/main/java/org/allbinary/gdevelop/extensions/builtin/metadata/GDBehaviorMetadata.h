
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDPlatformExtension;
class GDProjectBehavior;
class GDProjectBehaviorsSharedData;
class CommonSeps;
template<typename T1, typename T2> class ABHashMap;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h") && __has_include("GDParameterFactory.h")
#include "GDParameterFactory.h"
#else
class GDParameterFactory;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h") && __has_include("GDInstructionMetadata.h")
#include "GDInstructionMetadata.h"
#else
class GDInstructionMetadata;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h") && __has_include("GDExpressionMetadata.h")
#include "GDExpressionMetadata.h"
#else
class GDExpressionMetadata;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif
#if !__has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h") && __has_include("GDMultipleInstructionMetadata.h")
#include "GDMultipleInstructionMetadata.h"
#else
class GDMultipleInstructionMetadata;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDBehaviorMetadata
            : public virtual Object
             {

    private: static inline const std::string RETURN_ = "Return ";

    private: static inline const std::string COMPARE_ = "Compare ";

    private: CommonSeps* commonSeps;

    private: GDParameterFactory* parameterFactory;

    public: std::string extensionNamespace = {};

    public: std::string aname = {};

    public: std::string fullname = {};

    public: std::string defaultName = {};

    public: std::string description = {};

    public: std::string group = {};

    public: std::string icon24x24 = {};

    public: std::string className = {};

    public: GDProjectBehavior* behavior = {};

    public: GDProjectBehaviorsSharedData* behaviorsSharedData = {};

    public: BasicArrayList* conditionInstructionMetadataList;

    public: BasicArrayList* actionInstructionMetadataList;

    private: ABHashMap<std::string, GDInstructionMetadata*>* nameToConditionInstructionMetadataMap;

    private: ABHashMap<std::string, GDInstructionMetadata*>* nameToActionInstructionMetadataMap;

    private: ABHashMap<std::string, GDExpressionMetadata*>* nameToExpressionMetadataMap;

    private: ABHashMap<std::string, GDExpressionMetadata*>* nameToStrExpressionMetadataMap;

public: GDBehaviorMetadata(std::string extensionNamespace, std::string name, std::string fullname, std::string defaultName, std::string description, std::string group, std::string icon24x24, std::string className, GDProjectBehavior* behavior, GDProjectBehaviorsSharedData* behaviorsSharedData);

    public: GDInstructionMetadata* addCondition(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon);

    public: GDInstructionMetadata* addAction(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon);

    public: GDInstructionMetadata* addScopedCondition(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon);

    public: GDInstructionMetadata* addScopedAction(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon);

    public: GDExpressionMetadata* addExpression(std::string name, std::string fullname, std::string description, std::string group, std::string smallicon);

    public: GDExpressionMetadata* addStrExpression(std::string name, std::string fullname, std::string description, std::string group, std::string smallicon);

    public: GDMultipleInstructionMetadata* addExpressionAndConditionAndAction(std::string type, std::string name, std::string fullname, std::string descriptionSubject, std::string sentenceName, std::string group, std::string icon);

    private: std::string getName();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/extensions/GDPlatformExtension.h>)
#include <org/allbinary/gdevelop/extensions/GDPlatformExtension.h>
#endif
#if __has_include(<org/allbinary/gdevelop/project/GDProjectBehavior.h>)
#include <org/allbinary/gdevelop/project/GDProjectBehavior.h>
#endif
#if __has_include(<org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h>)
#include <org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/util/ABHashMap.h>)
#include <org/allbinary/util/ABHashMap.h>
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
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h"
#endif

        #endif
    
