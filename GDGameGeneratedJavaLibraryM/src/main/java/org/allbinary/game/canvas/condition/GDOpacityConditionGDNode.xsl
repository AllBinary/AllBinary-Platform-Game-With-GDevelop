<?xml version="1.0" encoding="UTF-8" ?>

<!--
AllBinary Open License Version 1
Copyright (c) 2022 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="html" indent="yes" />

    <xsl:template name="opacityConditionGDNode">
        <xsl:param name="forExtension"/>
        <xsl:param name="layoutIndex"/>
        <xsl:choose>
            <xsl:when test="ancestor::externalEvents and (parameters[2]='=' or ancestor::externalEvents[associatedLayout=/game/layouts[objectsGroups/name=current()/parameters[1]]/name])">
                <xsl:call-template name="instructionConditionGDNode">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                    <xsl:with-param name="forExtension" select="$forExtension"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="spriteOpacityConditionGDNode">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                    <xsl:with-param name="forExtension" select="$forExtension"/>
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="spriteOpacityConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        

        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
        
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
        <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
        
                    //opacityConditionGDNode - //Condition - //Opacity - GDNode
                    <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                        private final GDUtil gdUtil = GDUtil.getInstance();
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                        </xsl:if>

                    
                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";
                    
                        //Opacity - <xsl:value-of select="$param" /> condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {

                            //final StringMaker stringBuilder = new StringMaker();
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            <xsl:variable name="gdObjectName" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:if test="preceding-sibling::conditions[type/value='CollisionNP' and (parameters[1]=$gdObjectName or parameters[2]=$gdObjectName)] and ../actions[(starts-with(type/value,'Tween::') or type/value='Opacity') and parameters[1]=$gdObjectName]">
                                final GDGameLayer picked=this.gameGlobals.tempGameLayerArray[<xsl:choose><xsl:when test="preceding-sibling::conditions[type/value='CollisionNP' and parameters[2]=$gdObjectName]">1</xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>];
                                if (picked!=null) {
                                    return <xsl:if test="$inverted='true'">!</xsl:if>(picked.gdObject.opacity <xsl:call-template name="replace-escaped-conditionals"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template> <xsl:value-of select="parameters[3]" disable-output-escaping="yes"/>);
                                }
                            </xsl:if>
                            final int size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$gdObjectName" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$gdObjectName" />GDGameLayerList.size();
                            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            
                                //stringBuilder.delete(0, stringBuilder.length());
                                //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />).append(commonSeps.SPACE).append(<xsl:for-each select="parameters" ><xsl:if test="position() = 1" >(((GDGameLayer) <xsl:call-template name="globals"><xsl:with-param name="name" select="$gdObjectName"/></xsl:call-template>.<xsl:value-of select="text()" disable-output-escaping="yes" />GDGameLayerList.get(index))).gdObject.opacity</xsl:if><xsl:if test="position() != 1" ><xsl:text> </xsl:text><xsl:value-of select="text()" disable-output-escaping="yes" /></xsl:if></xsl:for-each>).toString(), this, this.commonStrings.PROCESS);
                                <xsl:for-each select="parameters" ><xsl:if test="position() = 1" >final GDGameLayer gdGameLayer = (((GDGameLayer) <xsl:call-template name="globals"><xsl:with-param name="name" select="$gdObjectName"/></xsl:call-template>.<xsl:value-of select="text()" disable-output-escaping="yes" />GDGameLayerList.get(index)));</xsl:if></xsl:for-each>
                                if(<xsl:if test="$inverted = 'true'" >!</xsl:if>(gdGameLayer.gdObject.opacity <xsl:call-template name="replace-escaped-conditionals"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template> <xsl:value-of select="parameters[3]" disable-output-escaping="yes"/>)) {
                                    return true;
                                }
                            }
                                    
                            return false;
                        }

                        @Override
                        public boolean processIndex(final int index) throws Exception {
                            super.processIndexStats(index);
                
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                            <xsl:for-each select="parameters" ><xsl:if test="position() = 1" >final GDGameLayer gdGameLayer = (((GDGameLayer) <xsl:call-template name="globals"><xsl:with-param name="name" select="$gdObjectName"/></xsl:call-template>.<xsl:value-of select="text()" disable-output-escaping="yes" />GDGameLayerList.get(index)));</xsl:if></xsl:for-each>
                            if(<xsl:if test="$inverted = 'true'" >!</xsl:if>(gdGameLayer.gdObject.opacity <xsl:call-template name="replace-escaped-conditionals"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template> <xsl:value-of select="parameters[3]" disable-output-escaping="yes"/>)) {
                                return true;
                            }

                            return false;
                        }
                        
                        @Override
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                            super.processMotionStats(motionGestureEvent);
                            
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);
                            
                            return this.process();
                        }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        try {
                     
                        <xsl:variable name="params" ><xsl:for-each select="parameters" >//<xsl:value-of select="translate(translate(text(), '&#10;', ''), '\&#34;', '')" />,</xsl:for-each></xsl:variable>
                        <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                                //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "GD", this, this.commonStrings.PROCESS);
                                
                                if(<xsl:if test="$inverted = 'true'" >!</xsl:if>(<xsl:value-of select="$param" />GDGameLayer.gdObject.opacity <xsl:call-template name="replace-escaped-conditionals"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template> <xsl:value-of select="parameters[3]" disable-output-escaping="yes"/>)) {
                                   return true;
                                }
              
                        <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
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

                    };

                    <xsl:if test="not(contains($forExtension, 'found'))" >
                    if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] != null) {
                        throw new RuntimeException("<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />");
                    }
                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
                    </xsl:if>

    </xsl:template>

</xsl:stylesheet>
