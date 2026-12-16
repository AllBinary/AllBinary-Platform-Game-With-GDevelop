/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDTypeFactory : JObjectBase
{
    string STRING;
    string NUMBER;
    string BOOLEAN;
    string STRUCTURE;
    string ARRAY;

    // Java field initializers run after the super constructor
    void jfields_GDTypeFactory()
    {
    this.STRING = "String";
    this.NUMBER = "Number";
    this.BOOLEAN = "Boolean";
    this.STRUCTURE = "Structure";
    this.ARRAY = "Array";
    }

    GDTypeFactory@ jinit_GDTypeFactory()
    {
        this.jfields_GDTypeFactory();
        return this;
    }
    

    string get(string type)
    {
        if (String::compareTo(this.STRING, type) == 0) {
            return this.STRING;
        } else if (String::compareTo(this.NUMBER, type) == 0) {
            return this.NUMBER;
        } else if (String::compareTo(this.BOOLEAN, type) == 0) {
            return this.BOOLEAN;
        } else if (String::compareTo(this.STRUCTURE, type) == 0) {
            return this.STRUCTURE;
        } else if (String::compareTo(this.ARRAY, type) == 0) {
            return this.ARRAY;
        }
        return StringUtil::getInstance().NULL_STRING;
    }
    

    bool isPrimitive(string type)
    {
        if (this.STRING == type) {
            return true;
        } else if (this.NUMBER == type) {
            return true;
        } else if (this.BOOLEAN == type) {
            return true;
        }
        return false;
    }
}

namespace GDTypeFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDTypeFactory().jinit_GDTypeFactory();
    }

    GDTypeFactory@ jcell_instance;
    GDTypeFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDTypeFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDTypeFactory@ getInstance()
    {
        return GDTypeFactory::instance;
    }
}

