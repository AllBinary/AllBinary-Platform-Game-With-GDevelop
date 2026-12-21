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
<xsl:choose>
<xsl:when test="true()"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//Game name=</xsl:text><xsl:value-of select="properties/name"/><xsl:text>
@groovy.transform.CompileStatic
public class GDGlobalsSpecialAnimation extends GDSpecialAnimation {
    private static final GDGlobalsSpecialAnimation instance = new GDGlobalsSpecialAnimation();

    public static GDGlobalsSpecialAnimation getInstance() {
        return GDGlobalsSpecialAnimation.instance;
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    //behaviorsSharedData=
    public GDGlobalsSpecialAnimation() {
        this.@logUtil.putF(this.@commonStrings.CONSTRUCTOR, this, this.@commonStrings.CONSTRUCTOR);
    }

    public void process(final long timeDelta) {
        try {
            //eventsProcess - END
            int size;
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.PROCESS, e);
        }
    }

    public void paint(Graphics graphics, int x, int y) {
        //caller=paint - //paintDebugButtons - START
        final BasicColorSetUtil basicColorUtil = BasicColorSetUtil.getInstance();
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().@RED, BasicColorFactory.getInstance().@RED.intValue());
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
