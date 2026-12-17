/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.gdevelop.json.event.GDEvent
// jimport org.allbinary.gdevelop.json.event.builtin.GDEventFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDLayout extends Object
// jfield GDLayout logUtil name basicColor title standardSortMethod stopSoundsOnStartup disableInputWhenNotFocused objectList initialInstanceList layerList variableList behaviorContentList eventList
GDLayout__sinit: i64 = 0;
GDLayout__clinit :: proc() -> i64 {
    if GDLayout__sinit != 0 { return 0; }
    GDLayout__sinit = 1;
    Object__clinit();
    return 0;
}
GDLayout__initFields :: proc(this: i64) -> i64 {
    GDLayout__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDLayout__uset_objectList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDLayout__uset_initialInstanceList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDLayout__uset_layerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDLayout__uset_variableList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDLayout__uset_behaviorContentList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDLayout__uset_eventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDLayout__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDLayout__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDLayout__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDLayout__uset_basicColor(this, jm_createInstanceARGB_5(BasicColorFactory__s_getInstance_0(), jgetf_ALPHA(BasicColorUtil__s_getInstance_0()), jm_getInt_1(l_jsonObject, jgetf_R(l_gdProjectStrings)), jm_getInt_1(l_jsonObject, jgetf_G_V(l_gdProjectStrings)), jm_getInt_1(l_jsonObject, jgetf_B(l_gdProjectStrings)), GDLayout__uget_name(this)));
        if jexc != 0 { return 0; }
        if jt(jm_has_1(l_jsonObject, jgetf_TITLE(l_gdProjectStrings))) {
            GDLayout__uset_title(this, jm_getString_1(l_jsonObject, jgetf_TITLE(l_gdProjectStrings)));
            if jexc != 0 { return 0; }
        } else {
            GDLayout__uset_title(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
        }
        GDLayout__uset_standardSortMethod(this, jm_getBoolean_1(l_jsonObject, jgetf_STANDARD_SORT_METHOD(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDLayout__uset_stopSoundsOnStartup(this, jm_getBoolean_1(l_jsonObject, jgetf_STOP_SOUNDS_ON_STARTUP(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDLayout__uset_disableInputWhenNotFocused(this, jm_getBoolean_1(l_jsonObject, jgetf_DISABLE_INPUT_WHEN_NOT_FOCUSED(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_objectFactory: i64 = GDObjectFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_objectJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_OBJECTS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_objectJSONArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N67260 := true;
            for {
                if !jfirst_N67260 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67260 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_objectJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDLayout__uget_objectList(this), jm_create_1(l_objectFactory, l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_initialInstancesJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_INSTANCES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_initialInstancesJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67533 := true;
            for {
                if !jfirst_N67533 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67533 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_initialInstancesJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDLayout__uget_initialInstanceList(this), GDInitialInstance__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_variableJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_VARIABLES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_variableJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67802 := true;
            for {
                if !jfirst_N67802 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67802 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDLayout__uget_variableList(this), GDVariable__new_1(jm_getJSONObject_1(l_variableJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_layersJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_LAYERS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_layersJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68046 := true;
            for {
                if !jfirst_N68046 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68046 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_layersJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDLayout__uget_layerList(this), GDLayer__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_behaviorsJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_BEHAVIORS_SHARED_DATA(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_behaviorsJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68315 := true;
            for {
                if !jfirst_N68315 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68315 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_behaviorsJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDLayout__uget_behaviorContentList(this), GDBehavior__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_eventFactory: i64 = GDEventFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_eventJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_EVENTS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_eventJSONArray);
        if jexc != 0 { return 0; }
        l_event: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N68661 := true;
            for {
                if !jfirst_N68661 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68661 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_event = jm_create_1(l_eventFactory, jm_getJSONObject_1(l_eventJSONArray, l_index));
            if jexc != 0 { break; }
            if jt(jb(l_event != GDEvent__sget_NULL_GDEVENT())) {
                jm_add_1(GDLayout__uget_eventList(this), l_event);
                if jexc != 0 { break; }
            } else {
                l_commonStrings: i64 = CommonStrings__s_getInstance_0();
                if jexc != 0 { break; }
                jm_put_4(GDLayout__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, jgetf_CONSTRUCTOR(l_commonStrings), Exception__new_0());
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDLayout__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDLayout__clinit();
    this := jnew(jcid_GDLayout, jsize_GDLayout);
    GDLayout__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

