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

    <xsl:template name="playSoundActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                    //PlaySound - action - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                    
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:variable name="fileName4"><xsl:call-template name="soundClassStem"/></xsl:variable>
                        
                        <xsl:variable name="volume" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                        try {

                            final Sound sound = <xsl:if test="not($fileName4 = 'Select' or $fileName4 = 'Error')" >GD</xsl:if><xsl:value-of select="$fileName4" />Sound.getInstance();
                            final PlayerComposite player = this.gameGlobals.prepareAudio(sound);
                            
                            int leftVolume = 100;
                            int rightVolume = 100;
                            <xsl:if test="string-length($volume) > 0 and (number($volume) = $volume or contains($volume, 'Variable'))" >
                            final int volume = <xsl:choose><xsl:when test="contains($volume,'[')">this.globals.instructions.readNumber(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$volume"/></xsl:call-template>")</xsl:when><xsl:otherwise><xsl:value-of select="$volume"/></xsl:otherwise></xsl:choose>;
                            //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + volume, this, this.commonStrings.PROCESS);
                            leftVolume = volume;
                            rightVolume = volume;
                            this.gameGlobals.setPlaybackVolume(player,leftVolume);
                            </xsl:if>
                            player.start();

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
                            
                            <xsl:choose>
                                <xsl:when test="parameters[2]=/game/resources/resources[kind='audio']/name">
                            try {
                                this.gameGlobals.playExtensionSound("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template>",
                                    <xsl:choose><xsl:when test="number(parameters[4])=number(parameters[4])">(int)<xsl:value-of select="number(parameters[4])"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>);
                                return true;
                            } catch (Exception e) {
                                throw new IllegalStateException(e);
                            }
                                </xsl:when>
                                <xsl:otherwise>return false;</xsl:otherwise>
                            </xsl:choose>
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

</xsl:stylesheet>
