<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:key name="factoryGroupsByName" match="game/objectsGroups | game/layouts/objectsGroups" use="name" />

    <xsl:template name="object-factory">
        <xsl:param name="layoutIndex" select="'Globals'" />
        <xsl:variable name="global" select="$layoutIndex = 'Globals'" />
        <xsl:variable name="className" select="concat('GD', $layoutIndex, 'GDObjectsFactory')" />
        <xsl:variable name="globalsType">
            <xsl:choose>
                <xsl:when test="$global">GDGameGlobals</xsl:when>
                <xsl:otherwise><xsl:value-of select="concat('GD', $layoutIndex, 'SpecialAnimationGlobals')" /></xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:text>// Generated Code Do Not Modify
using System;
using Graphics = javax.microedition.lcdui.Graphics;
using GDBehaviorUtil = org.allbinary.game.layer.behavior.GDBehaviorUtil;
using SoftJoystickInterface = org.allbinary.game.layer.SoftJoystickInterface;
using GDConfig = org.allbinary.game.layout.GDConfig;
using GDObject = org.allbinary.game.layout.GDObject;
using GDObjectFactory = org.allbinary.game.layout.GDObjectFactory;
using GDUtil = org.allbinary.game.layout.GDUtil;
using GPoint = org.allbinary.graphics.GPoint;
using PointFactory = org.allbinary.graphics.PointFactory;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using NullUtil = org.allbinary.logic.NullUtil;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using CommonStrings = org.allbinary.@string.CommonStrings;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text>
{
</xsl:text>
        <xsl:choose>
            <xsl:when test="$global">
                <xsl:text>    private static readonly </xsl:text><xsl:value-of select="$className" /><xsl:text> instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstanceOrCreate()
    {
        return instance;
    }

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        return instance;
    }
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>    private static object instance = NullUtil.getInstance().NULL_OBJECT;

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstanceOrCreate()
    {
        if (instance == NullUtil.getInstance().NULL_OBJECT) {
            instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();
        }
        return (</xsl:text><xsl:value-of select="$className" /><xsl:text>) instance;
    }

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        return (</xsl:text><xsl:value-of select="$className" /><xsl:text>) instance;
    }
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly CommonStrings commonStrings = CommonStrings.getInstance();
    private readonly StringUtil stringUtil = StringUtil.getInstance();
    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    private readonly GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();
    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private readonly </xsl:text><xsl:value-of select="$globalsType" /><xsl:text> globals = </xsl:text><xsl:value-of select="$globalsType" /><xsl:text>.getInstance();
</xsl:text>
        <xsl:for-each select="/game/objectsGroups | /game/layouts/objectsGroups">
            <xsl:if test="generate-id() = generate-id(key('factoryGroupsByName', name)[1])">
                <xsl:call-template name="object-group">
                    <xsl:with-param name="className" select="$className" />
                    <xsl:with-param name="scope" select="current()/.." />
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:call-template name="object-class">
                <xsl:with-param name="className" select="$className" />
                <xsl:with-param name="globalsType" select="$globalsType" />
            </xsl:call-template>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
            <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList = new BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    private </xsl:text><xsl:value-of select="$className" /><xsl:text>()
    {
</xsl:text>
        <xsl:for-each select="objects">
            <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory(this);
</xsl:text>
        </xsl:for-each>
        <xsl:if test="not($global)">
            <xsl:text>        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="groupName" select="name" />
            <xsl:for-each select="objects">
                <xsl:text>        this.</xsl:text><xsl:value-of select="$groupName" /><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:if test="not($global)">
            <xsl:text>        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
        </xsl:if>
        <xsl:text>    }
</xsl:text>
        <xsl:for-each select="objectsGroups">
            <xsl:call-template name="object-group-lookups" />
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>

    <xsl:template name="object-group">
        <xsl:param name="className" />
        <xsl:param name="scope" />
        <xsl:variable name="firstMember" select="objects[1]/name" />
        <xsl:variable name="members" select="$scope/objects[name = $firstMember] | /game/objects[name = $firstMember and not($scope/objects[name = $firstMember])]" />
        <xsl:text>
    public class @</xsl:text><xsl:value-of select="name" /><xsl:text> : GDObject
    {
        internal readonly StringUtil stringUtil = StringUtil.getInstance();

        public @</xsl:text><xsl:value-of select="name" /><xsl:text>(</xsl:text><xsl:value-of select="$className" /><xsl:text> outer, int width, int height, string name, string type)
            : base(width, height, name, type) { }
</xsl:text>
        <xsl:for-each select="$members[1]">
            <xsl:call-template name="object-variable-fields" />
            <xsl:call-template name="object-reset" />
        </xsl:for-each>
        <xsl:if test="not($members)">
            <xsl:call-template name="object-reset">
                <xsl:with-param name="variables" select="/.." />
            </xsl:call-template>
        </xsl:if>
        <xsl:text>    }
