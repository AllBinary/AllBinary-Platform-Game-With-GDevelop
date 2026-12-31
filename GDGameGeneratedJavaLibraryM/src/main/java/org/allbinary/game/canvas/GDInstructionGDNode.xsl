<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:import href="./GDInstructionLiteral.xsl"/>

    <xsl:template name="instructionParameters">
        <xsl:variable name="capabilityEffect" select="type/value = 'EffectCapability::EffectBehavior::EnableEffect' or type/value='EffectCapability::EffectBehavior::IsEffectEnabled'"/>
        <!-- A project variable keeps its owner in shared event sheets too, unless the event or the calling scene has its own with that name. -->
        <xsl:variable name="projectBoolean" select="(type/value='BooleanVariable' or type/value='SetBooleanVariable') and /game/variables/name=parameters[1]
            and not(ancestor::events/variables/name=parameters[1]) and not(ancestor::layouts[1]/variables/name=parameters[1])
            and not(/game/layouts[name=current()/ancestor::externalEvents/associatedLayout]/variables/name=parameters[1])
            and (ancestor::externalEvents or ancestor::layouts)"/>
        "<xsl:choose>
            <xsl:when test="self::actions and (type/value = 'TextObject::Opacity' or type/value = 'BBText::SetOpacity')">Opacity</xsl:when>
            <xsl:when test="self::actions and type/value='BBText::SetBBText'">TextObject::String</xsl:when>
            <xsl:when test="self::actions and type/value='TextObject::ChangeColor'">ChangeColor</xsl:when>
            <xsl:when test="ancestor::externalEvents and not(ancestor::events/variables/name=parameters[1]) and not(/game/variables/name=parameters[1]) and type/value='SetBooleanVariable'">SetSceneVariableAsBoolean</xsl:when>
            <xsl:when test="ancestor::externalEvents and not(ancestor::events/variables/name=parameters[1]) and not(/game/variables/name=parameters[1]) and type/value='BooleanVariable'">SceneVariableAsBoolean</xsl:when>
            <xsl:when test="$projectBoolean and type/value='BooleanVariable'">GlobalVariableAsBoolean</xsl:when>
            <xsl:when test="$projectBoolean and contains(parameters[2],'Toggle')">ToggleGlobalVariableAsBoolean</xsl:when>
            <xsl:when test="$projectBoolean">SetGlobalVariableAsBoolean</xsl:when>
            <xsl:when test="type/value='SetNumberVariable' and not(ancestor::events/variables/name=parameters[1]) and not(/game/variables/name=parameters[1]) and not(contains(parameters[1],'.')) and (ancestor::externalEvents or /game/layouts/variables/name=parameters[1])">ModVarScene</xsl:when>
            <xsl:when test="type/value = 'Opacity' and not(self::actions)">CompareOpacity</xsl:when>
            <xsl:when test="type/value='TextObject::String' and not(self::actions)">CompareObjectText</xsl:when>
            <xsl:when test="type/value = 'VarObjetTxt'">StringObjectVariable</xsl:when>
            <xsl:when test="type/value = 'ModVarObjet' and parameters[3]='='">SetNumberObjectVariable</xsl:when>
            <xsl:when test="self::actions and starts-with(type/value,'Video::')">VideoAction::<xsl:value-of select="substring-after(type/value,'Video::')"/></xsl:when>
            <xsl:when test="type/value='VarSceneTxt'">StringVariable</xsl:when>
            <xsl:when test="type/value = 'TextEntryObject::String'">TextObject::String</xsl:when>
            <xsl:when test="type/value = 'ModVarObjetTxt'">SetStringObjectVariable</xsl:when>
            <xsl:when test="type/value='SetNumberVariable' and parameters[2]!='=' and ancestor::layouts[1]/variables/name=parameters[1] and not(ancestor::events/variables/name=parameters[1])">ModVarScene</xsl:when>
            <xsl:when test="type/value='BuiltinCommonInstructions::Not' and subInstructions/type/value='CollisionNP'"><xsl:choose><xsl:when test="subInstructions/type/inverted='true'">AllCollide</xsl:when><xsl:otherwise>NoneCollide</xsl:otherwise></xsl:choose></xsl:when>
            <xsl:when test="type/value='SpriteMultitouchJoystick::MultitouchButton::IsPressed'">MultitouchJoystick::MultitouchButton::IsPressed</xsl:when>
            <xsl:when test="type/value='BuiltinCommonInstructions::Not' and subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'">NoJoystickPressed</xsl:when>
            <xsl:when test="type/value='BuiltinCommonInstructions::Not' and count(subInstructions)=2
                and not(subInstructions/type/inverted='true')
                and subInstructions[type/value='Visible']/parameters[1]=subInstructions[type/value='IsCursorOnObject']/parameters[1]">NoCursorOnVisibleObject</xsl:when>
            <xsl:when test="type/value='BuiltinCommonInstructions::Not' and subInstructions/type/value='IsCursorOnObject'"><xsl:choose><xsl:when test="subInstructions/type/inverted='true'">CursorOnAny</xsl:when><xsl:otherwise>NoCursorOnObject</xsl:otherwise></xsl:choose></xsl:when>
            <xsl:when test="type/value='BuiltinCommonInstructions::Not' and count(subInstructions)=1 and subInstructions/type/value='CollisionPoint'">
                <xsl:choose><xsl:when test="subInstructions/type/inverted='true'">AnyCollisionPoint</xsl:when><xsl:otherwise>NoCollisionPoint</xsl:otherwise></xsl:choose>
            </xsl:when>
            <xsl:when test="type/value='EffectCapability::EffectBehavior::IsEffectEnabled'">IsEffectEnabled</xsl:when>
            <xsl:when test="$capabilityEffect">EnableEffect</xsl:when>
            <xsl:otherwise><xsl:value-of select="type/value"/></xsl:otherwise>
        </xsl:choose>", <xsl:value-of select="type/inverted = 'true'"/>, new String[] {
        <xsl:for-each select="parameters[not($capabilityEffect and position() = 2)] | subInstructions[(type/value='IsCursorOnObject' or type/value='CollisionNP' or type/value='CollisionPoint' or type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed') and ../type/value='BuiltinCommonInstructions::Not']/parameters">
            <xsl:if test="position() != 1">, </xsl:if>
            <xsl:text>"</xsl:text>
            <xsl:variable name="argument" select="translate(., '&#13;&#10;', '  ')"/>
            <xsl:variable name="wrapper" select="/game/eventsFunctionsExtensions/eventsFunctions[functionType='Expression' and count(parameters)=1 and
                    count(events)=1 and not(events/conditions) and count(events/actions)=1 and events/actions/type/value='SetReturnNumber' and
                    (normalize-space(events/actions/parameters[1]) = concat('SceneInstancesCount(', parameters/name, ')') or normalize-space(events/actions/parameters[1]) = concat('this.gdUtil.SceneInstancesCount(', parameters/name, ')')) and (contains($argument, concat(../name, '::', name, '(')) or contains($argument, concat(../name, '::this.gdUtil.', name, '(')))]"/>
            <xsl:choose>
                <xsl:when test="../type/value='SetStringVariable' and contains($argument,'CurrentSceneName()')">\&quot;<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="ancestor::layouts[1]/name"/></xsl:call-template>\&quot;</xsl:when>
                <xsl:when test="../type/value='CollisionNP' and position()=5 and not(string(.)) and ../../conditions[type/value='Opacity'] and ../../actions[type/value='SetAnimationName'] and not(ancestor::layouts[1]/objects[name=current()/../parameters and animations/directions/sprites/hasCustomCollisionMask='true'])">yes</xsl:when>
                <xsl:when test="../type/value='TextObject::String' and (contains(.,'MousePointerLock::') or ../../conditions[starts-with(type/value,'MousePointerLock::')])">
                    <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>
                </xsl:when>
                <!-- Event numbers can still be at their initial zero before the first arithmetic action. -->
                <xsl:when test="../type/value='SetStringObjectVariable' and position()=4 and ancestor::events/variables[type='number']/name=$argument">
                    <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="concat('ToString(', $argument, ')')"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$wrapper">
                    <xsl:variable name="call" select="concat($wrapper/../name, '::', substring-before(substring-after($argument, concat($wrapper/../name, '::')), '('), '(')"/>
                    <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="concat(substring-before($argument, $call), 'SceneInstancesCount(', substring-after($argument, $call))"/></xsl:call-template>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$argument"/></xsl:call-template>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:text>"</xsl:text>
        </xsl:for-each>
        <xsl:if test="type/value='Player::IsSteppingOnFloor'">
            <xsl:variable name="step" select="/game/eventsFunctionsExtensions[name='Player']/eventsFunctions[name='IsSteppingOnFloor']/events[conditions/type/value='PlatformBehavior::IsOnFloor']"/>
            <xsl:for-each select="$step/conditions[type/value='AnimatableCapability::AnimatableBehavior::Name']/parameters[4]">
                , "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(.,'&quot;','')"/></xsl:call-template>"
            </xsl:for-each>
            <xsl:for-each select="$step/conditions[type/value='BuiltinCommonInstructions::Or']/subInstructions[type/value='Sprite' and parameters[2]='=']/parameters[3]">
                , "<xsl:value-of select="number(.)"/>"
            </xsl:for-each>
            , "<xsl:value-of select="count(parameters)"/>"
        </xsl:if>
        <!-- Legacy adjacent tiles must overlap in area to share an animation, not just touch at an edge. -->
        <xsl:if test="type/value='CollisionNP' and count(parameters)=4 and ../conditions[type/value='Opacity'] and ../actions[type/value='SetAnimationName'] and not(ancestor::layouts[1]/objects[name=current()/parameters and animations/directions/sprites/hasCustomCollisionMask='true'])">, "yes"</xsl:if>
        <xsl:if test="type/value = 'SetAdaptGameResolutionAtRuntime' and /game/properties/windowWidth > 0 and /game/properties/windowHeight > 0">,
            "<xsl:value-of select="/game/properties/windowWidth"/>", "<xsl:value-of select="/game/properties/windowHeight"/>"</xsl:if>}
    </xsl:template>

    <xsl:template name="instructionMethods">
        <xsl:param name="forExtension"/>
        <xsl:choose>
            <xsl:when test="contains($forExtension, 'found')">
                @Override
                public boolean processExtensionParams(final Object[] objects, final int[] ints, final long[] longs, final float[] floats) {
                    try {
                        final GDInstruction instruction = new GDInstruction(GDSceneGlobals.current(), this.gameGlobals,
                            this.gameGlobals.channelSoundArray, <xsl:call-template name="instructionParameters"/>);
                        return instruction.executeExtension(new String[] {""
                            <xsl:for-each select="ancestor::eventsFunctions[1]/parameters">
                                , "<xsl:value-of select="name"/>"
                            </xsl:for-each>}, objects, ints, longs, floats);
                    } catch (final Exception problem) {
                        throw new IllegalStateException(problem);
                    }
                }
            </xsl:when>
            <xsl:otherwise>
                <xsl:variable name="objectName"><xsl:choose>
                    <xsl:when test="type/value='CreateByName' or starts-with(type/value,'LinkTools::CanReach')"><xsl:value-of select="parameters[2]"/></xsl:when>
                    <xsl:when test="type/value='RenderToSprite::RenderScene' or type/value = 'Raycaster3D::RaycastFromCameraCenter' or type/value='LinkedObjects::PickObjectsLinkedTo' or type/value='PickRandomInstance' or type/value='AjoutHasard'"><xsl:value-of select="parameters[2]"/></xsl:when>
                    <xsl:otherwise><xsl:value-of select="parameters[1]"/></xsl:otherwise>
                </xsl:choose></xsl:variable>
                <xsl:variable name="scopeLayout" select="ancestor::layouts[1] | /game/layouts[name=current()/ancestor::externalEvents[1]/associatedLayout]"/>
                <!-- Match the picked-group coordinates used by GDCreateActionProcess.processCreate. -->
                <xsl:variable name="createdPair" select="preceding-sibling::actions[type/value='Create' and current()/type/value='LinkedObjects::LinkObjects'
                        and current()/ancestor::externalEvents and parameters[2]=current()/parameters[2]
                        and starts-with(parameters[3],concat(current()/parameters[3],'.X()'))
                        and starts-with(parameters[4],concat(current()/parameters[3],'.Y()'))][1]"/>
                <xsl:variable name="createdChild" select="$scopeLayout/objects[name=$createdPair/parameters[2]][1]"/>
                <xsl:variable name="createdOwner" select="$scopeLayout/objectsGroups[$createdPair and name=current()/parameters[3]][1]"/>
                <xsl:variable name="textGroup" select="$scopeLayout/objectsGroups[current()/type/value='TextObject::Scale' and current()/ancestor::externalEvents and name=current()/parameters[1]]"/>
                <xsl:variable name="createdText" select="$scopeLayout/objects[type='TextObject::Text' and name=$textGroup/objects/name
                        and name=current()/preceding-sibling::actions[type/value='Create']/parameters[2]]"/>
                <xsl:variable name="gridPointer" select="type/value='CollisionPoint' and $scopeLayout/objects/behaviors/type='LinkTools::LinkPathFinding'
                        and (contains(parameters[2],'MouseX(') or contains(parameters[2],'CursorX('))"/>
                <xsl:variable name="gridLoop" select="ancestor::events[type='BuiltinCommonInstructions::ForEach'][1]/object"/>
                <xsl:variable name="gridOwner" select="($scopeLayout/objectsGroups[name=$gridLoop] | $scopeLayout/objects[name=$gridLoop])[1]"/>
                <xsl:variable name="terrainSourceName" select="parameters[2][../type/value='ExtendedVariables::A_CopyAllObjectVariables']"/>
                <xsl:variable name="terrainSource" select="($scopeLayout/objectsGroups[name=$terrainSourceName] | $scopeLayout/objects[name=$terrainSourceName])[1]"/>
                <xsl:variable name="terrainTarget" select="$scopeLayout/objects[name=current()/parameters[3] and $terrainSource][1]"/>
                <xsl:variable name="linkPoint" select="../conditions[type/value='CollisionPoint' and ancestor::externalEvents and ../actions[type/value='LinkedObjects::LinkObjects']][1]"/>
                <xsl:variable name="linkSourceName" select="parameters[2][../type/value='LinkTools::LinkHexagonalNeighbors'] |
                    ../actions[type/value='LinkedObjects::LinkObjects' and $linkPoint]/parameters[(position()=2 or position()=3) and .!=$linkPoint/parameters[1]]"/>
                <xsl:variable name="externalLinkSource" select="$scopeLayout/objects[name=$linkSourceName and ancestor::layouts//events[type='BuiltinCommonInstructions::Link' and target=current()/ancestor::externalEvents[1]/name and (ancestor::events[object=$linkSourceName] or ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=$linkSourceName])]][1]"/>
                <xsl:variable name="object" select="($scopeLayout/objects[name=$objectName] | $scopeLayout/objectsGroups[name=$objectName] | /game/objects[name=$objectName] | /game/objectsGroups[name=$objectName])[1]"/>
                private final GDInstruction instruction = new GDInstruction(this.globals, this.gameGlobals,
                    this.gameGlobals.channelSoundArray, <xsl:call-template name="instructionParameters"/>)
                    <xsl:variable name="conditionType" select="type/value"/>
                    <xsl:if test="self::conditions and $conditionType='StringObjectVariable' and $objectName=$scopeLayout/objectsGroups/name and ../conditions/subInstructions/type/value='KeyFromTextPressed'">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="self::actions and ($conditionType='SetY' or $conditionType='SetX') and ../conditions/subInstructions/type/value='KeyFromTextPressed'">
                        <xsl:for-each select="../conditions[type/value='StringObjectVariable' and parameters[1]=$scopeLayout/objectsGroups/name and contains(current()/parameters[3],concat(parameters[1],'.'))]">
                            .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::conditions and $conditionType='Sticker::IsStuck' and ../actions[type/value='Sticker::Sticker::Unstick']">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="self::actions and ($conditionType='Sticker::Sticker::Unstick' or $conditionType='ActivateBehavior') and ../actions[type/value='Sticker::Sticker::Unstick']">
                        <xsl:for-each select="../conditions[type/value='Sticker::IsStuck' and parameters[2]=$objectName]">
                            .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$scopeLayout/objects/behaviors/type='LinkTools::LinkPathFinding'">
                        <xsl:if test="$conditionType='Delete' and parameters[1]=$scopeLayout//actions[type/value='LinkTools::LinkPathFinding::MoveTo']/parameters[4]">
                            .withUnlinkOnDelete()
                            <xsl:for-each select="../conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=$objectName]">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:if test="$conditionType='CollisionPoint'">
                            .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                            <xsl:for-each select="($scopeLayout/objects[not($gridPointer) and name=$object/objects/name]/animations/directions/sprites/originPoint)[1]">
                                .withCollisionOrigin(<xsl:value-of select="sum(x)"/>,<xsl:value-of select="sum(y)"/>)
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:if test="$conditionType='LinkedObjects::PickObjectsLinkedTo' and self::conditions">
                            .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                        </xsl:if>
                        <xsl:if test="$conditionType='LinkedObjects::LinkObjects' and preceding-sibling::actions[type/value='Create' and parameters[2]=current()/parameters[2]]">
                            .withNewestInstance()
                        </xsl:if>
                        <xsl:if test="$conditionType='LinkedObjects::LinkObjects' or $conditionType='LinkedObjects::PickObjectsLinkedTo' or
                                      $conditionType='LinkTools::LinkPathFinding::MoveTo' or $conditionType='LinkTools::CanReachWithMaxWeight'">
                            <xsl:for-each select="(preceding-sibling::conditions | ../conditions[current()/self::actions] | ../ancestor::events/conditions)[
                                (type/value='CollisionPoint' and not($conditionType='LinkTools::LinkPathFinding::MoveTo' and parameters[1]=current()/parameters[3]))
                                or (type/value='LinkedObjects::PickObjectsLinkedTo' and $conditionType='LinkTools::LinkPathFinding::MoveTo')]">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                            </xsl:for-each>
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="self::actions and $conditionType='TextObject::String' and parameters[2]='='">
                        <xsl:for-each select="preceding-sibling::actions[1][type/value='FileSystem::MakeDirectory' or type/value='FileSystem.MakeDirectory']/parameters[2][string-length(.) &gt; 0]">
                            .afterDirectoryCreation("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>")
                        </xsl:for-each>
                    </xsl:if>
                    <!-- A nearest-object query uses the instruction evaluator, not legacy Distance pair slots. -->
                    <xsl:variable name="nearestDistance" select="../conditions[type/value='Distance' and parameters[1]=ancestor::events/conditions[type/value='PickNearest']/parameters[1] and parameters[2]=../conditions[type/value='CompareObjectTimer']/parameters[1] and parameters[2]=../actions[type/value='SetBooleanObjectVariable']/parameters[1]][1]"/>
                    <xsl:variable name="distanceTimer" select="../conditions[type/value='CompareObjectTimer' and parameters[1]=$nearestDistance/parameters[2]][1]"/>
                    <xsl:variable name="distanceAction" select="$nearestDistance and self::actions and parameters[1]=$nearestDistance/parameters[2] and (type/value='SetBooleanObjectVariable' or type/value='ResetObjectTimer')"/>
                    <xsl:choose>
                        <xsl:when test="$nearestDistance and generate-id()=generate-id($nearestDistance)">
                            .withDistanceTargets(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>)
                        </xsl:when>
                        <xsl:when test="$distanceTimer and generate-id()=generate-id($distanceTimer)">
                            .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[]{<xsl:value-of select="number(substring(generate-id($nearestDistance),2)-65536)"/>})
                        </xsl:when>
                        <xsl:when test="$distanceAction">
                            .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($nearestDistance),2)-65536)"/>,<xsl:value-of select="number(substring(generate-id($distanceTimer),2)-65536)"/>})
                        </xsl:when>
                    </xsl:choose>
                    <xsl:if test="starts-with($conditionType, 'Absorbus::')">
                        <xsl:variable name="sourceName" select="parameters[2]"/>
                        <xsl:variable name="targetName" select="parameters[3][$conditionType='Absorbus::PlaceImage' or $conditionType='Absorbus::RemoveWithImage'] | parameters[4][$conditionType='Absorbus::Absorb' or $conditionType='Absorbus::AreGoingNearer']"/>
                        <xsl:variable name="source" select="($scopeLayout/objects[name=$sourceName] | $scopeLayout/objectsGroups[name=$sourceName])[1]"/>
                        <xsl:variable name="target" select="($scopeLayout/objects[name=$targetName] | $scopeLayout/objectsGroups[name=$targetName])[1]"/>
                        <xsl:if test="$source and $target">
                            .withAbsorptionSlots(<xsl:value-of select="count($source/preceding::objects) + count($source/preceding::objectsGroups)"/>,
                                    <xsl:value-of select="count($target/preceding::objects) + count($target/preceding::objectsGroups)"/>)
                        </xsl:if>
                        <xsl:for-each select="../conditions[type/value='ResizableCapability::ResizableBehavior::Width']">
                            .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$conditionType='ResizableCapability::ResizableBehavior::Width' and ../actions[starts-with(type/value,'Absorbus::')]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="($conditionType='RenderToSprite::RenderObject' and preceding-sibling::actions[type/value='Create' and parameters[2]=current()/parameters[3]]) or
                            ($conditionType='SetZOrder' and preceding-sibling::actions[type/value='RenderToSprite::RenderObject' and parameters[3]=$objectName] and preceding-sibling::actions[type/value='Create' and parameters[2]=$objectName])">
                        .withNewestInstance()
                    </xsl:if>
                    <xsl:if test="self::actions and $conditionType='PrimitiveDrawing::FillColor' and $object/behaviors[type='MarchingSquares::MarchingSquaresBehavior'] and ../../actions[type/value='Create' and parameters[2]=$objectName]">
                        .withNewestInstance()
                    </xsl:if>
                    <xsl:if test="self::actions and preceding-sibling::actions[type/value='Create' and parameters[2]=$objectName]">
                        <xsl:for-each select="$object/behaviors[type='MarchingSquares::MarchingSquaresBehavior']">
                            .withCreatedMarchingField(<xsl:choose><xsl:when test="CellWidth &gt; 0"><xsl:value-of select="round(CellWidth)"/></xsl:when><xsl:otherwise>20</xsl:otherwise></xsl:choose>,
                                    <xsl:choose><xsl:when test="CellHeight &gt; 0"><xsl:value-of select="round(CellHeight)"/></xsl:when><xsl:otherwise>20</xsl:otherwise></xsl:choose>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="../actions[type/value='PlayingCard::PlayingCard::SetCardId']">
                        <xsl:if test="self::actions and preceding-sibling::actions[type/value='Create' and parameters[2]=$objectName]">
                            .withNewestInstance()
                        </xsl:if>
                        <xsl:if test="self::conditions and type/value='NumberObjectVariable' and contains(parameters[4],'PlayingCard::')">
                            .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                        </xsl:if>
                        <xsl:if test="type/value='ObjectStack::ObjectStack::AddOnTop' and preceding-sibling::actions[type/value='Create' and parameters[2]=current()/parameters[3]]">
                            .withNewestStackMember()
                            <xsl:for-each select="../conditions[type/value='NumberObjectVariable' and parameters[1]=$objectName and contains(parameters[4],'PlayingCard::')]">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                            </xsl:for-each>
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="self::conditions and type/value='ObjectVariableAsBoolean' and ../events//actions[starts-with(type/value,'Recolorizer::') and parameters[1]=$objectName]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="self::actions and starts-with(type/value,'Recolorizer::')">
                        <xsl:for-each select="../ancestor::events/conditions[type/value='ObjectVariableAsBoolean' and parameters[1]=$objectName]">
                            .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                        </xsl:for-each>
                        <xsl:if test="contains(type/value,'::Recolorize')">
                            .withRecolorFrames(new String[][] {
                                <xsl:for-each select="$object/animations">
                                    {<xsl:for-each select="directions[1]/sprites/image">"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>",</xsl:for-each>},
                                </xsl:for-each>
                                <xsl:for-each select="$object/texture">
                                    {"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>"},
                                </xsl:for-each>
                            })
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="$linkPoint and type/value='CollisionPoint'">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, new int[0])
                    </xsl:if>
                    <xsl:if test="$linkPoint and type/value='LinkedObjects::LinkObjects'">
                        .withInstanceFilters(-1, new int[]{<xsl:value-of select="number(substring(generate-id($linkPoint),2)-65536)"/>})
                    </xsl:if>
                    <xsl:if test="type/value='LinkTools::LinkHexagonalNeighbors' or type/value='MinesweeperFunctions::CalculateGridNeighbors'">
                        <xsl:for-each select="($scopeLayout/objects[name=current()/parameters[3] and type='Sprite']/animations/directions/sprites/originPoint[x and y])[1]">
                            .withCollisionOrigin(<xsl:value-of select="x"/>,<xsl:value-of select="y"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <!-- Preserve both the input selection and the transitive result in nested events. -->
                    <xsl:if test="self::conditions and type/value='AnimatableCapability::AnimatableBehavior::Name' and (following-sibling::conditions | ../events//conditions)[type/value='LinkTools::CanReach' and parameters[2]=$objectName]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="self::conditions and starts-with(type/value,'LinkTools::CanReach')">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[]{
                            <xsl:for-each select="(preceding-sibling::conditions | ../ancestor::events/conditions)[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=$objectName]">
                                <xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                            </xsl:for-each>
                        })
                    </xsl:if>
                    <xsl:for-each select="(preceding-sibling::conditions | ../conditions[current()/self::actions] | ../ancestor::events/conditions)[starts-with(type/value,'LinkTools::CanReach') and (parameters[2]=$objectName or parameters[2]=$scopeLayout/objectsGroups[objects/name=$objectName]/name or parameters[2]=current()/parameters[3])]">
                        .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                    </xsl:for-each>
                    <xsl:if test="$conditionType='AddForceAL' and parameters[4]='1' and ../actions[type/value='PickAllInstances']/parameters[2]=parameters[1]">
                        .withAccumulatedForce()
                    </xsl:if>
                    <!-- A group can contain many characters. Keep the member whose state and contact matched. -->
                    <xsl:variable name="dialogueTarget" select="substring-before(../actions[type/value='DialogueTree::StartDialogueFromBranch']/parameters[1],'.VariableString(')"/>
                    <xsl:if test="string-length($dialogueTarget) &gt; 0">
                        <xsl:variable name="dialogueContact" select="../conditions[type/value='CollisionNP' and parameters[2]=$dialogueTarget][1]"/>
                        <xsl:choose>
                            <xsl:when test="$conditionType='VarObjetTxt' and parameters[1]=$dialogueTarget and $dialogueContact">
                                .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                            </xsl:when>
                            <xsl:when test="$conditionType='CollisionNP' and parameters[2]=$dialogueTarget">
                                .withCollisionTargets(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,this.gameGlobals.tempGameLayerArray)
                                .withCollisionActionContext(this.gameGlobals.tempGameLayerArray,<xsl:value-of select="count(//objectsGroups)+count(//objects)"/>)
                                .withInstanceFilters(-1,new int[]{<xsl:for-each select="preceding-sibling::conditions[type/value='VarObjetTxt' and parameters[1]=$dialogueTarget]"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,</xsl:for-each>})
                            </xsl:when>
                            <xsl:when test="$conditionType='DialogueTree::StartDialogueFromBranch' and $dialogueContact">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($dialogueContact),2)-65536)"/>})
                            </xsl:when>
                        </xsl:choose>
                    </xsl:if>
            <!-- A contact picks both participants, including the specific member of an object group. -->
            <xsl:variable name="contactPicks" select="(preceding-sibling::conditions | ../conditions[current()/self::actions] | ancestor::events[position() &gt; 1]/conditions)[(type/value='Physics2::Collision' or type/value='Physics2::CollisionStarted') and (parameters[1]=$objectName or parameters[3]=$objectName)]"/>
            <xsl:choose>
                <xsl:when test="self::conditions and ($conditionType='Physics2::Collision' or $conditionType='Physics2::CollisionStarted')">
                    .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                </xsl:when>
                <xsl:when test="$contactPicks">
                    .withInstanceFilters(-1,new int[]{<xsl:for-each select="$contactPicks"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,</xsl:for-each>})
                </xsl:when>
            </xsl:choose>
                    <xsl:if test="$conditionType='SpriteMasking::Mask'">
                        <xsl:variable name="frame" select="$scopeLayout/objects[name=current()/parameters[3]]/animations/directions/sprites"/>
                        .withMaskAnchor(<xsl:value-of select="sum($frame/originPoint/x)"/> / (double)<xsl:value-of select="$frame/customCollisionMask/array[2]/x"/>,
                                <xsl:value-of select="sum($frame/originPoint/y)"/> / (double)<xsl:value-of select="$frame/customCollisionMask/array[3]/y"/>)
                    </xsl:if>
                <!-- Retain the live instances selected before contact, even if a child action
                     changes their animation before the nested ForEach runs. -->
                <xsl:variable name="animationContact" select="../../conditions[type/value='CollisionNP' and parameters[2]=$objectName]"/>
                <xsl:variable name="animationGuard" select="../../../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=$objectName]"/>
                <xsl:variable name="contactAnimation" select="$conditionType='AnimatableCapability::AnimatableBehavior::SetIndex' and $animationContact and $animationGuard and ../events[type='BuiltinCommonInstructions::ForEach' and object=$objectName]"/>
                <xsl:variable name="fadeGuard" select="../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=$objectName]"/>
                <xsl:variable name="fadePlaying" select="../conditions[type/value='Tween::IsPlaying' and parameters[1]=$objectName]"/>
                <xsl:choose>
                    <xsl:when test="$conditionType='AnimatableCapability::AnimatableBehavior::Name' and ../events[conditions[type/value='CollisionNP' and parameters[2]=$objectName] and events/events[type='BuiltinCommonInstructions::ForEach' and object=$objectName]]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:when>
                    <xsl:when test="$conditionType='CollisionNP' and ../../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=current()/parameters[2]] and ../events/events[type='BuiltinCommonInstructions::ForEach' and object=current()/parameters[2]]">
                        <xsl:variable name="guard" select="../../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=current()/parameters[2]]"/>
                        .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($guard),2)-65536)"/>})
                        .withCollisionActionContext(this.gameGlobals.tempGameLayerArray,<xsl:value-of select="count(//objectsGroups)+count(//objects)"/>)
                        .withCollisionTargets(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,this.gameGlobals.tempGameLayerArray)
                    </xsl:when>
                    <xsl:when test="$contactAnimation">
                        .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($animationGuard),2)-65536)"/>,<xsl:value-of select="number(substring(generate-id($animationContact),2)-65536)"/>})
                    </xsl:when>
                    <xsl:when test="$fadeGuard and $fadePlaying and ../actions[type/value='Tween::AddObjectOpacityTween' and parameters[1]=$objectName]">
                        <xsl:choose>
                            <xsl:when test="$conditionType='AnimatableCapability::AnimatableBehavior::Name'">
                                .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                            </xsl:when>
                            <xsl:when test="$conditionType='Tween::IsPlaying'">
                                .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[]{<xsl:value-of select="number(substring(generate-id($fadeGuard),2)-65536)"/>})
                            </xsl:when>
                            <xsl:when test="$conditionType='Tween::AddObjectOpacityTween'">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($fadeGuard),2)-65536)"/>,<xsl:value-of select="number(substring(generate-id($fadePlaying),2)-65536)"/>})
                            </xsl:when>
                        </xsl:choose>
                    </xsl:when>
                </xsl:choose>
                    <xsl:if test="$conditionType='SaveState::CreateGameSaveStateInStorage' or $conditionType='SaveState::RestoreGameSaveStateFromStorage'">
                        <xsl:for-each select="($scopeLayout/variables | /game/variables)[type='number' or type='string' or type='boolean']">
                            .withSavedVariable("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",<xsl:value-of select="boolean(parent::game)"/>)
                        </xsl:for-each>
                        <xsl:for-each select="$scopeLayout/objects[type='Sprite' and animations]">
                            <xsl:variable name="config" select="behaviors[type='SaveState::SaveConfiguration']"/>
                            .withSavedSprite("<xsl:value-of select="name"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.resources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList, this.imageResources.<xsl:value-of select="name"/>Width(0),
                                this.imageResources.<xsl:value-of select="name"/>Height(0), this.scale), <xsl:value-of select="not($config/defaultProfilePersistence='DoNotSave')"/>,
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$config/persistedInProfiles"/></xsl:call-template>")
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and starts-with($conditionType,'SettingsDialog::SettingsDialog::Add') and ancestor::layouts[1]/objects[gdDialog]">
                        .withSettingsClient(this.abeClientInformation)
                    </xsl:if>
                    <xsl:variable name="floorEvent" select="ancestor::events[conditions[type/value='PlatformBehavior::IsOnFloor'] and conditions[type/value='CollisionNP'] and conditions[type/value='VarObjet' and parameters[1]=../conditions[type/value='CollisionNP']/parameters[2]]][1]"/>
                    <xsl:if test="$floorEvent">
                        <xsl:variable name="floorCollision" select="$floorEvent/conditions[type/value='CollisionNP'][1]"/>
                        <xsl:variable name="floorFilter" select="$floorEvent/conditions[type/value='VarObjet' and parameters[1]=$floorCollision/parameters[2]][1]"/>
                        <xsl:choose>
                            <xsl:when test="generate-id()=generate-id($floorFilter)">
                                .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                            </xsl:when>
                            <xsl:when test="generate-id()=generate-id($floorCollision)">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($floorFilter),2)-65536)"/>})
                                .withCollisionActionContext(this.gameGlobals.tempGameLayerArray,<xsl:value-of select="count(//objectsGroups)+count(//objects)"/>)
                                .withCollisionTargets(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,this.gameGlobals.tempGameLayerArray)
                            </xsl:when>
                            <xsl:when test="$conditionType='ModVarObjet' or $conditionType='ModVarScene' or $conditionType='VarObjet'">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($floorFilter),2)-65536)"/>,<xsl:value-of select="number(substring(generate-id($floorCollision),2)-65536)"/>})
                            </xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:if test="($conditionType='CenterCameraOnObject' or $conditionType='DragCameraWithPointer::DragCameraWithPointer') and
                            ($scopeLayout/objects[gdWorldMap='true'] or
                             ($conditionType='CenterCameraOnObject' and $scopeLayout/objects[name=current()/parameters[2] and behaviors/type='MagneticEffect::MagneticEffect']) or
                             ($conditionType='CenterCameraOnObject' and $scopeLayout/objects[bakedTileMap='true' and platformRectangles] and
                              $scopeLayout/objects[name=current()/parameters[2] and behaviors[type='PlatformBehavior::PlatformerObjectBehavior']]))">.withRoomView()</xsl:if>
                    <xsl:if test="($conditionType='SetCameraCenterX' or $conditionType='SetCameraCenterY') and ancestor::events/conditions[type/value='CollisionNP'] and contains(parameters[3],'clamp(')">
                        .withRoomView()
                    </xsl:if>
                    <xsl:if test="$conditionType='TopDownMovementBehavior::Deceleration' or $conditionType='TopDownMovementBehavior::MaxSpeed'">
                        <xsl:variable name="behaviorName" select="parameters[2]"/>
                        <xsl:variable name="behavior" select="$scopeLayout/objects[name=$objectName]/behaviors[name=$behaviorName][1]"/>
                        .withMotionSetting(<xsl:choose>
                            <xsl:when test="$conditionType='TopDownMovementBehavior::MaxSpeed'"><xsl:value-of select="sum($behavior/maxSpeed)"/></xsl:when>
                            <xsl:when test="$behavior/deceleration"><xsl:value-of select="$behavior/deceleration"/></xsl:when>
                            <xsl:otherwise>800</xsl:otherwise>
                        </xsl:choose>)
                    </xsl:if>
                    <xsl:if test="$conditionType='RTSUnitSelection::RTSUnitSelection'">
                        <xsl:variable name="painter" select="parameters[3]"/>
                        <xsl:for-each select="$scopeLayout/objects[name=$painter]">
                            .withSelectionBox(new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.resources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList, 1,1,this.scale),
                                <xsl:value-of select="sum(outlineColor/r)*65536+sum(outlineColor/g)*256+sum(outlineColor/b)"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$scopeLayout/objects[gdChoices]">
                        <xsl:variable name="flag" select="ancestor::events/conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[1]][1]"/>
                        <xsl:choose>
                            <xsl:when test="$conditionType='BooleanObjectVariable'">
                                .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[]{<xsl:for-each select="preceding-sibling::conditions[type/value='CollisionNP' and parameters[2]=current()/parameters[1]]"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,</xsl:for-each>})
                            </xsl:when>
                            <xsl:when test="$conditionType='CollisionNP' and ../conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[2]]">
                                .withCollisionTargets(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,this.gameGlobals.tempGameLayerArray)
                            </xsl:when>
                            <xsl:when test="$flag and ($conditionType='Delete' or $conditionType='SetBooleanObjectVariable')">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($flag),2)-65536)"/>})
                            </xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:if test="$conditionType='SetBooleanObjectVariable' and ../conditions[type/value='IsCursorOnObject' and parameters[1]=current()/parameters[1]] and ../../actions[type/value='PathfindingBehavior::SetDestination']">
                        .withPointerSelection("<xsl:value-of select="parameters[1]"/>")
                    </xsl:if>
                    <xsl:variable name="choiceLabel" select="(self::conditions[starts-with(type/value,'TwoChoicesDialogBoxes::')]/parameters[1] | subInstructions[starts-with(type/value,'TwoChoicesDialogBoxes::')]/parameters[1])[1]"/>
                    <xsl:variable name="anyChoice" select="$conditionType='BuiltinCommonInstructions::Or'"/>
                    <xsl:for-each select="$scopeLayout/objects[name=$choiceLabel]/gdChoices">
                        .withChoices("<xsl:value-of select="$choiceLabel"/>",new int[]{<xsl:value-of select="width"/>,<xsl:value-of select="height"/>,
                            <xsl:for-each select="YesButton[$anyChoice or contains($conditionType,'IsYesClicked')] | NoButton[$anyChoice or contains($conditionType,'IsNoClicked')]">
                                <xsl:value-of select="x"/>,<xsl:value-of select="y"/>,<xsl:value-of select="w"/>,<xsl:value-of select="h"/>,
                            </xsl:for-each>
                        })
                    </xsl:for-each>
                    <xsl:if test="$conditionType='ObjectSlicer::SliceObjectIntoPieces'">
                        <xsl:variable name="originalName" select="parameters[2]"/>
                        <xsl:variable name="fragmentName" select="parameters[3]"/>
                        <xsl:for-each select="$scopeLayout/objects[name=$originalName or name=$scopeLayout/objectsGroups[name=$originalName]/objects/name]">
                            .withSliceSource("<xsl:value-of select="name"/>","<xsl:value-of select="animations[1]/directions[1]/sprites[1]/image"/>")
                        </xsl:for-each>
                        <xsl:if test="../conditions[type/value='SourisSurObjet' and parameters[1]=$originalName]">.withPointerSource()</xsl:if>
                        <xsl:for-each select="$scopeLayout/objects[name=$fragmentName]">
                            .withNamedObject("<xsl:value-of select="name"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.resources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList, this.imageResources.<xsl:value-of select="name"/>Width(0),
                                this.imageResources.<xsl:value-of select="name"/>Height(0), this.scale))
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$conditionType='CreateByName'">
                        <xsl:variable name="memberGroup" select="parameters[2]"/>
                        <xsl:for-each select="/game/objects[name=/game/objectsGroups[name=$memberGroup]/objects/name]">
                            .withNamedObject("<xsl:value-of select="name"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdGlobalsObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.globalResources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.gameGlobals.<xsl:value-of select="name"/>GDGameLayerList, this.globalImageResources.<xsl:value-of select="name"/>Width(0),
                                this.globalImageResources.<xsl:value-of select="name"/>Height(0), this.scale))
                        </xsl:for-each>
                        <xsl:for-each select="$scopeLayout/objects[name=$scopeLayout/objectsGroups[name=$memberGroup]/objects/name]">
                            .withNamedObject("<xsl:value-of select="name"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.resources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList, this.imageResources.<xsl:value-of select="name"/>Width(0),
                                this.imageResources.<xsl:value-of select="name"/>Height(0), this.scale))
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$conditionType='ButtonStates::ButtonFSM::IsClicked' and not(type/inverted='true') and
                            ../events/conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[1]]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, new int[0])
                    </xsl:if>
                    <xsl:if test="ancestor::events/conditions[type/value='ButtonStates::ButtonFSM::IsClicked']">
                        <xsl:if test="$conditionType='BooleanObjectVariable' or $conditionType='SetBooleanObjectVariable' or $conditionType='ActivateBehavior'">
                            <xsl:for-each select="../../conditions[type/value='ButtonStates::ButtonFSM::IsClicked' and not(type/inverted='true')
                                    and parameters[1]=current()/parameters[1] and ../events/conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[1]]]">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:if test="parameters[contains(.,'MinesweeperFunctions::') and contains(.,'NeighborCount(')]">
                            .withPointerSource()
                        </xsl:if>
                        <xsl:if test="($conditionType='EffectCapability::EffectBehavior::IsEffectEnabled' or $conditionType='EffectCapability::EffectBehavior::EnableEffect') and ancestor::events/conditions[type/value='ButtonStates::ButtonFSM::IsClicked']/parameters[1]=parameters[1] and not(../conditions[type/value='PickAllInstances'])">
                            .withPointerSelection("<xsl:value-of select="parameters[1]"/>")
                        </xsl:if>
                        <xsl:if test="$conditionType='AnimatableCapability::AnimatableBehavior::SetName' and contains(parameters[4],'.Animation::')">
                            .withPointerSource()
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="$conditionType='CenterCameraOnObject' and ancestor::layouts//actions[type/value='RoomBasedCameraMovement::MoveCameraToActiveRoom']">.withRoomView()</xsl:if>
                    <xsl:if test="($conditionType='SetCameraCenterX' or $conditionType='SetCameraCenterY') and
                        (ancestor::externalEvents//actions/parameters[contains(.,'FindCenterOfObjects::')] or
                         (ancestor::externalEvents | ancestor::layouts)//actions[type/value='Tween::TweenCameraPosition' and parameters[5]=current()/parameters[4]])">.withRoomView()</xsl:if>
                    <xsl:if test="$conditionType='DungeonGenerator::GenerateDungeonRooms' or $conditionType='DungeonGenerator::GenerateDungeonCave'">
                        <xsl:variable name="dungeonObjects" select="parameters[position()=5 or position()=6 or (position()=7 and $conditionType='DungeonGenerator::GenerateDungeonRooms') or (position()=13 and $conditionType='DungeonGenerator::GenerateDungeonCave') or position()=21]"/>
                        <xsl:for-each select="/game/objects[name=$dungeonObjects and type='Sprite']">
                            .withDungeonObject("<xsl:value-of select="name"/>", "<xsl:value-of select="animations[1]/directions[1]/sprites[1]/image"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdGlobalsObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.globalResources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.gameGlobals.<xsl:value-of select="name"/>GDGameLayerList, 1, 1, this.scale))
                        </xsl:for-each>
                        <xsl:for-each select="$scopeLayout/objects[name=$dungeonObjects and type='Sprite']">
                            .withDungeonObject("<xsl:value-of select="name"/>", "<xsl:value-of select="animations[1]/directions[1]/sprites[1]/image"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.resources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList, 1, 1, this.scale))
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$conditionType='Player::PlayerBehavior::Id' and ../actions[type/value='Delete' and parameters[1]=current()/parameters[1]]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>, new int[0])
                    </xsl:if>
                    <xsl:if test="$conditionType='Delete' and ../conditions[type/value='Player::PlayerBehavior::Id' and parameters[1]=current()/parameters[1]]">
                        .withInstanceFilters(-1, new int[]{<xsl:value-of select="number(substring(generate-id(../conditions[type/value='Player::PlayerBehavior::Id'][1]),2)-65536)"/>})
                    </xsl:if>
                    <xsl:if test="$conditionType='GamepadTester::GamepadTester::PlayerId'">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="$conditionType='OpacityCapability::OpacityBehavior::SetValue'">
                        <xsl:variable name="testerPick" select="ancestor::events/conditions[type/value='GamepadTester::GamepadTester::PlayerId' and parameters[1]=current()/parameters[1]]"/>
                        <xsl:if test="$testerPick">.withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($testerPick[last()]),2)-65536)"/>})</xsl:if>
                    </xsl:if>
                    <xsl:if test="$conditionType='GamepadTester::GamepadTester::SetPlayerId' and not(ancestor::eventsFunctionsExtensions)">
                        <xsl:variable name="testerExtension" select="/game/eventsFunctionsExtensions[name='GamepadTester']"/>
                        <xsl:variable name="tester" select="$testerExtension/eventsBasedObjects[name='GamepadTester']"/>
                        .withGamepadTester(new String[][]{
                        <xsl:for-each select="$tester/instances">
                            <xsl:variable name="widget" select="$tester/objects[name=current()/name]"/>
                            <xsl:variable name="variant" select="$testerExtension/eventsBasedObjects[name=substring-after($widget/type,'::')]/variants[name=$widget/variant]"/>
                            <xsl:for-each select="$widget/animations">
                                {"<xsl:value-of select="../name"/>","<xsl:value-of select="name"/>","<xsl:value-of select="directions[1]/sprites[1]/image"/>","<xsl:value-of select="$tester/instances[name=current()/../name]/x"/>","<xsl:value-of select="$tester/instances[name=current()/../name]/y"/>"},
                            </xsl:for-each>
                            <xsl:for-each select="$variant/objects[name='Background' or name='Cursor' or name='Bar']/animations[1]">
                                {"<xsl:value-of select="$widget/name"/>","<xsl:value-of select="../name"/>","<xsl:value-of select="directions[1]/sprites[1]/image"/>","<xsl:value-of select="$tester/instances[name=$widget/name]/x"/>","<xsl:value-of select="$tester/instances[name=$widget/name]/y"/>"},
                            </xsl:for-each>
                        </xsl:for-each>
                        }, <xsl:value-of select="sum($tester/areaMaxX)"/>, <xsl:value-of select="sum($tester/areaMaxY)"/>,
                            <xsl:value-of select="sum(/game/properties/windowWidth)"/>, <xsl:value-of select="sum(/game/properties/windowHeight)"/>)
                    </xsl:if>
                    <xsl:if test="$conditionType='Player::PlayerBehavior::PutBomb'">
                        <xsl:for-each select="$scopeLayout/objects[name=current()/parameters[3] and type='Sprite']">
                            .withNamedObject("<xsl:value-of select="name"/>", new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="name"/>",
                                this.gdObjectsFactory.<xsl:value-of select="name"/>GDObjectFactory, this.resources.<xsl:value-of select="name"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList, this.imageResources.<xsl:value-of select="name"/>Width(0),
                                this.imageResources.<xsl:value-of select="name"/>Height(0), this.scale))
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="$conditionType='CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject'">
                        <xsl:variable name="copyTarget" select="parameters[2]"/>
                        .withNamedObject("<xsl:value-of select="$copyTarget"/>",new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="$copyTarget"/>",
                            this.gdObjectsFactory.<xsl:value-of select="$copyTarget"/>GDObjectFactory, this.resources.<xsl:value-of select="$copyTarget"/>GDGameLayerFactory,
                            this.globals.<xsl:value-of select="$copyTarget"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$copyTarget"/>Width(0),
                            this.imageResources.<xsl:value-of select="$copyTarget"/>Height(0), this.scale))
                    </xsl:if>
                    <xsl:if test="$conditionType='RectangularFloodFill::RectangularFloodFill'">
                        <xsl:variable name="tileName" select="parameters[3]"/>
                        .withFloodTiles(new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="$tileName"/>",
                            this.gdObjectsFactory.<xsl:value-of select="$tileName"/>GDObjectFactory, this.resources.<xsl:value-of select="$tileName"/>GDGameLayerFactory,
                            this.globals.<xsl:value-of select="$tileName"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$tileName"/>Width(0),
                            this.imageResources.<xsl:value-of select="$tileName"/>Height(0), this.scale))
                    </xsl:if>
                    <xsl:if test="count(../conditions)=1 and ../conditions[type/value='CollisionNP' and parameters[5] and parameters[1]=current()/parameters[1]] and ../actions[type/value='Delete' and parameters[1]=current()/parameters[1]]">
                        <xsl:if test="self::conditions and ../actions[type/value='Create']">
                            .withCollisionActionContext(this.gameGlobals.tempGameLayerArray,<xsl:value-of select="count(//objectsGroups)+count(//objects)"/>)
                        </xsl:if>
                        <xsl:choose>
                            <xsl:when test="self::conditions">.withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])</xsl:when>
                            <xsl:when test="$conditionType='Delete'">.withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(../conditions[1]),2)-65536)"/>})</xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:if test="ancestor::externalEvents and count(../conditions)=1 and ../conditions[type/value='AnimationEnded' and parameters[1]=current()/parameters[1]] and ../actions[type/value='Delete' and parameters[1]=current()/parameters[1]]">
                        <xsl:choose>
                            <xsl:when test="self::conditions">.withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])</xsl:when>
                            <xsl:when test="type/value='Delete'">.withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(../conditions[1]),2)-65536)"/>})</xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:variable name="depthSelection" select="../conditions[type/value='ZOrder' and parameters[1]=current()/parameters[1]]"/>
                    <xsl:variable name="emitterSelection" select="../conditions[type/value='VarObjet' and parameters[1]=current()/parameters[1] and parameters[1]=ancestor::layouts[1]/objects[type='ParticleSystem::ParticleEmitter']/name]"/>
                    <xsl:if test="($depthSelection or $emitterSelection) and (self::actions or type/value='ZOrder' or type/value='VarObjet' or type/value='Distance')">
                        .withInstanceFilters(<xsl:choose><xsl:when test="self::conditions"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>,new int[] {
                            <xsl:for-each select="(preceding-sibling::conditions | ../conditions[current()/self::actions])[parameters[1]=current()/parameters[1] and (type/value='ZOrder' or ($depthSelection and type/value='Distance') or ($emitterSelection and type/value='VarObjet'))]">
                                <xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                            </xsl:for-each>
                        })
                    </xsl:if>
                    <xsl:if test="self::actions and starts-with($conditionType,'ChatBubble::ChatBubble::DrawChatBubble')">
                        <xsl:for-each select="parameters[position()=5 or position()=7][.=$scopeLayout/objects[type='TextObject::Text']/name]">
                            <xsl:variable name="label" select="."/>
                            .withBubbleText(new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="$label"/>",
                                this.gdObjectsFactory.<xsl:value-of select="$label"/>GDObjectFactory, this.resources.<xsl:value-of select="$label"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="$label"/>GDGameLayerList, 1,1,this.scale),
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$scopeLayout/objects[name=$label]/string"/></xsl:call-template>")
                        </xsl:for-each>
                        <xsl:for-each select="$scopeLayout/objects[name=$objectName]">
                            .withBubbleColor("<xsl:value-of select="fillColor/r"/>;<xsl:value-of select="fillColor/g"/>;<xsl:value-of select="fillColor/b"/>","<xsl:value-of select="behaviors[type='ChatBubble::ChatBubble']/NameTagBackgroundColor"/>")
                        </xsl:for-each>
                    </xsl:if>
                    <!-- Pointer movement and lock status share the same per-scene Java input state. -->
                    <xsl:if test="self::conditions and ancestor::layouts and not(starts-with($conditionType,'RoomBasedCameraMovement::'))
                            and not(starts-with($conditionType,'MousePointerLock::'))
                            and $conditionType!='CursorMovement::CursorIsMoving' and $conditionType!='CursorMovement::CursorStayStill'
                            and $conditionType!='SwipeGesture::IsSwipeInProgress' and $conditionType!='SwipeGesture::HasSwipeJustEnded'">
                        <xsl:for-each select="/game/eventsFunctionsExtensions[name=substring-before($conditionType,'::')]/eventsFunctions[name=substring-after($conditionType,'::') and functionType='Condition' and count(parameters)&lt;=1 and not(parameters[type!='objectList']) and .//actions[type/value='SetReturnBoolean'] and not(.//events[type='BuiltinCommonInstructions::JsCode'])]">
                            .withSceneCondition(GDExtensionGDNodes.getInstance().<xsl:value-of select="translate($conditionType,':','_')"/>GDNode, <xsl:value-of select="count(parameters)"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and starts-with($conditionType,'OrbitingObjects::OrbitingObjectEmitter::')">
                        <xsl:variable name="satellite" select="parameters[3]"/>
                        <xsl:for-each select="$scopeLayout/objects[name=current()/parameters[1]]/behaviors[type='OrbitingObjects::OrbitingObjectEmitter' and name=current()/parameters[2]]">
                        .withOrbit(<xsl:choose><xsl:when test="Quantity"><xsl:value-of select="Quantity"/></xsl:when><xsl:otherwise>3</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="OrbitAngularSpeed"><xsl:value-of select="OrbitAngularSpeed"/></xsl:when><xsl:otherwise>90</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="RadiusX"><xsl:value-of select="RadiusX"/></xsl:when><xsl:otherwise>200</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="RadiusY"><xsl:value-of select="RadiusY"/></xsl:when><xsl:otherwise>200</xsl:otherwise></xsl:choose>,
                            <xsl:value-of select="sum(SpiningSpeed)"/>, <xsl:value-of select="sum(StartingOffset)"/>, <xsl:value-of select="sum(ZOrderOffset)"/>, <xsl:value-of select="not(ShouldFillGap='false')"/>)
                        </xsl:for-each>
                        <xsl:if test="contains($conditionType,'::AnimateOrbitingObjects') and $scopeLayout/objects/name=$satellite">
                        .withSatellite(new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="$satellite"/>",
                            this.gdObjectsFactory.<xsl:value-of select="$satellite"/>GDObjectFactory, this.resources.<xsl:value-of select="$satellite"/>GDGameLayerFactory,
                            this.globals.<xsl:value-of select="$satellite"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$satellite"/>Width(0),
                            this.imageResources.<xsl:value-of select="$satellite"/>Height(0), this.scale))
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="self::actions and $conditionType='MultitouchJoystick::MultitouchJoystick::ActivateJoystick' and $scopeLayout/objects/name=current()/parameters[3]">
                        <xsl:variable name="pad" select="parameters[3]"/>
                        .withJoystick(new GDExtensionObjectList(<xsl:value-of select="count($scopeLayout/preceding-sibling::layouts)"/>, "<xsl:value-of select="$pad"/>",
                            this.gdObjectsFactory.<xsl:value-of select="$pad"/>GDObjectFactory, this.resources.<xsl:value-of select="$pad"/>GDGameLayerFactory,
                            this.globals.<xsl:value-of select="$pad"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$pad"/>Width(0),
                            this.imageResources.<xsl:value-of select="$pad"/>Height(0), this.scale))
                    </xsl:if>
                    <xsl:if test="self::actions and starts-with($conditionType,'FireBullet::FireBullet::')">
                        <xsl:for-each select="/game/eventsFunctionsExtensions[name='FireBullet']/eventsBasedBehaviors[name='FireBullet']/eventsFunctions[
                                name=substring-after($conditionType,'FireBullet::FireBullet::') and functionType='Action' and
                                not(parameters[type='objectList' or type='objectListOrEmptyIfJustDeclared']) and not(.//events[type='BuiltinCommonInstructions::JsCode'])]">
                            .withBehaviorAction(GDExtensionGDNodes.getInstance().<xsl:value-of select="translate($conditionType, ':', '_')"/>GDNode,
                                new String[]{<xsl:for-each select="parameters">
                                    "<xsl:if test="optional='true'"><xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="defaultValue"/></xsl:call-template></xsl:if>",
                                </xsl:for-each>})
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and starts-with($conditionType, 'Health::Health::') and
                            /game/eventsFunctionsExtensions[name='Health']/eventsBasedBehaviors[name='Health' and propertyDescriptors[name='CurrentHealth']]/eventsFunctions[name=substring-after($conditionType,'Health::Health::') and functionType='Action' and not(.//events[type='BuiltinCommonInstructions::JsCode'])]">
                        .withBehaviorAction(GDExtensionGDNodes.getInstance().<xsl:value-of select="translate($conditionType, ':', '_')"/>GDNode,
                            new String[]{<xsl:for-each select="/game/eventsFunctionsExtensions[name='Health']/eventsBasedBehaviors[name='Health']/eventsFunctions[name=substring-after($conditionType,'Health::Health::')]/parameters">
                                "<xsl:if test="optional='true'"><xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="defaultValue"/></xsl:call-template></xsl:if>",
                            </xsl:for-each>})
                        <xsl:for-each select="$scopeLayout/objects[name=current()/parameters[1]]/behaviors[name=current()/parameters[2] and Health and MaxHealth]">
                        .withHealthDefaults("<xsl:value-of select="number(Health)"/>","<xsl:value-of select="number(MaxHealth)"/>")
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and $conditionType='Health::Health::Hit' and not(/game/eventsFunctionsExtensions[name='Health']/eventsBasedBehaviors[name='Health']/propertyDescriptors[name='CurrentHealth'])">
                        .withBehaviorExpression("Health::Health::Hit", GDExtensionGDNodes.getInstance().Health__Health__HitGDNode)
                        <xsl:for-each select="ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[name=current()/parameters[2] and Health and MaxHealth]">
                        .withHealthDefaults("<xsl:value-of select="Health"/>","<xsl:value-of select="MaxHealth"/>")
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and $conditionType='Health::Health::SetHealth'">
                        .withBehaviorExpression("Health::Health::SetHealth", GDExtensionGDNodes.getInstance().Health__Health__SetHealthGDNode)
                        .withBehaviorExpression("<xsl:value-of select="concat(parameters[1],'.',parameters[2],'::Health')"/>", GDExtensionGDNodes.getInstance().Health__Health__HealthGDNode)
                    </xsl:if>
                    <xsl:if test="type/value='Inventories::AddItem' or type/value='Inventories::RemoveItem'">
                        .withBehaviorExpression("<xsl:value-of select="type/value"/>", GDExtensionGDNodes.getInstance().<xsl:value-of select="translate(type/value,':','_')"/>GDNode)
                    </xsl:if>
                    <xsl:if test="not(self::actions) and not(starts-with($conditionType,'SpriteMultitouchJoystick::')) and not($conditionType='Checkbox::Checkbox::IsChecked' and (ancestor::layouts//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera'] or $scopeLayout/objects/behaviors/type='Health::Health')) and ancestor::layouts and /game/eventsFunctionsExtensions[name=substring-before($conditionType,'::')]/eventsBasedBehaviors[name=substring-before(substring-after($conditionType,'::'),'::')]/eventsFunctions[name=substring-after(substring-after($conditionType,'::'),'::') and (functionType='Condition' or functionType='ExpressionAndCondition') and not(.//actions[type/value='Wait'])]">
                        .withBehaviorExpression("<xsl:value-of select="type/value"/>", GDExtensionGDNodes.getInstance().<xsl:value-of select="translate(type/value, ':', '_')"/>GDNode)
                    </xsl:if>
                    <xsl:if test="(starts-with($conditionType, 'Health::Health::') or starts-with($conditionType,'DraggableSliderControl::') or starts-with($conditionType,'PanelSpriteContinuousBar::') or type/value='PanelSpriteSlider::PanelSpriteSlider::SetValue' or type/value='TiledUnitsBar::TiledUnitsBar::SetValue' or type/value='Rotate' or type/value='SetAngle' or type/value='BuiltinCommonInstructions::CompareNumbers' or type/value='TextObject::String' or type/value='ModVarScene' or type/value='VarScene' or type/value='ModVarObjet') and parameters[contains(., '::')]">
                        <xsl:variable name="arguments" select="parameters"/>
                        <xsl:for-each select="$scopeLayout/objects/behaviors">
                            <xsl:variable name="qualified" select="type"/>
                            <xsl:variable name="prefix" select="concat(../name, '.', name, '::')"/>
                            <xsl:for-each select="/game/eventsFunctionsExtensions[name=substring-before($qualified,'::')]/eventsBasedBehaviors[name=substring-after($qualified,'::')]/eventsFunctions[not(.//actions[type/value='Wait'])]">
                                <xsl:variable name="method" select="name"/>
                                <xsl:if test="$arguments[contains(.,concat($prefix,$method,'(')) or contains(.,concat($prefix,'this.gdUtil.',$method,'('))]">
                                    .withBehaviorExpression("<xsl:value-of select="concat($prefix,$method)"/>", GDExtensionGDNodes.getInstance().<xsl:value-of select="translate($qualified, ':', '_')"/>__<xsl:value-of select="$method"/>GDNode)
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and type/value='TextObject::ChangeColor'">
                        <xsl:for-each select="../conditions[type/value='TextObject::String' and parameters[1]=$objectName]">
                            .withCaptionFilter("<xsl:value-of select="parameters[2]" disable-output-escaping="yes"/>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[3]"/></xsl:call-template>", <xsl:value-of select="type/inverted='true'"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <!-- A successful numeric condition can match just one instance of the tween target. -->
                    <xsl:if test="self::actions and (type/value='BehaviorRemapper::RemapForPlatformer::SetCustom' or starts-with(type/value,'PlatformBehavior::Simulate') or type/value='FlipX' or type/value='FlippableCapability::FlippableBehavior::FlipX' or
                                  type/value='Tween::TweenBehavior::AddObjectOpacityTween2' or type/value='Tween::TweenBehavior::AddObjectScaleTween2')">
                        <xsl:for-each select="../conditions[(type/value='NumberObjectVariable' or type/value='VarObjet') and parameters[1]=$objectName]">
                            .withNumberFilter("<xsl:value-of select="parameters[2]"/>", "<xsl:value-of select="parameters[3]" disable-output-escaping="yes"/>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[4]"/></xsl:call-template>", <xsl:value-of select="type/inverted='true'"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions and (type/value='Tween::AddObjectPositionTween' or type/value='SetStringObjectVariable' or type/value='ChangeAnimation' or type/value='TextObject::String')">
                        <xsl:for-each select="../conditions[(type/value='StringObjectVariable' or type/value='VarObjetTxt') and parameters[1]=$objectName]">
                            .withStringFilter("<xsl:value-of select="parameters[2]"/>", "<xsl:value-of select="parameters[3]" disable-output-escaping="yes"/>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[4]"/></xsl:call-template>", <xsl:value-of select="type/inverted='true'"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="self::actions">
                        <xsl:for-each select="../conditions[parameters[1]=$objectName and (starts-with(type/value,'ButtonStates::ButtonFSM::Is') or starts-with(type/value,'PanelSpriteButton::PanelSpriteButton::Is'))][1]">
                            .withButtonFilter("<xsl:value-of select="type/value"/>", <xsl:value-of select="type/inverted='true'"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:variable name="cursorEvent" select="ancestor::events[conditions[type/value='MouseButtonPressed' or type/value='MouseButtonReleased'] and conditions[(type/value='IsCursorOnObject' or type/value='SourisSurObjet') and not(type/inverted='true')]][1]"/>
                    <xsl:if test="not($cursorEvent) and (type/value='ModVarObjet' or type/value='ChangeAnimation') and ../conditions[type/value='IsCursorOnObject' and parameters[1]=current()/parameters[1] and not(type/inverted='true')] and ../../conditions[type/value='MouseButtonPressed']">
                        .withPointerSelection("<xsl:value-of select="parameters[1]"/>")
                    </xsl:if>
                    <!-- Direct actions already receive the hit index. Restrict only nested event lists. -->
                    <xsl:if test="$cursorEvent and generate-id($cursorEvent)!=generate-id(..) and not(ancestor::events[type='BuiltinCommonInstructions::ForEach']) and not(ancestor::events/conditions[type/value='PickAllInstances']) and not(key('objectsGroupsByName',string($cursorEvent/conditions[type/value='IsCursorOnObject' or type/value='SourisSurObjet']/parameters[1])))">
                        .withPointerSelection("<xsl:value-of select="$cursorEvent/conditions[type/value='IsCursorOnObject' or type/value='SourisSurObjet']/parameters[1]"/>")
                    </xsl:if>
                    <xsl:if test="type/value='Inventories::HasItem' or type/value='Inventories::RemoveItem' or (type/value='ModVarSceneTxt' and ancestor::events/conditions[type/value='IsCursorOnObject' and parameters[1]=substring-before(current()/parameters[3],'.VariableString(')]) or
                            (type/value='TextObject::String' and ancestor::events/conditions[type/value='IsCursorOnObject' and contains(current()/parameters[3],concat(parameters[1],'.VariableString('))]) or
                            (type/value='ChangeColor' and ancestor::events/conditions[type/value='IsCursorOnObject' and contains(current()/parameters[2],concat(parameters[1],'.VariableString('))])">
                        .withPointerSource()
                    </xsl:if>
                    <xsl:if test="type/value='ModVarScene' and (contains(parameters[3],'.Animation()') or contains(parameters[3],'.Sprite()')) and ancestor::events/conditions[type/value='IsCursorOnObject']">
                        .withPointerSource()
                    </xsl:if>
                    <xsl:if test="starts-with(type/value,'PrimitiveDrawing::') and $scopeLayout//actions[type/value='PrimitiveDrawing::OutlineOpacity' and parameters[1]=$objectName]">
                        .withDrawingStyle()
                    </xsl:if>
                    <!-- A non-overlap has a surviving source and no target pair. Publish the
                         first survivor again after filtering so legacy Create can read it. -->
                    <xsl:if test="self::conditions and (type/value='CollisionNP' or type/value='ObjectVariableAsBoolean')
                                  and ../conditions[type/value='CollisionNP' and type/inverted='true' and parameters[1]=$objectName]
                                  and ../actions[type/value='Create' and parameters[contains(.,concat($objectName,'.'))]]">
                        .withCreateSource(this.gameGlobals.tempGameLayerArray)
                    </xsl:if>
                    <xsl:if test="type/value='CollisionNP'">
                        <xsl:variable name="secondName" select="parameters[2]"/>
                        <xsl:variable name="secondObject" select="($scopeLayout/objects[name=$secondName] | $scopeLayout/objectsGroups[name=$secondName] | /game/objects[name=$secondName] | /game/objectsGroups[name=$secondName])[1]"/>
                        <!-- A positive collision can feed actions even when the condition runs without a picked array. -->
                        <xsl:if test="$secondObject and not(type/inverted='true') and ../actions[parameters=$secondName and not(disabled='true')]">
                            .withCollisionActionContext(this.gameGlobals.tempGameLayerArray,<xsl:value-of select="count(//objectsGroups)+count(//objects)"/>)
                        </xsl:if>
                        <xsl:if test="$secondObject">.withCollisionSlot(<xsl:value-of select="count($secondObject/preceding::objects) + count($secondObject/preceding::objectsGroups)"/>)</xsl:if>
                        <xsl:if test="$secondObject and ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$secondName]">
                            .withIteratedCollisionTarget()
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="(type/value='PosX' or type/value='PosY' or type/value='SetXY') and contains(parameters[3], '.Point')">
                        <xsl:variable name="pointObject" select="substring-before(parameters[3],'.Point')"/>
                        <xsl:variable name="pointName" select="translate(substring-before(substring-after(parameters[3], 'globals.'), ')'), '&quot;', '')"/>
                        <xsl:for-each select="($scopeLayout/objects[name=$pointObject]/animations/directions/sprites/points[name=$pointName])[1]">
                            .withPoint(<xsl:value-of select="round(x)"/>, <xsl:value-of select="round(y)"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="type/value='Raycast' or type/value='RaycastToPosition'">
                        <xsl:for-each select="($scopeLayout/objects | /game/objects)[name=$objectName or name=$object/objects/name]/animations[directions[1]/sprites[1][hasCustomCollisionMask='true' and customCollisionMask/array]]">
                            .withRayMask("<xsl:value-of select="../name"/>",<xsl:value-of select="count(preceding-sibling::animations)"/>,new double[][] {
                            <xsl:for-each select="directions[1]/sprites[1]/customCollisionMask[array]">
                                {<xsl:for-each select="array"><xsl:value-of select="x"/>,<xsl:value-of select="y"/>,</xsl:for-each>},
                            </xsl:for-each>
                            })
                        </xsl:for-each>
                    </xsl:if>
                    <!-- A Physics2 body already uses the layer bounds for hit testing.
                         Adding its sprite origin again shifts the pointer outside those bounds. -->
                    <xsl:if test="type/value='Raycast' or type/value='RaycastToPosition' or
                                  (type/value='CollisionPoint' and not($gridPointer) and not($scopeLayout/objects[name=current()/parameters[1]]/behaviors[type='Physics2::Physics2Behavior']))">
                        <xsl:for-each select="($scopeLayout/objects[name=current()/parameters[1] and type='Sprite']/animations/directions/sprites/originPoint[x and y])[1]">
                        .withCollisionOrigin(<xsl:value-of select="x"/>,<xsl:value-of select="y"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:if test="type/value='CollisionPoint' and contains(parameters[2], '.PointX(')">
                        <xsl:variable name="pointObject" select="substring-before(parameters[2],'.PointX(')"/>
                        <xsl:variable name="pointName" select="translate(substring-before(substring-after(parameters[2], 'globals.'), ')'), '&quot;', '')"/>
                        <xsl:for-each select="($scopeLayout/objects[name=$pointObject]/animations/directions/sprites/points[name=$pointName])[1]">
                            .withPoint(<xsl:value-of select="round(x)"/>, <xsl:value-of select="round(y)"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <!-- Preserve a parent position pick across child events. A sibling PickAllInstances
                         must not replace the original selection, including when the target is a group member. -->
                    <xsl:if test="self::conditions and ($conditionType='PosX' or $conditionType='PosY') and ../events/conditions[type/value='PickedInstancesCount']">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:if test="($conditionType='PickedInstancesCount' or $conditionType='SetX' or $conditionType='SetY') and ../conditions[type/value='PickedInstancesCount' and parameters[1]=current()/parameters[1]] and not(../conditions[type/value='PickAllInstances'])">
                        <xsl:variable name="positionParents" select="../../conditions[(type/value='PosX' or type/value='PosY') and (parameters[1]=current()/parameters[1] or parameters[1]=$scopeLayout/objectsGroups[objects/name=current()/parameters[1]]/name or parameters[1]=/game/objectsGroups[objects/name=current()/parameters[1]]/name)]"/>
                        <xsl:if test="$positionParents">
                            .withInstanceFilters(-1,new int[]{<xsl:for-each select="$positionParents"><xsl:if test="position()!=1">,</xsl:if><xsl:value-of select="number(substring(generate-id(),2)-65536)"/></xsl:for-each>})
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="type/value='PickedInstancesCount' or parameters[contains(., 'PickedInstancesCount(')]">
                        <xsl:for-each select="preceding-sibling::conditions[type/value='PosX' or type/value='PosY']">
                            .withPositionFilter("<xsl:value-of select="parameters[1]"/>", <xsl:value-of select="type/value='PosX'"/>,
                                "<xsl:value-of select="parameters[2]" disable-output-escaping="yes"/>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(parameters[3], '&#13;&#10;', '  ')"/></xsl:call-template>",
                                <xsl:value-of select="type/inverted='true'"/>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:variable name="physicsPicks" select="../conditions[type/value='VarObjet' or type/value='ObjectVariableAsBoolean' or type/value='IsCursorOnObject'] and ../actions[starts-with(type/value,'Physics2::')]"/>
                    <xsl:variable name="stackPicks" select="ancestor::events/conditions[starts-with(type/value,'ObjectStack::Contains') or type/value='ObjectStack::HasOnTop'] or ../conditions[type/value='ThreeDFlip::ThreeDFlip::IsFlipped'] or
                        (../conditions[type/value='FlippableCapability::FlippableBehavior::FlippedX'] and ../actions[type/value='AnimatableCapability::AnimatableBehavior::SetName'])"/>
                    <!-- All ray alternatives of a pure OR contribute to the same per-frame object selection. -->
                    <xsl:choose>
                        <xsl:when test="self::subInstructions and type/value='Raycast' and ../type/value='BuiltinCommonInstructions::Or' and not(../subInstructions[type/value!='Raycast'])">
                            .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(..),2)-65536)"/>,new int[0])
                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:for-each select="ancestor::events/conditions[type/value='BuiltinCommonInstructions::Or' and subInstructions[type/value='Raycast' and parameters[1]=$objectName] and not(subInstructions[type/value!='Raycast'])]">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                            </xsl:for-each>
                        </xsl:otherwise>
                    </xsl:choose>
                    <xsl:variable name="rayCount" select="ancestor::events[conditions[type/value='Raycast' or type/value='RaycastToPosition'] and .//conditions[type/value='NbObjet']]"/>
                    <xsl:variable name="groupPicks" select="(../conditions[type/value='Opacity'] and ../conditions[type/value='CollisionNP'] and ../actions[type/value='SetAnimationName']) or ../conditions[(type/value='HasNoForces' or type/value='Opacity') and parameters[1]=$scopeLayout/objectsGroups/name]"/>
                    <xsl:variable name="linkedVariable" select="../conditions[type/value='VarObjet'] and (../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'] or ../actions[type/value='PathfindingBehavior::SetDestination'] or ../actions[type/value='AddForceAL' and contains(parameters[3],'.Value(')])"/>
                    <xsl:variable name="rayLinks" select="../conditions[type/value='Raycast' or type/value='RaycastToPosition'] and ../actions[type/value='LinkedObjects::LinkObjects' or type/value='ChangeColor' or type/value='Rotate']"/>
                    <xsl:variable name="linkedInput" select="../conditions[type/value='BuiltinCommonInstructions::Or'] and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo']"/>
                    <xsl:variable name="healthPicks" select="ancestor::events[conditions[type/value='CollisionPoint'] and actions[type/value='Health::Health::Hit']]"/>
                    <xsl:variable name="dragPicks" select="ancestor::events/conditions[(type/value='DraggableBehavior::Dragged' or type/value='DraggableBehavior::Dropped') and parameters[1]=ancestor::layouts[1]/objectsGroups/name]"/>
                    <xsl:variable name="platformPicks" select="../conditions[type/value='CollisionNP'] and not(../conditions[type/value!='CollisionNP' or parameters[1]!=current()/parameters[1]]) and parameters[1]=ancestor::layouts[1]/objects[behaviors[type='PlatformBehavior::PlatformerObjectBehavior' and ignoreDefaultControls='true']]/name and not(../actions[parameters[1]!=current()/parameters[1] or (type/value!='ModVarObjet' and not(starts-with(type/value,'PlatformBehavior::Simulate')))]) and not(../events)"/>
                    <xsl:if test="$platformPicks">.withPlatformCollisionSelection()</xsl:if>
                    <xsl:variable name="animationEnds" select="ancestor::events/conditions[type/value='AnimatableCapability::AnimatableBehavior::HasAnimationEnded'][parameters[1]=ancestor::layouts[1]/objects[animations and count(animations)=count(animations/directions/sprites)]/name or parameters[1]=ancestor::layouts[1]/objectsGroups[objects/name=ancestor::layouts[1]/objects[animations and count(animations)=count(animations/directions/sprites)]/name]/name]"/>
                    <xsl:variable name="forceByAnimation" select="../actions[type/value='AddForceAL'] and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=current()/parameters[1]]"/>
                    <xsl:if test="($animationEnds and (type/value='AnimatableCapability::AnimatableBehavior::HasAnimationEnded' or type/value='AnimatableCapability::AnimatableBehavior::Name' or type/value='AnimatableCapability::AnimatableBehavior::SetName' or type/value='Delete')) or ($forceByAnimation and (type/value='AnimatableCapability::AnimatableBehavior::Name' or type/value='AddForceAL'))">
                        .withInstanceFilters(<xsl:choose><xsl:when test="self::conditions"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>,new int[] {
                            <xsl:for-each select="$animationEnds[generate-id()!=generate-id(current())] | ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and current()/self::actions]">
                                <xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                            </xsl:for-each>
                        })
                    </xsl:if>
                    <xsl:if test="((type/value='PutAroundObject' or type/value='ChangeDirection') and preceding-sibling::actions[type/value='Create' and parameters[2]=$objectName]) or
                                    ((type/value='SetXY' or type/value='AddForceAL' or type/value='SetAnimationName' or type/value='AnimationName') and
                                    ancestor::events[conditions[type/value='RepeatEveryXSeconds::Repeat'] and actions[type/value='Create' and parameters[2]=$objectName]])">
                        .withCreatedOrbitTarget()
                    </xsl:if>
                    <xsl:variable name="groupLoop" select="../whileConditions[type/value='CollisionNP' and parameters[2]=ancestor::layouts[1]/objectsGroups/name]"/>
                    <xsl:variable name="pairedAnimation" select="../conditions[type/value='CollisionNP' and parameters[2]=../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name']/parameters[1] and parameters[1]=../actions[type/value='Delete']/parameters[1]]"/>
                    <xsl:if test="$groupLoop and ../actions[type/value='SetXY' and parameters[1]=$groupLoop/parameters[1]]">
                        <xsl:choose>
                            <xsl:when test="self::whileConditions and type/value='CollisionNP'">
                                .withCollisionPair(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,true)
                            </xsl:when>
                            <xsl:when test="self::actions">
                                .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($groupLoop[1]),2)-65536)"/>})
                            </xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:if test="type/value='CollisionNP' and type/inverted='true' and parameters[2]=ancestor::layouts[1]/objectsGroups/name and ancestor::layouts[1]//whileConditions[type/value='CollisionNP' and parameters[1]=current()/parameters[1] and parameters[2]=current()/parameters[2]]">
                        .withCollisionPair(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,false)
                    </xsl:if>
                    <xsl:if test="$pairedAnimation and type/value='CollisionNP'">
                        .withCollisionPair(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,false)
                    </xsl:if>
                    <xsl:if test="$pairedAnimation and (type/value='AnimatableCapability::AnimatableBehavior::Name' or type/value='AnimatableCapability::AnimatableBehavior::SetName' or type/value='Delete')">
                        .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id($pairedAnimation[1]),2)-65536)"/>})
                    </xsl:if>
                    <xsl:if test="../conditions[parameters[contains(.,'PickedInstancesCount(')]] and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name']">
                        <xsl:choose>
                            <xsl:when test="type/value='AnimatableCapability::AnimatableBehavior::Name'">.withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])</xsl:when>
                            <xsl:when test="parameters[contains(.,'PickedInstancesCount(')]">.withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name'][1]),2)-65536)"/>})</xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:if test="../conditions[type/value='PickAllInstances'] and ../conditions[type/value='StringObjectVariable' and parameters[1]=$objectName]">
                        <xsl:choose>
                            <xsl:when test="type/value='StringObjectVariable'">.withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])</xsl:when>
                            <xsl:when test="self::actions">.withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(../conditions[type/value='StringObjectVariable' and parameters[1]=$objectName][1]),2)-65536)"/>})</xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:variable name="dragAnimation" select="../conditions[type/value='DraggableBehavior::Dragged'] and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name']"/>
                    <xsl:variable name="dropCollision" select="../conditions[type/value='DraggableBehavior::Dropped'] and ../conditions[type/value='CollisionNP'] and ../actions[type/value='Delete']"/>
                    <xsl:if test="$dragAnimation or $dropCollision">
                        <xsl:variable name="dragTypes" select="'|DraggableBehavior::Dragged|DraggableBehavior::Dropped|AnimatableCapability::AnimatableBehavior::Name|CollisionNP|'"/>
                        <xsl:if test="self::actions or contains($dragTypes,concat('|',type/value,'|'))">
                            .withInstanceFilters(<xsl:choose><xsl:when test="self::conditions"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>,new int[]{
                                <xsl:for-each select="preceding-sibling::conditions[contains($dragTypes,concat('|',type/value,'|'))] | ../conditions[current()/self::actions and contains($dragTypes,concat('|',type/value,'|'))]">
                                    <xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                                </xsl:for-each>
                            })
                        </xsl:if>
                    </xsl:if>
                    <xsl:if test="type/value='Delete' and not(../conditions) and ../whileConditions[type/value='SceneInstancesCount' and parameters[2]=$objectName and parameters[3]='&gt;' and contains(parameters[4],'.Value()')]">
                        .withNewestInstance()
                    </xsl:if>
                    <xsl:if test="../conditions[type/value='PickAllInstances' and parameters[2]=$objectName] and
                                  ../actions[type/value='Delete' and parameters[1]=$objectName]">
                        <xsl:choose>
                            <xsl:when test="self::conditions and type/value='Visible'">
                                .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                            </xsl:when>
                            <xsl:when test="type/value='Delete'">
                                <xsl:for-each select="../conditions[type/value='Visible' and parameters[1]=$objectName]">
                                    .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                                </xsl:for-each>
                            </xsl:when>
                        </xsl:choose>
                    </xsl:if>
                    <!-- Selecting a random instance must retain the preceding visibility test.
                         A Repeat can change visibility on every pass. -->
                    <xsl:if test="self::conditions and type/value='Visible' and following-sibling::conditions[type/value='PickRandomInstance' and parameters[2]=current()/parameters[1]]">
                        .withInstanceFilters(<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,new int[0])
                    </xsl:if>
                    <xsl:for-each select="(preceding-sibling::conditions | ../conditions[current()/self::actions] | ../ancestor::events/conditions)[type/value='Visible' and following-sibling::conditions[type/value='PickRandomInstance']/parameters[2]=parameters[1]]">
                        .withInstanceFilters(-1,new int[]{<xsl:value-of select="number(substring(generate-id(),2)-65536)"/>})
                    </xsl:for-each>
                    <xsl:if test="ancestor::events/conditions[type/value='PickRandomInstance'] and
                                  ((type/value='LinkedObjects::LinkObjects' and preceding-sibling::actions[type/value='Create' and parameters[2]=current()/parameters[2]]) or
                                   ((type/value='SetNumberObjectVariable' or type/value='ModVarObjet') and ../../actions[type/value='Create' and parameters[2]=current()/parameters[1]]))">
                        .withNewestInstance()
                    </xsl:if>
                    <xsl:variable name="attachmentPicks" select="../conditions[type/value='CollisionNP'] and ../actions[type/value='Sticker::Sticker::Stick']"/>
                    <xsl:if test="(../conditions[type/value='CollisionNP']/parameters[2]=ancestor::layouts[1]/objects[animations/directions/sprites[hasCustomCollisionMask='true' and count(customCollisionMask) &gt; 1]]/name and ../actions[type/value='Delete']) or $groupPicks or $attachmentPicks or $platformPicks or $rayCount or $linkedVariable or $dragPicks or $healthPicks or $rayLinks or $linkedInput or (../conditions[(type/value='ObjectTimer' or type/value='VarObjet' or type/value='NumberObjectVariable')] and ../actions[type/value='Delete'] and not(../conditions[type/value='CollisionNP'])) or ../actions[type/value='LinkedObjects::PickObjectsLinkedTo'] or (../conditions[type/value='PickAllInstances'] and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo']) or $stackPicks or $physicsPicks or (not($floorEvent) and ../actions/parameters[contains(.,'Count(')] and ../conditions[type/value='CollisionNP']) or (../actions[type/value='SetAnimationName'] and ../conditions[type/value='IsCursorOnObject'] and ancestor::events/conditions[type/value='MouseButtonPressed']) or (../conditions[type/value='Animation'] and ../conditions[type/value='IsCursorOnObject'] and ancestor::events/conditions[type/value='MouseButtonReleased']) or ancestor::events[conditions[contains('|PickRandomInstance|AjoutHasard|BoundingBoxCenterX|BoundingBoxCenterY|BoundingBoxLeft|BoundingBoxRight|BoundingBoxTop|BoundingBoxBottom|EstTourne|',concat('|',type/value,'|'))] or actions[type/value='PickRandomInstance' or type/value='AjoutHasard']]">
                        <xsl:variable name="inputs" select="preceding-sibling::conditions | preceding-sibling::actions[current()/self::actions] | ../conditions[current()/self::actions] | ../ancestor::events/conditions | ../ancestor::events/actions"/>
                        <xsl:variable name="pickConditions"><xsl:if test="../conditions[type/value='PickRandomInstance']">|BooleanObjectVariable</xsl:if><xsl:if test="$groupPicks">|HasNoForces|Opacity</xsl:if><xsl:if test="$rayCount">|Raycast|RaycastToPosition</xsl:if><xsl:if test="$linkedVariable">|VarObjet|LinkedObjects::PickObjectsLinkedTo</xsl:if><xsl:if test="$dragPicks">|DraggableBehavior::Dragged|DraggableBehavior::Dropped|NumberObjectVariable</xsl:if><xsl:if test="$healthPicks">|CollisionPoint|Health::Health::IsDead</xsl:if><xsl:if test="$rayLinks">|Raycast|RaycastToPosition</xsl:if><xsl:if test="$linkedInput">|LinkedObjects::PickObjectsLinkedTo</xsl:if><xsl:if test="../actions[type/value='Delete']">|ObjectTimer|VarObjet|NumberObjectVariable</xsl:if><xsl:if test="../conditions[type/value='PickAllInstances']">|LinkedObjects::PickObjectsLinkedTo</xsl:if><xsl:if test="$stackPicks">|NumberObjectVariable|FlippableCapability::FlippableBehavior::FlippedX|AnimatableCapability::AnimatableBehavior::Name|CollisionPoint|ObjectStack::ContainsAt|ObjectStack::Contains|ObjectStack::HasOnTop|ObjectStack::ContainsBetween|ButtonStates::ButtonFSM::IsClicked|ThreeDFlip::ThreeDFlip::IsFlipped</xsl:if><xsl:text>|PickRandomInstance|AjoutHasard|BoundingBoxCenterX|BoundingBoxCenterY|BoundingBoxLeft|BoundingBoxRight|BoundingBoxTop|BoundingBoxBottom|EstTourne|PosX|PosY|ObjectVariableAsBoolean|StringObjectVariable|IsCursorOnObject|Animation|CollisionNP|</xsl:text><xsl:if test="$physicsPicks">VarObjet|</xsl:if></xsl:variable>
                        <xsl:variable name="output" select="(self::conditions and contains($pickConditions,concat('|',type/value,'|'))) or type/value='LinkedObjects::PickObjectsLinkedTo' or type/value='PickRandomInstance' or type/value='AjoutHasard'"/>
                        .withInstanceFilters(<xsl:choose><xsl:when test="$output"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>, new int[] {
                            <xsl:for-each select="$inputs[not($dragPicks and current()/../conditions[type/value='PickAllInstances']) or generate-id(..)=generate-id(current()/..)][not($stackPicks) or generate-id(..)=generate-id(current()/..) or (starts-with(type/value,'ObjectStack::Contains') and not(current()/../conditions[type/value='PickAllInstances']))][(self::conditions and contains($pickConditions,concat('|',type/value,'|'))) or (self::actions and type/value='LinkedObjects::PickObjectsLinkedTo') or type/value='PickRandomInstance' or type/value='AjoutHasard']">
                                <xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                            </xsl:for-each>
                        })
                    </xsl:if>
                    <xsl:if test="(../conditions[type/value='ObjectTimer'] and ../actions[type/value='ChangeColor' or type/value='PauseObjectTimer']) or
                                  (../conditions[type/value='VarObjet'] and ../actions/parameters[contains(.,'.ObjectTimerElapsedTime(')]) or
                                  (../conditions[type/value='IsCursorOnObject' or type/value='SourisSurObjet'] and ../actions[type/value='UnPauseObjectTimer' or type/value='PauseObjectTimer'])">
                        <xsl:variable name="timerFilters" select="'|ObjectTimer|ObjectTimerPaused|VarObjet|IsCursorOnObject|SourisSurObjet|'"/>
                        .withInstanceFilters(<xsl:choose><xsl:when test="self::conditions and contains($timerFilters,concat('|',type/value,'|'))"><xsl:value-of select="number(substring(generate-id(),2)-65536)"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>,new int[] {
                           <xsl:for-each select="(preceding-sibling::conditions | ../conditions[current()/self::actions])[contains($timerFilters,concat('|',type/value,'|'))]">
                               <xsl:value-of select="number(substring(generate-id(),2)-65536)"/>,
                           </xsl:for-each>})
                    </xsl:if>
                    <xsl:if test="(type/value='StringObjectVariable' or type/value='VarObjetTxt') and ancestor::events/conditions[(type/value='SourisSurObjet' or type/value='IsCursorOnObject') and parameters[1]=current()/parameters[1]]">.withPointerFilter()</xsl:if>
                    <xsl:for-each select="ancestor::events[conditions/type/value='PickNearest'][1]/conditions[type/value='PickNearest'][1]">
                        .withNearestNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>)
                    </xsl:for-each>
                    <xsl:if test="type/value='Swipe::Swipe::IsDone'">
                        <xsl:for-each select="$object/behaviors[type='Swipe::Swipe']">
                            .withSwipe(<xsl:choose><xsl:when test="Time"><xsl:value-of select="Time"/></xsl:when><xsl:otherwise>0.2</xsl:otherwise></xsl:choose>,<xsl:choose><xsl:when test="MinLength"><xsl:value-of select="MinLength"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>)
                        </xsl:for-each>
                    </xsl:if>
                    <xsl:variable name="opacityPair" select="self::conditions[type/value='Opacity']/preceding-sibling::conditions[1][type/value='CollisionNP' and not(type/inverted='true')]"/>
                    <xsl:if test="$object">
                        <xsl:choose>
                            <!-- The legacy CollisionNP path supplies its pair in slots zero and one. -->
                            <xsl:when test="self::conditions and $conditionType='StringObjectVariable' and $objectName=$scopeLayout/objectsGroups/name and ../../conditions[type/value='CollisionNP' and parameters[2]=$objectName]">.withObjectSlot(1)</xsl:when>
                            <xsl:when test="self::conditions and $conditionType='StringObjectVariable' and $objectName=$scopeLayout/objectsGroups/name and ../../conditions[type/value='CollisionNP' and parameters[1]=$objectName]">.withObjectSlot(0)</xsl:when>
                            <xsl:when test="$opacityPair/parameters[2]=$objectName">.withObjectSlot(1)</xsl:when>
                            <xsl:when test="$opacityPair/parameters[1]=$objectName">.withObjectSlot(0)</xsl:when>
                            <xsl:when test="self::actions and starts-with(type/value,'Tween::') and ../conditions[type/value='Opacity' and parameters[1]=$objectName] and ../conditions[type/value='CollisionNP' and parameters[2]=$objectName]">.withObjectSlot(1)</xsl:when>
                            <xsl:when test="self::actions and starts-with(type/value,'Tween::') and ../conditions[type/value='Opacity' and parameters[1]=$objectName] and ../conditions[type/value='CollisionNP' and parameters[1]=$objectName]">.withObjectSlot(0)</xsl:when>
                            <!-- The own slot of a group can hold the first collision object. CollisionNP also saves its second object after all own slots. -->
                            <xsl:when test="self::actions and type/value='Delete' and $objectName=$scopeLayout/objectsGroups/name and count(../conditions)=1 and ../conditions[type/value='CollisionNP' and not(type/inverted='true') and parameters[2]=$objectName and parameters[1]!=$objectName]">.withObjectSlot(<xsl:value-of select="count($object/preceding::objects) + count($object/preceding::objectsGroups) + count(//objectsGroups) + count(//objects)"/>)</xsl:when>
                            <xsl:otherwise>.withObjectSlot(<xsl:value-of select="count($object/preceding::objects) + count($object/preceding::objectsGroups)"/>)</xsl:otherwise>
                        </xsl:choose>
                    </xsl:if>;

                <xsl:if test="type/value='CreateByName'">
                @Override
                public boolean processCreate() throws Exception {
                    return this.processCreateGD(this.gameGlobals.tempGameLayerArray);
                }

                @Override
                public boolean processCreateGD(final GDGameLayer[] layers) throws Exception {
                    return this.instruction.executePicked(layers);
                }
                </xsl:if>
                @Override
                public boolean process() throws Exception {
                    super.processStats();
                    <xsl:choose>
                        <xsl:when test="$createdChild and $createdOwner">return this.processGD(this.gameGlobals.tempGameLayerArray);</xsl:when>
                        <xsl:when test="$createdText and count($createdText)=count($textGroup/objects)">
                            return this.instruction.scaleCreatedText(new GDGameLayer[]{
                                <xsl:for-each select="$createdText">
                                    this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(preceding::objects) + count(preceding::objectsGroups)"/>],
                                </xsl:for-each>
                            });
                        </xsl:when>
                        <xsl:when test="$terrainTarget">return this.processGD(this.gameGlobals.tempGameLayerArray);</xsl:when>
                        <xsl:when test="$externalLinkSource and (type/value='CollisionPoint' or type/value='LinkedObjects::LinkObjects' or type/value='LinkTools::LinkHexagonalNeighbors')">
                            return this.instruction.executeLinkSource(this.gameGlobals.tempGameLayerArray,
                                <xsl:value-of select="count($externalLinkSource/preceding::objects) + count($externalLinkSource/preceding::objectsGroups)"/>);
                        </xsl:when>
                        <xsl:when test="type/value='LinkedObjects::PickObjectsLinkedTo' and ../events[type='BuiltinCommonInstructions::Link']">
                            return this.instruction.executePicked(this.gameGlobals.tempGameLayerArray);
                        </xsl:when>
                        <xsl:when test="$object and ($opacityPair/parameters[1]=$objectName or $opacityPair/parameters[2]=$objectName)">
                            return this.instruction.executePicked(this.gameGlobals.tempGameLayerArray);
                        </xsl:when>
                        <xsl:when test="type/value='GroupExists'">
                            return <xsl:if test="type/inverted='true'">!</xsl:if>this.instruction.storageExists(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
                        </xsl:when>
                        <xsl:when test="type/value='SaveState::CreateGameSaveStateInStorage' or type/value='SaveState::RestoreGameSaveStateFromStorage' or type/value = 'LoadFile' or type/value = 'ReadNumberFromStorage' or type/value='ReadStringFromStorage' or type/value='DeleteFichier' or type/value='LireFichierTxt' or type/value='EcrireFichierTxt' or type/value = 'LireFichierExp' or type/value = 'EcrireFichierExp'">
                            return this.instruction.storage(this.abeClientInformation);
                        </xsl:when>
                        <xsl:when test="type/value='SendAsyncRequest' and type/await='true' and not(../events) and not(../actions[type/value='Create' or type/value='CreateByName']) and count(../actions[type/await='true'])=1">
                            return this.instruction.executeAwaited(new GDNode[] {
                                <xsl:for-each select="following-sibling::actions">this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>],</xsl:for-each>
                            });
                        </xsl:when>
                        <xsl:otherwise>return this.instruction.execute();</xsl:otherwise>
                    </xsl:choose>
                }

                @Override
                public boolean processIndex(final int index) throws Exception {
                    <xsl:choose>
                        <xsl:when test="type/value='GroupExists'">return this.process();</xsl:when>
                        <xsl:when test="type/value='SaveState::CreateGameSaveStateInStorage' or type/value='SaveState::RestoreGameSaveStateFromStorage' or type/value = 'LoadFile' or type/value = 'ReadNumberFromStorage' or type/value='ReadStringFromStorage' or type/value='DeleteFichier' or type/value='LireFichierTxt' or type/value='EcrireFichierTxt' or type/value = 'LireFichierExp' or type/value = 'EcrireFichierExp' or type/value='SendAsyncRequest'">return this.process();</xsl:when>
                        <xsl:otherwise>return this.instruction.executeIndex(index);</xsl:otherwise>
                    </xsl:choose>
                }

                @Override
                public boolean processGD(final GDGameLayer[] layers) throws Exception {
                    <xsl:choose>
                        <xsl:when test="$createdChild and $createdOwner">
                            return this.instruction.linkCreated(
                                layers[<xsl:value-of select="count($createdChild/preceding::objects) + count($createdChild/preceding::objectsGroups)"/>],
                                layers[<xsl:value-of select="count($createdOwner/preceding::objects) + count($createdOwner/preceding::objectsGroups)"/>]);
                        </xsl:when>
                        <xsl:when test="$createdText and count($createdText)=count($textGroup/objects)">return this.process();</xsl:when>
                        <xsl:when test="$terrainTarget">
                            return this.instruction.copyGridFields(
                                layers[<xsl:value-of select="count($terrainSource/preceding::objects) + count($terrainSource/preceding::objectsGroups)"/>],
                                layers[<xsl:value-of select="count($terrainTarget/preceding::objects) + count($terrainTarget/preceding::objectsGroups)"/>],
                                new String[][]{
                                    <xsl:for-each select="$scopeLayout/objects[name=$terrainSourceName or name=$terrainSource/objects/name]">
                                        <xsl:variable name="terrainType" select="name"/>
                                        <xsl:for-each select="variables[not(children)] | variables/children[not(children)]">
                                            {"<xsl:value-of select="$terrainType"/>","<xsl:if test="self::children"><xsl:value-of select="../name"/>.</xsl:if><xsl:value-of select="name"/>","<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>"},
                                        </xsl:for-each>
                                    </xsl:for-each>
                                });
                        </xsl:when>
                        <xsl:when test="$gridOwner and $scopeLayout/objects/behaviors/type='LinkTools::LinkPathFinding' and
                                type/value='LinkedObjects::LinkObjects' and ../conditions[type/value='CollisionPoint'] and
                                (parameters[2]=$gridLoop or parameters[3]=$gridLoop)">
                            return this.instruction.executeLinkSource(layers,
                                <xsl:value-of select="count($gridOwner/preceding::objects) + count($gridOwner/preceding::objectsGroups)"/>);
                        </xsl:when>
                        <xsl:when test="$contactAnimation or $distanceAction">return this.instruction.execute();</xsl:when>
                        <xsl:when test="type/value='GroupExists'">
                            return <xsl:if test="type/inverted='true'">!</xsl:if>this.instruction.storagePicked(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION,layers);
                        </xsl:when>
                        <xsl:when test="type/value='ReadNumberFromStorage' or type/value='ReadStringFromStorage' or type/value='DeleteFichier' or type/value='LireFichierTxt' or type/value='EcrireFichierTxt' or type/value='LireFichierExp' or type/value='EcrireFichierExp'">
                            return this.instruction.storagePicked(this.abeClientInformation,layers);
                        </xsl:when>
                        <xsl:when test="type/value='SaveState::CreateGameSaveStateInStorage' or type/value='SaveState::RestoreGameSaveStateFromStorage' or type/value = 'LoadFile' or type/value = 'ReadNumberFromStorage' or type/value='ReadStringFromStorage' or type/value='DeleteFichier' or type/value='LireFichierTxt' or type/value='EcrireFichierTxt' or type/value = 'LireFichierExp' or type/value = 'EcrireFichierExp' or type/value='SendAsyncRequest'">return this.process();</xsl:when>
                        <xsl:when test="type/value='SetAnimationName' and ../conditions[type/value='Opacity'] and ../conditions[type/value='CollisionNP'] and ../actions[type/value='SetAnimationName']">return this.instruction.execute();</xsl:when>
                        <!-- Dropped and CollisionNP already selected the released layer.
                             A later Create may have left a different instance in the temporary object slot. -->
                        <xsl:when test="type/value='Delete' and ../conditions[type/value='DraggableBehavior::Dropped' and parameters[1]=current()/parameters[1]] and ../conditions[type/value='CollisionNP' and parameters[1]=current()/parameters[1]]">return this.instruction.execute();</xsl:when>
                        <xsl:otherwise>return this.instruction.executePicked(layers);</xsl:otherwise>
                    </xsl:choose>
                }

                @Override
                public boolean processMotion(final MotionGestureEvent event, final MotionGestureInput previous) throws Exception {
                    <xsl:choose>
                        <xsl:when test="type/value='MouseButtonFromTextPressed' and not(../events) and ../actions[type/value='CreateByName' and contains(parameters[3],'.Animation::') and parameters[2]=ancestor::layouts[1]/objectsGroups/name]">
                            // Held placement is evaluated once per tick, after the preview has snapped.
                            return false;
                        </xsl:when>
                        <xsl:otherwise>return this.process();</xsl:otherwise>
                    </xsl:choose>
                }
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="instructionConditionGDNode">
        <xsl:param name="layoutIndex"/>
        <xsl:param name="forExtension"/>
        <xsl:variable name="id" select="number(substring(generate-id(), 2) - 65536)"/>
        <xsl:text>&#10;</xsl:text>
        <xsl:if test="contains($forExtension, 'found')">public </xsl:if>final GDNode NODE_<xsl:value-of select="$id"/> = new GDNode(<xsl:value-of select="$id"/>) {
            private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
            <xsl:if test="not(contains($forExtension, 'found'))">
                private final GD<xsl:value-of select="$layoutIndex"/>SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex"/>SpecialAnimationGlobals.getInstance();
            </xsl:if>
            <xsl:call-template name="instructionMethods">
                <xsl:with-param name="forExtension" select="$forExtension"/>
            </xsl:call-template>
        };
        <xsl:if test="not(contains($forExtension, 'found'))">
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$id"/>] != null) {
                throw new IllegalStateException("Duplicate condition <xsl:value-of select="$id"/>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$id"/>] = NODE_<xsl:value-of select="$id"/>;
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
