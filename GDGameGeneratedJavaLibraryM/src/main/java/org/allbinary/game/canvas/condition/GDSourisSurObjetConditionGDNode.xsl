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

    <xsl:template name="sourisSurObjetConditionGDNode" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />

        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
        
        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

        <xsl:variable name="isExternalEvent" >
            <xsl:for-each select="//externalEvents" >
                <xsl:call-template name="isChildNode" >
                    <xsl:with-param name="possibleChildNodeId" >
                        <xsl:value-of select="$nodeId" />
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:for-each>
        </xsl:variable>
        //isExternalEvent=<xsl:value-of select="$isExternalEvent" /><xsl:text>&#10;</xsl:text>

        <xsl:variable name="externalEventName" >
            <xsl:for-each select="//externalEvents" >
                <xsl:call-template name="getParentNode" >
                    <xsl:with-param name="possibleParentNodeIdentifier" >
                        <xsl:value-of select="name" />
                    </xsl:with-param>
                    <xsl:with-param name="possibleChildNodeId" >
                        <xsl:value-of select="$nodeId" />
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:for-each>
        </xsl:variable>
        //externalEventName=<xsl:value-of select="$externalEventName" /><xsl:text>&#10;</xsl:text>

        <xsl:variable name="isThisInExternlEventCalledFromPress" >
            <xsl:for-each select="//conditions" >
                <xsl:if test="type/value = 'SourisBouton' or type/value = 'MouseButtonPressed' or type/value = 'MouseButtonFromTextPressed'" >
                    <xsl:for-each select="../events" >
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            <xsl:if test="target = $externalEventName" >found</xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:variable>
        //isThisInExternlEventCalledFromPress=<xsl:value-of select="$isThisInExternlEventCalledFromPress" /><xsl:text>&#10;</xsl:text>

        <xsl:variable name="isThisInExternlEventCalledFromRelease" >
            <xsl:for-each select="//conditions" >
                <xsl:if test="type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                    <xsl:for-each select="../events" >
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            <xsl:if test="target = $externalEventName" >found</xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:variable>
        //isThisInExternlEventCalledFromRelease=<xsl:value-of select="$isThisInExternlEventCalledFromRelease" /><xsl:text>&#10;</xsl:text>

<!--        //../../../conditions/<xsl:if test="../subInstructions" ></xsl:if><xsl:for-each select="../../../conditions" ><xsl:value-of select="type/value" /></xsl:for-each>
        //../../conditions/<xsl:for-each select="../../conditions" ><xsl:value-of select="type/value" /></xsl:for-each>
        //../conditions/<xsl:for-each select="../conditions" ><xsl:value-of select="type/value" /></xsl:for-each>
        //conditions/<xsl:for-each select="conditions" ><xsl:value-of select="type/value" /></xsl:for-each>-->