</xsl:text>
    </xsl:template>

    <xsl:template name="object-group-lookups">
        <xsl:text>
    public virtual int get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(string name)
    {
</xsl:text>
        <xsl:for-each select="objects">
            <xsl:text>        if (name == this.globals.</xsl:text><xsl:call-template name="object-name-constant" /><xsl:text>) {
            return </xsl:text><xsl:value-of select="position() - 1" /><xsl:text>;
        }
</xsl:text>
        </xsl:for-each>
        <xsl:text>        throw new SystemException("Missing index for Name: " + name);
    }

    public virtual string get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(string name)
    {
</xsl:text>
        <xsl:for-each select="objects">
            <xsl:variable name="constant"><xsl:call-template name="object-name-constant" /></xsl:variable>
            <xsl:text>        if (name == this.globals.</xsl:text><xsl:value-of select="$constant" /><xsl:text>) {
            return this.globals.</xsl:text><xsl:value-of select="$constant" /><xsl:text>;
        }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="constant"><xsl:call-template name="object-name-constant" /></xsl:variable>
            <xsl:text>        if (name.Equals(this.globals.</xsl:text><xsl:value-of select="$constant" /><xsl:text>)) {
            return this.globals.</xsl:text><xsl:value-of select="$constant" /><xsl:text>;
        }
</xsl:text>
        </xsl:for-each>
        <xsl:text>        throw new SystemException("Missing Name: " + name);
    }
