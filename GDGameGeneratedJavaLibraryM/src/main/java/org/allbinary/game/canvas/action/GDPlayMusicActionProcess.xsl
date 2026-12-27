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

    <xsl:template name="soundClassWords">
        <xsl:param name="text"/>
        <xsl:variable name="separator" select="substring(translate($text, 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789 ', ''), 1, 1)"/>
        <xsl:choose>
            <xsl:when test="$separator != ''">
                <xsl:call-template name="soundClassWords">
                    <xsl:with-param name="text" select="translate($text, $separator, ' ')"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Keep class names in sync with GDToAllBinarySoundsGenerator.classStem.
         Strip only the final extension, so a period inside a track name is a separator. -->
    <xsl:template name="soundClassStem">
        <xsl:variable name="file">
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="translate(parameters[2], '\', '/')"/>
                <xsl:with-param name="char" select="'/'"/>
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="extension">
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="$file"/>
                <xsl:with-param name="char" select="'.'"/>
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="stem" select="substring($file, 1, string-length($file) - string-length($extension) - 1)"/>
        <xsl:variable name="words">
            <xsl:call-template name="soundClassWords"><xsl:with-param name="text" select="$stem"/></xsl:call-template>
        </xsl:variable>
        <xsl:variable name="name">
            <xsl:call-template name="camelcase">
                <xsl:with-param name="text" select="normalize-space($words)"/>
            </xsl:call-template>
        </xsl:variable>
        <xsl:value-of select="translate($name, ' ', '')"/>
    </xsl:template>
    <xsl:template name="playMusicActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                    //PlayMusic - action - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                    
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:variable name="fileName4"><xsl:call-template name="soundClassStem"/></xsl:variable>
                        
                        <xsl:variable name="volume" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                        
                        try {

                            final Sound sound = <xsl:if test="not($fileName4 = 'Select' or $fileName4 = 'Error')" >GD</xsl:if><xsl:value-of select="$fileName4" />Sound.getInstance();
                            <xsl:choose>
                            <xsl:when test="type/value = 'PreloadMusic' or type/value = 'PreloadSound'">
                                this.gameGlobals.prepareAudio(sound).prefetch();
                            </xsl:when>
                            <xsl:when test="type/value = 'UnloadSound'">
                                this.gameGlobals.unloadAudio(sound);
                            </xsl:when>
                            <xsl:otherwise>
                            final PlayerComposite player = this.gameGlobals.prepareAudio(sound);
                            
                            <xsl:call-template name="playbackVolume"><xsl:with-param name="volume" select="$volume"/></xsl:call-template>
                            this.gameGlobals.setSongVolume(player,leftVolume);
                            
                            //player.start();
                            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                            final MyCanvas abCanvas = (MyCanvas) abToGBUtil.abCanvas;
                            abCanvas.nextSong(sound, this.gameGlobals.songLevel(leftVolume), this.gameGlobals.songLevel(rightVolume));
                            </xsl:otherwise>
                            </xsl:choose>

                        } catch(Exception e) {
                            this.logUtil.put(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }

                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                        
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        this.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            return this.process();
                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                        }
                        return false;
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

    <xsl:template name="channelPitch">
        <xsl:variable name="pitch" select="parameters[6]"/>
        <xsl:if test="not(ancestor::eventsFunctionsExtensions)">
                            GDGlobals.applyPitch(player, <xsl:choose>
            <xsl:when test="ancestor::layouts[1]/variables[name=$pitch and type='number']">this.globals.<xsl:value-of select="$pitch"/></xsl:when>
            <xsl:when test="/game/variables[name=$pitch and type='number']">this.gameGlobals.<xsl:value-of select="$pitch"/></xsl:when>
            <xsl:when test="number($pitch) = number($pitch) and number($pitch) > 0"><xsl:value-of select="number($pitch)"/></xsl:when>
            <xsl:otherwise>1</xsl:otherwise>
        </xsl:choose>);
        </xsl:if>
    </xsl:template>

    <xsl:template name="playbackVolume">
        <xsl:param name="volume"/>
        <xsl:variable name="level">
            <xsl:choose>
                <xsl:when test="contains($volume,'[')">this.globals.instructions.readNumber(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$volume"/></xsl:call-template>")</xsl:when>
                <xsl:when test="ancestor::layouts[1]/variables[name = $volume and type = 'number']">this.globals.<xsl:value-of select="$volume"/></xsl:when>
                <xsl:when test="/game/variables[name = $volume and type = 'number']">this.gameGlobals.<xsl:value-of select="$volume"/></xsl:when>
                <xsl:when test="number($volume) = number($volume) or contains($volume, 'Variable')"><xsl:value-of select="$volume"/></xsl:when>
                <xsl:otherwise>100</xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
                            final int leftVolume = Math.max(0, Math.min(100, (int) (<xsl:value-of select="$level"/>)));
                            final int rightVolume = leftVolume;
                            this.gameGlobals.setPlaybackVolume(player,leftVolume);
    </xsl:template>
</xsl:stylesheet>
