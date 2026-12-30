<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//LayoutExternalEvent name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD0SpecialAnimationExternalLayoutGDNodes {
        if (GD0SpecialAnimationExternalLayoutGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationExternalLayoutGDNodes.instance = new GD0SpecialAnimationExternalLayoutGDNodes();
        }
        return (cast GD0SpecialAnimationExternalLayoutGDNodes.instance : GD0SpecialAnimationExternalLayoutGDNodes);
    }

    private final globals : GD0SpecialAnimationGlobals;
    public final layoutNameList : BasicArrayList;
    public final layoutGDNodeList : BasicArrayList;
    private function createSpecialAnimationImageResources() : GD0SpecialAnimationImageResources {
        try {
            return GD0SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GD0SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private function createSpecialAnimationGDResources() : GD0SpecialAnimationGDResources {
        try {
            return GD0SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function new() {
        super(AnimationBehavior.getInstance());
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.layoutNameList = new BasicArrayListD();
        this.layoutGDNodeList = new BasicArrayListD();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final imageResources : GD0SpecialAnimationImageResources = this.createSpecialAnimationImageResources();
            final resources : GD0SpecialAnimationGDResources = this.createSpecialAnimationGDResources();
            GD0Game0ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources);
            this.layoutNameList.add("LandscapeBases");
            this.layoutGDNodeList.add(this.globals.LandscapeBasesGDNode);
            GD0Game1ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources);
            this.layoutNameList.add("PortraitBases");
            this.layoutGDNodeList.add(this.globals.PortraitBasesGDNode);
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//LayoutExternalEvent name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD1SpecialAnimationExternalLayoutGDNodes {
        if (GD1SpecialAnimationExternalLayoutGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationExternalLayoutGDNodes.instance = new GD1SpecialAnimationExternalLayoutGDNodes();
        }
        return (cast GD1SpecialAnimationExternalLayoutGDNodes.instance : GD1SpecialAnimationExternalLayoutGDNodes);
    }

    private final globals : GD1SpecialAnimationGlobals;
    public final layoutNameList : BasicArrayList;
    public final layoutGDNodeList : BasicArrayList;
    private function createSpecialAnimationImageResources() : GD1SpecialAnimationImageResources {
        try {
            return GD1SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "GD1SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private function createSpecialAnimationGDResources() : GD1SpecialAnimationGDResources {
        try {
            return GD1SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public function new() {
        super(AnimationBehavior.getInstance());
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.layoutNameList = new BasicArrayListD();
        this.layoutGDNodeList = new BasicArrayListD();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final imageResources : GD1SpecialAnimationImageResources = this.createSpecialAnimationImageResources();
            final resources : GD1SpecialAnimationGDResources = this.createSpecialAnimationGDResources();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
