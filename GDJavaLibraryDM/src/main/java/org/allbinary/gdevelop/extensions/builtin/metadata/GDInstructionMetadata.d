/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata;

import jall;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDExtraInformation;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata;

class GDInstructionMetadata : JObjectBase
{
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDParameterFactory = org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory.GDParameterFactory;
    alias GDExtraInformation = org_allbinary_gdevelop_extensions_builtin_metadata_GDExtraInformation.GDExtraInformation;
    alias GDParameterMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata.GDParameterMetadata;
    private GDParameterFactory parameterFactory;
    private CommonSeps commonSeps;
    private StringUtil stringUtil;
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
    GDExtraInformation codeExtraInformation;
    BasicArrayList parameterList;
    bool hidden;
    int usageComplexity = 5;
    enum string _PARAM = "_PARAM";
    enum string _OF_PARAM0_ = " of _PARAM0_ ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstructionMetadata()
{
    this.parameterFactory = GDParameterFactory.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.codeExtraInformation = new GDExtraInformation();
    this.parameterList = new BasicArrayListD();
}
    

    this(string extensionNamespace, string name, string fullname, string description, string sentence, string group, string icon, string smallIcon)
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
        this.helpPath = this.stringUtil.EMPTY_STRING;
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
    }
    

    GDInstructionMetadata addParameter(string type, string description, string optionalObjectType, bool parameterIsOptional)
    {
        string supplementaryInformation = ((this.parameterFactory.isObject(type) || this.parameterFactory.isBehavior(type)) ? ((jstring_isEmpty(optionalObjectType) ? this.stringUtil.EMPTY_STRING : this.extensionNamespace ~ optionalObjectType)) : optionalObjectType);
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }
    

    GDInstructionMetadata addCodeOnlyParameter(string type, string supplementaryInformation)
    {
        GDParameterMetadata parameterMetadata = new GDParameterMetadata(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false);
        this.parameterList.add(parameterMetadata);
        return this;
    }
    

    GDInstructionMetadata useStandardRelationalOperatorParameters(string type)
    {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type is this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value to compare", StringUtil.getInstance().NULL_STRING, false);
        int operatorParamIndex = this.parameterList.size() - 2;
        int valueParamIndex = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            StringBuilder stringBuilder = new StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(GDInstructionMetadata._OF_PARAM0_);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = jstr(stringBuilder);
        } else {
            StringBuilder stringBuilder = new StringBuilder();
            stringBuilder.append(this.sentence);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = jstr(stringBuilder);
        }
        return this;
    }
    

    GDInstructionMetadata setParameterLongDescription(string longDescription)
    {
        if (this.parameterList.size() > 0) {
            GDParameterMetadata gdParameterMetadata = jcast!(GDParameterMetadata)(this.parameterList.get(this.parameterList.size() - 1));
            gdParameterMetadata.setLongDescription(longDescription);
        }
        return this;
    }
    

    GDInstructionMetadata setDefaultValue(string defaultValue)
    {
        if (this.parameterList.size() > 0) {
            GDParameterMetadata gdParameterMetadata = jcast!(GDParameterMetadata)(this.parameterList.get(this.parameterList.size() - 1));
            gdParameterMetadata.setDefaultValue(defaultValue);
        }
        return this;
    }
    

    GDInstructionMetadata setHidden()
    {
        this.hidden = true;
        return this;
    }
    

    GDInstructionMetadata useStandardOperatorParameters(string type)
    {
        this.codeExtraInformation.setManipulatedType(type);
        this.addParameter(this.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false);
        this.addParameter((type is this.parameterFactory.NUMBER ? this.parameterFactory.EXPRESSION : type), "Value", StringUtil.getInstance().NULL_STRING, false);
        int operatorParamIndex = this.parameterList.size() - 2;
        int valueParamIndex = this.parameterList.size() - 1;
        if (this.objectInstruction || this.behaviorInstruction) {
            StringBuilder stringBuilder = new StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(" of _PARAM0_: ");
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = jstr(stringBuilder);
        } else {
            StringBuilder stringBuilder = new StringBuilder();
            stringBuilder.append("Change ");
            stringBuilder.append(this.sentence);
            stringBuilder.append(": ");
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(operatorParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            stringBuilder.append(this.commonSeps.SPACE);
            stringBuilder.append(GDInstructionMetadata._PARAM);
            stringBuilder.append(valueParamIndex);
            stringBuilder.append(this.commonSeps.UNDERSCORE);
            this.sentence = jstr(stringBuilder);
        }
        return this;
    }
    

    GDInstructionMetadata markAsSimple()
    {
        this.usageComplexity = 2;
        return this;
    }
    

    GDInstructionMetadata markAsAdvanced()
    {
        this.usageComplexity = 7;
        return this;
    }
    

    GDInstructionMetadata markAsComplex()
    {
        this.usageComplexity = 9;
        return this;
    }
}

