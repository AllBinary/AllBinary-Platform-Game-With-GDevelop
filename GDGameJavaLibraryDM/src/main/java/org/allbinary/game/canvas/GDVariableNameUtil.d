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
module org_allbinary_game_canvas_GDVariableNameUtil;

import jall;
static import org_allbinary_logic_NullUtil;

class GDVariableNameUtil : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    JObject NOT_FOUND; alias NOT_FOUND_jfield = NOT_FOUND;
    private static __gshared GDVariableNameUtil jcell_instance;
    private static ref GDVariableNameUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDVariableNameUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDVariableNameUtil()
{
    this.NOT_FOUND = jboxAny(NullUtil.getInstance().NULL_OBJECT);
}
    

    static GDVariableNameUtil getInstance()
    {
        return GDVariableNameUtil.instance;
    }
    

    this()
    {
        this.jfields_GDVariableNameUtil();
    }
    

    int convert(int old, JObject value)
    {
        return ((jcast!(Number)(value) !is null) ? (jcast!(Number)(value)).intValue() : old);
    }
    

    long convert(long old, JObject value)
    {
        return ((jcast!(Number)(value) !is null) ? (jcast!(Number)(value)).longValue() : old);
    }
    

    float convert(float old, JObject value)
    {
        return ((jcast!(Number)(value) !is null) ? (jcast!(Number)(value)).floatValue() : old);
    }
    

    double convert(double old, JObject value)
    {
        return ((jcast!(Number)(value) !is null) ? (jcast!(Number)(value)).doubleValue() : old);
    }
    

    bool convert(bool old, JObject value)
    {
        return ((jcast!(Boolean)(value) !is null) ? (jcast!(Boolean)(value)).booleanValue() : old);
    }
    

    JObject arrayValue(JObject current, JObject value)
    {
        if (value !is null && jclassName(current) == jclassName(value)) {
            return jcast!(JObject)(value);
        }
        return current;
    }
    

    string convert(string old, JObject value)
    {
        return jstr(value);
    }
}

