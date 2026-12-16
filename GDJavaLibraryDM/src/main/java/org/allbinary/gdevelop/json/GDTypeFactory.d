/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDTypeFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GDTypeFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string STRING = "String";
    string NUMBER = "Number";
    string BOOLEAN = "Boolean";
    string STRUCTURE = "Structure";
    string ARRAY = "Array";
    private static __gshared GDTypeFactory jcell_instance;
    private static ref GDTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDTypeFactory();
}
    

    static GDTypeFactory getInstance()
    {
        return GDTypeFactory.instance;
    }
    

    string get(string type)
    {
        if (jstring_compareTo(this.STRING, type) == 0) {
            return this.STRING;
        } else if (jstring_compareTo(this.NUMBER, type) == 0) {
            return this.NUMBER;
        } else if (jstring_compareTo(this.BOOLEAN, type) == 0) {
            return this.BOOLEAN;
        } else if (jstring_compareTo(this.STRUCTURE, type) == 0) {
            return this.STRUCTURE;
        } else if (jstring_compareTo(this.ARRAY, type) == 0) {
            return this.ARRAY;
        }
        return StringUtil.getInstance().NULL_STRING;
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

