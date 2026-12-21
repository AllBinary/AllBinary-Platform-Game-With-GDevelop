
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#elif __has_include("GDParameterFactory.h")
#include "GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#elif __has_include("GDParameterMetadata.h")
#include "GDParameterMetadata.h"
#endif


GDExpressionMetadata::GDExpressionMetadata(std::string returnType, std::string extensionNamespace, std::string name, std::string fullname, std::string description, std::string group, std::string smallicon) : stringUtil(StringUtil::getInstance()), parameterFactory(GDParameterFactory::getInstance()), parameterMetadataList(new BasicArrayListD()), helpPath(StringUtil::getInstance()->EMPTY_STRING){
this->returnType= returnType;
    
this->extensionNamespace= extensionNamespace;
    
this->fullname= fullname;
    
this->description= description;
    
this->group= group;
    
this->shown= true;
    
this->smallIconFilename= smallicon;
    
this->isPrivate= false;
    
}


    auto GDExpressionMetadata::addParameter(std::string type, std::string description, std::string optionalObjectType, bool parameterIsOptional) -> GDExpressionMetadata*{

    std::string supplementaryInformation = (this->parameterFactory->isObject(type) || this->parameterFactory->isBehavior(type))
                        ?
                                (JavaString::isEmpty(optionalObjectType)
                        ?
                                this->stringUtil->EMPTY_STRING
                                :

                            JavaString::valueOf(this->extensionNamespace) +JavaString::valueOf(optionalObjectType))
                                :

                            optionalObjectType;;
    

    GDParameterMetadata* parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->parameterMetadataList, parameterMetadata));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDExpressionMetadata::addCodeOnlyParameter(std::string type, std::string supplementaryInformation) -> GDExpressionMetadata*{

    GDParameterMetadata* parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this->stringUtil->EMPTY_STRING, true);;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->parameterMetadataList, parameterMetadata));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDExpressionMetadata::setHidden() -> GDExpressionMetadata*{
this->shown= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_CPP