<!--        //<xsl:if test="../subInstructions" ><xsl:for-each select="../../../conditions" ><xsl:if test="type/value = 'SourisBouton' or type/value = 'MouseButtonPressed' or type/value = 'MouseButtonFromTextPressed'" >found</xsl:if></xsl:for-each></xsl:if>-->

                    <xsl:variable name="foundSubInstructions" ><xsl:if test="../subInstructions" >found</xsl:if></xsl:variable>
                    <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
                    <xsl:variable name="conditions" ><xsl:for-each select="../../conditions" >found</xsl:for-each></xsl:variable>
                    <xsl:variable name="release" ><xsl:if test="contains($isThisInExternlEventCalledFromRelease, 'found')" >found</xsl:if><xsl:for-each select="../../conditions" ><xsl:if test="type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >found</xsl:if></xsl:for-each><xsl:for-each select="../conditions" ><xsl:if test="type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >found</xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="press" ><xsl:if test="contains($isThisInExternlEventCalledFromPress, 'found')" >found</xsl:if><xsl:if test="../subInstructions" ><xsl:for-each select="../../../conditions" ><xsl:if test="type/value = 'SourisBouton' or type/value = 'MouseButtonPressed' or type/value = 'MouseButtonFromTextPressed'" >found</xsl:if></xsl:for-each></xsl:if><xsl:for-each select="../../conditions" ><xsl:if test="type/value = 'SourisBouton' or type/value = 'MouseButtonPressed' or type/value = 'MouseButtonFromTextPressed'" >found</xsl:if></xsl:for-each></xsl:variable>

                    //sourisSurObjetConditionGDNode - //Condition - //IsCursorOnObject - //release=<xsl:value-of select="$release" /> - //press=<xsl:value-of select="$press" /> //inverted=<xsl:value-of select="$inverted" /> - GDNode
                    <xsl:if test="contains($forExtension, 'found')" >public </xsl:if>final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                        private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
                        private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
                        private final GDUtil gdUtil = GDUtil.getInstance();
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                        </xsl:if>


                    <xsl:variable name="conditionNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" />";

                        //private final DisplayPointScalar displayPointScalar = DisplayPointScalar.getInstance();

                        <xsl:variable name="createOnPress" select="../../conditions[type/value='MouseButtonPressed'] and ../../conditions[type/value='BuiltinCommonInstructions::Once'] and count(../conditions)=1 and ../actions[type/value='Create' and contains(parameters[3],'.PointX(')] and ancestor::layouts[1]/objects/name=parameters[1]"/>
                        <xsl:if test="$createOnPress">private long createdOnPress = -1;</xsl:if>
                        //IsCursorOnObject - runnable
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        private final Runnable runnable = new ABRunnable() {
                            <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                            private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                            </xsl:if>

                        
                            private final LogUtil logUtil = LogUtil.getInstance();
                            private final CommonStrings commonStrings = CommonStrings.getInstance();
                            
                            private final BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
                            private final GDUtil gdUtil = GDUtil.getInstance();
                            private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                            @Override
                            public void run() {
                                try {
                                    <xsl:if test="string(number($layoutIndex)) != 'NaN' and ../../conditions[type/value='MouseButtonPressed' and parameters[2]='Left' and not(type/inverted='true')]">
                                    if (!this.globals.instructions.pointerDown("Left")) { return; }
                                    </xsl:if>
                                    //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "run", this, this.commonStrings.PROCESS);

                                    <xsl:for-each select="../conditions[(type/value='VarObjetTxt' or type/value='StringObjectVariable') and parameters[1]=current()/parameters[1]]">
                                    if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return; }
                                    </xsl:for-each>
                                    this.gdNodeStatsFactory.push(0, <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />);

                                        <xsl:for-each select=".." >

                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >process()</xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.process();
                        </xsl:if>
                    </xsl:for-each>

                                        </xsl:for-each>

                                    this.gdNodeStatsFactory.push(1, <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />);

                                    <xsl:variable name="processOneTimePerPress" >
                                    <xsl:if test="contains($press, 'found')" >
                                    <xsl:for-each select=".." >
                                        <xsl:for-each select="actions" >
                                            <xsl:if test="type/value = 'LaunchFile' or type/value = 'Scene'" >found</xsl:if>
                                        </xsl:for-each>
                                    </xsl:for-each>
                                    </xsl:if>
                                    </xsl:variable>
    
                                    <xsl:if test="contains($processOneTimePerPress, 'found')" >
                                    //This button only processes one time per press
                                    currentRunnable = NullRunnable.getInstance();
                                    </xsl:if>
                
                                } catch(Exception e) {
                                    this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + "Runnable", this, this.commonStrings.RUN, e);
                                }
                            }
                        };

                        </xsl:if>
                        
                        //IsCursorOnObject - was //SourisSurObjet - condition - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                        <xsl:if test="contains($press, 'found') or contains($release, 'found')" >
                            //if(this.currentRunnable != this.runnable) {
                                <xsl:choose>
                                    <xsl:when test="$createOnPress">
                                if (this.createdOnPress==this.globals.instructions.pressNumber() ||
                                        !this.globals.instructions.pressingAny(this.globals.<xsl:value-of select="parameters[1]"/>GDGameLayerList)) { return false; }
                                this.createdOnPress = this.globals.instructions.pressNumber();
                                this.runnable.run();
                                    </xsl:when>
                                    <xsl:otherwise>                                this.currentRunnable = this.runnable;</xsl:otherwise>
                                </xsl:choose>
                            //} else {
                                //Best to not remark out when parent conditions include: SourisBouton, SourisSurObjet, or KeyFromTextPressed
                                //this.logUtil.putF(this.commonStrings.EXCEPTION_LABEL + "Runnable already set: " + CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, new Exception());
                            //}
                        </xsl:if>
                            
                            return true;
                        }

                        //lastPointGDNode
                        @Override
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                            super.processMotionStats(motionGestureEvent);

                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);
                                <xsl:for-each select="parameters" >
                                    <xsl:if test="position() = 1" >
                            //final int size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />RectangleList.size();
                            //Rectangle <xsl:value-of select="text()" />Rectangle = null;                                        

                        <xsl:variable name="object" ><xsl:value-of select="text()" /></xsl:variable>
                        <xsl:variable name="hasObjectGroup" >
