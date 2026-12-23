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

    <xsl:template name="textObjectStringActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                            <xsl:variable name="thirdParam1" ><xsl:for-each select="parameters" ><xsl:if test="position() = 3" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                                       
                            <xsl:variable name="thirdParam2" >
                            <xsl:call-template name="string-replace-all" >
                                <xsl:with-param name="text" >
                                    <xsl:value-of select="$thirdParam1" />
                                </xsl:with-param>
                                <xsl:with-param name="find" >[</xsl:with-param>
                                <xsl:with-param name="replacementText" >JSONObject.get(</xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            
                            <xsl:variable name="thirdParam3" >
                            <xsl:call-template name="string-replace-all" >
                                <xsl:with-param name="text" >
                                    <xsl:value-of select="$thirdParam2" />
                                </xsl:with-param>
                                <xsl:with-param name="find" >TimerElapsedTime("</xsl:with-param>
                                <xsl:with-param name="replacementText" >TimerElapsedTime(this.globals.</xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>

                            <xsl:variable name="thirdParam4" >
                                <xsl:if test="contains($thirdParam3, 'TimerElapsedTime(this.globals.')" >
                            <xsl:call-template name="string-replace-all" >
                                <xsl:with-param name="text" >
                                    <xsl:value-of select="$thirdParam3" />
                                </xsl:with-param>
                                <xsl:with-param name="find" >")</xsl:with-param>
                                <xsl:with-param name="replacementText" >TimeDelayHelper)</xsl:with-param>
                            </xsl:call-template>
                                </xsl:if>
                                <xsl:if test="not(contains($thirdParam3, 'TimerElapsedTime(this.globals.'))" ><xsl:value-of select="$thirdParam3" /></xsl:if>
                            </xsl:variable>

                            <!-- TWBTWB - temp hack - replace hardcoded TextEntry -->
                            <xsl:variable name="thirdParam5" >
                                <xsl:if test="contains($thirdParam4, 'TextEntry.')" >
                            <xsl:call-template name="string-replace-all" >
                                <xsl:with-param name="text" >
                                    <xsl:value-of select="$thirdParam4" />
                                </xsl:with-param>
                                <xsl:with-param name="find" >TextEntry.</xsl:with-param>
                                <xsl:with-param name="replacementText" >((GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.TextEntry) ((GDGameLayer) this.globals.TextEntryGDGameLayerList.get(0)).gdObject).</xsl:with-param>
                            </xsl:call-template>
                                </xsl:if>
                                <xsl:if test="not(contains($thirdParam4, 'TextEntry.'))" ><xsl:value-of select="$thirdParam4" /></xsl:if>
                            </xsl:variable>

                            <xsl:variable name="thirdParam" >
                            <xsl:call-template name="string-replace-all" >
                                <xsl:with-param name="text" >
                                    <xsl:value-of select="$thirdParam5" />
                                </xsl:with-param>
                                <xsl:with-param name="find" >]</xsl:with-param>
                                <xsl:with-param name="replacementText" >)</xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
        
                            <xsl:for-each select="parameters" >
                                <xsl:if test="position() = 3" >
                                    <xsl:if test="not(contains($thirdParam, '+')) and contains($thirdParam, '&quot;') and $thirdParam != '&quot;&quot;'" >
                                        //GDStringLiteral - TextObject::String
                                        private final String textValue_<xsl:value-of select="$nodeId"/> = <xsl:choose>
                                            <xsl:when test="starts-with($thirdParam1, '&quot;') and substring($thirdParam1, string-length($thirdParam1)) = '&quot;'">
                                                <xsl:choose>
                                                    <xsl:when test="contains($thirdParam1, '&#10;') or contains($thirdParam1, '&#13;')">
                                                        <xsl:text>"</xsl:text><xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring($thirdParam1, 2, string-length($thirdParam1) - 2)"/></xsl:call-template><xsl:text>"</xsl:text>
                                                    </xsl:when>
                                                    <xsl:otherwise><xsl:value-of select="$thirdParam1" disable-output-escaping="yes"/></xsl:otherwise>
                                                </xsl:choose>
                                            </xsl:when>
                                            <xsl:otherwise><xsl:value-of select="$thirdParam"/></xsl:otherwise>
                                        </xsl:choose>;
                                    </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                
                        //TextObject::String - action - START - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();
                        
                            //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                            <xsl:variable name="textSource" select="substring-before($thirdParam, 'GDGameLayer.Text()')"/>
                            <xsl:if test="key('objectsByName', $textSource)">
                            final BasicArrayList sourceLayers = <xsl:call-template name="globals"><xsl:with-param name="name" select="$textSource"/></xsl:call-template>.<xsl:value-of select="$textSource"/>GDGameLayerList;
                            if (sourceLayers.size() == 0) { return false; }
                            final GDGameLayer <xsl:value-of select="$textSource"/>GDGameLayer = (GDGameLayer) sourceLayers.get(0);
                            </xsl:if>
                            //Parameters - 2                            
                            <xsl:for-each select="parameters" >
                                <xsl:if test="position() = 1" >
                            final int size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />GDGameLayerList.size();
                            GDGameLayer gameLayer;
                            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                                gameLayer = (GDGameLayer) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />GDGameLayerList.get(index);
                                </xsl:if>
                                <xsl:if test="position() = 2" ><xsl:if test="text() = '='" >gameLayer.setText(</xsl:if></xsl:if>
                                <xsl:if test="position() = 3" >
                                    <xsl:if test="$thirdParam = '&quot;&quot;'" >stringUtil.EMPTY_STRING</xsl:if>
                                    <xsl:if test="$thirdParam != '&quot;&quot;'" >
                                        <xsl:if test="contains($thirdParam, '&quot;') and not(contains($thirdParam, '+'))" >
                                            this.textValue_<xsl:value-of select="$nodeId"/>
                                        </xsl:if>
                                        <xsl:if test="not(contains($thirdParam, '&quot;') and not(contains($thirdParam, '+')))" >
                                            <xsl:value-of select="$thirdParam" />
                                        </xsl:if>
                                    </xsl:if>
                                </xsl:if>
                                <xsl:if test="position() = last()" >);
                            }</xsl:if>
                            </xsl:for-each>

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
                        super.processGDStats(gameLayerArray);

                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:variable name="params" ><xsl:for-each select="parameters" >//<xsl:value-of select="translate(translate(text(), '&#10;', ''), '\&#34;', '')" />,</xsl:for-each></xsl:variable>
                        <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                            <xsl:for-each select="parameters" >
                                <xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if><xsl:if test="position() = 2" ><xsl:if test="text() = '='" >GDGameLayer.setText(</xsl:if></xsl:if>
                                <xsl:if test="position() = 3" >
                                    <xsl:if test="$thirdParam = '&quot;&quot;'" >stringUtil.EMPTY_STRING</xsl:if>
                                    <xsl:if test="$thirdParam != '&quot;&quot;'" >
                                        <xsl:if test="contains($thirdParam, '&quot;') and not(contains($thirdParam, '+'))" >
                                            this.textValue_<xsl:value-of select="$nodeId"/>
                                        </xsl:if>
                                        <xsl:if test="not(contains($thirdParam, '&quot;') and not(contains($thirdParam, '+')))" >
                                            <xsl:value-of select="$thirdParam" />
                                        </xsl:if>
                                    </xsl:if>
                                </xsl:if>
                                <xsl:if test="position() = last()" >);</xsl:if>
                            </xsl:for-each>
                     
                        <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                        return true;
                    }

                        //TextObject::String - action - END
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

</xsl:stylesheet>
