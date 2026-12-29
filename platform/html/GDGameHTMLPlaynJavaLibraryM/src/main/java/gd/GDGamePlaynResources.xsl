<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionZoomCameraGlobal.xsl" />

    <xsl:output method="html" indent="yes" />

    <xsl:template match="/game">

package gd.res;

import com.google.gwt.core.client.GWT;
import com.google.gwt.resources.client.ClientBundle;
import com.google.gwt.resources.client.ClientBundle.Source;
import com.google.gwt.resources.client.TextResource;

        <xsl:for-each select="layouts" >
            <xsl:variable name="index" select="position() - 1" />
            <xsl:if test="number($index) = <GD_CURRENT_INDEX>" >

public interface GD<xsl:value-of select="$index" />GamePlaynResources extends ClientBundle {
  public static final GD<xsl:value-of select="$index" />GamePlaynResources INSTANCE =  GWT.create(GD<xsl:value-of select="$index" />GamePlaynResources.class);

  <xsl:for-each select="objects[type='TileMap::TileMap']/content/*[(self::tilemapJsonFile or self::tilesetJsonFile or self::tilesetJsonFiles) and string-length(normalize-space(.)) &gt; 0]">
  @Source("<xsl:value-of select="."/>")
  TextResource mapResource<xsl:value-of select="position()"/>();
  </xsl:for-each>

}                
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
