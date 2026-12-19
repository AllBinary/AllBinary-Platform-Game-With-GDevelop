<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position() = number($GD_CURRENT_INDEX)+1]"/>
<xsl:variable name="layout" select="/game/externalLayouts[associatedLayout=$scene/name][position() = number($GD_EXTERNAL_LAYOUT_INDEX)+1]"/>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="/game/externalLayouts[associatedLayout=$scene/name][instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]">
<xsl:variable name="offset"><xsl:choose>
  <xsl:when test="contains(layer,'Below') or contains(layer,'touch')">0</xsl:when>
  <xsl:when test="not(string(layer)) or contains(layer,'Base Layer')">200</xsl:when>
  <xsl:when test="contains(layer,'Above')">400</xsl:when>
  <xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')">600</xsl:when>
  <xsl:when test="contains(layer,'Top')">800</xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unrecognized layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
</xsl:text><xsl:choose><xsl:when test="$GD_CURRENT_INDEX=1"><xsl:text>(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDConditionWithGroupActions/jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions" "jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- ABToGBUtil/jm_getInstance [&amp; args] (JR/call jfile "./ABToGBUtil" "jm_getInstance" args))

#CreateInstance name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" :f_logUtil nil :f_commonStrings nil :f_stringUtil nil :f_nullUtil nil :f_arrayUtil nil :f_gdUtil nil :f_gameGlobals nil :f_globals nil :f_gdObjectsFactory nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory/jm_getInstance))
    this))
    
(set jm_init (fn jm_init [this _imageResources _resources]
        (try
            (do
            (var _scale ((GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons </xsl:text><xsl:choose><xsl:when test="$GD_CURRENT_INDEX=1"><xsl:text>(JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)</xsl:text></xsl:when><xsl:otherwise><xsl:text>1.0</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
            (var _baseLayerScale _scale)
            (var _abToGBUtil (ABToGBUtil/jm_getInstance))
            (var _allBinaryGameLayerManager (_abToGBUtil :f_allBinaryGameLayerManager))
            (if true
                (do
                (var _width </xsl:text><xsl:choose><xsl:when test="width != 0 and height != 0"><xsl:text></xsl:text><xsl:value-of select="width"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>(JR/invoke (_imageResources :f_</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle) :jm_getWidth)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
                (var _height </xsl:text><xsl:choose><xsl:when test="width != 0 and height != 0"><xsl:text></xsl:text><xsl:value-of select="height"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>(JR/invoke (_imageResources :f_</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle) :jm_getHeight)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
                (var _customScale 1.0)
                (var _tempX (* </xsl:text><xsl:choose><xsl:when test="x &lt; 0"><xsl:text>(JR/i32 (- </xsl:text><xsl:value-of select="-x"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="x"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> _baseLayerScale))
                (var _tempY (* </xsl:text><xsl:choose><xsl:when test="y &lt; 0"><xsl:text>(JR/i32 (- </xsl:text><xsl:value-of select="-y"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="y"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> _baseLayerScale))
                (var _</xsl:text><xsl:value-of select="name"/><xsl:text>X (JR/d2i _tempX))
                (var _</xsl:text><xsl:value-of select="name"/><xsl:text>Y (JR/d2i _tempY))
                (if (= (((this :f_globals) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList) :jm_ensureCapacity 1)))
                (var _</xsl:text><xsl:value-of select="name"/><xsl:text> (JR/invoke ((this :f_gdObjectsFactory) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory) :jm_get _width _height ((this :f_globals) :f_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME)))
                (JR/invoke _</xsl:text><xsl:value-of select="name"/><xsl:text> :jm_set ((StringUtil/jm_getInstance) :f_EMPTY_STRING) _</xsl:text><xsl:value-of select="name"/><xsl:text>X _</xsl:text><xsl:value-of select="name"/><xsl:text>Y </xsl:text><xsl:value-of select="zOrder+$offset"/><xsl:text>)
                (set (_</xsl:text><xsl:value-of select="name"/><xsl:text> :f_customScale) _customScale)
                (var _index (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList) :jm_size))
                (var _stringBuilder (StringMaker/jnew_0))
                (var _</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer (JR/invoke (_resources :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory) :jm_create </xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text> (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append ((this :f_globals) :f_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME)) :jm_append ((CommonSeps/jm_getInstance) :f_UNDERSCORE)) :jm_appendint _index) :jm_toString) _</xsl:text><xsl:value-of select="name"/><xsl:text> _scale _scale (GDConditionWithGroupActions/jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR/invoke _</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
                (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList) :jm_add _</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
                (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList) :jm_add _</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
                (JR/invoke _</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer :jm_updateGDObject (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                (JR/invoke _allBinaryGameLayerManager :jm_insert _</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))))

(set jproto @{:java-type "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" :java-interfaces [] :jm_init jm_init :types_jm_init_2 ["Any" "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources" "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources" ]  :jm_init_2 jm_init})


</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
