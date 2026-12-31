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

    <xsl:template name="mouseButtonPressedConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="caller" />
        <xsl:param name="objectsAsString" />
        
        
        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
        
                //mouseButtonPressedConditionGDNode - //Condition - //MouseButtonPressed - GDNode
                <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                    private final GDUtil gdUtil = GDUtil.getInstance();
                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                    <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                    private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                    </xsl:if>


                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";

                    <xsl:variable name="pressObject" select="../conditions[type/value='SourisSurObjet' or type/value='IsCursorOnObject']/parameters[1]"/>
                    <xsl:variable name="heldObject" select="not(contains($forExtension,'found')) and count(../conditions)=2 and ancestor::layouts[1]/objects/name=$pressObject and not(../conditions[type/inverted='true'])"/>
                    <xsl:variable name="directPress" select="not(contains($forExtension,'found')) and count(../conditions)=3 and ../conditions[type/value='BuiltinCommonInstructions::Once'] and (ancestor::layouts[1]/objects/name=$pressObject or /game/layouts[name=current()/ancestor::externalEvents[1]/associatedLayout]/objects/name=$pressObject)"/>
                    <!-- A nested link consumes the selected object only after every sibling
                         condition succeeds. Leave all child dispatch to the parent event. -->
                    <xsl:variable name="linkedPress" select="type/value='MouseButtonFromTextPressed' and not(type/inverted='true')
                        and not(contains($forExtension,'found')) and ancestor::layouts[1]/objects/name=$pressObject
                        and ../conditions[type/value='Visible' and parameters[1]=$pressObject and not(type/inverted='true')]
                        and ../conditions[type/value='BuiltinCommonInstructions::Once']
                        and ../events//conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[3]=$pressObject and not(type/inverted='true')]"/>
                    <!-- The cursor handler dispatches the enclosing event. The independent
                         pointer listener must only test the press, never repeat its actions. -->
                    <xsl:variable name="guardedPress" select="type/value='MouseButtonFromTextPressed' and not(type/inverted='true') and not(contains($forExtension,'found'))
                        and ancestor::layouts[1]/objects/name=$pressObject and ../conditions[type/value='BuiltinCommonInstructions::Once']
                        and ../conditions[type/value='SceneVariableAsBoolean' or type/value='BooleanVariable'] and not($linkedPress)"/>
                    <xsl:variable name="pressOnce" select="$guardedPress or $linkedPress or (not(contains($forExtension,'found')) and count(../conditions)=2 and ../conditions[type/value='BuiltinCommonInstructions::Once'] and not(type/inverted='true'))"/>
                    <xsl:variable name="countGuard" select="count(../conditions)=2 and ../conditions[type/value='NbObjet'] and not(type/inverted='true') and not(contains($forExtension,'found'))"/>
                    <xsl:variable name="held" select="(count(../conditions)=1 or $countGuard) and not(type/inverted='true') and not(contains($forExtension,'found'))"/>
                    <xsl:variable name="groupPress" select="not(../conditions[type/inverted='true']) and
                        ((count(../conditions)=3 and ../conditions[type/value='BuiltinCommonInstructions::Once'] and ancestor::layouts[1]/objectsGroups/name=$pressObject and ../events)
                        or (count(../conditions)=2 and ancestor::externalEvents and /game/objects/name=$pressObject and ../events/conditions[type/value='CollisionNP' and parameters[1]=$pressObject]))"/>
                    <xsl:variable name="releasedOnce" select="type/inverted='true' and count(../conditions)=2 and ../conditions[type/value='BuiltinCommonInstructions::Once'] and not(contains($forExtension,'found'))"/>
                    <xsl:variable name="toggleTarget" select="ancestor::layouts[1]/objects[name=$pressObject][1]"/>
                    <xsl:variable name="togglePress" select="not(contains($forExtension,'found')) and $toggleTarget and count(../conditions)=4
                            and not(../conditions[type/inverted='true']) and ../conditions[type/value='BuiltinCommonInstructions::Once']
                            and ../conditions[type/value='BooleanObjectVariable' and parameters[1]=$pressObject]
                            and count(../actions)=1 and ../actions[type/value='SetBooleanObjectVariable' and parameters[1]=$pressObject and parameters[3]='Toggle']"/>
                    <xsl:if test="$directPress or $pressOnce or $groupPress or $releasedOnce or $togglePress">
                    private long previousPress = -1;
                    </xsl:if>
                    //mouseButtonPressedConditionGDNode - action
                    //MouseButtonPressed - condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        <xsl:if test="$togglePress">
                        if (this.previousPress == this.globals.instructions.pressNumber() ||
                                !this.globals.instructions.pickPressedGroup(this.globals, this.gameGlobals, "<xsl:value-of select="$pressObject"/>", "<xsl:value-of select="parameters[2]"/>")) { return false; }
                        this.previousPress = this.globals.instructions.pressNumber();
                        final int slot = <xsl:value-of select="count($toggleTarget/preceding::objects) + count($toggleTarget/preceding::objectsGroups)"/>;
                        final GDGameLayer[] selected = this.gameGlobals.tempGameLayerArray;
                        final GDGameLayer previous = selected[slot];
                        try {
                            selected[slot] = this.globals.instructions.groupPick("<xsl:value-of select="$pressObject"/>");
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(../conditions[type/value='BooleanObjectVariable']),2)-65536)"/>].processGD(selected)) { return false; }
                            <xsl:for-each select="../actions | ../events[type='BuiltinCommonInstructions::Standard' and not(disabled='true')]">
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].processGD(selected);
                            </xsl:for-each>
                        } finally {
                            selected[slot] = previous;
                            this.globals.instructions.endGroupPick("<xsl:value-of select="$pressObject"/>");
                        }
                        </xsl:if>
                        <xsl:if test="$groupPress">
                        if (this.previousPress==this.globals.instructions.pressNumber() ||
                                !this.globals.instructions.pickPressedGroup(this.globals,this.gameGlobals,"<xsl:value-of select="$pressObject"/>","<xsl:value-of select="parameters[2]"/>")) { return false; }
                        this.previousPress = this.globals.instructions.pressNumber();
                        try {
                        </xsl:if>
                        <xsl:for-each select="ancestor::events[position() &gt; 1]/conditions[type/value='LayerVisible']">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return false; }
                        </xsl:for-each>
                        <xsl:if test="$releasedOnce or (type/inverted='true' and count(../conditions)=1 and not(contains($forExtension,'found')))">
                            if (this.globals.instructions.pointerDown("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")) { return false; }
                        </xsl:if>
                        <xsl:if test="$releasedOnce">
                            if (this.previousPress == this.globals.instructions.pressNumber()) { return false; }
                            this.previousPress = this.globals.instructions.pressNumber();
                        </xsl:if>
                        <xsl:if test="$held">
                            if (!this.globals.instructions.pointerDown("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")) { return false; }
                        </xsl:if>
                        <xsl:if test="$pressOnce">
                            if (!this.globals.instructions.pointerDown("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")
                                    || this.previousPress == this.globals.instructions.pressNumber()) { return false; }
                            this.previousPress = this.globals.instructions.pressNumber();
                        </xsl:if>
                        <xsl:if test="$heldObject">
                            <xsl:if test="../actions[starts-with(type/value,'FireBullet::FireBullet::Fire')] and (parameters[2]='Left' or parameters[2]='Middle' or parameters[2]='Right')">
                                if (!this.globals.instructions.pointerDown("<xsl:value-of select="parameters[2]"/>")) { return false; }
                            </xsl:if>
                            if (!this.globals.instructions.pressingAny(this.globals.<xsl:value-of select="$pressObject"/>GDGameLayerList)) { return false; }
                        </xsl:if>
                        <xsl:if test="$directPress">
                            if (this.previousPress == this.globals.instructions.pressNumber()
                                    || !this.globals.instructions.pressingAny(this.globals.<xsl:value-of select="$pressObject"/>GDGameLayerList)) { return false; }
                            this.previousPress = this.globals.instructions.pressNumber();
                        </xsl:if>
                        
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                            <xsl:for-each select="parent::*[not($directPress or $countGuard or $linkedPress or $guardedPress or $togglePress)]" >
                                <xsl:call-template name="actionsProcessing" >
                                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    <xsl:with-param name="methodCall" >process()</xsl:with-param>
                                </xsl:call-template>

                                <xsl:for-each select="events" >
                                    <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            <xsl:choose>
                                <xsl:when test="$pressOnce and count(conditions)=1 and conditions[type/value='IsCursorOnObject' and not(type/inverted='true')] and actions[type/value='Create' and contains(parameters[3],'.PointX(')]">
                                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[1]), 2) - 65536)" />].process();
                                </xsl:when>
                                <xsl:otherwise><xsl:text>&#10;</xsl:text>                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();</xsl:otherwise>
                            </xsl:choose>
                                    </xsl:if>
                                    <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.process();
                                    </xsl:if>
                                </xsl:for-each>
                            
                            </xsl:for-each>
                            
                        <xsl:if test="$groupPress">
                        } finally {
                            this.globals.instructions.endGroupPick("<xsl:value-of select="$pressObject"/>");
                        }
                        </xsl:if>
                        return <xsl:value-of select="not($togglePress)"/>;
                    }

                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        <xsl:if test="$groupPress or $togglePress">
                        if (motionGestureEvent!=null) { this.process(); return false; }
                        </xsl:if>
                        <xsl:for-each select="ancestor::events[position() &gt; 1]/conditions[type/value='LayerVisible']">
                            if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return false; }
                        </xsl:for-each>
                        <xsl:if test="$releasedOnce or (type/inverted='true' and count(../conditions)=1 and not(contains($forExtension,'found')))">
                            if (this.globals.instructions.pointerDown("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")) { return false; }
                        </xsl:if>
                        <xsl:if test="$releasedOnce">
                            if (this.previousPress == this.globals.instructions.pressNumber()) { return false; }
                            this.previousPress = this.globals.instructions.pressNumber();
                        </xsl:if>
                        <xsl:if test="$held">
                            <xsl:if test="../events">
                            // Actions stop with the press, but cursor conditions below this event must see the release or they stay active.
                            if (motionGestureEvent.getMotionGesture() == TouchMotionGestureFactory.getInstance().RELEASED) {
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(..), 2) - 65536)" />].processReleased();
                            }
                            </xsl:if>
                            if (!this.globals.instructions.pointerDown("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")) { return false; }
                        </xsl:if>
                        <xsl:if test="$pressOnce">
                            if (!this.globals.instructions.pointerDown("<xsl:value-of select="translate(parameters[2], '&quot;', '')"/>")
                                    || this.previousPress == this.globals.instructions.pressNumber()) { return false; }
                            this.previousPress = this.globals.instructions.pressNumber();
                        </xsl:if>
                        <xsl:if test="$heldObject">
                            <xsl:if test="../actions[starts-with(type/value,'FireBullet::FireBullet::Fire')] and (parameters[2]='Left' or parameters[2]='Middle' or parameters[2]='Right')">
                                if (!this.globals.instructions.pointerDown("<xsl:value-of select="parameters[2]"/>")) { return false; }
                            </xsl:if>
                            if (!this.globals.instructions.pressingAny(this.globals.<xsl:value-of select="$pressObject"/>GDGameLayerList)) { return false; }
                        </xsl:if>
                        <xsl:if test="$directPress">
                            if (this.previousPress == this.globals.instructions.pressNumber()
                                    || !this.globals.instructions.pressingAny(this.globals.<xsl:value-of select="$pressObject"/>GDGameLayerList)) { return false; }
                            this.previousPress = this.globals.instructions.pressNumber();
                            // The enclosing motion event owns the action list. Re-arm Once for this new press.
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(../conditions[type/value='BuiltinCommonInstructions::Once']), 2) - 65536)"/>].reset();
                        </xsl:if>
                        
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);
                            
                            <xsl:for-each select="parent::*[not($directPress or $countGuard or $linkedPress or $guardedPress or $togglePress)]" >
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
