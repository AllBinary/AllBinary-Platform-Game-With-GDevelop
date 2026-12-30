/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

@global export class GDExpression extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.GDExpression";
    }
    plainString: string | null = null;

    jfields_GDExpression(): void {
    
    }
    

    jinit_GDExpression_1(plainString: string | null): GDExpression {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDExpression();
        this.plainString = plainString;
        return this;
    }
    

    toString(): string | null {
        return this.plainString;
    }
}

