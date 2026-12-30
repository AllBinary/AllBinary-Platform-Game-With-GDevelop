/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
// import org.allbinary.gdevelop.extensions.GDPlatformExtension
// import org.allbinary.gdevelop.project.GDProjectBehavior
// import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
// import org.allbinary.string.CommonSeps
// import org.allbinary.util.ABHashMap
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDBehaviorMetadata extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata";
    }
    @lazy static readonly RETURN_: string | null = "Return ";
    @lazy static readonly COMPARE_: string | null = "Compare ";
    commonSeps: CommonSeps | null = null;
    parameterFactory: GDParameterFactory | null = null;
    extensionNamespace: string | null = null;
    aname: string | null = null;
    fullname: string | null = null;
    defaultName: string | null = null;
    description: string | null = null;
    group: string | null = null;
    icon24x24: string | null = null;
    className: string | null = null;
    behavior: GDProjectBehavior | null = null;
    behaviorsSharedData: GDProjectBehaviorsSharedData | null = null;
    conditionInstructionMetadataList: BasicArrayList | null = null;
    actionInstructionMetadataList: BasicArrayList | null = null;
    nameToConditionInstructionMetadataMap: ABHashMap | null = null;
    nameToActionInstructionMetadataMap: ABHashMap | null = null;
    nameToExpressionMetadataMap: ABHashMap | null = null;
    nameToStrExpressionMetadataMap: ABHashMap | null = null;

    jfields_GDBehaviorMetadata(): void {
    this.commonSeps = CommonSeps.getInstance();
    this.parameterFactory = GDParameterFactory.getInstance();
    
    
    
    
    
    
    
    
    
    
    this.conditionInstructionMetadataList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.actionInstructionMetadataList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.nameToConditionInstructionMetadataMap = new ABHashMap().jinit_ABHashMap_0();
    this.nameToActionInstructionMetadataMap = new ABHashMap().jinit_ABHashMap_0();
    this.nameToExpressionMetadataMap = new ABHashMap().jinit_ABHashMap_0();
    this.nameToStrExpressionMetadataMap = new ABHashMap().jinit_ABHashMap_0();
    }
    

    jinit_GDBehaviorMetadata_10(extensionNamespace: string | null, name: string | null, fullname: string | null, defaultName: string | null, description: string | null, group: string | null, icon24x24: string | null, className: string | null, behavior: GDProjectBehavior | null, behaviorsSharedData: GDProjectBehaviorsSharedData | null): GDBehaviorMetadata {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDBehaviorMetadata();
        this.extensionNamespace = extensionNamespace;
        this.aname = name;
        this.fullname = fullname;
        this.defaultName = defaultName;
        this.description = description;
        this.group = group;
        this.icon24x24 = icon24x24;
        this.className = className;
        this.behavior = behavior;
        this.behaviorsSharedData = behaviorsSharedData;
        return this;
    }
    

    addCondition(name: string | null, fullname: string | null, description: string | null, sentence: string | null, group: string | null, icon: string | null, smallicon: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let nameWithNamespace: string | null = (JString.isEmpty0(this.extensionNamespace) ? name : jstr(this.extensionNamespace) + jstr(name)); if (JThrowable.pending !== null) return null;
        let instructionMetadata: GDInstructionMetadata | null = new GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); if (JThrowable.pending !== null) return null;
        this.conditionInstructionMetadataList!.add(instructionMetadata); if (JThrowable.pending !== null) return null;
        return instructionMetadata;
    }
    

    addAction(name: string | null, fullname: string | null, description: string | null, sentence: string | null, group: string | null, icon: string | null, smallicon: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let nameWithNamespace: string | null = (JString.isEmpty0(this.extensionNamespace) ? name : jstr(this.extensionNamespace) + jstr(name)); if (JThrowable.pending !== null) return null;
        let instructionMetadata: GDInstructionMetadata | null = new GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); if (JThrowable.pending !== null) return null;
        this.actionInstructionMetadataList!.add(instructionMetadata); if (JThrowable.pending !== null) return null;
        return instructionMetadata;
    }
    

    addScopedCondition(name: string | null, fullname: string | null, description: string | null, sentence: string | null, group: string | null, icon: string | null, smallicon: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let nameWithNamespace: string | null = JObject.jtoString(jnp(jnp(new JStringBuilder().jinit_JStringBuilder_0()!.append1(this.getName())).append(jnp<GDPlatformExtension | null>(GDPlatformExtension.getInstance()).NAMESPACE_SEP)).append(name)); if (JThrowable.pending !== null) return null;
        let instructionMetadata: GDInstructionMetadata | null = new GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); if (JThrowable.pending !== null) return null;
        this.nameToConditionInstructionMetadataMap!.put(nameWithNamespace, instructionMetadata); if (JThrowable.pending !== null) return null;
        return instructionMetadata;
    }
    

    addScopedAction(name: string | null, fullname: string | null, description: string | null, sentence: string | null, group: string | null, icon: string | null, smallicon: string | null): GDInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let nameWithNamespace: string | null = JObject.jtoString(jnp(jnp(new JStringBuilder().jinit_JStringBuilder_0()!.append1(this.getName())).append(jnp<GDPlatformExtension | null>(GDPlatformExtension.getInstance()).NAMESPACE_SEP)).append(name)); if (JThrowable.pending !== null) return null;
        let instructionMetadata: GDInstructionMetadata | null = new GDInstructionMetadata().jinit_GDInstructionMetadata_8(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon); if (JThrowable.pending !== null) return null;
        this.nameToActionInstructionMetadataMap!.put(nameWithNamespace, instructionMetadata); if (JThrowable.pending !== null) return null;
        return instructionMetadata;
    }
    

    addExpression(name: string | null, fullname: string | null, description: string | null, group: string | null, smallicon: string | null): GDExpressionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let expressionMetadata: GDExpressionMetadata | null = new GDExpressionMetadata().jinit_GDExpressionMetadata_7(this.parameterFactory!.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon); if (JThrowable.pending !== null) return null;
        this.nameToExpressionMetadataMap!.put(name, expressionMetadata); if (JThrowable.pending !== null) return null;
        return expressionMetadata;
    }
    

    addStrExpression(name: string | null, fullname: string | null, description: string | null, group: string | null, smallicon: string | null): GDExpressionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let expressionMetadata: GDExpressionMetadata | null = new GDExpressionMetadata().jinit_GDExpressionMetadata_7(this.parameterFactory!.STRING, this.extensionNamespace, name, fullname, description, group, smallicon); if (JThrowable.pending !== null) return null;
        this.nameToStrExpressionMetadataMap!.put(name, expressionMetadata); if (JThrowable.pending !== null) return null;
        return expressionMetadata;
    }
    

    addExpressionAndConditionAndAction(type: string | null, name: string | null, fullname: string | null, descriptionSubject: string | null, sentenceName: string | null, group: string | null, icon: string | null): GDMultipleInstructionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let expression: GDExpressionMetadata | null = ((type == this.parameterFactory!.NUMBER) ? this.addExpression(name, fullname, JObject.jtoString(jnp(jnp(new JStringBuilder().jinit_JStringBuilder_0()!.append1(GDBehaviorMetadata.RETURN_)).append(descriptionSubject)).append(this.commonSeps!.PERIOD)), group, icon) : this.addStrExpression(name, fullname, JObject.jtoString(jnp(jnp(new JStringBuilder().jinit_JStringBuilder_0()!.append1(GDBehaviorMetadata.RETURN_)).append(descriptionSubject)).append(this.commonSeps!.PERIOD)), group, icon)); if (JThrowable.pending !== null) return null;
        let conditionInstructionMetadata: GDInstructionMetadata | null = this.addScopedCondition(name, fullname, JObject.jtoString(jnp(jnp(new JStringBuilder().jinit_JStringBuilder_0()!.append1(GDBehaviorMetadata.COMPARE_)).append(descriptionSubject)).append(this.commonSeps!.PERIOD)), sentenceName, group, icon, icon); if (JThrowable.pending !== null) return null;
        let actionInstructionMetadata: GDInstructionMetadata | null = this.addScopedAction(jstr("Set") + jstr(name), fullname, JObject.jtoString(jnp(jnp(new JStringBuilder().jinit_JStringBuilder_0()!.append1(GDBehaviorMetadata.COMPARE_)).append(descriptionSubject)).append(this.commonSeps!.PERIOD)), sentenceName, group, icon, icon); if (JThrowable.pending !== null) return null;
        return new GDMultipleInstructionMetadata().jinit_GDMultipleInstructionMetadata_3(expression, conditionInstructionMetadata, actionInstructionMetadata);
    }
    

    getName(): string | null {
        return this.behavior!.type;
    }
}

