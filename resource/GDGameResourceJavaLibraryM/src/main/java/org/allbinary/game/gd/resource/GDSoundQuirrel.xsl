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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDBombLaserretro003Sound &lt;- class(::CompositeSound) {
    static jclassname = "GDBombLaserretro003Sound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDBombLaserretro003Sound"];

    function initFields_GDBombLaserretro003Sound() {
    }
    function staticGet_soundInterface() {
        if (::GDBombLaserretro003Sound.jclinitstate[0] != 3) {
            ::jclinit(::GDBombLaserretro003Sound);
            if (!("GDBombLaserretro003Sound.soundInterface" in ::jstatic)) {
                ::jstatic["GDBombLaserretro003Sound.soundInterface"] &lt;- null;
                ::jstatic["GDBombLaserretro003Sound.soundInterface"] &lt;- ::GDBombLaserretro003Sound().jinit_GDBombLaserretro003Sound_0();
            }
        }
        return ::jstatic["GDBombLaserretro003Sound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDBombLaserretro003Sound.jclinitstate[0] != 3) ::jclinit(::GDBombLaserretro003Sound);
        ::jstatic["GDBombLaserretro003Sound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDBombLaserretro003Sound, ["soundInterface"]);
    }
    

    function jinit_GDBombLaserretro003Sound_0() {
        if (::GDBombLaserretro003Sound.jclinitstate[0] != 3) ::jclinit(::GDBombLaserretro003Sound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDBombLaserretro003Sound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDBombLaserretro003Sound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDLaserretro004Sound &lt;- class(::CompositeSound) {
    static jclassname = "GDLaserretro004Sound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDLaserretro004Sound"];

    function initFields_GDLaserretro004Sound() {
    }
    function staticGet_soundInterface() {
        if (::GDLaserretro004Sound.jclinitstate[0] != 3) {
            ::jclinit(::GDLaserretro004Sound);
            if (!("GDLaserretro004Sound.soundInterface" in ::jstatic)) {
                ::jstatic["GDLaserretro004Sound.soundInterface"] &lt;- null;
                ::jstatic["GDLaserretro004Sound.soundInterface"] &lt;- ::GDLaserretro004Sound().jinit_GDLaserretro004Sound_0();
            }
        }
        return ::jstatic["GDLaserretro004Sound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDLaserretro004Sound.jclinitstate[0] != 3) ::jclinit(::GDLaserretro004Sound);
        ::jstatic["GDLaserretro004Sound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDLaserretro004Sound, ["soundInterface"]);
    }
    

    function jinit_GDLaserretro004Sound_0() {
        if (::GDLaserretro004Sound.jclinitstate[0] != 3) ::jclinit(::GDLaserretro004Sound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDLaserretro004Sound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDLaserretro004Sound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDLowrandomSound &lt;- class(::CompositeSound) {
    static jclassname = "GDLowrandomSound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDLowrandomSound"];

    function initFields_GDLowrandomSound() {
    }
    function staticGet_soundInterface() {
        if (::GDLowrandomSound.jclinitstate[0] != 3) {
            ::jclinit(::GDLowrandomSound);
            if (!("GDLowrandomSound.soundInterface" in ::jstatic)) {
                ::jstatic["GDLowrandomSound.soundInterface"] &lt;- null;
                ::jstatic["GDLowrandomSound.soundInterface"] &lt;- ::GDLowrandomSound().jinit_GDLowrandomSound_0();
            }
        }
        return ::jstatic["GDLowrandomSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDLowrandomSound.jclinitstate[0] != 3) ::jclinit(::GDLowrandomSound);
        ::jstatic["GDLowrandomSound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDLowrandomSound, ["soundInterface"]);
    }
    

    function jinit_GDLowrandomSound_0() {
        if (::GDLowrandomSound.jclinitstate[0] != 3) ::jclinit(::GDLowrandomSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDLowrandomSound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDLowrandomSound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDRetroExplosionShort07Sound &lt;- class(::CompositeSound) {
    static jclassname = "GDRetroExplosionShort07Sound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRetroExplosionShort07Sound"];

    function initFields_GDRetroExplosionShort07Sound() {
    }
    function staticGet_soundInterface() {
        if (::GDRetroExplosionShort07Sound.jclinitstate[0] != 3) {
            ::jclinit(::GDRetroExplosionShort07Sound);
            if (!("GDRetroExplosionShort07Sound.soundInterface" in ::jstatic)) {
                ::jstatic["GDRetroExplosionShort07Sound.soundInterface"] &lt;- null;
                ::jstatic["GDRetroExplosionShort07Sound.soundInterface"] &lt;- ::GDRetroExplosionShort07Sound().jinit_GDRetroExplosionShort07Sound_0();
            }
        }
        return ::jstatic["GDRetroExplosionShort07Sound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDRetroExplosionShort07Sound.jclinitstate[0] != 3) ::jclinit(::GDRetroExplosionShort07Sound);
        ::jstatic["GDRetroExplosionShort07Sound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRetroExplosionShort07Sound, ["soundInterface"]);
    }
    

    function jinit_GDRetroExplosionShort07Sound_0() {
        if (::GDRetroExplosionShort07Sound.jclinitstate[0] != 3) ::jclinit(::GDRetroExplosionShort07Sound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDRetroExplosionShort07Sound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDRetroExplosionShort07Sound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDRetroExplosionShort08Sound &lt;- class(::CompositeSound) {
    static jclassname = "GDRetroExplosionShort08Sound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRetroExplosionShort08Sound"];

    function initFields_GDRetroExplosionShort08Sound() {
    }
    function staticGet_soundInterface() {
        if (::GDRetroExplosionShort08Sound.jclinitstate[0] != 3) {
            ::jclinit(::GDRetroExplosionShort08Sound);
            if (!("GDRetroExplosionShort08Sound.soundInterface" in ::jstatic)) {
                ::jstatic["GDRetroExplosionShort08Sound.soundInterface"] &lt;- null;
                ::jstatic["GDRetroExplosionShort08Sound.soundInterface"] &lt;- ::GDRetroExplosionShort08Sound().jinit_GDRetroExplosionShort08Sound_0();
            }
        }
        return ::jstatic["GDRetroExplosionShort08Sound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDRetroExplosionShort08Sound.jclinitstate[0] != 3) ::jclinit(::GDRetroExplosionShort08Sound);
        ::jstatic["GDRetroExplosionShort08Sound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRetroExplosionShort08Sound, ["soundInterface"]);
    }
    

    function jinit_GDRetroExplosionShort08Sound_0() {
        if (::GDRetroExplosionShort08Sound.jclinitstate[0] != 3) ::jclinit(::GDRetroExplosionShort08Sound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDRetroExplosionShort08Sound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDRetroExplosionShort08Sound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDRetroExplosionShort10Sound &lt;- class(::CompositeSound) {
    static jclassname = "GDRetroExplosionShort10Sound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRetroExplosionShort10Sound"];

    function initFields_GDRetroExplosionShort10Sound() {
    }
    function staticGet_soundInterface() {
        if (::GDRetroExplosionShort10Sound.jclinitstate[0] != 3) {
            ::jclinit(::GDRetroExplosionShort10Sound);
            if (!("GDRetroExplosionShort10Sound.soundInterface" in ::jstatic)) {
                ::jstatic["GDRetroExplosionShort10Sound.soundInterface"] &lt;- null;
                ::jstatic["GDRetroExplosionShort10Sound.soundInterface"] &lt;- ::GDRetroExplosionShort10Sound().jinit_GDRetroExplosionShort10Sound_0();
            }
        }
        return ::jstatic["GDRetroExplosionShort10Sound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDRetroExplosionShort10Sound.jclinitstate[0] != 3) ::jclinit(::GDRetroExplosionShort10Sound);
        ::jstatic["GDRetroExplosionShort10Sound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRetroExplosionShort10Sound, ["soundInterface"]);
    }
    

    function jinit_GDRetroExplosionShort10Sound_0() {
        if (::GDRetroExplosionShort10Sound.jclinitstate[0] != 3) ::jclinit(::GDRetroExplosionShort10Sound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDRetroExplosionShort10Sound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDRetroExplosionShort10Sound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDTwotone2Sound &lt;- class(::CompositeSound) {
    static jclassname = "GDTwotone2Sound";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDTwotone2Sound"];

    function initFields_GDTwotone2Sound() {
    }
    function staticGet_soundInterface() {
        if (::GDTwotone2Sound.jclinitstate[0] != 3) {
            ::jclinit(::GDTwotone2Sound);
            if (!("GDTwotone2Sound.soundInterface" in ::jstatic)) {
                ::jstatic["GDTwotone2Sound.soundInterface"] &lt;- null;
                ::jstatic["GDTwotone2Sound.soundInterface"] &lt;- ::GDTwotone2Sound().jinit_GDTwotone2Sound_0();
            }
        }
        return ::jstatic["GDTwotone2Sound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GDTwotone2Sound.jclinitstate[0] != 3) ::jclinit(::GDTwotone2Sound);
        ::jstatic["GDTwotone2Sound.soundInterface"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDTwotone2Sound, ["soundInterface"]);
    }
    

    function jinit_GDTwotone2Sound_0() {
        if (::GDTwotone2Sound.jclinitstate[0] != 3) ::jclinit(::GDTwotone2Sound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        this.initFields_GDTwotone2Sound();
        return this;
    }
    

    function getInstance_0() {
        return ::GDTwotone2Sound.staticGet_soundInterface();
    }
    

    function getDuration_0() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