</xsl:text>
    </xsl:template>

    <xsl:template name="object-name-constant">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="name" />
        </xsl:call-template>
        <xsl:text>_OBJECT_NAME</xsl:text>
    </xsl:template>

    <xsl:template name="object-class">
        <xsl:param name="className" />
        <xsl:param name="globalsType" />
        <xsl:variable name="name" select="name" />
        <xsl:variable name="type" select="type" />
        <xsl:variable name="particle" select="$type = 'ParticleSystem::ParticleEmitter'" />
        <xsl:variable name="joystick" select="$type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" />
        <xsl:variable name="group" select="(../objectsGroups[objects/name = $name] | /game/layouts/objectsGroups[objects/name = $name and not(current()/../objectsGroups[objects/name = $name])])[1]" />
        <xsl:variable name="parent">
            <xsl:choose>
                <xsl:when test="$group and not($particle)"><xsl:text>@</xsl:text><xsl:value-of select="$group/name" /></xsl:when>
                <xsl:otherwise>GDObject</xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:text>
    public class @</xsl:text><xsl:value-of select="$name" /><xsl:text> : </xsl:text><xsl:value-of select="$parent" />
        <xsl:if test="$joystick"><xsl:text>, SoftJoystickInterface</xsl:text></xsl:if>
        <xsl:text>
    {
        internal readonly StringUtil stringUtil = StringUtil.getInstance();
</xsl:text>
        <xsl:if test="not($particle) and not($group)">
            <xsl:call-template name="object-variable-fields" />
            <xsl:call-template name="object-reset" />
        </xsl:if>
        <xsl:if test="animations and not($particle)">
            <xsl:text>        public readonly string[] ANIMATION_NAMES;
</xsl:text>
        </xsl:if>
        <xsl:text>
        public @</xsl:text><xsl:value-of select="$name" /><xsl:text>(</xsl:text><xsl:value-of select="$className" /><xsl:text> outer, int width, int height, string name)
            : base(</xsl:text>
        <xsl:if test="$group and not($particle)"><xsl:text>outer, </xsl:text></xsl:if>
        <xsl:text>width, height, name, </xsl:text>
        <xsl:choose>
            <xsl:when test="$particle or string-length($type) = 0 or $type = 'TextObject::Text' or $type = 'TextInput::TextInputObject' or $type = 'PanelSpriteSlider::PanelSpriteSlider' or $type = 'SelectBox::SelectBox'">
                <xsl:text>StringUtil.getInstance().EMPTY_STRING</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$globalsType" /><xsl:text>.getInstance().</xsl:text>
                <xsl:call-template name="upper-case">
                    <xsl:with-param name="text" select="translate($type, ':', '_')" />
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>)
        {
</xsl:text>
        <xsl:if test="animations and not($particle)">
            <xsl:text>            this.ANIMATION_NAMES = new string[] {
</xsl:text>
            <xsl:for-each select="animations[string-length(name) &gt; 0]">
                <xsl:text>                </xsl:text><xsl:value-of select="$globalsType" /><xsl:text>.getInstance().</xsl:text>
                <xsl:call-template name="upper-case">
                    <xsl:with-param name="text" select="translate(translate(name, ' ', '_'), '&quot;', '')" />
                </xsl:call-template>
                <xsl:text>,
</xsl:text>
            </xsl:for-each>
            <xsl:text>            };
</xsl:text>
        </xsl:if>
        <xsl:if test="not($particle)">
            <xsl:for-each select="behaviors[type = 'PathfindingBehavior::PathfindingBehavior' or type = 'DraggableBehavior::Draggable']">
                <xsl:variable name="behaviorName">
                    <xsl:call-template name="upper-case">
                        <xsl:with-param name="text" select="name" />
                    </xsl:call-template>
                </xsl:variable>
                <xsl:text>            int behaviorIndex</xsl:text><xsl:value-of select="position()" /><xsl:text> = outer.gdBehaviorUtil.</xsl:text><xsl:value-of select="$behaviorName" /><xsl:text>_BEHAVIOR_INDEX;
            this.behaviorArray[behaviorIndex</xsl:text><xsl:value-of select="position()" /><xsl:text>] = outer.gdBehaviorUtil.getInstance(behaviorIndex</xsl:text><xsl:value-of select="position()" /><xsl:text>);
            this.isBehaviorEnabledArray[behaviorIndex</xsl:text><xsl:value-of select="position()" /><xsl:text>] = true;
            this.hasBehaviorArray[behaviorIndex</xsl:text><xsl:value-of select="position()" /><xsl:text>] = true;
</xsl:text>
            </xsl:for-each>
            <xsl:if test="$group">
                <xsl:call-template name="object-variable-assignments" />
            </xsl:if>
        </xsl:if>
        <xsl:text>        }
</xsl:text>
        <xsl:choose>
            <xsl:when test="$particle">
                <xsl:text>
        public override int Width(Graphics graphics) { return 0; }
        public override int Height(Graphics graphics) { return 0; }
        public virtual string String() { return this.stringUtil.EMPTY_STRING; }
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:if test="animations">
                    <xsl:call-template name="object-animation-methods" />
                </xsl:if>
                <xsl:if test="$joystick">
                    <xsl:call-template name="object-joystick-methods" />
                </xsl:if>
                <xsl:if test="$type = 'Scrollbar::Scrollbar'">
                    <xsl:text>
        private int scrollPositionValue;

        public virtual void setScrollPosition(int scrollPositionValue) { this.scrollPositionValue = scrollPositionValue; }
        public virtual int ScrollPosition() { return this.scrollPositionValue; }
</xsl:text>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>    }

    public class </xsl:text><xsl:value-of select="$name" /><xsl:text>GDObjectClassGDObjectFactory : GDObjectFactory
    {
        private readonly </xsl:text><xsl:value-of select="$className" /><xsl:text> outer;

        public </xsl:text><xsl:value-of select="$name" /><xsl:text>GDObjectClassGDObjectFactory(</xsl:text><xsl:value-of select="$className" /><xsl:text> outer)
        {
            this.outer = outer;
        }

        public override GDObject get(int width, int height, string name)
        {
            return new @</xsl:text><xsl:value-of select="$name" /><xsl:text>(this.outer, width, height, name);
        }
    }

    public readonly GDObjectFactory </xsl:text><xsl:value-of select="$name" /><xsl:text>GDObjectFactory;
