<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template name="physicsBindings">
        <xsl:variable name="layoutIndex" select="count(preceding-sibling::layouts)"/>
        <!-- The scene's first events already query gravity, sustain and the calculated jump speed. -->
        <xsl:for-each select="objects/behaviors[type='PlatformerTrajectory::PlatformerEvaluator']">
            <xsl:variable name="motion" select="../behaviors[type='PlatformBehavior::PlatformerObjectBehavior' and (name=current()/PlatformerCharacter or not(current()/PlatformerCharacter))][1]"/>
            <xsl:if test="$motion">
        this.globals.instructions.platforms.configureEvaluator(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,
                <xsl:choose><xsl:when test="$motion/gravity"><xsl:value-of select="number($motion/gravity)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="$motion/maxFallingSpeed"><xsl:value-of select="number($motion/maxFallingSpeed)"/></xsl:when><xsl:otherwise>700</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="$motion/maxSpeed"><xsl:value-of select="number($motion/maxSpeed)"/></xsl:when><xsl:otherwise>250</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:value-of select="sum($motion/jumpSustainTime)"/>, <xsl:value-of select="sum(JumpHeight)"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale);
            </xsl:if>
        </xsl:for-each>
        <xsl:variable name="settings" select="behaviorsSharedData[type='Physics2::Physics2Behavior'][1]"/>
        <xsl:if test="objects/behaviors[type='Physics2::Physics2Behavior'] or /game/objects/behaviors[type='Physics2::Physics2Behavior']">
            this.globals.instructions.physics().begin(
                <xsl:choose><xsl:when test="$settings/worldScale"><xsl:value-of select="$settings/worldScale"/></xsl:when>
                    <xsl:when test="$settings/scaleX and $settings/scaleY">Math.sqrt(<xsl:value-of select="$settings/scaleX"/> * <xsl:value-of select="$settings/scaleY"/>)</xsl:when>
                    <xsl:otherwise>100</xsl:otherwise>
                </xsl:choose>, <xsl:choose><xsl:when test="$settings/gravityX"><xsl:value-of select="$settings/gravityX"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="$settings/gravityY"><xsl:value-of select="$settings/gravityY"/></xsl:when><xsl:otherwise>9.8</xsl:otherwise></xsl:choose>);
            <xsl:for-each select="objects/behaviors[type='Physics2::Physics2Behavior'] | /game/objects/behaviors[type='Physics2::Physics2Behavior']">
                <xsl:variable name="drag" select="../behaviors[type='DraggablePhysics::DraggablePhysics']"/>
                this.globals.instructions.physics().bind(this.<xsl:choose><xsl:when test="ancestor::layouts">globals</xsl:when><xsl:otherwise>gameGlobals</xsl:otherwise></xsl:choose>.<xsl:value-of select="../name"/>GDGameLayerList,
                    "<xsl:value-of select="../name"/>", "<xsl:value-of select="bodyType"/>", "<xsl:value-of select="shape"/>",
                    <xsl:choose><xsl:when test="shapeDimensionA"><xsl:value-of select="shapeDimensionA"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="shapeDimensionB"><xsl:value-of select="shapeDimensionB"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="shapeOffsetX"><xsl:value-of select="shapeOffsetX"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="shapeOffsetY"><xsl:value-of select="shapeOffsetY"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                    <xsl:choose><xsl:when test="density"><xsl:value-of select="density"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="friction"><xsl:value-of select="friction"/></xsl:when><xsl:otherwise>0.3</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="restitution"><xsl:value-of select="restitution"/></xsl:when><xsl:otherwise>0.1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="gravityScale"><xsl:value-of select="gravityScale"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                    <xsl:choose><xsl:when test="linearDamping"><xsl:value-of select="linearDamping"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="angularDamping"><xsl:value-of select="angularDamping"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:value-of select="fixedRotation='true'"/>, <xsl:value-of select="bullet='true'"/>, <xsl:value-of select="not(canSleep='false')"/>,
                    <xsl:choose><xsl:when test="layers"><xsl:value-of select="layers"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="masks"><xsl:value-of select="masks"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                    <xsl:value-of select="boolean($drag) and not($drag/EnableAutomaticDragging='false')"/>, "<xsl:choose><xsl:when test="$drag/MouseButton"><xsl:value-of select="$drag/MouseButton"/></xsl:when><xsl:otherwise>Left</xsl:otherwise></xsl:choose>",
                    <xsl:choose><xsl:when test="$drag/MaxForce"><xsl:value-of select="$drag/MaxForce"/></xsl:when><xsl:otherwise>500</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="$drag/Frequency"><xsl:value-of select="$drag/Frequency"/></xsl:when><xsl:otherwise>10</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="$drag/Damping"><xsl:value-of select="$drag/Damping"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>);
                <xsl:variable name="owner" select="../name"/>
                <xsl:if test="/game//actions[type/value='ActivateBehavior']/parameters[2]=name">
                this.globals.instructions.physics().configureActivation("<xsl:value-of select="$owner"/>","<xsl:value-of select="name"/>");
                </xsl:if>
                <xsl:for-each select="../animations[1]/directions[1]/sprites[1]/points[name and x and y]">
                    this.globals.instructions.physics().anchor("<xsl:value-of select="$owner"/>","<xsl:value-of select="name"/>",<xsl:value-of select="x"/>,<xsl:value-of select="y"/>);
                </xsl:for-each>
            </xsl:for-each>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
