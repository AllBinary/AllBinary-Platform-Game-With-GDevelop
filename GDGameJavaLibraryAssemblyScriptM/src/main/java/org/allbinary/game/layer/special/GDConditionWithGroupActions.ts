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
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonSeps
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDConditionWithGroupActions extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.special.GDConditionWithGroupActions";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDConditionWithGroupActions.jclinitDone) return;
        const jsaved = JThrowable.take(); GDConditionWithGroupActions.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDConditionWithGroupActions.jclinitDone = true;
        GDConditionWithGroupActions.jclinit_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS: GDConditionWithGroupActions | null = null;
    static get NULL_GD_CONDITION_WITH_GROUP_ACTIONS(): GDConditionWithGroupActions | null {
        GDConditionWithGroupActions.jclinit();
        return GDConditionWithGroupActions.jv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS;
    }
    static set NULL_GD_CONDITION_WITH_GROUP_ACTIONS(value: GDConditionWithGroupActions | null) {
        GDConditionWithGroupActions.jclinit();
        GDConditionWithGroupActions.jv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = value;
    }
    static jclinit_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(): void {
        GDConditionWithGroupActions.jv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = new GDConditionWithGroupActions().jinit_GDConditionWithGroupActions_0();
    }
    groupWithActionsList: BasicArrayList | null = null;
    actionForGroupsList: BasicArrayList | null = null;

    jfields_GDConditionWithGroupActions(): void {
    this.groupWithActionsList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.actionForGroupsList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDConditionWithGroupActions_0(): GDConditionWithGroupActions {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDConditionWithGroupActions();
        return this;
    }
    

    append(stringBuilder: StringMaker | null): void {
        if (JThrowable.pending !== null) return;
        stringBuilder!.append("GDConditionWithGroupActions: "); if (JThrowable.pending !== null) return;
        let size: i32 = this.groupWithActionsList!.size(); if (JThrowable.pending !== null) return;
        stringBuilder!.appendint(size); if (JThrowable.pending !== null) return;
        stringBuilder!.append(jnp(CommonSeps.getInstance()).SPACE); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            stringBuilder!.append(JObject.jtoString(this.groupWithActionsList!.get(index))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

