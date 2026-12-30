/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDExpressionMetadata extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata";
    }
    stringUtil: StringUtil | null = null;
    parameterFactory: GDParameterFactory | null = null;
    returnType: string | null = null;
    fullname: string | null = null;
    description: string | null = null;
    group: string | null = null;
    smallIconFilename: string | null = null;
    extensionNamespace: string | null = null;
    isPrivate: bool = false;
    parameterMetadataList: BasicArrayList | null = null;
    shown: bool = false;
    helpPath: string | null = null;

    jfields_GDExpressionMetadata(): void {
    this.stringUtil = StringUtil.getInstance();
    this.parameterFactory = GDParameterFactory.getInstance();
    
    
    
    
    
    
    
    this.parameterMetadataList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    this.helpPath = jnp(StringUtil.getInstance()).EMPTY_STRING;
    }
    

    jinit_GDExpressionMetadata_7(returnType: string | null, extensionNamespace: string | null, name: string | null, fullname: string | null, description: string | null, group: string | null, smallicon: string | null): GDExpressionMetadata {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDExpressionMetadata();
        this.returnType = returnType;
        this.extensionNamespace = extensionNamespace;
        this.fullname = fullname;
        this.description = description;
        this.group = group;
        this.shown = true;
        this.smallIconFilename = smallicon;
        this.isPrivate = false;
        return this;
    }
    

    addParameter(type: string | null, description: string | null, optionalObjectType: string | null, parameterIsOptional: bool): GDExpressionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let supplementaryInformation: string | null = ((this.parameterFactory!.isObject(type) || this.parameterFactory!.isBehavior(type)) ? ((JString.isEmpty0(optionalObjectType) ? this.stringUtil!.EMPTY_STRING : jstr(this.extensionNamespace) + jstr(optionalObjectType))) : optionalObjectType); if (JThrowable.pending !== null) return null;
        let parameterMetadata: GDParameterMetadata | null = new GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, parameterIsOptional, description, false); if (JThrowable.pending !== null) return null;
        this.parameterMetadataList!.add(parameterMetadata); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    addCodeOnlyParameter(type: string | null, supplementaryInformation: string | null): GDExpressionMetadata | null {
        if (JThrowable.pending !== null) return null;
        let parameterMetadata: GDParameterMetadata | null = new GDParameterMetadata().jinit_GDParameterMetadata_5(type, supplementaryInformation, false, this.stringUtil!.EMPTY_STRING, true); if (JThrowable.pending !== null) return null;
        this.parameterMetadataList!.add(parameterMetadata); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    setHidden(): GDExpressionMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.shown = false;
        return this;
    }
}

