/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDInstructionMetadata : JObjectBase
{
    GDParameterFactory@ parameterFactory_GDInstructionMetadata;
    CommonSeps@ commonSeps_GDInstructionMetadata;
    StringUtil@ stringUtil_GDInstructionMetadata;
    string name;
    string fullname;
    string description;
    string sentence;
    string group;
    string icon;
    string smallIcon;
    string extensionNamespace;
    string helpPath;
    bool canHaveSubInstructions;
    bool isPrivate;
    bool objectInstruction;
    bool behaviorInstruction;
    GDExtraInformation@ codeExtraInformation;
    BasicArrayList@ parameterList;
    bool hidden;
    int usageComplexity;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionMetadata()
    {
    @this.parameterFactory_GDInstructionMetadata = GDParameterFactory::getInstance();
    @this.commonSeps_GDInstructionMetadata = CommonSeps::getInstance();
    @this.stringUtil_GDInstructionMetadata = StringUtil::getInstance();
    
    
    
    
    
    
    
    
    
    
    
    
    
    @this.codeExtraInformation = GDExtraInformation().jinit_GDExtraInformation();
    @this.parameterList = BasicArrayListD().jinit_BasicArrayListD();
    
    this.usageComplexity = 5;
    }
    

    GDInstructionMetadata@ jinit_GDInstructionMetadata(string extensionNamespace, string name, string fullname, string description, string sentence, string group, string icon, string smallIcon)
    {
        this.jfields_GDInstructionMetadata();
        this.extensionNamespace = extensionNamespace;
        this.name = name;
        this.fullname = fullname;
        this.description = description;
        this.sentence = sentence;
        this.group = group;
        this.icon = icon;
        this.smallIcon = smallIcon;
        this.helpPath = this.stringUtil_GDInstructionMetadata.EMPTY_STRING;
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
        return this;
    }
    

    GDInstructionMetadata@ addParameter(string type, string description, string optionalObjectType, bool parameterIsOptional)
    {
        string supplementaryInformation = ((this.parameterFactory_GDInstructionMetadata.isObject(type) || this.parameterFactory_GDInstructionMetadata.isBehavior(type)) ? ((optionalObjectType.isEmpty() ? this.stringUtil_GDInstructionMetadata.EMPTY_STRING : this.extensionNamespace + optionalObjectType)) : optionalObjectType);
        GDParameterMetadata@ parameterMetadata = GDParameterMetadata().jinit_GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }
    

    GDInstructionMetadata@ addCodeOnlyParameter(string type, string supplementaryInformation)
    {
        GDParameterMetadata@ parameterMetadata = GDParameterMetadata().jinit_GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil_GDInstructionMetadata.EMPTY_STRING, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }
    

    GDInstructionMetadata@ useStandardRelationalOperatorParameters(string type)
    {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory_GDInstructionMetadata.RELATIONAL_OPERATOR, "Sign of the test", StringUtil::getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory_GDInstructionMetadata.NUMBER ? this.parameterFactory_GDInstructionMetadata.EXPRESSION : type), "Value to compare", StringUtil::getInstance().NULL_STRING, false);
        int operatorParamIndex = this.parameterList.size() - 2;
        int valueParamIndex = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            StringBuilder@ stringBuilder = StringBuilder().jinit_StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(GDInstructionMetadata::_OF_PARAM0_);
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.SPACE);
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        } else {
            StringBuilder@ stringBuilder = StringBuilder().jinit_StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.SPACE);
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.SPACE);
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        }
        return this;
    }
    

    GDInstructionMetadata@ setParameterLongDescription(string longDescription)
    {
        if (this.parameterList.size() > 0) {
            GDParameterMetadata@ gdParameterMetadata = cast<GDParameterMetadata>(this.parameterList.get(this.parameterList.size() - 1));
            gdParameterMetadata.setLongDescription(longDescription);
        }
        return this;
    }
    

    GDInstructionMetadata@ setDefaultValue(string defaultValue)
    {
        if (this.parameterList.size() > 0) {
            GDParameterMetadata@ gdParameterMetadata = cast<GDParameterMetadata>(this.parameterList.get(this.parameterList.size() - 1));
            gdParameterMetadata.setDefaultValue(defaultValue);
        }
        return this;
    }
    

    GDInstructionMetadata@ setHidden()
    {
        this.hidden = true;
        return this;
    }
    

    GDInstructionMetadata@ useStandardOperatorParameters(string type)
    {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory_GDInstructionMetadata.OPERATOR, "Modification's sign", StringUtil::getInstance().NULL_STRING, false);
        this.addParameter((type == this.parameterFactory_GDInstructionMetadata.NUMBER ? this.parameterFactory_GDInstructionMetadata.EXPRESSION : type), "Value", StringUtil::getInstance().NULL_STRING, false);
        int operatorParamIndex = this.parameterList.size() - 2;
        int valueParamIndex = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            StringBuilder@ stringBuilder = StringBuilder().jinit_StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(" of _PARAM0_: ");
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.SPACE);
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        } else {
            StringBuilder@ stringBuilder = StringBuilder().jinit_StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(": ");
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.SPACE);
            stringBuilder.append(GDInstructionMetadata::_PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps_GDInstructionMetadata.UNDERSCORE);
            this.sentence = stringBuilder.toString();
        }
        return this;
    }
    

    GDInstructionMetadata@ markAsSimple()
    {
        this.usageComplexity = 2;
        return this;
    }
    

    GDInstructionMetadata@ markAsAdvanced()
    {
        this.usageComplexity = 7;
        return this;
    }
    

    GDInstructionMetadata@ markAsComplex()
    {
        this.usageComplexity = 9;
        return this;
    }
}

namespace GDInstructionMetadata
{
    const string _PARAM = "_PARAM";
    const string _OF_PARAM0_ = " of _PARAM0_ ";
}

