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
    <xsl:template name="builtinCommonInstructionsRepeatEventGDNode" >
        <xsl:param name="caller" />
        <xsl:param name="totalRecursions" />
        <xsl:param name="selectedNodeIds" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="layoutName" />
        <xsl:param name="instancesAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="createdObjectsAsString" />
        <xsl:param name="conditionEventPosition" />

        <xsl:variable name="quote" >"</xsl:variable>
        <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
            
                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" /> totalRecursions=<xsl:value-of select="$totalRecursions" />
                private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
                <xsl:text>&#10;</xsl:text>

                <xsl:if test="contains(disabled, 'true')" >
                //Disabled so not call anything.
                /*
                </xsl:if>
                
                //BuiltinCommonInstructions::Repeat - //repeatExpression=<xsl:value-of select="repeatExpression" /> - event
                @Override
                public boolean process() throws Exception {
                    super.processStats();
                    
                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                    final int eSize = <xsl:call-template name="repeatCount"/>;
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> eSize; index++) {
                        <xsl:if test="loopIndexVariable and variables[name=current()/loopIndexVariable and type='number']">
                        this.globals.instructions.setLoopIndex("<xsl:value-of select="loopIndexVariable"/>",index);
                        </xsl:if>
                    
                    <xsl:variable name="foundSubProcessing" >
                        <xsl:for-each select="conditions" >
                            <xsl:choose>
                                <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                                    found
                                </xsl:when>
                                <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                                    found
                                </xsl:when>                                
                                <xsl:otherwise></xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    </xsl:variable>
                    <xsl:variable name="foundSubProcessingOrInputOrTimer" >
                        <xsl:for-each select="conditions" >
                            <xsl:choose>
                                <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                                    found
                                </xsl:when>
                                <xsl:when test="type/value = 'MouseButton' or type/value = 'MouseButtonFromTextPressed' or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                                    found
                                </xsl:when>
                                <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                                    found
                                </xsl:when>
                                <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                                    found
                                </xsl:when>
                                <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                                    found
                                </xsl:when>
                                <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                                    found
                                </xsl:when>                                
                                <xsl:otherwise></xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    </xsl:variable>

                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                        //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or type/value = 'MouseButtonFromTextPressed' or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                        //Skip - MouseButton/SourisBouton, MouseButtonReleased, MouseButtonFromTextPressed for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
                            </xsl:when>
                            <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                        //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
                            </xsl:when>
                            <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                        //Skip - IsMouseWheelScrollingDown for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                        //LinkedObjects::PickObjectsLinkedTo does not have process() logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                            </xsl:when>
                            <xsl:when test="type/value='AjoutHasard' and ancestor::layouts[1]/objects/name=parameters[2]">
                                <xsl:variable name="randomName" select="parameters[2]"/>
                                <xsl:variable name="visibility" select="preceding-sibling::conditions[type/value='Visible' and parameters[1]=$randomName][1]"/>
                        if(this.globals.instructions.chooseRandom(this.globals.<xsl:value-of select="$randomName"/>GDGameLayerList, <xsl:choose><xsl:when test="$visibility/type/inverted='true'">-1</xsl:when><xsl:when test="$visibility">1</xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>)) {
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process()) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessingOrInputOrTimer, 'found'))" >
                        
                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >process()</xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            <xsl:variable name="randomName" select="../conditions[type/value='AjoutHasard' and parameters[2]=ancestor::layouts[1]/objects/name]/parameters[2]"/>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].<xsl:choose><xsl:when test="$randomName and actions and not(actions[parameters[1]!=$randomName]) and not(events)">processIndex(this.globals.instructions.randomIndex())</xsl:when><xsl:otherwise>process()</xsl:otherwise></xsl:choose>;
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.process();
                        </xsl:if>
                    </xsl:for-each>

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or type/value = 'MouseButtonFromTextPressed' or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                    
                    }

                    return true;

                }                

                @Override
                public boolean processIndex(final int index3) throws Exception {
                    super.processStats();
                    
                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                    final int eSize = <xsl:call-template name="repeatCount"/>;
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> eSize; index++) {
                        <xsl:if test="loopIndexVariable and variables[name=current()/loopIndexVariable and type='number']">
                        this.globals.instructions.setLoopIndex("<xsl:value-of select="loopIndexVariable"/>",index);
                        </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                        //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or type/value = 'MouseButtonFromTextPressed' or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                        //Skip - MouseButton/SourisBouton, MouseButtonReleased for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
                            </xsl:when>
                            <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                        //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
                            </xsl:when>
                            <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                        //Skip - IsMouseWheelScrollingDown for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3);
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3);
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                        //LinkedObjects::PickObjectsLinkedTo does not have processIndex(index3) logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3);
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3)) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessingOrInputOrTimer, 'found'))" >
                        
                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >processIndex(index3)</xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3);
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processIndex(index3);
                        </xsl:if>
                    </xsl:for-each>

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or type/value = 'MouseButtonFromTextPressed' or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                                        
                    }

                    return true;

                }                

                @Override
                public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    super.processMotionStats(motionGestureEvent);

                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);

                    final int eSize = <xsl:call-template name="repeatCount"/>;
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> eSize; index++) {
                        <xsl:if test="loopIndexVariable and variables[name=current()/loopIndexVariable and type='number']">
                        this.globals.instructions.setLoopIndex("<xsl:value-of select="loopIndexVariable"/>",index);
                        </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                        //LinkedObjects::PickObjectsLinkedTo does not have processMotion(motionGestureEvent, lastMotionGestureInput) logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3);
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessing, 'found'))" >
                        
                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >processMotion(motionGestureEvent, lastMotionGestureInput)</xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processMotion(motionGestureEvent, lastMotionGestureInput);
                        </xsl:if>
                    </xsl:for-each>

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    }

                    return true;
                }

                @Override
                public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                    super.processGDStats(gameLayerArray);
                        
                    //this.logUtil.putF(EVENT_AS_STRING_GD_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                    final int eSize = <xsl:call-template name="repeatCount"/>;
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> eSize; index++) {
                        <xsl:if test="loopIndexVariable and variables[name=current()/loopIndexVariable and type='number']">
                        this.globals.instructions.setLoopIndex("<xsl:value-of select="loopIndexVariable"/>",index);
                        </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray)) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessing, 'found'))" >
                        
                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >processGD(gameLayerArray)</xsl:with-param>
                            <xsl:with-param name="parentParam" >gameLayerArray</xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processGD(gameLayerArray);
                        </xsl:if>
                    </xsl:for-each>

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                                        
                    }

                    return true;                
                }

                @Override
                public boolean processReleased() throws Exception {
                    super.processReleasedStats();

                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "release, this, this.globals.PROCESS_RELEASE);

                    final int eSize = <xsl:call-template name="repeatCount"/>;
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> eSize; index++) {
                        <xsl:if test="loopIndexVariable and variables[name=current()/loopIndexVariable and type='number']">
                        this.globals.instructions.setLoopIndex("<xsl:value-of select="loopIndexVariable"/>",index);
                        </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                        //LinkedObjects::PickObjectsLinkedTo does not have processReleased() logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                            </xsl:when>
                            <xsl:otherwise>
                        //if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased()) {
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                        //throw new RuntimeException();
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessing, 'found'))" >
                        
<!--                    <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" >processReleased()</xsl:with-param>
                        </xsl:call-template>-->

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

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                            </xsl:when>
                            <xsl:otherwise>
                        //}
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                                        
                    }

                    return true;
                }

                <xsl:if test="contains(disabled, 'true')" >
                */
                </xsl:if>

    </xsl:template>

    <xsl:template name="repeatCount">
        <xsl:variable name="expression" select="normalize-space(repeatExpression)"/>
        <xsl:choose>
            <xsl:when test="$expression='StartedTouchOrMouseCount()'">this.globals.instructions.startedTouches()</xsl:when>
            <xsl:when test="starts-with($expression, 'StartedTouchCount(') or starts-with($expression, 'GlobalVariable(')">this.gdUtil.<xsl:value-of select="$expression"/></xsl:when>
            <xsl:when test="starts-with($expression, 'VariableChildCount(')">
                this.globals.instructions.repeatCount(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$expression"/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="contains($expression,'::') and /game/eventsFunctionsExtensions[name=substring-before($expression,'::')]/eventsFunctions[name=substring-before(substring-after($expression,'::'),'(') and functionType='Expression']">
                this.globals.instructions.repeatExtensionCount(this.globals, this.gameGlobals,
                    GDExtensionGDNodes.getInstance().<xsl:value-of select="translate(substring-before($expression,'('),':','_')"/>GDNode,
                    "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring($expression,string-length(substring-before($expression,'(')) + 2,string-length(substring-after($expression,'(')) - 1)"/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="contains($expression,'Random(') or contains($expression,'.Variable(') or contains($expression,'(Variable(') or starts-with($expression, 'Variable(') or starts-with($expression, 'SceneWindowWidth(') or starts-with($expression, 'SceneWindowHeight(') or starts-with($expression, 'CameraWidth(') or starts-with($expression, 'CameraHeight(') or starts-with($expression, 'Inventory::Count(') or starts-with($expression, 'SceneInstancesCount(') or ancestor::layouts/objectsGroups/name=substring-before($expression,'.')">
                this.globals.instructions.repeatCount(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$expression"/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="contains($expression,'::') or starts-with($expression,'Count(')
                    or (ancestor::events/variables | ancestor::layouts[1]/variables | /game/variables | /game/layouts[name=current()/ancestor::externalEvents[1]/associatedLayout]/variables)
                        [contains(concat(' ',normalize-space(translate($expression,'()+-*/,','       ')),' '),concat(' ',name,' '))]">
                this.globals.instructions.repeatCount(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$expression"/></xsl:call-template>")
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="repeatExpression"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
