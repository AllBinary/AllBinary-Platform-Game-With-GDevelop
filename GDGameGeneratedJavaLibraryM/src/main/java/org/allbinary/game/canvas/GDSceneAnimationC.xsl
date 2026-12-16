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
<xsl:template name="c-animation-includes">
        <xsl:text>#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/canvas/GDExtensionGDNodes.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/color/BasicColorSetUtil.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/util/ArrayUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
</xsl:text>
    </xsl:template>
    <xsl:template name="c-animation-color">
        <xsl:text>    BasicColor* red = BasicColorFactory_getInstance()->RED;
    BasicColorSetUtil_setBasicColorP3(BasicColorSetUtil_getInstance(), graphics, red, BasicColor_intValue(red));
</xsl:text>
    </xsl:template>
    <xsl:template name="c-animation-process">
        <xsl:param name="state" select="'globals'" />
        <xsl:for-each select="objects">
        <xsl:text>    {
        BasicArrayList* layers = this-></xsl:text><xsl:value-of select="$state" /><xsl:text>-></xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList;
        if (layers->objectArray != this->nullUtil->NULL_OBJECT_ARRAY) {
            int32_t size = BasicArrayList_size(layers);
</xsl:text>
            <xsl:if test="behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>            BasicArrayList* removed = this-></xsl:text><xsl:value-of select="$state" /><xsl:text>-></xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList;
            BasicArrayList_clear(removed);
            for (int32_t i = 0; i &lt; size; ++i) {
                if (DestroyOutsideBehavior_process((DestroyOutsideBehavior*) this-></xsl:text><xsl:value-of select="$state" /><xsl:text>->destroyOutsideBehavior, layers, i, this-></xsl:text><xsl:value-of select="$state" /><xsl:text>->graphics)) {
                    BasicArrayList_add(removed, BasicArrayList_get(layers, i));
                }
            }
            for (int32_t i = 0; i &lt; BasicArrayList_size(removed); ++i) {
                GDGameLayer_setDestroyed(BasicArrayList_get(removed, i), true);
            }
            BasicArrayList_clear(removed);
            size = BasicArrayList_size(layers);
</xsl:text>
            </xsl:if>
        <xsl:text>            for (int32_t i = 0; i &lt; size; ++i) {
                GDGameLayer* layer = BasicArrayList_get(layers, i);
</xsl:text>
            <xsl:if test="$state = 'globals' or behaviors">
        <xsl:text>                GDGameLayer_process(layer, timeDelta);
</xsl:text>
            </xsl:if>
        <xsl:text>                GDGameLayer_animate(layer, timeDelta);
            }
        }
    }
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
