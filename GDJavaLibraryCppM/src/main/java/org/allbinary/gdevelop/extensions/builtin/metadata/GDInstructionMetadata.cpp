
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#elif __has_include("GDParameterFactory.h")
#include "GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h"
#elif __has_include("GDExtraInformation.h")
#include "GDExtraInformation.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#elif __has_include("GDParameterMetadata.h")
#include "GDParameterMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif


GDInstructionMetadata::GDInstructionMetadata(std::string extensionNamespace, std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallIcon) : parameterFactory(GDParameterFactory::getInstance()), commonSeps(CommonSeps::getInstance()), stringUtil(StringUtil::getInstance()), codeExtraInformation(new GDExtraInformation()), parameterList(new BasicArrayListD()){
this->extensionNamespace= extensionNamespace;
    
this->name= name;
    
this->fullname= fullname;
    
this->description= description;
    
this->sentence= sentence;
    
this->group= group;
    
this->icon= icon;
    
this->smallIcon= smallIcon;
    
this->helpPath= this->stringUtil->EMPTY_STRING;
    
this->canHaveSubInstructions= false;
    
this->hidden= false;
    
this->isPrivate= false;
    
this->objectInstruction= false;
    
this->behaviorInstruction= false;
    
}


    auto GDInstructionMetadata::addParameter(std::string type, std::string description, std::string optionalObjectType, bool parameterIsOptional) -> GDInstructionMetadata*{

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
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->parameterList, parameterMetadata));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::addCodeOnlyParameter(std::string type, std::string supplementaryInformation) -> GDInstructionMetadata*{

    GDParameterMetadata* parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this->stringUtil->EMPTY_STRING, false);;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->parameterList, parameterMetadata));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::useStandardRelationalOperatorParameters(std::string type) -> GDInstructionMetadata*{
this->codeExtraInformation->setManipulatedType(type);
    
this->addParameter(this->parameterFactory->RELATIONAL_OPERATOR, "Sign of the test", StringUtil::getInstance()->NULL_STRING, false);
    
this->addParameter(type == this->parameterFactory->NUMBER
                        ?
                                this->parameterFactory->EXPRESSION
                                :

                            type, "Value to compare", StringUtil::getInstance()->NULL_STRING, false);
    

    int32_t operatorParamIndex = this->parameterList->size() -2;;
    

    int32_t valueParamIndex = this->parameterList->size() -1;;
    

                        if(this->objectInstruction || this->behaviorInstruction)
                        
                                    {
                                    
    StringBuilder* stringBuilder = new StringBuilder();;
    
stringBuilder->append(this->sentence);
    
stringBuilder->append(GDInstructionMetadata::_OF_PARAM0_);
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(operatorParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
stringBuilder->append(this->commonSeps->SPACE);
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(valueParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
this->sentence= JavaString::valueOf(stringBuilder);
    

                                    }
                                
                        else {
                            
    StringBuilder* stringBuilder = new StringBuilder();;
    
stringBuilder->append(this->sentence);
    
stringBuilder->append(this->commonSeps->SPACE);
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(operatorParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
stringBuilder->append(this->commonSeps->SPACE);
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(valueParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
this->sentence= JavaString::valueOf(stringBuilder);
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::setParameterLongDescription(std::string longDescription) -> GDInstructionMetadata*{

                        if(this->parameterList->size() > 0)
                        
                                    {
                                    
    GDParameterMetadata* gdParameterMetadata = dynamic_cast<GDParameterMetadata*>(this->parameterList->get(this->parameterList->size() -1));;
    
gdParameterMetadata->setLongDescription(longDescription);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::setDefaultValue(std::string defaultValue) -> GDInstructionMetadata*{

                        if(this->parameterList->size() > 0)
                        
                                    {
                                    
    GDParameterMetadata* gdParameterMetadata = dynamic_cast<GDParameterMetadata*>(this->parameterList->get(this->parameterList->size() -1));;
    
gdParameterMetadata->setDefaultValue(defaultValue);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::setHidden() -> GDInstructionMetadata*{
this->hidden= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::useStandardOperatorParameters(std::string type) -> GDInstructionMetadata*{
this->codeExtraInformation->setManipulatedType(type);
    
this->addParameter(this->parameterFactory->OPERATOR, "Modification's sign", StringUtil::getInstance()->NULL_STRING, false);
    
this->addParameter(type == this->parameterFactory->NUMBER
                        ?
                                this->parameterFactory->EXPRESSION
                                :

                            type, "Value", StringUtil::getInstance()->NULL_STRING, false);
    

    int32_t operatorParamIndex = this->parameterList->size() -2;;
    

    int32_t valueParamIndex = this->parameterList->size() -1;;
    

                        if(this->objectInstruction || this->behaviorInstruction)
                        
                                    {
                                    
    StringBuilder* stringBuilder = new StringBuilder();;
    
stringBuilder->append("Change ");
    
stringBuilder->append(this->sentence);
    
stringBuilder->append(" of _PARAM0_: ");
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(operatorParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
stringBuilder->append(this->commonSeps->SPACE);
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(valueParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
this->sentence= JavaString::valueOf(stringBuilder);
    

                                    }
                                
                        else {
                            
    StringBuilder* stringBuilder = new StringBuilder();;
    
stringBuilder->append("Change ");
    
stringBuilder->append(this->sentence);
    
stringBuilder->append(": ");
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(operatorParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
stringBuilder->append(this->commonSeps->SPACE);
    
stringBuilder->append(GDInstructionMetadata::_PARAM);
    
stringBuilder->append(valueParamIndex);
    
stringBuilder->append(this->commonSeps->UNDERSCORE);
    
this->sentence= JavaString::valueOf(stringBuilder);
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::markAsSimple() -> GDInstructionMetadata*{
this->usageComplexity= 2;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::markAsAdvanced() -> GDInstructionMetadata*{
this->usageComplexity= 7;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstructionMetadata::markAsComplex() -> GDInstructionMetadata*{
this->usageComplexity= 9;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_CPP
