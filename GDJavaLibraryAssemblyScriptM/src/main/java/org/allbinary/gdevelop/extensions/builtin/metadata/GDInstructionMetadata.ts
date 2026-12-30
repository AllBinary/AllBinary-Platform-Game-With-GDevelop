/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDInstructionMetadata extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata";
    }
    @lazy static readonly _PARAM: string | null = "_PARAM";
    @lazy static readonly _OF_PARAM0_: string | null = " of _PARAM0_ ";
    parameterFactory: GDParameterFactory | null = null;
    commonSeps: CommonSeps | null = null;
    stringUtil: StringUtil | null = null;
    name: string | null = null;
    fullname: string | null = null;
    description: string | null = null;
    sentence: string | null = null;
    group: string | null = null;
    icon: string | null = null;
    smallIcon: string | null = null;
    extensionNamespace: string | null = null;
    helpPath: string | null = null;
    canHaveSubInstructions: bool = false;
    isPrivate: bool = false;
    objectInstruction: bool = false;
    behaviorInstruction: bool = false;
    codeExtraInformation: GDExtraInformation | null = null;
    parameterList: BasicArrayList | null = null;
    hidden: bool = false;
    usageComplexity: i32 = 0;

    jfields_GDInstructionMetadata(): void {
    this.parameterFactory = GDParameterFactory.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.stringUtil = StringUtil.getInstance();
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.codeExtraInformation = new GDExtraInformation().jinit_GDExtraInformation_0();
    this.parameterList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    this.usageComplexity = 5;
    }
    

    jinit_GDInstructionMetadata_8(extensionNamespace: string | null, name: string | null, fullname: string | null, description: string | null, sentence: string | null, group: string | null, icon: string | null, smallIcon: string | null): GDInstructionMetadata {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDInstructionMetadata();
        this.extensionNamespace = extensionNamespace;
        this.name = name;
        this.fullname = fullname;
        this.description = description;
        this.sentence = sentence;
        this.group = group;
        this.icon = icon;
        this.smallIcon = smallIcon;
        this.helpPath = this.stringUtil!.EMPTY_STRING;
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
        return this;
    }
    

    addParameter(type: string | null, description: string | null, optionalObjectType: string | null, parameterIsOptional: bool): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let supplementaryInformation: string | null = ((this.parameterFactory!.isObject(type) || this.parameterFactory!.isBehavior(type)) ? ((JString.isEmpty0(optionalObjectType) ? this.stringUtil!.EMPTY_STRING : jstr(this.extensionNamespace) + jstr(optionalObjectType))) : optionalObjectType); if (JThrowable.pending !== null) return null;
        let parameterMetadata: GDParameterMetadata | null = new GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, parameterIsOptional, description, false); if (JThrowable.pending !== null) return null;
        this.parameterList!.add(parameterMetadata); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    addCodeOnlyParameter(type: string | null, supplementaryInformation: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let parameterMetadata: GDParameterMetadata | null = new GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, false, this.stringUtil!.EMPTY_STRING, false); if (JThrowable.pending !== null) return null;
        this.parameterList!.add(parameterMetadata); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    useStandardRelationalOperatorParameters(type: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.codeExtraInformation!.setManipulatedType(type); if (JThrowable.pending !== null) return null;
        this.addParameter(this.parameterFactory!.RELATIONAL_OPERATOR, "Sign of the test", jnp(StringUtil.getInstance()).NULL_STRING, false); if (JThrowable.pending !== null) return null;
        this.addParameter((type == this.parameterFactory!.NUMBER ? this.parameterFactory!.EXPRESSION : type), "Value to compare", jnp(StringUtil.getInstance()).NULL_STRING, false); if (JThrowable.pending !== null) return null;
        let operatorParamIndex: i32 = this.parameterList!.size() - 2; if (JThrowable.pending !== null) return null;
        let valueParamIndex: i32 = this.parameterList!.size() - 1; if (JThrowable.pending !== null) return null;
        if (this.objectInstruction || this.behaviorInstruction) {
            let stringBuilder: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.sentence); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._OF_PARAM0_); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(operatorParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.SPACE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(valueParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            { const jt = JObject.jtoString(stringBuilder); if (JThrowable.pending !== null) return null; this.sentence = jt; }; if (JThrowable.pending !== null) return null;
        } else {
            let stringBuilder: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.sentence); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.SPACE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(operatorParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.SPACE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(valueParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            { const jt = JObject.jtoString(stringBuilder); if (JThrowable.pending !== null) return null; this.sentence = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this;
    }
    

    setParameterLongDescription(longDescription: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        if (this.parameterList!.size() > 0) { if (JThrowable.pending !== null) return null;
            let gdParameterMetadata: GDParameterMetadata | null = changetype<GDParameterMetadata | null>(this.parameterList!.get(this.parameterList!.size() - 1)); if (JThrowable.pending !== null) return null;
            gdParameterMetadata!.setLongDescription(longDescription); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this;
    }
    

    setDefaultValue(defaultValue: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        if (this.parameterList!.size() > 0) { if (JThrowable.pending !== null) return null;
            let gdParameterMetadata: GDParameterMetadata | null = changetype<GDParameterMetadata | null>(this.parameterList!.get(this.parameterList!.size() - 1)); if (JThrowable.pending !== null) return null;
            gdParameterMetadata!.setDefaultValue(defaultValue); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this;
    }
    

    setHidden(): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.hidden = true;
        return this;
    }
    

    useStandardOperatorParameters(type: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.codeExtraInformation!.setManipulatedType(type); if (JThrowable.pending !== null) return null;
        this.addParameter(this.parameterFactory!.OPERATOR, "Modification's sign", jnp(StringUtil.getInstance()).NULL_STRING, false); if (JThrowable.pending !== null) return null;
        this.addParameter((type == this.parameterFactory!.NUMBER ? this.parameterFactory!.EXPRESSION : type), "Value", jnp(StringUtil.getInstance()).NULL_STRING, false); if (JThrowable.pending !== null) return null;
        let operatorParamIndex: i32 = this.parameterList!.size() - 2; if (JThrowable.pending !== null) return null;
        let valueParamIndex: i32 = this.parameterList!.size() - 1; if (JThrowable.pending !== null) return null;
        if (this.objectInstruction || this.behaviorInstruction) {
            let stringBuilder: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1("Change "); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.sentence); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(" of _PARAM0_: "); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(operatorParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.SPACE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(valueParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            { const jt = JObject.jtoString(stringBuilder); if (JThrowable.pending !== null) return null; this.sentence = jt; }; if (JThrowable.pending !== null) return null;
        } else {
            let stringBuilder: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1("Change "); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.sentence); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(": "); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(operatorParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.SPACE); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(GDInstructionMetadata._PARAM); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(valueParamIndex); if (JThrowable.pending !== null) return null;
            stringBuilder!.append1(this.commonSeps!.UNDERSCORE); if (JThrowable.pending !== null) return null;
            { const jt = JObject.jtoString(stringBuilder); if (JThrowable.pending !== null) return null; this.sentence = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this;
    }
    

    markAsSimple(): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.usageComplexity = 2;
        return this;
    }
    

    markAsAdvanced(): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.usageComplexity = 7;
        return this;
    }
    

    markAsComplex(): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.usageComplexity = 9;
        return this;
    }
}

