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
    <xsl:template name="builtinCommonInstructionsStandardEventGDNode" >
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
        <!-- Native link queries return a boolean and record a pick. Legacy nodes perform
             their own iteration. Only the former must gate the enclosing event's actions. -->
        <xsl:variable name="filteredLinkedPick" select="ancestor::layouts[1]/objects/behaviors/type='LinkTools::LinkPathFinding'
                and conditions[type/value='LinkedObjects::PickObjectsLinkedTo']"/>

                <xsl:variable name="previousEvent" select="preceding-sibling::events[not(disabled='true') and type!='BuiltinCommonInstructions::Comment'][1]"/>
                <xsl:variable name="hasElse" select="following-sibling::events[not(disabled='true') and type!='BuiltinCommonInstructions::Comment'][1][type='BuiltinCommonInstructions::Else']"/>
        <xsl:variable name="quote" >"</xsl:variable>
        <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
            
                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" /> totalRecursions=<xsl:value-of select="$totalRecursions" />
                private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
                <xsl:text>&#10;</xsl:text>

                <xsl:if test="contains(disabled, 'true')" >
                //Disabled so not call anything.
                /*
                </xsl:if>
                
                //BuiltinCommonInstructions::Standard - event
                @Override
                public boolean process() throws Exception {
                    super.processStats();
                    <xsl:if test="$hasElse">this.matchedForElse = false;</xsl:if>
                    <xsl:if test="type='BuiltinCommonInstructions::Else' and $previousEvent">
                    if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id($previousEvent),2)-65536)"/>].matchedForElse) { return false; }
                    </xsl:if>
                    
                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                    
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
                                <xsl:when test="type/value = 'MouseButton' or (type/value = 'MouseButtonFromTextPressed' and not(../conditions/subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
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

                    <xsl:variable name="hasDistance" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'Distance'" >found</xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="hasCollisionNP" ><xsl:for-each select="conditions[not(../actions/parameters[contains(.,'Count(')])]" ><xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >found</xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="process">
                        <xsl:choose>
                            <!-- ZOrder and Distance already restrict Delete via instance filters.
                                 A previous Create can leave an unrelated layer in the temporary slot. -->
                            <xsl:when test="count(actions)=1 and actions/type/value='Delete' and count(conditions)=2
                                and conditions[type/value='ZOrder' and parameters[1]=../actions/parameters[1]]
                                and conditions[type/value='Distance' and parameters[1]=../actions/parameters[1]]
                                and not(ancestor::events[type='BuiltinCommonInstructions::ForEach'])">process()</xsl:when>
                            <xsl:when test="contains($hasDistance, 'found') or contains($hasCollisionNP, 'found')">processGD(this.gameGlobals.tempGameLayerArray)</xsl:when>
                            <xsl:otherwise>process()</xsl:otherwise>
                        </xsl:choose>
                    </xsl:variable>

                    <xsl:variable name="deleteName" select="actions[1][type/value='Delete' or type/value='MettreX' or type/value='MettreY']/parameters[1]"/>
                    <xsl:variable name="opacityName" select="conditions[type/value='Opacity']/parameters[1]"/>
                    <!-- The physics release event is polled once per tick. Its text menu children
                         must use the saved release point, even after the finger has lifted. -->
                    <xsl:variable name="releasedTextScene" select="count(conditions)=1 and not(events)
                        and conditions[type/value='IsCursorOnObject' and not(type/inverted='true')]
                        and /game/objects[type='TextObject::Text']/name=conditions/parameters[1]
                        and count(actions)=1 and actions[type/value='Scene']
                        and count(../conditions)=1 and ../conditions[type/value='MouseButtonReleased' and not(type/inverted='true')]
                        and ancestor::layouts/objects/behaviors/type='Physics2::Physics2Behavior'"/>
                    <xsl:variable name="opacitySelection" select="count(conditions)=1 and not(events) and not(ancestor::events) and ancestor::externalEvents and /game/layouts[name=current()/ancestor::externalEvents/associatedLayout]/objects[name=$opacityName] and not(actions[parameters[1]!=$opacityName])"/>
                    <xsl:variable name="positionUpdate" select="count(actions)=1 and not(events) and actions[type/value='MettreX' or type/value='MettreY'] and count(conditions)=1 and conditions[parameters[1]=$deleteName and (type/value='BoundingBoxRight' or type/value='BoundingBoxBottom' or type/value='CenterX' or type/value='CenterY')]"/>
                    <xsl:variable name="deleteObject" select="(ancestor::layouts[1]/objects[name=$deleteName] | /game/objects[name=$deleteName])[1]"/>
                    <xsl:variable name="pressedDelete" select="$deleteObject and actions[1]/type/value='Delete' and not(events)
                        and not(actions[not(type/value='Delete' or type/value='Hide' or type/value='Show')]) and count(actions[type/value='Delete'])=1
                        and count(conditions)=1 and conditions[parameters[1]=$deleteName and not(type/inverted='true') and (type/value='IsCursorOnObject' or type/value='SourisSurObjet')]
                        and ../conditions[(type/value='MouseButtonPressed' or type/value='SourisBouton') and not(type/inverted='true')]"/>
                    <xsl:variable name="animationDelete" select="$deleteObject and count(actions)=1 and not(events) and conditions[type/value='AnimationEnded2'] and not(conditions[not((type/value='AnimationName' or type/value='AnimationEnded2') and parameters[1]=$deleteName)])"/>
                    <xsl:variable name="heldPlatformButton" select="count(conditions)=1 and not(events)
                        and conditions[not(type/inverted='true') and (type/value='IsCursorOnObject' or type/value='SourisSurObjet')]
                        and ancestor::layouts/objects/name=conditions/parameters[1] and actions
                        and not(actions[not(type/value='PlatformBehavior::SimulateLeftKey' or type/value='PlatformBehavior::SimulateRightKey'
                            or type/value='PlatformBehavior::SimulateJumpKey' or type/value='PlatformBehavior::SimulateUpKey'
                            or type/value='PlatformBehavior::SimulateDownKey')])"/>
                    <xsl:choose>
                        <!-- A stop action guarded by several negated controls must only run when all are up. -->
                        <xsl:when test="actions[type/value='ClearForces'] and not(events)
                                and conditions[type/value='KeyPressed'] and conditions[type/value='MouseButtonPressed']
                                and not(conditions[not(type/inverted='true') or (type/value!='KeyPressed' and type/value!='MouseButtonPressed')])">
                            if (<xsl:for-each select="conditions">
                                <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()</xsl:for-each>) {
                                <xsl:for-each select="actions">
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();
                                </xsl:for-each>
                            }
                        </xsl:when>
                        <xsl:when test="conditions[type/value='SourisBouton' or type/value='MouseButtonPressed' or type/value='SourisSurObjet' or type/value='IsCursorOnObject' or type/value='MouseButtonReleased'] and (.//actions[starts-with(type/value,'Physics2::')] or (ancestor::layouts/objects/behaviors/type='Physics2::Physics2Behavior' and conditions[type/value='MouseButtonReleased'])) and not(conditions[type/value='BuiltinCommonInstructions::Once'])">
                    if (<xsl:for-each select="conditions">
                        <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>].process()</xsl:for-each>) {
                        <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        <xsl:for-each select="events[type != 'BuiltinCommonInstructions::Comment' and not(disabled='true')]">
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();
                        </xsl:for-each>
                    }
                        </xsl:when>
                        <xsl:when test="conditions[type/value='KeyPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and count(conditions)=2 and actions[type/value='PlatformBehavior::SetCanJump' or type/value='Checkpoints::LoadCheckpoint'] and not(events)">
                            <!-- An OR dispatches child events before sibling conditions in the legacy event graph. -->
                            <xsl:if test="../conditions[type/value='BuiltinCommonInstructions::Or']">
                                <xsl:for-each select="../conditions[type/value='VarScene']">
                                if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()) { return false; }
                                </xsl:for-each>
                            </xsl:if>
                            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[type/value='KeyPressed'][1]),2)-65536)"/>].process()
                                    <xsl:text disable-output-escaping="yes">&amp;&amp;</xsl:text> this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[type/value='BuiltinCommonInstructions::Once'][1]),2)-65536)"/>].process()) {
                                <xsl:for-each select="actions">
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();
                                </xsl:for-each>
                            }
                        </xsl:when>
                        <xsl:when test="count(actions)=1 and not(events) and actions[type/value='AddForceVers' or type/value='AddForceTowardObject' or type/value='CurvedMovement::SpeedPathMovement::AccelarateAt' or (type/value='AddForceAL' and parameters[4]!='1')] and conditions[type/value='KeyPressed' or type/value='AnyKeyPressed']">
                    if (<xsl:for-each select="conditions">
                        <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>].process()</xsl:for-each>) {
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(actions[1]),2)-65536)"/>].process();
                    }
                        </xsl:when>
                        <xsl:when test="conditions[type/value='KeyPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and not(conditions[not(type/value='KeyPressed' or type/value='MouseButtonPressed' or type/value='BuiltinCommonInstructions::Once')]) and not(events) and actions and not(actions[not(type/value='Hide' or type/value='Show' or starts-with(type/value,'BBText::'))])">
                        if (this.globals.instructions.firstMatch(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, <xsl:for-each select="conditions[type/value!='BuiltinCommonInstructions::Once']">
                            <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()</xsl:for-each>)) {
                            <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        }
                        </xsl:when>
                        <xsl:when test="count(conditions)=4 and conditions[type/value='MouseButtonPressed'] and conditions[type/value='IsCursorOnObject'] and conditions[type/value='VarObjetTxt' and parameters[1]=../conditions[type/value='IsCursorOnObject']/parameters[1]] and conditions[type/value='BuiltinCommonInstructions::Once'] and not(events)">
                        if (this.globals.instructions.firstMatch(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, <xsl:for-each select="conditions[type/value!='BuiltinCommonInstructions::Once']">
                            <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()</xsl:for-each>)) {
                            <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        }
                        </xsl:when>
                        <!-- Negative key gates must run on frames without keyboard events. -->
                        <xsl:when test="conditions[type/value='BuiltinCommonInstructions::Once'] and not(events) and
                                ((count(conditions)=2 and conditions[type/value='KeyFromTextPressed' and contains(parameters[2],'VariableString(')]) or
                                 (conditions[type/value='KeyFromTextPressed' and type/inverted='true' and parameters[2]=/game/variables[type='string']/name] and
                                 not(conditions[not(type/value='NumberVariable' or type/value='Gamepads::C_Button_pressed' or type/value='KeyFromTextPressed' or type/value='BuiltinCommonInstructions::Once')])))">
                        if (this.globals.instructions.firstMatch(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                            <xsl:for-each select="conditions[type/value!='BuiltinCommonInstructions::Once']">
                                <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()
                            </xsl:for-each>)) {
                            <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        }
                        </xsl:when>
                        <xsl:when test="count(conditions)=1 and conditions[type/value='KeyFromTextPressed' and (contains(parameters[2],'VariableString(') or ../actions[type/value='Physics2::ApplyPolarForce' or type/value='Physics2::ApplyTorque'])]">
                        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[1]),2)-65536)"/>].process()) {
                            <xsl:call-template name="actionsProcessing">
                                <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                                <xsl:with-param name="methodCall" select="'process()'"/>
                            </xsl:call-template>
                            <xsl:for-each select="events[type != 'BuiltinCommonInstructions::Comment' and not(disabled='true')]">
                                <xsl:choose>
                                    <xsl:when test="type='BuiltinCommonInstructions::Link'">this.globals.<xsl:value-of select="target"/>GDNode.process();</xsl:when>
                                    <xsl:otherwise>this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();</xsl:otherwise>
                                </xsl:choose>
                            </xsl:for-each>
                        }
                    </xsl:when>
                    <xsl:when test="events and not(actions) and conditions[type/value='KeyPressed'] and not(conditions[type/value!='KeyPressed' and type/value!='SourisBouton' and type/value!='MouseButtonPressed']) and ancestor::layouts/objects/behaviors/type='PlatformBehavior::PlatformerObjectBehavior'">
                    // Poll composed held-input events on each game tick, including negated keys.
                    if (<xsl:for-each select="conditions">
                        <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>].process()</xsl:for-each>) {
                        <xsl:for-each select="events[type != 'BuiltinCommonInstructions::Comment' and not(disabled='true')]">
                            <xsl:choose>
                                <xsl:when test="type='BuiltinCommonInstructions::Link'">this.globals.<xsl:value-of select="target"/>GDNode.process();</xsl:when>
                                <xsl:otherwise>this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();</xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    }
                        </xsl:when>
                        <xsl:when test="$releasedTextScene"><xsl:text disable-output-escaping="yes">
                        final BasicArrayList labels = this.gameGlobals.</xsl:text><xsl:value-of select="conditions/parameters[1]"/><xsl:text disable-output-escaping="yes">GDGameLayerList;
                        for (int index = 0; index &lt; labels.size(); index++) {
                            final GDGameLayer label = (GDGameLayer) labels.get(index);
                            if (!label.isDestroyed() &amp;&amp; label.sceneLayerVisible &amp;&amp;
                                    this.globals.instructions.overPointer(label, this.gdUtil.MouseX(), this.gdUtil.MouseY())) {
                                </xsl:text><xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template><xsl:text disable-output-escaping="yes">
                                break;
                            }
                        }
                        </xsl:text></xsl:when>
                        <xsl:when test="$heldPlatformButton"><xsl:text disable-output-escaping="yes">
                        // Platform controls are consumed once per tick, including while a finger is stationary.
                        final BasicArrayList buttons = this.globals.</xsl:text><xsl:value-of select="conditions/parameters[1]"/><xsl:text disable-output-escaping="yes">GDGameLayerList;
                        for (int index = 0; index &lt; buttons.size(); index++) {
                            final GDGameLayer button = (GDGameLayer) buttons.get(index);
                            if (!button.isDestroyed() &amp;&amp; button.sceneLayerVisible &amp;&amp; this.globals.instructions.pressing(button)) {
                                </xsl:text><xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template><xsl:text disable-output-escaping="yes">
                                break;
                            }
                        }
                        </xsl:text></xsl:when>
                        <xsl:when test="count(conditions)=1 and conditions[type/value='IsCursorOnObject' or type/value='SourisSurObjet'] and actions[type/value='UnPauseObjectTimer' or type/value='PauseObjectTimer'] and not(events)">
                        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[1]),2)-65536)"/>].process()) {
                            <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        }
                    </xsl:when>
                    <xsl:when test="conditions[type/value='KeyReleased' and (parameters[2]='Back' or parameters[2]='Delete')] and conditions[type/value='PickRandomInstance'] and not(events)">
                        if (<xsl:for-each select="conditions">
                            <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()</xsl:for-each>) {
                            <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        }
                    </xsl:when>
                    <xsl:when test="not(events) and conditions[type/value='MouseButtonFromTextPressed'] and actions[type/value='CreateByName' and contains(parameters[3],'.Animation::') and parameters[2]=ancestor::layouts[1]/objectsGroups/name]">
                        if (<xsl:for-each select="conditions">
                            <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()</xsl:for-each>) {
                            <xsl:for-each select="actions[not(disabled='true')]">
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();
                            </xsl:for-each>
                        }
                    </xsl:when>
                    <xsl:when test="count(conditions)=1 and not(events) and conditions[type/value='BuiltinCommonInstructions::Or' and count(subInstructions)=2 and
                            subInstructions[type/value='TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsYesClicked']/parameters[1]=subInstructions[type/value='TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsNoClicked']/parameters[1] and subInstructions/parameters[1]=ancestor::layouts/objects[gdChoices]/name]">
                        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[1]),2)-65536)"/>].process()) {
                            <xsl:call-template name="actionsProcessing"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="methodCall">process()</xsl:with-param></xsl:call-template>
                        }
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdGrid] and conditions[type/value='MouseButtonFromTextPressed'] and conditions[type/value='TileMapTools::TileIdAtObject']">
                        if (<xsl:for-each select="conditions">
                            <xsl:if test="position() &gt; 1"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:if>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process()</xsl:for-each>) {
                            <xsl:for-each select="actions[not(disabled='true')] | events[type='BuiltinCommonInstructions::Standard' and not(disabled='true')]">
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();
                            </xsl:for-each>
                        }
                    </xsl:when>
                    <xsl:when test="$pressedDelete">
                        final BasicArrayList pressedCandidates = <xsl:call-template name="globals"><xsl:with-param name="name" select="$deleteName"/></xsl:call-template>.<xsl:value-of select="$deleteName"/>GDGameLayerList;
                        boolean hit = false;
                        for (int i = pressedCandidates.size()-1; i <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> 0; i--) {
                            if (this.globals.instructions.pressing((GDGameLayer)pressedCandidates.get(i))) {
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(actions[1]),2)-65536)"/>].processIndex(i);
                                hit = true;
                            }
                        }
                        if (hit) {
                        <xsl:for-each select="actions[position() &gt; 1]">
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].process();
                        </xsl:for-each>
                        }
                    </xsl:when>
                    <xsl:when test="count(conditions)=2 and conditions[type/value='CollisionNP' and not(type/inverted='true')] and
                            conditions[type/value='BuiltinCommonInstructions::Or' and subInstructions and
                            not(subInstructions[type/value!='AnimatableCapability::AnimatableBehavior::Name'])]">
                    // The OR node runs the actions itself. Supply the collision pair before evaluating animations.
                    if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[type/value='CollisionNP']),2)-65536)"/>].process()) {
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[type/value='BuiltinCommonInstructions::Or']),2)-65536)"/>].processGD(this.gameGlobals.tempGameLayerArray);
                    }
                    </xsl:when>
                    <xsl:when test="$opacitySelection and ((actions[1]/type/value='Opacity' and not(actions[type/value!='Opacity' and type/value!='AddForceXY'])) or (count(actions)=1 and actions/type/value='Delete'))">
                    // Apply the fade, force or removal only to instances matching the opacity condition.
                    final BasicArrayList candidates = <xsl:call-template name="globals"><xsl:with-param name="name" select="$opacityName"/></xsl:call-template>.<xsl:value-of select="$opacityName"/>GDGameLayerList;
                    for (int index = candidates.size() - 1; index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> 0; index--) {
                        final GDGameLayer candidate = (GDGameLayer) candidates.get(index);
                        if (!candidate.isDestroyed() <xsl:text disable-output-escaping="yes">&amp;&amp;</xsl:text> this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(conditions[1]),2)-65536)"/>].processIndex(index)) {
                            <xsl:for-each select="actions">
                                <xsl:choose>
                                    <xsl:when test="type/value='Delete'">
                            candidate.setDestroyed(true);
                                    </xsl:when>
                                    <xsl:otherwise>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>].processIndex(index);
                                        <xsl:if test="type/value='Opacity'">
                            candidate.gdObject.opacity = Math.max(0, Math.min(255, candidate.gdObject.opacity));
                            candidate.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                                        </xsl:if>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </xsl:for-each>
                        }
                    }
                    </xsl:when>
                    <xsl:when test="$animationDelete or ($positionUpdate and $deleteObject)">
                    // Test every predicate against the same instance. Destruction can remove it immediately.
                    final BasicArrayList candidates = <xsl:call-template name="globals"><xsl:with-param name="name" select="$deleteName"/></xsl:call-template>.<xsl:value-of select="$deleteName"/>GDGameLayerList;
                    for (int index = candidates.size() - 1; index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> 0; index--) {
                        this.processIndex(index);
                    }
                        </xsl:when>
                        <xsl:otherwise>
                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                        //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or (type/value = 'MouseButtonFromTextPressed' and not(../conditions/subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                        //LinkedObjects::PickObjectsLinkedTo does not have process() logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                            </xsl:when>
                            <xsl:when test="type/value = 'Distance'" >
                        //Distance - include params
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process()) {
                            <xsl:variable name="param1" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="id" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                            <xsl:variable name="id2" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>

                            //final GDGameLayer gameLayer = this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />];
                            //final GDGameLayer gameLayer2 = this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id2]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id2])" />];
                            </xsl:when>
                            <xsl:when test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                        //CollisionNP - include params
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process()) {
                            <xsl:variable name="param1" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="id" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param1 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                            <xsl:variable name="id2" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>

                            //final GDGameLayer gameLayer = this.gameGlobals.tempGameLayerArray[0];
                            //final GDGameLayer gameLayer2 = this.gameGlobals.tempGameLayerArray[1];
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process()) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessingOrInputOrTimer, 'found'))" >
                        
                    <xsl:if test="$hasElse">this.matchedForElse = true;</xsl:if>
                        <xsl:call-template name="actionsProcessing" >
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                            <xsl:with-param name="methodCall" ><xsl:value-of select="$process" /></xsl:with-param>
                        </xsl:call-template>

                    <xsl:for-each select="events" >
                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if>
                            //Events only - //Event - //<xsl:value-of select="type" /> - call
                            <xsl:choose>
                            <xsl:when test="$process='process()' and ancestor::layouts and (not(../conditions) or ../conditions[type/value='ObjectStack::ObjectStack::Height']) and ../actions[type/value='Wait'] and not(../actions[type/value='Wait' and not(number(parameters[1])=number(parameters[1]))]) and not(../actions[type/value='Create' or type/value='CreateByName']) and not(ancestor::events[type='BuiltinCommonInstructions::ForEach'])">
                            this.globals.instructions.afterSeconds(<xsl:value-of select="sum(../actions[type/value='Wait']/parameters[1])"/>,
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]);
                            </xsl:when>
                            <xsl:otherwise>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].<xsl:value-of select="$process" />;
                            </xsl:otherwise>
                            </xsl:choose>
                        </xsl:if>
                        <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                            <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                            <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            //Event - //BuiltinCommonInstructions::Link - call
                            <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.<xsl:value-of select="$process" />;
                        </xsl:if>
                    </xsl:for-each>

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or (type/value = 'MouseButtonFromTextPressed' and not(../conditions/subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                        </xsl:otherwise></xsl:choose>
                    return true;

                }

                @Override
                public boolean processIndex(final int index3) throws Exception {
                    super.processStats();
                    <xsl:if test="$hasElse">this.matchedForElse = false;</xsl:if>
                    <xsl:if test="type='BuiltinCommonInstructions::Else' and $previousEvent">
                    if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id($previousEvent),2)-65536)"/>].matchedForElse) { return false; }
                    </xsl:if>
                    
                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                    <xsl:for-each select="conditions" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased' or type/value = 'AnyKeyPressed' or type/value = 'AnyKeyReleased'" >
                        //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
                            </xsl:when>
                            <xsl:when test="type/value = 'MouseButton' or (type/value = 'MouseButtonFromTextPressed' and not(../conditions/subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                        //LinkedObjects::PickObjectsLinkedTo does not have processIndex(index3) logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3);
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processIndex(index3)) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessingOrInputOrTimer, 'found'))" >
                        
                    <xsl:if test="$hasElse">this.matchedForElse = true;</xsl:if>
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
                            <xsl:when test="type/value = 'MouseButton' or (type/value = 'MouseButtonFromTextPressed' and not(../conditions/subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or type/value = 'SourisBouton' or type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsCursorOnObject' or type/value = 'SourisSurObjet'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'IsMouseWheelScrollingDown' or type/value = 'IsMouseWheelScrollingUp'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    return true;

                }                

                @Override
                public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    super.processMotionStats(motionGestureEvent);
                    <xsl:if test="$hasElse">this.matchedForElse = false;</xsl:if>
                    <xsl:if test="type='BuiltinCommonInstructions::Else' and $previousEvent">
                    if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id($previousEvent),2)-65536)"/>].matchedForElse) { return false; }
                    </xsl:if>

                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "motion", this, this.commonStrings.PROCESS);

                    <xsl:choose>
                        <xsl:when test="$heldPlatformButton or $releasedTextScene">return false;</xsl:when>
                        <xsl:when test="conditions[type/value='KeyPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and not(conditions[not(type/value='KeyPressed' or type/value='MouseButtonPressed' or type/value='BuiltinCommonInstructions::Once')]) and not(events) and actions and not(actions[not(type/value='Hide' or type/value='Show' or starts-with(type/value,'BBText::'))])">return false;</xsl:when>
                        <xsl:when test="count(conditions)=4 and conditions[type/value='MouseButtonPressed'] and conditions[type/value='IsCursorOnObject'] and conditions[type/value='VarObjetTxt' and parameters[1]=../conditions[type/value='IsCursorOnObject']/parameters[1]] and conditions[type/value='BuiltinCommonInstructions::Once'] and not(events)">return false;</xsl:when>
                        <xsl:when test="count(conditions)=1 and conditions[type/value='KeyFromTextPressed' and (contains(parameters[2],'VariableString(') or ../actions[type/value='Physics2::ApplyPolarForce' or type/value='Physics2::ApplyTorque'])]">
                            return false;
                        </xsl:when>
                    <xsl:when test="events and not(actions) and conditions[type/value='KeyPressed'] and not(conditions[type/value!='KeyPressed' and type/value!='SourisBouton' and type/value!='MouseButtonPressed']) and ancestor::layouts/objects/behaviors/type='PlatformBehavior::PlatformerObjectBehavior'">
                    // The game tick polls this branch once. A gesture callback only updates input state.
                    return false;
                        </xsl:when>
                        <xsl:when test="$animationDelete or ($positionUpdate and $deleteObject)">
                    return this.process();
                        </xsl:when>
                        <xsl:otherwise>
                    <xsl:variable name="link" select="conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and not(type/inverted='true')][1]"/>
                    <xsl:variable name="linkedSource" select="ancestor::layouts[1]/objects[name=$link/parameters[3]][1]"/>
                    <xsl:variable name="linkedTarget" select="ancestor::layouts[1]/objects[name=$link/parameters[2]][1]"/>
                    <xsl:variable name="linkedPress" select="$linkedSource and $linkedTarget and not(conditions[type/value='PickAllInstances'])
                        and ancestor::events[conditions[type/value='MouseButtonFromTextPressed' and not(type/inverted='true')]
                        and conditions[type/value='BuiltinCommonInstructions::Once']
                        and conditions[type/value='Visible' and not(type/inverted='true') and parameters[1]=$linkedSource/name]
                        and conditions[(type/value='IsCursorOnObject' or type/value='SourisSurObjet') and not(type/inverted='true') and parameters[1]=$linkedSource/name]]"/>
                    <xsl:if test="$linkedPress">
                    if (motionGestureEvent == null || !this.globals.instructions.beginLinkedPress(this.globals,
                            "<xsl:value-of select="$linkedSource/name"/>", "<xsl:value-of select="$linkedTarget/name"/>",
                            motionGestureEvent.getId(), this.gameGlobals.tempGameLayerArray,
                            <xsl:value-of select="count($linkedSource/preceding::objects) + count($linkedSource/preceding::objectsGroups)"/>,
                            <xsl:value-of select="count($linkedTarget/preceding::objects) + count($linkedTarget/preceding::objectsGroups)"/>)) { return false; }
                    try {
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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances']) and not($linkedPress)" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessing, 'found'))" >
                        
                    <xsl:if test="$hasElse">this.matchedForElse = true;</xsl:if>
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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances']) and not($linkedPress)" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    return true;
                    <xsl:if test="$linkedPress">
                    } finally {
                        this.globals.instructions.endLinkedPress();
                    }
                    </xsl:if>
                    </xsl:otherwise></xsl:choose>
                }

                @Override
                public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                    super.processGDStats(gameLayerArray);
                    <xsl:if test="$hasElse">this.matchedForElse = false;</xsl:if>
                    <xsl:if test="type='BuiltinCommonInstructions::Else' and $previousEvent">
                    if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id($previousEvent),2)-65536)"/>].matchedForElse) { return false; }
                    </xsl:if>
                        
                    //this.logUtil.putF(EVENT_AS_STRING_GD_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                    
                    <xsl:if test="$animationDelete">
                        <xsl:variable name="slot" select="count($deleteObject/preceding::objects) + count($deleteObject/preceding::objectsGroups)"/>
                    if (gameLayerArray.length <xsl:text disable-output-escaping="yes">&lt;=</xsl:text> <xsl:value-of select="$slot"/> || gameLayerArray[<xsl:value-of select="$slot"/>] == null) {
                        return this.process();
                    }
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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray)) {
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <!-- A standalone linked-object condition runs the actions for each matching layer. -->
                    <xsl:if test="not(contains($foundSubProcessing, 'found')) and ($filteredLinkedPick or not(count(conditions) = 1 and conditions/type/value='LinkedObjects::PickObjectsLinkedTo'))" >
                        
                    <xsl:if test="$hasElse">this.matchedForElse = true;</xsl:if>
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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                            </xsl:when>
                            <xsl:otherwise>
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                        
                    return true;                
                }

                @Override
                public boolean processReleased() throws Exception {
                    super.processReleasedStats();
                    <xsl:if test="$hasElse">this.matchedForElse = false;</xsl:if>
                    <xsl:if test="type='BuiltinCommonInstructions::Else' and $previousEvent">
                    if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id($previousEvent),2)-65536)"/>].matchedForElse) { return false; }
                    </xsl:if>

                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "release, this, this.globals.PROCESS_RELEASE);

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
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                        //LinkedObjects::PickObjectsLinkedTo does not have processReleased() logic
                        this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                            </xsl:when>
                            <xsl:otherwise>
                        if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased()) {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                        //throw new RuntimeException();
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    <xsl:if test="not(contains($foundSubProcessing, 'found'))" >
                        
                    <xsl:if test="$hasElse">this.matchedForElse = true;</xsl:if>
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

                    </xsl:if>

                    <xsl:for-each select="conditions" >
                        <xsl:choose>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::And'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'BuiltinCommonInstructions::Or'" >
                            </xsl:when>
                            <xsl:when test="type/value = 'LinkedObjects::PickObjectsLinkedTo' and not($filteredLinkedPick) and not(../conditions[type/value='PickAllInstances'])" >
                            </xsl:when>
                            <xsl:otherwise>
                            return true;
                        }
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>

                    return false;
                }

                <xsl:if test="contains(disabled, 'true')" >
                */
                </xsl:if>

    </xsl:template>

</xsl:stylesheet>
