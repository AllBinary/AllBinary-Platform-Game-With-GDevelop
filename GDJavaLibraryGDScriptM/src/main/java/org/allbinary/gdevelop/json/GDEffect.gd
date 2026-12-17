# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDEffect
extends JObject

const jinterfaces_GDEffect = " "
const jclassname_GDEffect = "org.allbinary.gdevelop.json.GDEffect"
var name = null
var effectType = null
var doubleParameterMap = null
var stringParameterMap = null
var booleanParameterMap = null

func jfields_GDEffect():
    self.doubleParameterMap = ABHashMap.new().jinit_ABHashMap_0()
    self.stringParameterMap = ABHashMap.new().jinit_ABHashMap_0()
    self.booleanParameterMap = ABHashMap.new().jinit_ABHashMap_0()
    return self

func jinit_GDEffect_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDEffect()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.effectType = jsonObject.getString_1(gdProjectStrings.EFFECT_TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

