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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//LayoutGDObjects name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory {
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
    public static function getInstanceOrCreate() : GD0GDObjectsFactory {
        if (GD0GDObjectsFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0GDObjectsFactory.instance = new GD0GDObjectsFactory();
        }
        return (cast GD0GDObjectsFactory.instance : GD0GDObjectsFactory);
    }

    public static function getInstance() : GD0GDObjectsFactory {
        return (cast GD0GDObjectsFactory.instance : GD0GDObjectsFactory);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final pointFactory : PointFactory = PointFactory.getInstance();
    private final basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    public final Invader1GDObjectFactory : GDObjectFactory;
    public final Invader2GDObjectFactory : GDObjectFactory;
    public final Invader3GDObjectFactory : GDObjectFactory;
    public final ShipGDObjectFactory : GDObjectFactory;
    public final BackgroundGDObjectFactory : GDObjectFactory;
    public final BulletGDObjectFactory : GDObjectFactory;
    public final LeftGDObjectFactory : GDObjectFactory;
    public final RightGDObjectFactory : GDObjectFactory;
    public final FireGDObjectFactory : GDObjectFactory;
    public final ScoreTEXTGDObjectFactory : GDObjectFactory;
    public final ScoreNUMGDObjectFactory : GDObjectFactory;
    public final UFOGDObjectFactory : GDObjectFactory;
    public final BombGDObjectFactory : GDObjectFactory;
    public final CountGDObjectFactory : GDObjectFactory;
    public final BombTextNUMGDObjectFactory : GDObjectFactory;
    public final BaseGDObjectFactory : GDObjectFactory;
    public final EnemyGDObjectFactoryList : BasicArrayList = new BasicArrayListD();
    public function new() {
        this.Invader1GDObjectFactory = new GD0GDOF_Invader1GDObjectClassGDO_10mft4v(this);
        this.Invader2GDObjectFactory = new GD0GDOF_Invader2GDObjectClassGDO_0at6jbn(this);
        this.Invader3GDObjectFactory = new GD0GDOF_Invader3GDObjectClassGDO_0jenbsn(this);
        this.ShipGDObjectFactory = new GD0GDOF_ShipGDObjectClassGDObjec_1n7hsyv(this);
        this.BackgroundGDObjectFactory = new GD0GDOF_BackgroundGDObjectClassG_04exkrf(this);
        this.BulletGDObjectFactory = new GD0GDOF_BulletGDObjectClassGDObj_1onx44u(this);
        this.LeftGDObjectFactory = new GD0GDOF_LeftGDObjectClassGDObjec_039m3ay(this);
        this.RightGDObjectFactory = new GD0GDOF_RightGDObjectClassGDObje_0o21dhn(this);
        this.FireGDObjectFactory = new GD0GDOF_FireGDObjectClassGDObjec_1wu49mc(this);
        this.ScoreTEXTGDObjectFactory = new GD0GDOF_ScoreTEXTGDObjectClassGD_1dbmlph(this);
        this.ScoreNUMGDObjectFactory = new GD0GDOF_ScoreNUMGDObjectClassGDO_03a7d64(this);
        this.UFOGDObjectFactory = new GD0GDOF_UFOGDObjectClassGDObject_11jpm5k(this);
        this.BombGDObjectFactory = new GD0GDOF_BombGDObjectClassGDObjec_18eyl8e(this);
        this.CountGDObjectFactory = new GD0GDOF_CountGDObjectClassGDObje_12cjwc7(this);
        this.BombTextNUMGDObjectFactory = new GD0GDOF_BombTextNUMGDObjectClass_1w37ejg(this);
        this.BaseGDObjectFactory = new GD0GDOF_BaseGDObjectClassGDObjec_1i1ety6(this);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.EnemyGDObjectFactoryList.add(this.Invader1GDObjectFactory);
        this.EnemyGDObjectFactoryList.add(this.Invader2GDObjectFactory);
        this.EnemyGDObjectFactoryList.add(this.Invader3GDObjectFactory);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    public function getEnemyIndex(name : String) : Int {
        if (name == this.globals.INVADER1_OBJECT_NAME) {
            return 0;
        } else if (name == this.globals.INVADER2_OBJECT_NAME) {
            return 1;
        } else if (name == this.globals.INVADER3_OBJECT_NAME) {
            return 2;
        }
        throw new jre.lang.JavaException("Missing index for Name: " + name);
    }

    public function getEnemyName(name : String) : String {
        if (name == this.globals.INVADER1_OBJECT_NAME) {
            return this.globals.INVADER1_OBJECT_NAME;
        } else if (name == this.globals.INVADER2_OBJECT_NAME) {
            return this.globals.INVADER2_OBJECT_NAME;
        } else if (name == this.globals.INVADER3_OBJECT_NAME) {
            return this.globals.INVADER3_OBJECT_NAME;
        } else if ((name == this.globals.INVADER1_OBJECT_NAME)) {
            return this.globals.INVADER1_OBJECT_NAME;
        } else if ((name == this.globals.INVADER2_OBJECT_NAME)) {
            return this.globals.INVADER2_OBJECT_NAME;
        } else if ((name == this.globals.INVADER3_OBJECT_NAME)) {
            return this.globals.INVADER3_OBJECT_NAME;
        }
        throw new jre.lang.JavaException("Missing Name: " + name);
    }

}
// GD_MODULE GD0GDObjectsFactory_Background
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Background extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Base
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Base extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Bomb
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Bomb extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_BombTextNUM
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_BombTextNUM extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDObjectsFactory_Bullet
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Bullet extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Count
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Count extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDObjectsFactory_Enemy
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//ObjectsGroups - GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Enemy extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String, type : String) {
        super(width, height, name, type);
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

    public override function reset() : Void {
        this.initialVariables.reset();
    }

}
// GD_MODULE GD0GDObjectsFactory_Fire
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Fire extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Invader1
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Invader1 extends GD0GDObjectsFactory_Enemy {
    public var jouterInvader1 : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil_GD0GDObjectsFactory_Invader1 : StringUtil;
    private final tsUtil_GD0GDObjectsFactory_Invader1 : TsUtil;
    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(jouter, width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil_GD0GDObjectsFactory_Invader1 = StringUtil.getInstance();
        this.tsUtil_GD0GDObjectsFactory_Invader1 = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([this.globals.INVADER] : Array&lt;String&gt;));
        this.jouterInvader1 = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.ANIMATION_NAMES[index];
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil_GD0GDObjectsFactory_Invader1.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Invader2
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Invader2 extends GD0GDObjectsFactory_Enemy {
    public var jouterInvader2 : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil_GD0GDObjectsFactory_Invader2 : StringUtil;
    private final tsUtil_GD0GDObjectsFactory_Invader2 : TsUtil;
    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(jouter, width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil_GD0GDObjectsFactory_Invader2 = StringUtil.getInstance();
        this.tsUtil_GD0GDObjectsFactory_Invader2 = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouterInvader2 = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil_GD0GDObjectsFactory_Invader2.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil_GD0GDObjectsFactory_Invader2.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Invader3
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Invader3 extends GD0GDObjectsFactory_Enemy {
    public var jouterInvader3 : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil_GD0GDObjectsFactory_Invader3 : StringUtil;
    private final tsUtil_GD0GDObjectsFactory_Invader3 : TsUtil;
    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(jouter, width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil_GD0GDObjectsFactory_Invader3 = StringUtil.getInstance();
        this.tsUtil_GD0GDObjectsFactory_Invader3 = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouterInvader3 = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil_GD0GDObjectsFactory_Invader3.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil_GD0GDObjectsFactory_Invader3.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Left
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Left extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_Right
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Right extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_ScoreNUM
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_ScoreNUM extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDObjectsFactory_ScoreTEXT
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_ScoreTEXT extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDObjectsFactory_Ship
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_Ship extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([this.globals.SHIP] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.ANIMATION_NAMES[index];
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDObjectsFactory_UFO
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD0GDObjectsFactory_UFO extends GDObject {
    public var jouter : GD0GDObjectsFactory;
    private final globals : GD0SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD0GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD0GDOF_BackgroundGDObjectClassG_04exkrf
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_BackgroundGDObjectClassG_04exkrf extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Background(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_BaseGDObjectClassGDObjec_1i1ety6
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_BaseGDObjectClassGDObjec_1i1ety6 extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Base(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_BombGDObjectClassGDObjec_18eyl8e
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_BombGDObjectClassGDObjec_18eyl8e extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Bomb(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_BombTextNUMGDObjectClass_1w37ejg
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_BombTextNUMGDObjectClass_1w37ejg extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_BombTextNUM(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_BulletGDObjectClassGDObj_1onx44u
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_BulletGDObjectClassGDObj_1onx44u extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Bullet(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_CountGDObjectClassGDObje_12cjwc7
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_CountGDObjectClassGDObje_12cjwc7 extends GDObjectFactory {
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Count(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_FireGDObjectClassGDObjec_1wu49mc
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_FireGDObjectClassGDObjec_1wu49mc extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Fire(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_Invader1GDObjectClassGDO_10mft4v
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_Invader1GDObjectClassGDO_10mft4v extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Invader1(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_Invader2GDObjectClassGDO_0at6jbn
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_Invader2GDObjectClassGDO_0at6jbn extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Invader2(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_Invader3GDObjectClassGDO_0jenbsn
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_Invader3GDObjectClassGDO_0jenbsn extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Invader3(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_LeftGDObjectClassGDObjec_039m3ay
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_LeftGDObjectClassGDObjec_039m3ay extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Left(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_RightGDObjectClassGDObje_0o21dhn
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_RightGDObjectClassGDObje_0o21dhn extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Right(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_ScoreNUMGDObjectClassGDO_03a7d64
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_ScoreNUMGDObjectClassGDO_03a7d64 extends GDObjectFactory {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_ScoreNUM(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_ScoreTEXTGDObjectClassGD_1dbmlph
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_ScoreTEXTGDObjectClassGD_1dbmlph extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_ScoreTEXT(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_ShipGDObjectClassGDObjec_1n7hsyv
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_ShipGDObjectClassGDObjec_1n7hsyv extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_Ship(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0GDOF_UFOGDObjectClassGDObject_11jpm5k
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD0GDOF_UFOGDObjectClassGDObject_11jpm5k extends GDObjectFactory {
    public var jouter : GD0GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD0GDObjectsFactory_UFO(this.jouter, width, height, name);
    }

    public function new(jouter : GD0GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//LayoutGDObjects name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory {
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
    public static function getInstanceOrCreate() : GD1GDObjectsFactory {
        if (GD1GDObjectsFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1GDObjectsFactory.instance = new GD1GDObjectsFactory();
        }
        return (cast GD1GDObjectsFactory.instance : GD1GDObjectsFactory);
    }

    public static function getInstance() : GD1GDObjectsFactory {
        return (cast GD1GDObjectsFactory.instance : GD1GDObjectsFactory);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final pointFactory : PointFactory = PointFactory.getInstance();
    private final basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    public final BackgroundGDObjectFactory : GDObjectFactory;
    public final TitleGDObjectFactory : GDObjectFactory;
    public final Instruction1GDObjectFactory : GDObjectFactory;
    public final Instruction2GDObjectFactory : GDObjectFactory;
    public final Instruction1bGDObjectFactory : GDObjectFactory;
    public function new() {
        this.BackgroundGDObjectFactory = new GD1GDOF_BackgroundGDObjectClassG_054ncek(this);
        this.TitleGDObjectFactory = new GD1GDOF_TitleGDObjectClassGDObje_1iaztcg(this);
        this.Instruction1GDObjectFactory = new GD1GDOF_Instruction1GDObjectClas_00g7id9(this);
        this.Instruction2GDObjectFactory = new GD1GDOF_Instruction2GDObjectClas_19o1j9t(this);
        this.Instruction1bGDObjectFactory = new GD1GDOF_Instruction1bGDObjectCla_05qix6m(this);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

}
// GD_MODULE GD1GDObjectsFactory_Background
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory_Background extends GDObject {
    public var jouter : GD1GDObjectsFactory;
    private final globals : GD1SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public final ANIMATION_NAMES : haxe.ds.Vector&lt;String&gt;;
    public function new(jouter : GD1GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, GD1SpecialAnimationGlobals.getInstance().SPRITE);
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = haxe.ds.Vector.fromArrayCopy(([] : Array&lt;String&gt;));
        this.jouter = jouter;
    }

    public override function getAnimationFromIndex(index : Int) : String {
        return this.stringUtil.EMPTY_STRING;
    }

    public override function getAnimation(animationName : String) : String {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                return this.ANIMATION_NAMES[index];
            }
        }
        for (index in 0...size) {
            if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                return this.ANIMATION_NAMES[index];
            }
        }
        throw new jre.lang.JavaException(animationName);
    }

    public override function setAnimation(animationName : String) : Bool {
        final size : Int = this.ANIMATION_NAMES.length;
        for (index in 0...size) {
            if (this.ANIMATION_NAMES[index] == animationName) {
                if (this.animation != index) {
                    this.animation = index;
                    return true;
                } else if (this.ANIMATION_NAMES.length == 1) {
                    return true;
                } else {
                    return false;
                }
            }
        }
        return false;
    }

}
// GD_MODULE GD1GDObjectsFactory_Enemy
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//ObjectsGroups - GDObject
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory_Enemy extends GDObject {
    public var jouter : GD1GDObjectsFactory;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public function new(jouter : GD1GDObjectsFactory, width : Int, height : Int, name : String, type : String) {
        super(width, height, name, type);
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

    public override function reset() : Void {
        this.initialVariables.reset();
    }

}
// GD_MODULE GD1GDObjectsFactory_Instruction1
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory_Instruction1 extends GDObject {
    public var jouter : GD1GDObjectsFactory;
    private final globals : GD1SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        this.initialVariables.reset();
    }

    public function new(jouter : GD1GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDObjectsFactory_Instruction1b
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory_Instruction1b extends GDObject {
    public var jouter : GD1GDObjectsFactory;
    private final globals : GD1SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD1GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDObjectsFactory_Instruction2
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory_Instruction2 extends GDObject {
    public var jouter : GD1GDObjectsFactory;
    private final globals : GD1SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD1GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDObjectsFactory_Title
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

//Generic GDObject
@:allow(org.allbinary.game.canvas) class GD1GDObjectsFactory_Title extends GDObject {
    public var jouter : GD1GDObjectsFactory;
    private final globals : GD1SpecialAnimationGlobals;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public override function reset() : Void {
        this.initialVariables.reset();
    }

    public function new(jouter : GD1GDObjectsFactory, width : Int, height : Int, name : String) {
        super(width, height, name, StringUtil.getInstance().EMPTY_STRING);
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDOF_BackgroundGDObjectClassG_054ncek
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD1GDOF_BackgroundGDObjectClassG_054ncek extends GDObjectFactory {
    public var jouter : GD1GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD1GDObjectsFactory_Background(this.jouter, width, height, name);
    }

    public function new(jouter : GD1GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDOF_Instruction1bGDObjectCla_05qix6m
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD1GDOF_Instruction1bGDObjectCla_05qix6m extends GDObjectFactory {
    public var jouter : GD1GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD1GDObjectsFactory_Instruction1b(this.jouter, width, height, name);
    }

    public function new(jouter : GD1GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDOF_Instruction1GDObjectClas_00g7id9
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD1GDOF_Instruction1GDObjectClas_00g7id9 extends GDObjectFactory {
    public var jouter : GD1GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD1GDObjectsFactory_Instruction1(this.jouter, width, height, name);
    }

    public function new(jouter : GD1GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDOF_Instruction2GDObjectClas_19o1j9t
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD1GDOF_Instruction2GDObjectClas_19o1j9t extends GDObjectFactory {
    public var jouter : GD1GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD1GDObjectsFactory_Instruction2(this.jouter, width, height, name);
    }

    public function new(jouter : GD1GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1GDOF_TitleGDObjectClassGDObje_1iaztcg
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.logic.NullUtil;

@:allow(org.allbinary.game.canvas) class GD1GDOF_TitleGDObjectClassGDObje_1iaztcg extends GDObjectFactory {
    public var jouter : GD1GDObjectsFactory;
    public override function get(width : Int, height : Int, name : String) : GDObject {
        return new GD1GDObjectsFactory_Title(this.jouter, width, height, name);
    }

    public function new(jouter : GD1GDObjectsFactory) {
        super();
        this.jouter = jouter;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
