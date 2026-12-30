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
    <xsl:template name="orConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        

        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
        
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                    //orConditionGDNode - //Condition - //BuiltinCommonInstructions::Or - GDNode
                    <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                        private final GDUtil gdUtil = GDUtil.getInstance();
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                        </xsl:if>


                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";

                        //BuiltinCommonInstructions::Or - condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {

                            super.processStats();

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                            
                            final boolean matched = false
                                <xsl:for-each select="subInstructions">
                                || this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process()
                                </xsl:for-each>;
                            <xsl:choose>
                            <xsl:when test="ancestor::layouts and ../conditions[type/value='BuiltinCommonInstructions::Once'] and (count(../conditions)=2 or (count(../conditions)=3 and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'])) and subInstructions[type/value='AnyKeyPressed' or type/value='KeyPressed' or type/value='MouseButtonPressed']">
                            if (this.globals.instructions.firstMatch(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, <xsl:if test="$inverted = 'true'">!</xsl:if>matched)) {
                            </xsl:when>
                            <xsl:otherwise>
                            if (<xsl:if test="$inverted = 'true'">!</xsl:if>matched) {
                            </xsl:otherwise>
                            </xsl:choose>
                                this.processSub();
                                return true;
                            }
                            return false;
                        }

                        @Override
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    
                            super.processMotionStats(motionGestureEvent);

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);

                            final boolean matched = false
                                <xsl:for-each select="subInstructions">
                                || this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput)
                                </xsl:for-each>;
                            <xsl:choose>
                            <xsl:when test="ancestor::layouts and ../conditions[type/value='BuiltinCommonInstructions::Once'] and (count(../conditions)=2 or (count(../conditions)=3 and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'])) and subInstructions[type/value='AnyKeyPressed' or type/value='KeyPressed' or type/value='MouseButtonPressed']">
                            if (this.globals.instructions.firstMatch(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, <xsl:if test="$inverted = 'true'">!</xsl:if>matched)) {
                            </xsl:when>
                            <xsl:otherwise>
                            if (<xsl:if test="$inverted = 'true'">!</xsl:if>matched) {
                            </xsl:otherwise>
                            </xsl:choose>
                                this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
                                return true;
                            }
                            return false;
                        }

                        @Override
                        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                            super.processGDStats(gameLayerArray);

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "GD", this, this.commonStrings.PROCESS);

                            final boolean matched = false
                                <xsl:for-each select="subInstructions">
                                || this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray)
                                </xsl:for-each>;
                            <xsl:choose>
                            <xsl:when test="ancestor::layouts and ../conditions[type/value='BuiltinCommonInstructions::Once'] and (count(../conditions)=2 or (count(../conditions)=3 and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'])) and subInstructions[type/value='AnyKeyPressed' or type/value='KeyPressed' or type/value='MouseButtonPressed']">
                            if (this.globals.instructions.firstMatch(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, <xsl:if test="$inverted = 'true'">!</xsl:if>matched)) {
                            </xsl:when>
                            <xsl:otherwise>
                            if (<xsl:if test="$inverted = 'true'">!</xsl:if>matched) {
                            </xsl:otherwise>
                            </xsl:choose>
                                <!-- The enclosing ForEach runs the selected cell's actions once itself. -->
                                <xsl:if test="not(../type='BuiltinCommonInstructions::ForEach' and ancestor::events/conditions[type/value='LinkTools::CanReachWithMaxWeight'])">
                                this.processArraySub(gameLayerArray);
                                </xsl:if>
                                return true;
                            }
                            return false;
                        }

                        @Override
                        public void processSub() throws Exception {
                            <xsl:for-each select="../conditions[type/value='LinkedObjects::PickObjectsLinkedTo' or type/value='MarchingSquares::MarchingSquaresBehavior::ContainsPoint' or
                                    (type/value='StringObjectVariable' and parameters[1]=ancestor::layouts[1]/objectsGroups/name and ../conditions/subInstructions/type/value='KeyFromTextPressed')]">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return; }
                            </xsl:for-each>
                            <xsl:for-each select=".." >
                                
                                <xsl:call-template name="actionsProcessing" >
                                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    <xsl:with-param name="methodCall" >process()</xsl:with-param>
                                </xsl:call-template>
                                
                                <xsl:for-each select="events" >
                                    <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                                    </xsl:if>
                                    <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call - //orConditionGDNode
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.process();
                                    </xsl:if>
                                </xsl:for-each>
                                
                            </xsl:for-each>
                        }
                        
                        @Override
                        public void processMotionSub(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                            <xsl:for-each select=".." >

                                <xsl:call-template name="actionsProcessing" >
                                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    <xsl:with-param name="methodCall" >processMotion(motionGestureEvent, lastMotionGestureInput)</xsl:with-param>
                                </xsl:call-template>
                                
                                <xsl:for-each select="events" >
                                    <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                                    </xsl:if>
                                    <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processMotion(motionGestureEvent, lastMotionGestureInput);
                                    </xsl:if>
                                </xsl:for-each>
                                
                            </xsl:for-each>
                        }
                        
                        @Override
                        public void processArraySub(final GDGameLayer[] gameLayerArray) throws Exception {
                            <xsl:for-each select=".." >

                                <xsl:call-template name="actionsProcessing" >
                                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    <xsl:with-param name="methodCall" >processGD(gameLayerArray)</xsl:with-param>
                                    <xsl:with-param name="parentParam" >gameLayerArray</xsl:with-param>
                                </xsl:call-template>
                                
                                <xsl:for-each select="events" >
                                    <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                                    </xsl:if>
                                    <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processGD(gameLayerArray);
                                    </xsl:if>
                                </xsl:for-each>
                                
                            </xsl:for-each>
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
