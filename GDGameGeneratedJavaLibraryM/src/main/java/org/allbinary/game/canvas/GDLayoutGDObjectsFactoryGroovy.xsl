<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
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

//LayoutGDObjects name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0GDObjectsFactory {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0GDObjectsFactory getInstanceOrCreate() {
        if (GD0GDObjectsFactory.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0GDObjectsFactory.instance = new GD0GDObjectsFactory();
        }
        return ((GD0GDObjectsFactory) GD0GDObjectsFactory.instance);
    }

    public static GD0GDObjectsFactory getInstance() {
        return ((GD0GDObjectsFactory) GD0GDObjectsFactory.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    //ObjectsGroups - GDObject
    public class </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> extends GDObject {
        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        public </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>(final int width, final int height, final String name, final String type) {
            super(width, height, name, type);
        }

        //objectsClassPropertyGDObjects
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

    }

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> extends </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {this.globals.@INVADER};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.ANIMATION_NAMES[index];
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> extends </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> extends </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {this.globals.@SHIP};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.ANIMATION_NAMES[index];
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class UFO extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public UFO(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class UFOGDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new UFO(width, height, name);
        }

    }

    public final GDObjectFactory UFOGDObjectFactory = new UFOGDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectFactory = new </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> extends GDObject {
        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD0SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectClassGDObjectFactory();

    //objects - all - //objectsClassPropertyGDObjects - END
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectFactoryList = new BasicArrayListD();

    private GD0GDObjectsFactory() {
        this.logUtil.putF(this.commonStrings.@START, this, this.commonStrings.@CONSTRUCTOR);
        //objectsGroups - START
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectFactory);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectFactory);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectFactory);
        //objectsGroups - END
        this.logUtil.putF(this.commonStrings.@END, this, this.commonStrings.@CONSTRUCTOR);
    }

    //objectsGroups - START
    public int get</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index(final String name) {
        if (name === this.globals.@INVADER1_OBJECT_NAME) {
            return 0;
        } else if (name === this.globals.@INVADER2_OBJECT_NAME) {
            return 1;
        } else if (name === this.globals.@INVADER3_OBJECT_NAME) {
            return 2;
        }
        throw new RuntimeException('Missing index for Name: ' + name);
    }

    public String get</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Name(final String name) {
        if (name === this.globals.@INVADER1_OBJECT_NAME) {
            return this.globals.@INVADER1_OBJECT_NAME;
        } else if (name === this.globals.@INVADER2_OBJECT_NAME) {
            return this.globals.@INVADER2_OBJECT_NAME;
        } else if (name === this.globals.@INVADER3_OBJECT_NAME) {
            return this.globals.@INVADER3_OBJECT_NAME;
        } else if (name.equals(this.globals.@INVADER1_OBJECT_NAME)) {
            return this.globals.@INVADER1_OBJECT_NAME;
        } else if (name.equals(this.globals.@INVADER2_OBJECT_NAME)) {
            return this.globals.@INVADER2_OBJECT_NAME;
        } else if (name.equals(this.globals.@INVADER3_OBJECT_NAME)) {
            return this.globals.@INVADER3_OBJECT_NAME;
        }
        throw new RuntimeException('Missing Name: ' + name);
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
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

//LayoutGDObjects name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1GDObjectsFactory {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1GDObjectsFactory getInstanceOrCreate() {
        if (GD1GDObjectsFactory.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1GDObjectsFactory.instance = new GD1GDObjectsFactory();
        }
        return ((GD1GDObjectsFactory) GD1GDObjectsFactory.instance);
    }

    public static GD1GDObjectsFactory getInstance() {
        return ((GD1GDObjectsFactory) GD1GDObjectsFactory.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    //ObjectsGroups - GDObject
    public class </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> extends GDObject {
        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        public </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>(final int width, final int height, final String name, final String type) {
            super(width, height, name, type);
        }

        //objectsClassPropertyGDObjects
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

    }

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> extends GDObject {
        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //animations/directions/sprites/originPoint/y 0                    
        public final String[] ANIMATION_NAMES = new String[] {};

        //type=Sprite
        public </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, GD1SpecialAnimationGlobals.getInstance().@SPRITE);
        }

        @Override
        public String getAnimationFromIndex(final int index) {
            return this.stringUtil.@EMPTY_STRING;
        }

        @Override
        public String getAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            for (int index = 0; index &lt; size; index++) {
                //TWB - This is slow please fix me.
                if (this.tsUtil.compareTo(this.ANIMATION_NAMES[index], animationName) == 0) {
                    //this.logUtil.put(animationName, this, "getAnimation");
                    return this.ANIMATION_NAMES[index];
                }
            }
            throw new RuntimeException(animationName);
        }

        @Override
        public boolean setAnimation(final String animationName) {
            final int size = this.ANIMATION_NAMES.length;
            for (int index = 0; index &lt; size; index++) {
                if (this.ANIMATION_NAMES[index] === animationName) {
                    //this.logUtil.put(animationName, this, "setAnimation");
                    if (this.@animation != index) {
                        this.@animation = index;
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

    class </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> extends GDObject {
        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> extends GDObject {
        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> extends GDObject {
        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectClassGDObjectFactory();

    //Generic GDObject
    public final class </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b extends GDObject {
        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        //objectsClassPropertyGDObjects2
        @Override
        public void reset() {
            this.@initialVariables.reset();
        }

        //type=TextObject::Text
        public </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b(final int width, final int height, final String name) {
            super(width, height, name, StringUtil.getInstance().@EMPTY_STRING);
        }

    }

    class </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectClassGDObjectFactory extends GDObjectFactory {
        @Override
        public GDObject get(final int width, final int height, final String name) {
            return new </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b(width, height, name);
        }

    }

    public final GDObjectFactory </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectFactory = new </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectClassGDObjectFactory();

    //objects - all - //objectsClassPropertyGDObjects - END
    private GD1GDObjectsFactory() {
        this.logUtil.putF(this.commonStrings.@START, this, this.commonStrings.@CONSTRUCTOR);
        //objectsGroups - END
        this.logUtil.putF(this.commonStrings.@END, this, this.commonStrings.@CONSTRUCTOR);
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
