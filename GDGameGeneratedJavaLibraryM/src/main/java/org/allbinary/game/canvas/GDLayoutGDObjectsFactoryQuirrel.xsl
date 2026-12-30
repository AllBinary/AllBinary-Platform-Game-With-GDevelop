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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutGDObjects name=Phase1
::GD0GDObjectsFactory &lt;- class(::JObject) {
    static jclassname = "GD0GDObjectsFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0GDObjectsFactory"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    pointFactory = null;
    basicColorUtil = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    Invader1GDObjectFactory = null;
    Invader2GDObjectFactory = null;
    Invader3GDObjectFactory = null;
    ShipGDObjectFactory = null;
    BackgroundGDObjectFactory = null;
    BulletGDObjectFactory = null;
    LeftGDObjectFactory = null;
    RightGDObjectFactory = null;
    FireGDObjectFactory = null;
    ScoreTEXTGDObjectFactory = null;
    ScoreNUMGDObjectFactory = null;
    UFOGDObjectFactory = null;
    BombGDObjectFactory = null;
    CountGDObjectFactory = null;
    BombTextNUMGDObjectFactory = null;
    BaseGDObjectFactory = null;
    EnemyGDObjectFactoryList = null;

    function initFields_GD0GDObjectsFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.Invader1GDObjectFactory = ::GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory_1(this);
        this.Invader2GDObjectFactory = ::GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory_1(this);
        this.Invader3GDObjectFactory = ::GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory_1(this);
        this.ShipGDObjectFactory = ::GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory_1(this);
        this.BackgroundGDObjectFactory = ::GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory_1(this);
        this.BulletGDObjectFactory = ::GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory_1(this);
        this.LeftGDObjectFactory = ::GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory_1(this);
        this.RightGDObjectFactory = ::GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory_1(this);
        this.FireGDObjectFactory = ::GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory_1(this);
        this.ScoreTEXTGDObjectFactory = ::GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory_1(this);
        this.ScoreNUMGDObjectFactory = ::GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory_1(this);
        this.UFOGDObjectFactory = ::GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory_1(this);
        this.BombGDObjectFactory = ::GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory_1(this);
        this.CountGDObjectFactory = ::GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory_1(this);
        this.BombTextNUMGDObjectFactory = ::GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory_1(this);
        this.BaseGDObjectFactory = ::GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory().jinit_GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory_1(this);
        this.EnemyGDObjectFactoryList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::GD0GDObjectsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GD0GDObjectsFactory);
            if (!("GD0GDObjectsFactory.instance" in ::jstatic)) {
                ::jstatic["GD0GDObjectsFactory.instance"] &lt;- null;
                ::jstatic["GD0GDObjectsFactory.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0GDObjectsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD0GDObjectsFactory);
        ::jstatic["GD0GDObjectsFactory.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0GDObjectsFactory, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD0GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD0GDObjectsFactory);
        if ((::GD0GDObjectsFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0GDObjectsFactory.staticSet_instance(::GD0GDObjectsFactory().jinit_GD0GDObjectsFactory_0());
        }
        return ::GD0GDObjectsFactory.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD0GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD0GDObjectsFactory);
        return ::GD0GDObjectsFactory.staticGet_instance();
    }
    

    function jinit_GD0GDObjectsFactory_0() {
        if (::GD0GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD0GDObjectsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0GDObjectsFactory();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.EnemyGDObjectFactoryList.add_1(this.Invader1GDObjectFactory);
        this.EnemyGDObjectFactoryList.add_1(this.Invader2GDObjectFactory);
        this.EnemyGDObjectFactoryList.add_1(this.Invader3GDObjectFactory);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function getEnemyIndex_1(name) {
        if ((name == this.globals.INVADER1_OBJECT_NAME)) {
            return 0;
        } else if ((name == this.globals.INVADER2_OBJECT_NAME)) {
            return 1;
        } else if ((name == this.globals.INVADER3_OBJECT_NAME)) {
            return 2;
        }
        throw ::RuntimeException().jinit_RuntimeException_1(("Missing index for Name: " + name));
    }
    

    function getEnemyName_1(name) {
        if ((name == this.globals.INVADER1_OBJECT_NAME)) {
            return this.globals.INVADER1_OBJECT_NAME;
        } else if ((name == this.globals.INVADER2_OBJECT_NAME)) {
            return this.globals.INVADER2_OBJECT_NAME;
        } else if ((name == this.globals.INVADER3_OBJECT_NAME)) {
            return this.globals.INVADER3_OBJECT_NAME;
        } else if (::jcall(name, "equals_1", this.globals.INVADER1_OBJECT_NAME)) {
            return this.globals.INVADER1_OBJECT_NAME;
        } else if (::jcall(name, "equals_1", this.globals.INVADER2_OBJECT_NAME)) {
            return this.globals.INVADER2_OBJECT_NAME;
        } else if (::jcall(name, "equals_1", this.globals.INVADER3_OBJECT_NAME)) {
            return this.globals.INVADER3_OBJECT_NAME;
        }
        throw ::RuntimeException().jinit_RuntimeException_1(("Missing Name: " + name));
    }
}

//ObjectsGroups - GDObject
::GD0GDObjectsFactory_Enemy &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Enemy";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD0GDObjectsFactory_Enemy() {
            ;
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function jinit_GD0GDObjectsFactory_Enemy_5(jouter, width, height, name, type_) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, type_);
            this.initFields_GD0GDObjectsFactory_Enemy();
            this.jouter = jouter;
            return this;
        }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
}

::GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Invader1().jinit_GD0GDObjectsFactory_Invader1_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

::GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Invader2().jinit_GD0GDObjectsFactory_Invader2_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

::GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Invader3().jinit_GD0GDObjectsFactory_Invader3_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Ship &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Ship";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Ship() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [this.globals.SHIP];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Ship_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Ship();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.ANIMATION_NAMES[index];
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Ship().jinit_GD0GDObjectsFactory_Ship_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Background &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Background";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Background() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Background_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Background();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Background().jinit_GD0GDObjectsFactory_Background_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Bullet &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Bullet";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Bullet() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Bullet_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Bullet();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Bullet().jinit_GD0GDObjectsFactory_Bullet_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Left &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Left";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Left() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Left_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Left();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Left().jinit_GD0GDObjectsFactory_Left_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Right &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Right";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Right() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Right_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Right();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Right().jinit_GD0GDObjectsFactory_Right_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Fire &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Fire";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Fire() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Fire_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Fire();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Fire().jinit_GD0GDObjectsFactory_Fire_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_ScoreTEXT &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_ScoreTEXT";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD0GDObjectsFactory_ScoreTEXT() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_ScoreTEXT_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD0GDObjectsFactory_ScoreTEXT();
            this.jouter = jouter;
            return this;
        }
}

::GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory";
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_ScoreTEXT().jinit_GD0GDObjectsFactory_ScoreTEXT_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_ScoreNUM &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_ScoreNUM";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD0GDObjectsFactory_ScoreNUM() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_ScoreNUM_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD0GDObjectsFactory_ScoreNUM();
            this.jouter = jouter;
            return this;
        }
}

::GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_ScoreNUM().jinit_GD0GDObjectsFactory_ScoreNUM_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_UFO &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_UFO";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_UFO() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_UFO_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_UFO();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_UFO().jinit_GD0GDObjectsFactory_UFO_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Bomb &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Bomb";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Bomb() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Bomb_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Bomb();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Bomb().jinit_GD0GDObjectsFactory_Bomb_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Count &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Count";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD0GDObjectsFactory_Count() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Count_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD0GDObjectsFactory_Count();
            this.jouter = jouter;
            return this;
        }
}

::GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Count().jinit_GD0GDObjectsFactory_Count_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            this.initFields_GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_BombTextNUM &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_BombTextNUM";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD0GDObjectsFactory_BombTextNUM() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_BombTextNUM_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD0GDObjectsFactory_BombTextNUM();
            this.jouter = jouter;
            return this;
        }
}

::GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_BombTextNUM().jinit_GD0GDObjectsFactory_BombTextNUM_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Base &lt;- class(::GDObject) {
    static jclassname = "GD0GDObjectsFactory_Base";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Base() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD0GDObjectsFactory_Base_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Base();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD0GDObjectsFactory_Base().jinit_GD0GDObjectsFactory_Base_4(this.jouter, width, height, name);
        }
        

        function jinit_GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Invader1 &lt;- class(::GD0GDObjectsFactory_Enemy) {
    static jclassname = "GD0GDObjectsFactory_Invader1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Invader1() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [this.globals.INVADER];
    }
        

        function jinit_GD0GDObjectsFactory_Invader1_4(jouter, width, height, name) {
            ::GD0GDObjectsFactory_Enemy.jinit_GD0GDObjectsFactory_Enemy_5.call(this, jouter, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Invader1();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.ANIMATION_NAMES[index];
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Invader2 &lt;- class(::GD0GDObjectsFactory_Enemy) {
    static jclassname = "GD0GDObjectsFactory_Invader2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Invader2() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function jinit_GD0GDObjectsFactory_Invader2_4(jouter, width, height, name) {
            ::GD0GDObjectsFactory_Enemy.jinit_GD0GDObjectsFactory_Enemy_5.call(this, jouter, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Invader2();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

//Generic GDObject
::GD0GDObjectsFactory_Invader3 &lt;- class(::GD0GDObjectsFactory_Enemy) {
    static jclassname = "GD0GDObjectsFactory_Invader3";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD0GDObjectsFactory_Invader3() {
            ;
            this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            this.ANIMATION_NAMES = [];
    }
        

        function jinit_GD0GDObjectsFactory_Invader3_4(jouter, width, height, name) {
            ::GD0GDObjectsFactory_Enemy.jinit_GD0GDObjectsFactory_Enemy_5.call(this, jouter, width, height, name, ::GD0SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD0GDObjectsFactory_Invader3();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutGDObjects name=Title
::GD1GDObjectsFactory &lt;- class(::JObject) {
    static jclassname = "GD1GDObjectsFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1GDObjectsFactory"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    pointFactory = null;
    basicColorUtil = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    BackgroundGDObjectFactory = null;
    TitleGDObjectFactory = null;
    Instruction1GDObjectFactory = null;
    Instruction2GDObjectFactory = null;
    Instruction1bGDObjectFactory = null;

    function initFields_GD1GDObjectsFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.BackgroundGDObjectFactory = ::GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory().jinit_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory_1(this);
        this.TitleGDObjectFactory = ::GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory().jinit_GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory_1(this);
        this.Instruction1GDObjectFactory = ::GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory().jinit_GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory_1(this);
        this.Instruction2GDObjectFactory = ::GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory().jinit_GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory_1(this);
        this.Instruction1bGDObjectFactory = ::GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory().jinit_GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory_1(this);
    }
    function staticGet_instance() {
        if (::GD1GDObjectsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GD1GDObjectsFactory);
            if (!("GD1GDObjectsFactory.instance" in ::jstatic)) {
                ::jstatic["GD1GDObjectsFactory.instance"] &lt;- null;
                ::jstatic["GD1GDObjectsFactory.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1GDObjectsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD1GDObjectsFactory);
        ::jstatic["GD1GDObjectsFactory.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1GDObjectsFactory, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD1GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD1GDObjectsFactory);
        if ((::GD1GDObjectsFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1GDObjectsFactory.staticSet_instance(::GD1GDObjectsFactory().jinit_GD1GDObjectsFactory_0());
        }
        return ::GD1GDObjectsFactory.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD1GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD1GDObjectsFactory);
        return ::GD1GDObjectsFactory.staticGet_instance();
    }
    

    function jinit_GD1GDObjectsFactory_0() {
        if (::GD1GDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GD1GDObjectsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1GDObjectsFactory();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
}

//ObjectsGroups - GDObject
::GD1GDObjectsFactory_Enemy &lt;- class(::GDObject) {
    static jclassname = "GD1GDObjectsFactory_Enemy";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD1GDObjectsFactory_Enemy() {
            ;
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function jinit_GD1GDObjectsFactory_Enemy_5(jouter, width, height, name, type_) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, type_);
            this.initFields_GD1GDObjectsFactory_Enemy();
            this.jouter = jouter;
            return this;
        }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
}

//Generic GDObject
::GD1GDObjectsFactory_Background &lt;- class(::GDObject) {
    static jclassname = "GD1GDObjectsFactory_Background";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;
    ANIMATION_NAMES = null;

    function initFields_GD1GDObjectsFactory_Background() {
            ;
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
            this.ANIMATION_NAMES = [];
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD1GDObjectsFactory_Background_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::GD1SpecialAnimationGlobals.getInstance_0().SPRITE);
            this.initFields_GD1GDObjectsFactory_Background();
            this.jouter = jouter;
            return this;
        }
        

        function getAnimationFromIndex_1(index) {
            return this.stringUtil.EMPTY_STRING;
        }
        

        function getAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (local index = 0; (index &lt; size); index++) {
                if ((::jcall(this.tsUtil, "compareTo_2", this.ANIMATION_NAMES[index], animationName) == 0)) {
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw ::RuntimeException().jinit_RuntimeException_1(animationName);
        }
        

        function setAnimation_1(animationName) {
            local size = this.ANIMATION_NAMES.len();
            for (local index = 0; (index &lt; size); index++) {
                if ((this.ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index;
                        return true;
                    } else if ((this.ANIMATION_NAMES.len() == 1)) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
            return false;
        }
}

::GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD1GDObjectsFactory_Background().jinit_GD1GDObjectsFactory_Background_4(this.jouter, width, height, name);
        }
        

        function jinit_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD1GDObjectsFactory_Title &lt;- class(::GDObject) {
    static jclassname = "GD1GDObjectsFactory_Title";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD1GDObjectsFactory_Title() {
            ;
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD1GDObjectsFactory_Title_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD1GDObjectsFactory_Title();
            this.jouter = jouter;
            return this;
        }
}

::GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD1GDObjectsFactory_Title().jinit_GD1GDObjectsFactory_Title_4(this.jouter, width, height, name);
        }
        

        function jinit_GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD1GDObjectsFactory_Instruction1 &lt;- class(::GDObject) {
    static jclassname = "GD1GDObjectsFactory_Instruction1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD1GDObjectsFactory_Instruction1() {
            ;
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        }
        

        function jinit_GD1GDObjectsFactory_Instruction1_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD1GDObjectsFactory_Instruction1();
            this.jouter = jouter;
            return this;
        }
}

::GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD1GDObjectsFactory_Instruction1().jinit_GD1GDObjectsFactory_Instruction1_4(this.jouter, width, height, name);
        }
        

        function jinit_GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD1GDObjectsFactory_Instruction2 &lt;- class(::GDObject) {
    static jclassname = "GD1GDObjectsFactory_Instruction2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD1GDObjectsFactory_Instruction2() {
            ;
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD1GDObjectsFactory_Instruction2_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD1GDObjectsFactory_Instruction2();
            this.jouter = jouter;
            return this;
        }
}

::GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD1GDObjectsFactory_Instruction2().jinit_GD1GDObjectsFactory_Instruction2_4(this.jouter, width, height, name);
        }
        

        function jinit_GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}

//Generic GDObject
::GD1GDObjectsFactory_Instruction1b &lt;- class(::GDObject) {
    static jclassname = "GD1GDObjectsFactory_Instruction1b";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    globals = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GD1GDObjectsFactory_Instruction1b() {
            ;
            this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
        

        function jinit_GD1GDObjectsFactory_Instruction1b_4(jouter, width, height, name) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, ::StringUtil.getInstance_0().EMPTY_STRING);
            this.initFields_GD1GDObjectsFactory_Instruction1b();
            this.jouter = jouter;
            return this;
        }
}

::GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory &lt;- class(::GDObjectFactory) {
    static jclassname = "GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory() {
            ;
    }
        

        function get_3(width, height, name) {
            return ::GD1GDObjectsFactory_Instruction1b().jinit_GD1GDObjectsFactory_Instruction1b_4(this.jouter, width, height, name);
        }
        

        function jinit_GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory_1(jouter) {
            ::GDObjectFactory.jinit_GDObjectFactory_0.call(this);
            this.initFields_GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory();
            this.jouter = jouter;
            return this;
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
