/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions
// import org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata
// import org.allbinary.gdevelop.project.GDProjectBehavior
// import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
// import org.allbinary.logic.string.StringUtil

@global export class GDPlatformExtension extends GDBehaviorMetadata {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.GDPlatformExtension";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDPlatformExtension.jclinitDone) return;
        const jsaved = JThrowable.take(); GDPlatformExtension.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDPlatformExtension.jclinitDone = true;
        GDPlatformExtension.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDPlatformExtension | null = null;
    static get instance(): GDPlatformExtension | null {
        GDPlatformExtension.jclinit();
        return GDPlatformExtension.jv_instance;
    }
    static set instance(value: GDPlatformExtension | null) {
        GDPlatformExtension.jclinit();
        GDPlatformExtension.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDPlatformExtension.jv_instance = new GDPlatformExtension().jinit_GDPlatformExtension_0();
    }
    NAMESPACE_SEP: string | null = null;

    jfields_GDPlatformExtension(): void {
    this.NAMESPACE_SEP = "::";
    }
    

    static getInstance(): GDPlatformExtension | null {
        return GDPlatformExtension.instance;
    }
    

    jinit_GDPlatformExtension_0(): GDPlatformExtension {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDBehaviorMetadata_10(jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, jnp(StringUtil.getInstance()).EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA);
        this.jfields_GDPlatformExtension(); if (JThrowable.pending !== null) return this;
        return this;
    }
}