</xsl:text>
    </xsl:template>

    <xsl:template name="object-animation-methods">
        <xsl:text>
        public override string getAnimationFromIndex(int index)
        {
            return </xsl:text>
        <xsl:choose>
            <xsl:when test="animations[string-length(name) &gt; 0]">this.ANIMATION_NAMES[index]</xsl:when>
            <xsl:otherwise>this.stringUtil.EMPTY_STRING</xsl:otherwise>
        </xsl:choose>
        <xsl:text>;
        }

        public override string getAnimation(string animationName)
        {
            foreach (string candidate in this.ANIMATION_NAMES) {
                if (ReferenceEquals(candidate, animationName)) {
                    return candidate;
                }
            }
            foreach (string candidate in this.ANIMATION_NAMES) {
                if (string.Equals(candidate, animationName, StringComparison.Ordinal)) {
                    return candidate;
                }
            }
            throw new SystemException(animationName);
        }

        public override bool setAnimation(string animationName)
        {
            for (int index = 0; index &lt; this.ANIMATION_NAMES.Length; index++) {
                if (this.ANIMATION_NAMES[index] == animationName) {
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    }
                    return this.ANIMATION_NAMES.Length == 1;
                }
            }
            return false;
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="object-joystick-methods">
        <xsl:variable name="radius" select="(//eventsFunctionsExtensions[name = 'SpriteMultitouchJoystick']/eventsBasedObjects/objects/behaviors/DeadZoneRadius)[1]" />
        <xsl:text>
        private int id;
        private GPoint point = PointFactory.getInstance().ZERO_ZERO;
        private float stickForceX;
        private float stickForceY;
        private readonly float deadZoneRadius = </xsl:text>
        <xsl:choose>
            <xsl:when test="$radius"><xsl:value-of select="$radius" /><xsl:text>f / 2</xsl:text></xsl:when>
            <xsl:otherwise>0f</xsl:otherwise>
        </xsl:choose>
        <xsl:text>;

        public void setId(int id) { this.id = id; }
        public int getId() { return this.id; }
        public void setPoint(GPoint point) { this.point = point; }
        public GPoint getPoint() { return this.point; }
        public void setStickForceX(float stickForceX) { this.stickForceX = stickForceX; }
        public void setStickForceY(float stickForceY) { this.stickForceY = stickForceY; }
        public float StickForceX() { return this.stickForceX; }
        public float StickForceY() { return this.stickForceY; }
        public virtual float DeadZoneRadius() { return this.deadZoneRadius; }
</xsl:text>
    </xsl:template>

    <xsl:template name="object-variable-fields">
        <xsl:for-each select="variables[type = 'string' or type = 'number' or type = 'boolean' or type = 'array']">
            <xsl:variable name="fieldType"><xsl:call-template name="object-variable-type" /></xsl:variable>
            <xsl:if test="$fieldType = 'string[]'">
                <xsl:text>        public int </xsl:text><xsl:value-of select="name" /><xsl:text>Index;
