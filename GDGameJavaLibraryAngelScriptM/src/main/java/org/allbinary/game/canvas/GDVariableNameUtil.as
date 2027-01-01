/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

class GDVariableNameUtil : JObjectBase
{
    JObject@ NOT_FOUND;

    // Java field initializers run after the super constructor
    void jfields_GDVariableNameUtil()
    {
    @this.NOT_FOUND = NullUtil::getInstance().NULL_OBJECT;
    }
    

    GDVariableNameUtil@ jinit_GDVariableNameUtil()
    {
        this.jfields_GDVariableNameUtil();
        return this;
    }
    

    int convert(int old, JObject@ value)
    {
        return ((cast<Number>(value) !is null) ? (cast<Number>(value)).intValue() : old);
    }
    

    int64 convert(int64 old, JObject@ value)
    {
        return ((cast<Number>(value) !is null) ? (cast<Number>(value)).longValue() : old);
    }
    

    float convert(float old, JObject@ value)
    {
        return ((cast<Number>(value) !is null) ? (cast<Number>(value)).floatValue() : old);
    }
    

    double convert(double old, JObject@ value)
    {
        return ((cast<Number>(value) !is null) ? (cast<Number>(value)).doubleValue() : old);
    }
    

    bool convert(bool old, JObject@ value)
    {
        return ((cast<JBoolean>(value) !is null) ? (cast<JBoolean>(value)).booleanValue() : old);
    }
    

    JObject@ arrayValue(JObject@ current, JObject@ value)
    {
        if (value !is null && jClassName(current) == jClassName(value)) {
            return cast<JObject>(value);
        }
        return current;
    }
    

    string convert(string old, JObject@ value)
    {
        return value.toString();
    }
}

namespace GDVariableNameUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDVariableNameUtil().jinit_GDVariableNameUtil();
    }

    GDVariableNameUtil@ jcell_instance;
    GDVariableNameUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDVariableNameUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GDVariableNameUtil@ getInstance()
    {
        return GDVariableNameUtil::instance;
    }
}

