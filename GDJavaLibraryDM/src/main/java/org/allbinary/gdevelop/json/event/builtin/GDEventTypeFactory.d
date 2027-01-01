/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GDEventTypeFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string COMMENT = "BuiltinCommonInstructions::Comment"; alias COMMENT_jfield = COMMENT;
    string FOR_EACH = "BuiltinCommonInstructions::ForEach"; alias FOR_EACH_jfield = FOR_EACH;
    string FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"; alias FOR_EACH_CHILD_jfield = FOR_EACH_CHILD;
    string GROUP = "BuiltinCommonInstructions::Group"; alias GROUP_jfield = GROUP;
    string LINK = "BuiltinCommonInstructions::Link"; alias LINK_jfield = LINK;
    string REPEAT = "BuiltinCommonInstructions::Repeat"; alias REPEAT_jfield = REPEAT;
    string STANDARD = "BuiltinCommonInstructions::Standard"; alias STANDARD_jfield = STANDARD;
    string WHILE = "BuiltinCommonInstructions::While"; alias WHILE_jfield = WHILE;
    private static __gshared GDEventTypeFactory jcell_instance;
    private static ref GDEventTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDEventTypeFactory();
}
    

    static GDEventTypeFactory getInstance()
    {
        return GDEventTypeFactory.instance;
    }
    

    string get(string type)
    {
        if (jstring_compareTo(type, this.COMMENT) == 0) {
            return this.COMMENT;
        } else if (jstring_compareTo(type, this.FOR_EACH) == 0) {
            return this.FOR_EACH;
        } else if (jstring_equals(this.FOR_EACH_CHILD, type) || jstring_equals("BuiltinCommonInstructions::ForEachChildVariable", type)) {
            return this.FOR_EACH_CHILD;
        } else if (jstring_compareTo(type, this.GROUP) == 0) {
            return this.GROUP;
        } else if (jstring_compareTo(type, this.LINK) == 0) {
            return this.LINK;
        } else if (jstring_compareTo(type, this.REPEAT) == 0) {
            return this.REPEAT;
        } else if (jstring_compareTo(type, this.STANDARD) == 0) {
            return this.STANDARD;
        } else if (jstring_compareTo(type, this.WHILE) == 0) {
            return this.WHILE;
        }
        return StringUtil.getInstance().NULL_STRING;
    }
}

