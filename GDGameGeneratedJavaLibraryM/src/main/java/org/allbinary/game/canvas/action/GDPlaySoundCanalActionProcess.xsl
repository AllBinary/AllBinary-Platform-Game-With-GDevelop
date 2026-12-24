<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2022 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >

    <xsl:template name="playSoundCanalActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                    //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                    
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:variable name="fileName4"><xsl:call-template name="soundClassStem"/></xsl:variable>

                        <xsl:variable name="loop" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                        <xsl:variable name="volume" ><xsl:for-each select="parameters" ><xsl:if test="position() = 5" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                        try {
                        
                            final Sound sound = <xsl:if test="not($fileName4 = 'Select' or $fileName4 = 'Error')" >GD</xsl:if><xsl:value-of select="$fileName4" />Sound.getInstance();
                            final PlayerComposite player = this.gameGlobals.prepareAudio(sound);

                            <xsl:call-template name="playbackVolume"><xsl:with-param name="volume" select="$volume"/></xsl:call-template>

                            final int soundChannelIndex = <xsl:call-template name="channelIndexExpression"><xsl:with-param name="expression" select="parameters[3]"/></xsl:call-template>;
                            if(!this.gameGlobals.channelList(this.gameGlobals.channelSoundArray,soundChannelIndex).contains(sound)) {
                                this.gameGlobals.channelList(this.gameGlobals.channelSoundArray,soundChannelIndex).add(sound);
                            }

                            <xsl:call-template name="channelPitch"/>
                            player.setLoopCount(<xsl:choose><xsl:when test="$loop='yes' or $loop='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>);
                            // Explicit channel playback must start even before the first game tick.
                            player.getPlayerP().start();
                            this.gameGlobals.trackSound(soundChannelIndex, player, leftVolume);

                        } catch(Exception e) {
                            this.logUtil.put(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }

                        return true;
                    }

                    @Override
                    public boolean processIndex(final int index) throws Exception {
                        //this.processStats();
                            
                        return this.process();
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                        
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);

                        try {
                            //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            return this.process();
                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }
                        return true;
                    }

                        </xsl:if>

                        <xsl:if test="contains($forExtension, 'found')" >
                        @Override
                        public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                            
                            //Map from object array with action params
                            final GDGameLayer gameLayer = (GDGameLayer) objectArray[1];
                            this.processGDGameLayer(gameLayer, intArray[3], intArray[5]);

                            return true;
                        }
                        </xsl:if>

                        @Override
                        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                            final GDObject gdObject = gameLayer.gdObject;
                            this.processGDObject(gdObject, x, y);
                        }

                        @Override
                        public void processGDObject(final GDObject gdObject, final int x, final int y) {
                            throw new RuntimeException();
                        }
    </xsl:template>

    <xsl:template name="channelIndexExpression">
        <xsl:param name="expression"/>
        <xsl:variable name="owner" select="substring-before($expression,'::')"/>
        <xsl:variable name="function" select="substring-before(substring-after($expression,'::'), '(')"/>
        <xsl:variable name="method"><xsl:choose>
            <xsl:when test="starts-with($function,'this.gdUtil.')"><xsl:value-of select="substring-after($function,'this.gdUtil.')"/></xsl:when>
            <xsl:otherwise><xsl:value-of select="$function"/></xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:choose>
            <xsl:when test="contains($expression,'(&quot;') and /game/eventsFunctionsExtensions[name=$owner]/eventsFunctions[name=$method and functionType='Expression']">
                this.gameGlobals.channelIndex(GDExtensionGDNodes.getInstance().<xsl:value-of select="$owner"/>__<xsl:value-of select="$method"/>GDNode, <xsl:value-of select="substring-before(substring-after($expression,'('),')')" disable-output-escaping="yes"/>)
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$expression" disable-output-escaping="yes"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
