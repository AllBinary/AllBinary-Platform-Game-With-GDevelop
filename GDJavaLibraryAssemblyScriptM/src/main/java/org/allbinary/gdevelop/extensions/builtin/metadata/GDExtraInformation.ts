/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
// import org.allbinary.logic.string.StringUtil

@global export class GDExtraInformation extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation";
    }
    type: string | null = null;

    jfields_GDExtraInformation(): void {
    this.type = jnp(StringUtil.getInstance()).NULL_STRING;
    }

    jinit_GDExtraInformation_0(): GDExtraInformation {
        super.jinit_JObject_0();
        this.jfields_GDExtraInformation();
        return this;
    }
    

    setManipulatedType(type: string | null): void {
        if (JThrowable.pending !== null) return;
        this.type = type;
    }
}