<!--                    <xsl:for-each select="//objectsGroups" ><xsl:if test="name = $object" >found</xsl:if></xsl:for-each>-->
                            <xsl:for-each select="key('objectsGroupsByName', $object)" >found</xsl:for-each>
                        </xsl:variable>
                                                        
                    <xsl:if test="contains($hasObjectGroup, 'found')" >
                        final int size3 = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$object" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$object" />GDGameLayerListOfList.size();
                        for(int index3 = 0; index3 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size3; index3++) {
                            final BasicArrayList <xsl:value-of select="text()" />GDGameLayerList = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$object" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$object" />GDGameLayerListOfList.get(index3);
                    </xsl:if>
                    
                            final int size = <xsl:if test="not(contains($hasObjectGroup, 'found'))" ><xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.</xsl:if><xsl:value-of select="text()" />GDGameLayerList.size();
                            //final int size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />RectangleList.size();
                            GDGameLayer gameLayer;
                            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            
                                //<xsl:value-of select="text()" />Rectangle = (Rectangle) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />RectangleList.get(index);
                                //this.logUtil.putF("<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />Rectangle - Not Null", this, this.commonStrings.PROCESS);
                                //final GPoint point = displayPointScalar.processMotion(motionGestureEvent.getCurrentPoint());
                                //final GPoint rectangePoint = <xsl:value-of select="text()" />Rectangle.getPoint();
                                
                                gameLayer = (GDGameLayer) <xsl:if test="not(contains($hasObjectGroup, 'found'))" ><xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.</xsl:if><xsl:value-of select="text()" />GDGameLayerList.get(index);
                                //this.logUtil.putF("<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />GDGameLayer - Not Null", this, this.commonStrings.PROCESS);
                                final GPoint point = motionGestureEvent.getCurrentPoint();
                                //this.logUtil.putF("<xsl:value-of select="text()" />Rectangle - motionGestureEvent: " + motionGestureEvent.toString(), this, this.commonStrings.PROCESS);
                                //this.logUtil.putF("<xsl:value-of select="text()" /> - point: " + point.toString(), this, this.commonStrings.PROCESS);
                                //this.logUtil.putF("<xsl:value-of select="text()" />GDGameLayer: " + gameLayer.toString(), this, this.commonStrings.PROCESS);
                                
                                //this.logUtil.putF("<xsl:value-of select="text()" />Rectangle: " + <xsl:value-of select="text()" />Rectangle.toString(), this, this.commonStrings.PROCESS);
                                //if (rectangleCollisionUtil.isInside(rectangePoint.getX(), rectangePoint.getY() - 2, <xsl:value-of select="text()" />Rectangle.getMaxX(), <xsl:value-of select="text()" />Rectangle.getMaxY() + 2, point.getX(), point.getY()))
                                if (!gameLayer.sceneLayerVisible) { continue; }
                                <xsl:if test="../../conditions[type/value='Visible' and parameters[1]=$object and not(type/inverted='true')]">
                                if (!gameLayer.isVisible()) { continue; }
                                </xsl:if>
                                <xsl:if test="../../conditions[type/value='Invisible' and parameters[1]=$object and not(type/inverted='true')]">
                                if (gameLayer.isVisible()) { continue; }
                                </xsl:if>
                                if (<xsl:if test="$inverted = 'true'" >!</xsl:if>this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY()))
                                {
                                    //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="$conditionNodeId" /> + "Inside: " + lastMotionGestureInput, this, this.commonStrings.PROCESS);

                                    <xsl:if test="contains($press, 'found')" >
                                    //press
                                    //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
                                    if (lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                                        
                                        <xsl:if test="not(contains($conditions, 'found'))" >
                                        //Assume press when not parent condition telling us.
                                        </xsl:if>

                                        //if(this.globals.currentButtonGDNodePressed != null) {
                                        //    this.globals.currentButtonGDNodePressed.processReleased();
                                        //}
                                        //this.globals.currentButtonGDNodePressed = this;

                                        //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="$conditionNodeId" /> + "press", this, this.commonStrings.PROCESS);
                                        
                                        <xsl:choose><xsl:when test="$createOnPress">this.process(); return false;</xsl:when><xsl:otherwise>return this.process();</xsl:otherwise></xsl:choose>
                                        
                                    } else if(lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                                    
                                        //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="$conditionNodeId" /> + "release", this, this.commonStrings.PROCESS);

                                        this.processReleased();
                                    }
                                    </xsl:if>
                                    <xsl:if test="contains($release, 'found')" >
                                    //release
                                    //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
                                    if (lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                                    } else if(lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED) {

                                        runnable.run();
                                        return true;
                                    }
                                    </xsl:if>
                                    <xsl:if test="not(contains($press, 'found') or contains($release, 'found'))" >
                                        return true;
                                    </xsl:if>

                                } else {
                                
                                    <xsl:if test="contains($press, 'found')" >
                                    //Release button when not in button area
                                    this.processReleased();
                                    </xsl:if>
                                    
<!--                                    <xsl:if test="$inverted = 'true'" >
                                    //Inverted
                                    <xsl:if test="not(contains($press, 'found')) or contains($release, 'found')" >
                                    runnable.run();
                                    return true;
                                    </xsl:if>
                                    </xsl:if>-->

                                }
                            } 
                            //if(size == 0) {
                                //this.logUtil.putF("<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />Rectangle - Null", this, this.commonStrings.PROCESS);
                            //}

                        <xsl:if test="contains($hasObjectGroup, 'found')" >
                        }</xsl:if>

                                    </xsl:if>
                                </xsl:for-each>
                            
                            //Always false as the runnable does the real processing
                            return false;
                        }

                        @Override
                        public boolean processReleased() throws Exception {
                            super.processReleasedStats();

                        <xsl:if test="contains($press, 'found') or contains($release, 'found')" >
                            if(this.currentRunnable != NullRunnable.getInstance()) {
                                //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "released", this, this.commonStrings.PROCESS);

                                this.currentRunnable = NullRunnable.getInstance();

                                        <xsl:for-each select=".." >

                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >processReleased()</xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processReleased();
                        </xsl:if>
                    </xsl:for-each>

                                        </xsl:for-each>                                                            

                            } else {
                                //this.logUtil.putF(this.commonStrings.EXCEPTION_LABEL + "Runnable was not set: " + CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.globals.PROCESS_RELEASE);
                            }
                        </xsl:if>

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

                    <xsl:if test="contains($press, 'found') and not(contains($forExtension, 'found'))" >
                    this.gdNodes.runnableList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]);
                    </xsl:if>

    </xsl:template>

</xsl:stylesheet>
