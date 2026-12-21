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
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

@groovy.transform.CompileStatic
public class GDGlobalsGDObjectsFactory {
    private static final GDGlobalsGDObjectsFactory instance = new GDGlobalsGDObjectsFactory();

    public static GDGlobalsGDObjectsFactory getInstanceOrCreate() {
        return GDGlobalsGDObjectsFactory.instance;
    }

    public static GDGlobalsGDObjectsFactory getInstance() {
        return GDGlobalsGDObjectsFactory.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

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

    //objects - all - //objectsClassPropertyGDObjects - END
    private GDGlobalsGDObjectsFactory() {
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
