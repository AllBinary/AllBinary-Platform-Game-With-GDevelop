/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
// import org.allbinary.logic.string.StringUtil

@global export class GDParameterMetadata extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata";
    }
    type: string | null = null;
    supplementaryInformation: string | null = null;
    optional: bool = false;
    description: string | null = null;
    codeOnly: bool = false;
    longDescription: string | null = null;
    defaultValue: string | null = null;
    name: string | null = null;

    jfields_GDParameterMetadata(): void {
    
    
    
    
    
    this.longDescription = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.defaultValue = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.name = jnp(StringUtil.getInstance()).EMPTY_STRING;
    }
    

    jinit_GDParameterMetadata_5(type: string | null, supplementaryInformation: string | null, optional: bool, description: string | null, codeOnly: bool): GDParameterMetadata {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDParameterMetadata();
        this.type = type;
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
        return this;
    }
    

    setLongDescription(longDescription: string | null): GDParameterMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.longDescription = longDescription;
        return this;
    }
    

    setDefaultValue(defaultValue: string | null): GDParameterMetadata | null {
        if (JThrowable.pending !== null) return null;
        this.defaultValue = defaultValue;
        return this;
    }
}

