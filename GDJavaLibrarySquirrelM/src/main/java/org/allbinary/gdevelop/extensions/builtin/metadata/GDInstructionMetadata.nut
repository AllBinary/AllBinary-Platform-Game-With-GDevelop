/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

class GDInstructionMetadata extends ::JObject {
    static jclassname = "GDInstructionMetadata";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.metadata";
    static jinterfaces = " ";
    parameterFactory = null;
    commonSeps = null;
    stringUtil = null;
    name = null;
    fullname = null;
    description = null;
    sentence = null;
    group = null;
    icon = null;
    smallIcon = null;
    extensionNamespace = null;
    helpPath = null;
    canHaveSubInstructions = false;
    isPrivate = false;
    objectInstruction = false;
    behaviorInstruction = false;
    codeExtraInformation = null;
    parameterList = null;
    hidden = false;
    usageComplexity = 0;

    function initFields_GDInstructionMetadata() {
        this.parameterFactory = ::GDParameterFactory.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.codeExtraInformation = ::GDExtraInformation().jinit_GDExtraInformation_0();
        this.parameterList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        this.usageComplexity = 5;
    }
    function staticGet__PARAM() {
        if (!("GDInstructionMetadata._PARAM" in ::jstatic)) {
            ::jstatic["GDInstructionMetadata._PARAM"] <- null;
            ::jstatic["GDInstructionMetadata._PARAM"] <- "_PARAM";
        }
        return ::jstatic["GDInstructionMetadata._PARAM"];
    }
    function staticSet__PARAM(value) {
        ::jstatic["GDInstructionMetadata._PARAM"] <- value;
        return value;
    };
    function staticGet__OF_PARAM0_() {
        if (!("GDInstructionMetadata._OF_PARAM0_" in ::jstatic)) {
            ::jstatic["GDInstructionMetadata._OF_PARAM0_"] <- null;
            ::jstatic["GDInstructionMetadata._OF_PARAM0_"] <- " of _PARAM0_ ";
        }
        return ::jstatic["GDInstructionMetadata._OF_PARAM0_"];
    }
    function staticSet__OF_PARAM0_(value) {
        ::jstatic["GDInstructionMetadata._OF_PARAM0_"] <- value;
        return value;
    };
    

    function jinit_GDInstructionMetadata_8(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon) {
        base.jinit_JObject_0();
        this.initFields_GDInstructionMetadata();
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
        return this;
    }
    

    function addParameter_4(type, description, optionalObjectType, parameterIsOptional) {
        local supplementaryInformation = (((this.parameterFactory.isObject_1(type) || this.parameterFactory.isBehavior_1(type))) ? ((optionalObjectType.isEmpty_0() ? this.stringUtil.EMPTY_STRING : (this.extensionNamespace + optionalObjectType))) : optionalObjectType);
        local parameterMetadata = ::GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, parameterIsOptional, description, false);
        this.parameterList.add_1(parameterMetadata);
        return this;
    }
    

    function addCodeOnlyParameter_2(type, supplementaryInformation) {
        local parameterMetadata = ::GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, false, this.stringUtil.EMPTY_STRING, false);
        this.parameterList.add_1(parameterMetadata);
        return this;
    }
    

    function useStandardRelationalOperatorParameters_1(type) {
        this.codeExtraInformation.setManipulatedType_1(type);
        this.addParameter_4(this.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", ::StringUtil.getInstance_0().NULL_STRING, false);
        this.addParameter_4(((type == this.parameterFactory.NUMBER) ? this.parameterFactory.EXPRESSION : type), "Value to compare", ::StringUtil.getInstance_0().NULL_STRING, false);
        local operatorParamIndex = jint(this.parameterList.size_0() - 2);
        local valueParamIndex = jint(this.parameterList.size_0() - 1);
        if ((this.objectInstruction || this.behaviorInstruction)) {
            local stringBuilder = ::StringBuilder().jinit_StringBuilder_0();
            stringBuilder.append_1(this.sentence);
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__OF_PARAM0_());
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(operatorParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            stringBuilder.append_1(this.commonSeps.SPACE);
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(valueParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString_0();
        } else {
            local stringBuilder = ::StringBuilder().jinit_StringBuilder_0();
            stringBuilder.append_1(this.sentence);
            stringBuilder.append_1(this.commonSeps.SPACE);
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(operatorParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            stringBuilder.append_1(this.commonSeps.SPACE);
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(valueParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString_0();
        }
        return this;
    }
    

    function setParameterLongDescription_1(longDescription) {
        if ((this.parameterList.size_0() > 0)) {
            local gdParameterMetadata = this.parameterList.get_1(jint(this.parameterList.size_0() - 1));
            gdParameterMetadata.setLongDescription_1(longDescription);
        }
        return this;
    }
    

    function setDefaultValue_1(defaultValue) {
        if ((this.parameterList.size_0() > 0)) {
            local gdParameterMetadata = this.parameterList.get_1(jint(this.parameterList.size_0() - 1));
            gdParameterMetadata.setDefaultValue_1(defaultValue);
        }
        return this;
    }
    

    function setHidden_0() {
        this.hidden = true;
        return this;
    }
    

    function useStandardOperatorParameters_1(type) {
        this.codeExtraInformation.setManipulatedType_1(type);
        this.addParameter_4(this.parameterFactory.OPERATOR, "Modification's sign", ::StringUtil.getInstance_0().NULL_STRING, false);
        this.addParameter_4(((type == this.parameterFactory.NUMBER) ? this.parameterFactory.EXPRESSION : type), "Value", ::StringUtil.getInstance_0().NULL_STRING, false);
        local operatorParamIndex = jint(this.parameterList.size_0() - 2);
        local valueParamIndex = jint(this.parameterList.size_0() - 1);
        if ((this.objectInstruction || this.behaviorInstruction)) {
            local stringBuilder = ::StringBuilder().jinit_StringBuilder_0();
            stringBuilder.append_1("Change ");
            stringBuilder.append_1(this.sentence);
            stringBuilder.append_1(" of _PARAM0_: ");
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(operatorParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            stringBuilder.append_1(this.commonSeps.SPACE);
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(valueParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString_0();
        } else {
            local stringBuilder = ::StringBuilder().jinit_StringBuilder_0();
            stringBuilder.append_1("Change ");
            stringBuilder.append_1(this.sentence);
            stringBuilder.append_1(": ");
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(operatorParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            stringBuilder.append_1(this.commonSeps.SPACE);
            stringBuilder.append_1(::GDInstructionMetadata.staticGet__PARAM());
            stringBuilder.append_1(valueParamIndex);
            stringBuilder.append_1(this.commonSeps.UNDERSCORE);
            this.sentence = stringBuilder.toString_0();
        }
        return this;
    }
    

    function markAsSimple_0() {
        this.usageComplexity = 2;
        return this;
    }
    

    function markAsAdvanced_0() {
        this.usageComplexity = 7;
        return this;
    }
    

    function markAsComplex_0() {
        this.usageComplexity = 9;
        return this;
    }
}


