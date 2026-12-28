<?xml version="1.0" encoding="UTF-8" ?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<!-- File generation template (was GDGameAndroidActivity.original). The text is output as is: &#13; keeps the windows line endings.
     The generator fills the parameters. -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="text" encoding="UTF-8" />

    <xsl:param name="name" />
    <xsl:param name="windowWidth" select="0" />
    <xsl:param name="windowHeight" select="0" />

    <xsl:template match="/"><xsl:text>package org.allbinary.game.gd.</xsl:text><xsl:value-of select="$name" /><xsl:text>;&#13;
&#13;
import android.content.pm.ActivityInfo;&#13;
import android.os.Bundle;&#13;
import android.util.DisplayMetrics;&#13;
import org.allbinary.game.GDGameAndroidActivityBase;&#13;
import org.allbinary.game.canvas.GDGameGlobals;&#13;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;&#13;
&#13;
public class GDGameAndroidActivity extends GDGameAndroidActivityBase {&#13;
    @Override&#13;
    public void onCreate(final Bundle savedState) {&#13;
        final DisplayMetrics metrics = this.getResources().getDisplayMetrics();&#13;
        // Fit the same startup resolution the scene uses for its camera.&#13;
        final int width = GDGameGlobals.WINDOW_WIDTH;&#13;
        final int height = GDGameGlobals.WINDOW_HEIGHT;&#13;
        if (width &gt; 0 &amp;&amp; height &gt; 0 &amp;&amp; metrics.widthPixels &gt; 0 &amp;&amp; metrics.heightPixels &gt; 0) {&#13;
            // Android may report the previous activity's orientation until the initial configuration change.
            final int requested = this.getRequestedOrientation();&#13;
            final boolean swap = (requested == ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE &amp;&amp; metrics.widthPixels &lt; metrics.heightPixels)&#13;
                    || (requested == ActivityInfo.SCREEN_ORIENTATION_PORTRAIT &amp;&amp; metrics.widthPixels &gt; metrics.heightPixels);&#13;
            final int outputWidth = swap ? metrics.heightPixels : metrics.widthPixels;&#13;
            final int outputHeight = swap ? metrics.widthPixels : metrics.heightPixels;&#13;
            final double fit = Math.min((double) outputWidth / width, (double) outputHeight / height);&#13;
            final int logicalEdge = (int) Math.ceil(Math.max(metrics.widthPixels, metrics.heightPixels) / fit);&#13;
            DisplayInfoSingleton.getInstance().setScaleLargestTo(logicalEdge);&#13;
        }&#13;
        super.onCreate(savedState);&#13;
    }&#13;
    &#13;
}&#13;
</xsl:text></xsl:template>

</xsl:stylesheet>
