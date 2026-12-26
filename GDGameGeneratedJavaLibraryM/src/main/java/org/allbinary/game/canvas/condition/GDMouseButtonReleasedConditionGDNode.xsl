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

    <xsl:template name="mouseButtonReleasedConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        
        
        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
        
                    //mouseButtonReleasedConditionGDNode - //Condition - //MouseButtonReleased or //MouseButtonFromTextReleased - GDNode
                    <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                        private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
                        private final GDUtil gdUtil = GDUtil.getInstance();
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                        </xsl:if>


                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";

                        //MouseButtonReleased - condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();
                            
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                            
                            //This is already checked for all //MouseButtonReleased
                            //if(motionGestureInput == touchMotionGestureFactory.RELEASED) {
                                return true;
                            //}
                            //return false;
                        }
                        
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);
                            
                            if (motionGestureEvent.getMotionGesture() != this.touchMotionGestureFactory.RELEASED) {
                                return false;
                            }
                            <!-- Motion callbacks also fire outside the parent event's synchronous path. -->
                            <xsl:for-each select="ancestor::events[2]/conditions[(type/value='IsCursorOnObject' or type/value='SourisSurObjet') and not(type/inverted='true') and parameters[1]=ancestor::layouts[1]/objects/name]">
                            if (this.globals.instructions.pickAt(this.globals.<xsl:value-of select="parameters[1]"/>GDGameLayerList,
                                motionGestureEvent.getCurrentPoint().getX(), motionGestureEvent.getCurrentPoint().getY()) == -1) { return false; }
                            </xsl:for-each>
                            <xsl:if test="../events/conditions[type/value='RTSUnitSelection::IsSelected']">
                            if (!this.globals.instructions.pointerReleased("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")) { return false; }
                            <xsl:for-each select="ancestor::events[position() &gt; 1]/conditions[type/value='StringVariable']">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return false; }
                            </xsl:for-each>
                            </xsl:if>
                            
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "released", this, this.commonStrings.PROCESS);

                            <xsl:if test="ancestor::layouts and ../conditions[type/value='Visible' or type/value='Invisible'] and not(../conditions[(type/value='IsCursorOnObject' or type/value='SourisSurObjet') and not(type/inverted='true')])">
                            if (!this.globals.instructions.pointerReleased("<xsl:value-of select="translate(parameters[2],'&quot;','')"/>")) { return false; }
                            <xsl:for-each select="../conditions[type/value='Visible' or type/value='Invisible'] | ../conditions[type/value='IsCursorOnObject' and type/inverted='true']">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return false; }
                            </xsl:for-each>
                            </xsl:if>
                            <xsl:if test="ancestor::layouts//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera']">
                            if (!this.globals.instructions.pointerReleased("<xsl:value-of select="translate(parameters[2],'&quot;','')"/>")) { return false; }
                            <xsl:for-each select="../conditions[type/value='BuiltinCommonInstructions::Not' and count(subInstructions)=1]/subInstructions[type/value='IsCursorOnObject']">
                            if (this.globals.instructions.overNamedObjects(this.globals,this.gameGlobals,"<xsl:value-of select="parameters[1]"/>",motionGestureEvent.getCurrentPoint())) { return false; }
                            </xsl:for-each>
                            </xsl:if>
                            <xsl:if test="../conditions[type/value='CollisionPoint'] and ancestor::layouts">
                            if (!this.globals.instructions.pointerReleased("<xsl:value-of select="parameters[2]"/>")) { return false; }
                            <xsl:for-each select="../conditions[type/value='CollisionPoint' or type/value='ObjectStack::Contains' or type/value='ObjectStack::HasOnTop' or type/value='ObjectStack::ContainsAt' or type/value='ObjectStack::ContainsBetween']">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                                return false;
                            }
                            </xsl:for-each>
                            </xsl:if>
                            <xsl:for-each select="../ancestor::events/conditions[type/value='LayerVisible' or type/value='SceneInstancesCount']">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) {
                                return false;
                            }
                            </xsl:for-each>
                            <xsl:for-each select=".." >
                                <xsl:variable name="cursor" select="conditions[(type/value = 'SourisSurObjet' or type/value = 'IsCursorOnObject') and not(type/inverted = 'true')]"/>
                                <xsl:variable name="pickedName" select="$cursor[1]/parameters[1]"/>
                                <xsl:variable name="singleTarget" select="count($cursor) = 1 and not(key('objectsGroupsByName', string($pickedName)))"/>
                                <xsl:variable name="groupTarget" select="count($cursor)=1 and key('objectsGroupsByName',string($pickedName))"/>
                                <xsl:if test="$groupTarget">
                                final GPoint point = motionGestureEvent.getCurrentPoint();
                                if (!this.globals.instructions.pickGroupAt(this.globals,this.gameGlobals,"<xsl:value-of select="$pickedName"/>",point.getX(),point.getY())) { return false; }
                                try {
                                </xsl:if>
                                <xsl:if test="$singleTarget">
                                final GPoint point = motionGestureEvent.getCurrentPoint();
                                final int hitIndex = this.globals.instructions.pickAt(
                                    <xsl:call-template name="globals"><xsl:with-param name="name" select="$pickedName"/></xsl:call-template>.<xsl:value-of select="$pickedName"/>GDGameLayerList,
                                    point.getX(), point.getY());
                                if (hitIndex == -1) { return false; }
                                final BasicArrayList hitList = <xsl:call-template name="globals"><xsl:with-param name="name" select="$pickedName"/></xsl:call-template>.<xsl:value-of select="$pickedName"/>GDGameLayerList;
                                final GDGameLayer hitLayer = (GDGameLayer) hitList.get(hitIndex);
                                <!-- Each release starts a new edge. The per-frame evaluation may already have visited Once. -->
                                <xsl:for-each select="conditions[type/value = 'BuiltinCommonInstructions::Once']">
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>].reset();
                                </xsl:for-each>
                                <xsl:for-each select="conditions[not(type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased' or type/value = 'SourisSurObjet' or type/value = 'IsCursorOnObject')]">
                                if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>].<xsl:choose><xsl:when test="parameters[1] = $pickedName">processIndex(hitIndex)</xsl:when><xsl:otherwise>process()</xsl:otherwise></xsl:choose>) { return false; }
                                </xsl:for-each>
                                </xsl:if>
                                <xsl:call-template name="actionsProcessing" >
                                    <xsl:with-param name="pickedObject" select="$pickedName[$singleTarget]"/>
                                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    <xsl:with-param name="methodCall" >processMotion(motionGestureEvent, lastMotionGestureInput)</xsl:with-param>
                                </xsl:call-template>
                                
                                <xsl:for-each select="events" >
                                    <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link' and not(disabled='true')" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            <xsl:text>&#10;</xsl:text>
                            <xsl:choose>
                                <xsl:when test="$singleTarget and type='BuiltinCommonInstructions::Standard' and conditions[parameters[1]=$pickedName and (type/value='AnimatableCapability::AnimatableBehavior::Name' or type/value='AnimationName')] and not(actions[type/value='Delete' and parameters[1]!=$pickedName])">
                                    if (!hitLayer.isDestroyed() <xsl:text disable-output-escaping="yes">&amp;&amp;</xsl:text> hitIndex <xsl:text disable-output-escaping="yes">&lt;</xsl:text> hitList.size() <xsl:text disable-output-escaping="yes">&amp;&amp;</xsl:text> hitList.get(hitIndex) == hitLayer) {
                                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(hitIndex);
                                    }
                                </xsl:when>
                                <xsl:otherwise>this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);</xsl:otherwise>
                            </xsl:choose>
                                    </xsl:if>
                                    <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processMotion(motionGestureEvent, lastMotionGestureInput);
                                    </xsl:if>
                                </xsl:for-each>
                                <xsl:if test="$groupTarget">
                                } finally {
                                    this.globals.instructions.endGroupPick("<xsl:value-of select="$pickedName"/>");
                                }
                                </xsl:if>

                            </xsl:for-each>                            
                            
                            return true;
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

                    public boolean processReleased() throws Exception {
                        this.processReleasedStats();
                        return this.process();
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
