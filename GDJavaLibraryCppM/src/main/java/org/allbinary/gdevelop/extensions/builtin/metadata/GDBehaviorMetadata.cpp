
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h"
        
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
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#include <org/microemu/util/RecordStoreImpl.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/extensions/GDPlatformExtension.h>

      
#include <org/allbinary/gdevelop/project/GDProjectBehavior.h>

      
#include <org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/util/ABHashMap.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#elif __has_include("GDParameterFactory.h")
#include "GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#elif __has_include("GDInstructionMetadata.h")
#include "GDInstructionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#elif __has_include("GDExpressionMetadata.h")
#include "GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h"
#elif __has_include("GDMultipleInstructionMetadata.h")
#include "GDMultipleInstructionMetadata.h"
#endif


GDBehaviorMetadata::GDBehaviorMetadata(std::string extensionNamespace, std::string name, std::string fullname, std::string defaultName, std::string description, std::string group, std::string icon24x24, std::string className, GDProjectBehavior* behavior, GDProjectBehaviorsSharedData* behaviorsSharedData) : commonSeps(CommonSeps::getInstance()), parameterFactory(GDParameterFactory::getInstance()), conditionInstructionMetadataList(new BasicArrayListD()), actionInstructionMetadataList(new BasicArrayListD()), nameToConditionInstructionMetadataMap(new ABHashMap<std::string, GDInstructionMetadata*>()), nameToActionInstructionMetadataMap(new ABHashMap<std::string, GDInstructionMetadata*>()), nameToExpressionMetadataMap(new ABHashMap<std::string, GDExpressionMetadata*>()), nameToStrExpressionMetadataMap(new ABHashMap<std::string, GDExpressionMetadata*>()){
this->extensionNamespace= extensionNamespace;
    
this->aname= name;
    
this->fullname= fullname;
    
this->defaultName= defaultName;
    
this->description= description;
    
this->group= group;
    
this->icon24x24= icon24x24;
    
this->className= className;
    
this->behavior= behavior;
    
this->behaviorsSharedData= behaviorsSharedData;
    
}


    auto GDBehaviorMetadata::addCondition(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon) -> GDInstructionMetadata*{

    std::string nameWithNamespace = JavaString::isEmpty(this->extensionNamespace)
                        ?
                                name
                                :

                            JavaString::valueOf(this->extensionNamespace) +JavaString::valueOf(name);;
    

    GDInstructionMetadata* instructionMetadata = new GDInstructionMetadata(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->conditionInstructionMetadataList, instructionMetadata));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return instructionMetadata;
}


    auto GDBehaviorMetadata::addAction(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon) -> GDInstructionMetadata*{

    std::string nameWithNamespace = JavaString::isEmpty(this->extensionNamespace)
                        ?
                                name
                                :

                            JavaString::valueOf(this->extensionNamespace) +JavaString::valueOf(name);;
    

    GDInstructionMetadata* instructionMetadata = new GDInstructionMetadata(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->actionInstructionMetadataList, instructionMetadata));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return instructionMetadata;
}


    auto GDBehaviorMetadata::addScopedCondition(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon) -> GDInstructionMetadata*{

    std::string nameWithNamespace = JavaString::valueOf((new StringBuilder())->append(this->getName())->append(GDPlatformExtension::getInstance()->NAMESPACE_SEP)->append(name));;
    

    GDInstructionMetadata* instructionMetadata = new GDInstructionMetadata(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);;
    
this->nameToConditionInstructionMetadataMap->put(nameWithNamespace, instructionMetadata);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return instructionMetadata;
}


    auto GDBehaviorMetadata::addScopedAction(std::string name, std::string fullname, std::string description, std::string sentence, std::string group, std::string icon, std::string smallicon) -> GDInstructionMetadata*{

    std::string nameWithNamespace = JavaString::valueOf((new StringBuilder())->append(this->getName())->append(GDPlatformExtension::getInstance()->NAMESPACE_SEP)->append(name));;
    

    GDInstructionMetadata* instructionMetadata = new GDInstructionMetadata(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);;
    
this->nameToActionInstructionMetadataMap->put(nameWithNamespace, instructionMetadata);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return instructionMetadata;
}


    auto GDBehaviorMetadata::addExpression(std::string name, std::string fullname, std::string description, std::string group, std::string smallicon) -> GDExpressionMetadata*{

    GDExpressionMetadata* expressionMetadata = new GDExpressionMetadata(this->parameterFactory->NUMBER, this->extensionNamespace, name, fullname, description, group, smallicon);;
    
this->nameToExpressionMetadataMap->put(name, expressionMetadata);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return expressionMetadata;
}


    auto GDBehaviorMetadata::addStrExpression(std::string name, std::string fullname, std::string description, std::string group, std::string smallicon) -> GDExpressionMetadata*{

    GDExpressionMetadata* expressionMetadata = new GDExpressionMetadata(this->parameterFactory->STRING, this->extensionNamespace, name, fullname, description, group, smallicon);;
    
this->nameToStrExpressionMetadataMap->put(name, expressionMetadata);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return expressionMetadata;
}


    auto GDBehaviorMetadata::addExpressionAndConditionAndAction(std::string type, std::string name, std::string fullname, std::string descriptionSubject, std::string sentenceName, std::string group, std::string icon) -> GDMultipleInstructionMetadata*{

    GDExpressionMetadata* expression = (type == this->parameterFactory->NUMBER)
                        ?
                                this->addExpression(name, fullname, JavaString::valueOf((new StringBuilder())->append(GDBehaviorMetadata::RETURN_)->append(descriptionSubject)->append(this->commonSeps->PERIOD)), group, icon)
                                :

                            this->addStrExpression(name, fullname, JavaString::valueOf((new StringBuilder())->append(GDBehaviorMetadata::RETURN_)->append(descriptionSubject)->append(this->commonSeps->PERIOD)), group, icon);;
    

    GDInstructionMetadata* conditionInstructionMetadata = this->addScopedCondition(name, fullname, JavaString::valueOf((new StringBuilder())->append(GDBehaviorMetadata::COMPARE_)->append(descriptionSubject)->append(this->commonSeps->PERIOD)), sentenceName, group, icon, icon);;
    

    GDInstructionMetadata* actionInstructionMetadata = this->addScopedAction(JavaString::valueOf("Set") +JavaString::valueOf(name), fullname, JavaString::valueOf((new StringBuilder())->append(GDBehaviorMetadata::COMPARE_)->append(descriptionSubject)->append(this->commonSeps->PERIOD)), sentenceName, group, icon, icon);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata);
}


    auto GDBehaviorMetadata::getName() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->behavior->type;
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_CPP
