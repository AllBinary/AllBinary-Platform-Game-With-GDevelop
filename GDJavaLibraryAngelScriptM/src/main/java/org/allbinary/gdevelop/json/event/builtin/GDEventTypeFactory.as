/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDEventTypeFactory : JObjectBase
{
    string COMMENT;
    string FOR_EACH;
    string FOR_EACH_CHILD;
    string GROUP;
    string LINK;
    string REPEAT;
    string STANDARD;
    string WHILE;

    // Java field initializers run after the super constructor
    void jfields_GDEventTypeFactory()
    {
    this.COMMENT = "BuiltinCommonInstructions::Comment";
    this.FOR_EACH = "BuiltinCommonInstructions::ForEach";
    this.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";
    this.GROUP = "BuiltinCommonInstructions::Group";
    this.LINK = "BuiltinCommonInstructions::Link";
    this.REPEAT = "BuiltinCommonInstructions::Repeat";
    this.STANDARD = "BuiltinCommonInstructions::Standard";
    this.WHILE = "BuiltinCommonInstructions::While";
    }

    GDEventTypeFactory@ jinit_GDEventTypeFactory()
    {
        this.jfields_GDEventTypeFactory();
        return this;
    }
    

    string get(string type)
    {
        if (String::compareTo(type, this.COMMENT) == 0) {
            return this.COMMENT;
        } else if (String::compareTo(type, this.FOR_EACH) == 0) {
            return this.FOR_EACH;
        } else if ((this.FOR_EACH_CHILD == type) || ("BuiltinCommonInstructions::ForEachChildVariable" == type)) {
            return this.FOR_EACH_CHILD;
        } else if (String::compareTo(type, this.GROUP) == 0) {
            return this.GROUP;
        } else if (String::compareTo(type, this.LINK) == 0) {
            return this.LINK;
        } else if (String::compareTo(type, this.REPEAT) == 0) {
            return this.REPEAT;
        } else if (String::compareTo(type, this.STANDARD) == 0) {
            return this.STANDARD;
        } else if (String::compareTo(type, this.WHILE) == 0) {
            return this.WHILE;
        }
        return StringUtil::getInstance().NULL_STRING;
    }
}

namespace GDEventTypeFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDEventTypeFactory().jinit_GDEventTypeFactory();
    }

    GDEventTypeFactory@ jcell_instance;
    GDEventTypeFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDEventTypeFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDEventTypeFactory@ getInstance()
    {
        return GDEventTypeFactory::instance;
    }
}

