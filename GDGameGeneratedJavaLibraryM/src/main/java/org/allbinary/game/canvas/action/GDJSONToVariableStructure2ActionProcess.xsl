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

    <xsl:template name="jsonToVariableStructure2ActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                    //JSONToVariableStructure2 - takes a string variable and parses it to a JSONObject/Structure - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();

                        this.logUtil.putF(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
        <xsl:variable name="firstParametersAsString0" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
        <xsl:variable name="firstParametersAsString" ><xsl:value-of select="translate($firstParametersAsString0, '&#10;', '')" /></xsl:variable>
                        
                        <xsl:variable name="withGetJSONType" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /><xsl:value-of select="$firstParametersAsString" /></xsl:with-param><xsl:with-param name="find" >ToJSON</xsl:with-param><xsl:with-param name="replacementText" >ToJSONType</xsl:with-param></xsl:call-template></xsl:variable>

                        <xsl:variable name="variableName" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                        
                        <xsl:if test="contains($withGetJSONType, 'ToJSON')" >
                        //This probably should not occur
                        if(<xsl:value-of select="$withGetJSONType" /> == 1) {
                        </xsl:if>

                            final JSONTokener jsonTokener = new JSONTokener(<xsl:if test="ancestor::layouts[1]/variables/name=$firstParametersAsString">this.globals.</xsl:if><xsl:value-of select="$firstParametersAsString" />);

                            final JSONObject jsonObject = (JSONObject) jsonTokener.nextValue();
                            this.globals.<xsl:value-of select="$variableName" />JSONObject = jsonObject;

                        <xsl:for-each select="//variables" >
                            <xsl:if test="name = $variableName" >
                            final JSONObject jsonObject2 = ((JSONObject) <xsl:call-template name="addGlobals" ><xsl:with-param name="text" ><xsl:value-of select="$variableName" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>JSONObject);
                        <xsl:call-template name="variableJSONMapping" >
                            <xsl:with-param name="parentName" >jsonObject2</xsl:with-param>
                            <xsl:with-param name="variableName" >
                                <xsl:value-of select="$variableName" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                        </xsl:call-template>
                            </xsl:if>
                        </xsl:for-each>
                        
                        <xsl:if test="contains($withGetJSONType, 'ToJSON')" >
                        } else if(<xsl:value-of select="$withGetJSONType" /> == 2) { 

                            final JSONTokener jsonTokener = new JSONTokener(<xsl:if test="ancestor::layouts[1]/variables/name=$firstParametersAsString">this.globals.</xsl:if><xsl:value-of select="$firstParametersAsString" />);

                            final JSONArray jsonArray = (JSONArray) jsonTokener.nextValue();
                            this.globals.<xsl:value-of select="$variableName" />JSONArray = jsonArray;

                            this.logUtil.putF(this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + " I don't think JSONArrays should map here", this, this.commonStrings.PROCESS);
                        }
                        </xsl:if>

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
                        try {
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

</xsl:stylesheet>