</xsl:text>
            </xsl:if>
            <xsl:text>        public </xsl:text><xsl:value-of select="$fieldType" /><xsl:text> @</xsl:text><xsl:value-of select="name" /><xsl:text> = </xsl:text>
            <xsl:call-template name="object-variable-value">
                <xsl:with-param name="fieldType" select="$fieldType" />
            </xsl:call-template>
            <xsl:text>;
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="object-reset">
        <xsl:param name="variables" select="variables" />
        <xsl:text>
        public override void reset()
        {
</xsl:text>
        <xsl:call-template name="object-variable-assignments">
            <xsl:with-param name="variables" select="$variables" />
        </xsl:call-template>
        <xsl:text>            this.initialVariables.reset();
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="object-variable-assignments">
        <xsl:param name="variables" select="variables" />
        <xsl:for-each select="$variables[(type = 'string' or type = 'number' or type = 'boolean' or type = 'array') and not(type = 'number' and contains(name, 'scale'))]">
            <xsl:variable name="fieldType"><xsl:call-template name="object-variable-type" /></xsl:variable>
            <xsl:text>            this.@</xsl:text><xsl:value-of select="name" /><xsl:text> = </xsl:text>
            <xsl:call-template name="object-variable-value">
                <xsl:with-param name="fieldType" select="$fieldType" />
            </xsl:call-template>
            <xsl:text>;
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="object-variable-type">
        <xsl:variable name="lowerName">
            <xsl:call-template name="lower-case"><xsl:with-param name="text" select="name" /></xsl:call-template>
        </xsl:variable>
        <xsl:choose>
            <xsl:when test="type = 'string' and number(value) = value">float</xsl:when>
            <xsl:when test="type = 'string'">string</xsl:when>
            <xsl:when test="type = 'boolean'">bool</xsl:when>
            <xsl:when test="type = 'array' and contains(name, 'BoolArray')">bool[]</xsl:when>
            <xsl:when test="type = 'array' and contains(name, 'IntArray')">int[]</xsl:when>
            <xsl:when test="type = 'array' and contains(name, 'LongArray')">long[]</xsl:when>
            <xsl:when test="type = 'array'">string[]</xsl:when>
            <xsl:when test="contains($lowerName, '_speed')">float</xsl:when>
            <xsl:when test="contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'MAX_VALUE') or contains(name, 'score')">long</xsl:when>
            <xsl:otherwise>int</xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="object-variable-value">
        <xsl:param name="fieldType" />
        <xsl:variable name="lowerName">
            <xsl:call-template name="lower-case"><xsl:with-param name="text" select="name" /></xsl:call-template>
        </xsl:variable>
        <xsl:choose>
            <xsl:when test="type = 'array'">
                <xsl:text>new </xsl:text><xsl:value-of select="$fieldType" /><xsl:text> { </xsl:text>
                <xsl:for-each select="children">
                    <xsl:choose>
                        <xsl:when test="$fieldType = 'string[]'">
                            <xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="value" /></xsl:call-template>
                        </xsl:when>
                        <xsl:when test="$fieldType = 'int[]' and contains(value, ';')">
                            <xsl:text>BasicColorUtil.getInstance().getARGB(255, </xsl:text><xsl:value-of select="translate(translate(value, '\&quot;', ''), ';', ',')" /><xsl:text>)</xsl:text>
                        </xsl:when>
                        <xsl:when test="$fieldType = 'long[]' and value = '9223372036854776000'">long.MaxValue</xsl:when>
                        <xsl:otherwise><xsl:value-of select="value" /></xsl:otherwise>
                    </xsl:choose>
                    <xsl:text>, </xsl:text>
                </xsl:for-each>
                <xsl:text>}</xsl:text>
            </xsl:when>
            <xsl:when test="$fieldType = 'string'">
                <xsl:variable name="raw" select="string(value)" />
                <xsl:choose>
                    <xsl:when test="string-length($raw) = 0">StringUtil.getInstance().EMPTY_STRING</xsl:when>
                    <xsl:when test="starts-with($raw, '&quot;') and substring($raw, string-length($raw)) = '&quot;'">
                        <xsl:value-of select="$raw" />
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="$raw" /></xsl:call-template>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="$fieldType = 'long' and value = '9223372036854776000'">long.MaxValue</xsl:when>
            <xsl:otherwise>
                <xsl:choose>
                    <xsl:when test="string-length(value) = 0 and $fieldType = 'bool'">false</xsl:when>
                    <xsl:when test="string-length(value) = 0">0</xsl:when>
                    <xsl:otherwise><xsl:value-of select="value" /></xsl:otherwise>
                </xsl:choose>
                <xsl:if test="$fieldType = 'float'"><xsl:text>f</xsl:text></xsl:if>
                <xsl:if test="type = 'number' and contains($lowerName, 'speed')">
                    <xsl:text> * GDConfig.getInstance().getScaleHack()</xsl:text>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="object-csharp-string">
        <xsl:param name="text" />
        <xsl:variable name="backslashes">
            <xsl:call-template name="string-replace-all">
                <xsl:with-param name="text" select="$text" />
                <xsl:with-param name="find" select="'\'" />
                <xsl:with-param name="replacementText" select="'\\'" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="quotes">
            <xsl:call-template name="string-replace-all">
                <xsl:with-param name="text" select="$backslashes" />
                <xsl:with-param name="find" select="'&quot;'" />
                <xsl:with-param name="replacementText" select="'\&quot;'" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:text>"</xsl:text>
        <xsl:call-template name="string-replace-all">
            <xsl:with-param name="text" select="$quotes" />
            <xsl:with-param name="find" select="'&#10;'" />
            <xsl:with-param name="replacementText" select="'\n'" />
        </xsl:call-template>
        <xsl:text>"</xsl:text>
    </xsl:template>
</xsl:stylesheet>

