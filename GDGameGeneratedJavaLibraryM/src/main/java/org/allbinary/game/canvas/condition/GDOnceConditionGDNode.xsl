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

    <xsl:template name="onceConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:variable name="pointerOnce" select="not(contains($forExtension,'found')) and ../conditions[type/value='IsCursorOnObject'] and ../conditions[type/value='MouseButtonFromTextPressed' and not(type/inverted='true')]"/>
        

        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                    //onceConditionGDNode - //Condition - //BuiltinCommonInstructions::Once - GDNode
                    <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {

                        //BuiltinCommonInstructions::Once - only
                        private boolean firstTime = true;
                        <xsl:if test="$pointerOnce">
                        private long lastMotionPress = -1;
                        </xsl:if>
                        <xsl:if test="not(contains($forExtension,'found')) and (preceding-sibling::conditions or ../ancestor::events[conditions] or ancestor::externalEvents)">
                        private long previousFrame = -2;
                        </xsl:if>
                    
                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";

                        @Override
                        public void reset() {
                            this.firstTime = true;
                            <xsl:if test="$pointerOnce">
                            this.lastMotionPress = -1;
                            </xsl:if>
                            super.reset();
                        }
                        
                        //BuiltinCommonInstructions::Once - condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                        
                            <xsl:if test="not(contains($forExtension,'found')) and (preceding-sibling::conditions or ../ancestor::events[conditions] or ancestor::externalEvents)">
                            // Re-arm when earlier conditions skipped this node for a whole frame.
                            final long frame = GD<xsl:value-of select="$layoutIndex"/>SpecialAnimationGlobals.getInstance().instructions.frameIndex();
                            if (frame <xsl:text disable-output-escaping="yes">&gt;</xsl:text> this.previousFrame + 1) { this.firstTime = true; }
                            this.previousFrame = frame;
                            </xsl:if>
                            if(!this.firstTime) {
                                return false;
                            }

                            super.processStats();

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            this.firstTime = false;

                            return true;
                        }                        
                        
                        @Override
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                            super.processMotionStats(motionGestureEvent);
                            
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);
                            
                            <xsl:choose>
                            <xsl:when test="$pointerOnce">
                            // Frame polling skips the mouse guards. It must not consume the gesture.
                            final long press = GD<xsl:value-of select="$layoutIndex"/>SpecialAnimationGlobals.getInstance().instructions.pressNumber();
                            if (press == this.lastMotionPress) { return false; }
                            this.lastMotionPress = press;
                            return true;
                            </xsl:when>
                            <xsl:otherwise>
                            return this.process();
                            </xsl:otherwise>
                            </xsl:choose>
                        }

                        @Override
                        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                            super.processGDStats(gameLayerArray);

                            try {
                                //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "GD", this, this.commonStrings.PROCESS);

                                return this.process();
                            } catch(Exception e) {
                                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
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

                    };

                    <xsl:if test="not(contains($forExtension, 'found'))" >
                    if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] != null) {
                        throw new RuntimeException("<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />");
                    }
                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
                    </xsl:if>

    </xsl:template>

</xsl:stylesheet>
