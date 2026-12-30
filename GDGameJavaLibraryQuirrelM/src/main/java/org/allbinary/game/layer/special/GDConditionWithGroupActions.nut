/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.special

::GDConditionWithGroupActions <- class(::JObject) {
    static jclassname = "GDConditionWithGroupActions";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDConditionWithGroupActions"];
    groupWithActionsList = null;
    actionForGroupsList = null;

    function initFields_GDConditionWithGroupActions() {
        this.groupWithActionsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.actionForGroupsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS() {
        if (::GDConditionWithGroupActions.jclinitstate[0] != 3) {
            ::jclinit(::GDConditionWithGroupActions);
            if (!("GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS" in ::jstatic)) {
                ::jstatic["GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS"] <- null;
                ::jstatic["GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS"] <- ::GDConditionWithGroupActions().jinit_GDConditionWithGroupActions_0();
            }
        }
        return ::jstatic["GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS"];
    }
    function staticSet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(value) {
        if (::GDConditionWithGroupActions.jclinitstate[0] != 3) ::jclinit(::GDConditionWithGroupActions);
        ::jstatic["GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDConditionWithGroupActions, ["NULL_GD_CONDITION_WITH_GROUP_ACTIONS"]);
    }
    

    function jinit_GDConditionWithGroupActions_0() {
        if (::GDConditionWithGroupActions.jclinitstate[0] != 3) ::jclinit(::GDConditionWithGroupActions);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDConditionWithGroupActions();
        return this;
    }
    

    function append_1(stringBuilder) {
        stringBuilder.append_1("GDConditionWithGroupActions: ");
        local size = this.groupWithActionsList.size_0();
        stringBuilder.appendint_1(size);
        stringBuilder.append_1(::CommonSeps.getInstance_0().SPACE);
        for (local index = 0; (index < size); index++) {
            stringBuilder.append_1(::jcall(this.groupWithActionsList.get_1(index), "toString_0"));
        }
    }
}


