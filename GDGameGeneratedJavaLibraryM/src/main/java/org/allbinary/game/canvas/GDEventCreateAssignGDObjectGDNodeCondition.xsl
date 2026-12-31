<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >

    <xsl:import href="./GDInstructionGDNode.xsl" />
    <xsl:import href="./condition/GDLeaderboardsIsLeaderboardViewLoadedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDTextContainerCapabilityTextContainerBehaviorValueConditionGDNode.xsl" />
    <xsl:import href="./condition/GDTextInputTextInputObjectIsInputSubmittedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDJSONGroupExistsConditionGDNode.xsl" />
    <xsl:import href="./condition/GDOnceConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAlwaysConditionGDNode.xsl" />
    <xsl:import href="./condition/GDLinkedObjectsPickObjectsLinkedToConditionGDNode.xsl" />
    <xsl:import href="./condition/GDOrConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAndConditionGDNode.xsl" />
    <xsl:import href="./condition/GDMusicPlayingConditionGDNode.xsl" />
    <xsl:import href="./condition/GDMusicStoppedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSoundPlayingConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSoundStoppedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSoundPausedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDLayerVisibleConditionGDNode.xsl" />
    <xsl:import href="./condition/GDBehaviorActivatedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAnyKeyPressedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDKeyFromTextPressedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDKeyFromTextReleasedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAnyKeyReleasedConditionGDNodeConditionGDNode.xsl" />
    <xsl:import href="./condition/GDKeyPressedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDKeyReleasedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDIsTouchConditionGDNode.xsl" />
    <xsl:import href="./condition/GDIsMultitouchConditionGDNode.xsl" />
    <xsl:import href="./condition/GDCanAutoHideConditionGDNode.xsl" />
    <xsl:import href="./condition/GDTimerConditionGDNode.xsl" />
    <xsl:import href="./condition/GDObjectTimerConditionGDNode.xsl" />
    <xsl:import href="./condition/GDPosXConditionGDNode.xsl" />
    <xsl:import href="./condition/GDPosYConditionGDNode.xsl" />
    <xsl:import href="./condition/GDNbObjetConditionGDNode.xsl" />
    <xsl:import href="./condition/GDOpacityConditionGDNode.xsl" />
    <xsl:import href="./condition/GDObjectVariableChildCountConditionGDNode.xsl" />
    <xsl:import href="./condition/GDVarGlobalConditionGDNode.xsl" />
    <xsl:import href="./condition/GDNumberObjectVariableConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSceneInstancesCountConditionGDNode.xsl" />
    <xsl:import href="./condition/GDGlobalVariableAsBooleanConditionGDNode.xsl" />
    <xsl:import href="./condition/GDGlobalVariableChildExistsConditionGDNode.xsl" />
    <xsl:import href="./condition/GDVarSceneConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSourisSurObjetConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSourisBoutonConditionGDNode.xsl" />
    <xsl:import href="./condition/GDMouseButtonPressedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDMouseButtonReleasedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDIsMouseWheelScrollingUpConditionGDNode.xsl" />
    <xsl:import href="./condition/GDIsMouseWheelScrollingDownConditionGDNode.xsl" />
    <xsl:import href="./condition/GDDepartSceneConditionGDNode.xsl" />
    <xsl:import href="./condition/GDNumberVariableConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSceneVariableAsBooleanConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSceneVariableAsTextConditionGDNode.xsl" />
    <xsl:import href="./condition/GDPopStartedTouchConditionGDNode.xsl" />
    <xsl:import href="./condition/GDPopEndedTouchConditionGDNode.xsl" />
    <xsl:import href="./condition/GDVelocityConditionGDNode.xsl" />
    <xsl:import href="./condition/GDObjectVariableAsBooleanConditionGDNode.xsl" />
    <xsl:import href="./condition/GDDistanceConditionGDNode.xsl" />
    <xsl:import href="./condition/GDCompareNumbersConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSpriteMultitouchJoystickIsPressedConditionProcess.xsl" />
    <xsl:import href="./condition/GDPanelSpriteSliderPanelSpriteSliderValueConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSystemInfoIsNativeMobileAppConditionGDNode.xsl" />
    <xsl:import href="./condition/GDSystemInfoIsNativeDesktopAppConditionGDNode.xsl" />
    <xsl:import href="./condition/GDStringVariableConditionGDNode.xsl" />
    <xsl:import href="./condition/GDCompareStringsConditionGDNode.xsl" />
    <xsl:import href="./condition/GDIsStoppedVelocityConditionGDNode.xsl" />
    <xsl:import href="./condition/GDDraggableBehaviorDraggedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDDraggableBehaviorDroppedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDScrollbarScrollbarIsScrollingRequiredConditionGDNode.xsl" />
    <xsl:import href="./condition/GDScrollbarScrollbarIsThumbDraggedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDResizableCapabilityResizableBehaviorHeightConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAnimationHasAnimationEndedConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAnimationElapsedTimeConditionGDNode.xsl" />
    <xsl:import href="./condition/GDFileSystemPathExistsConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAdvancedHTTPResponseSuccessConditionGDNode.xsl" />
    <xsl:import href="./condition/GDAdvancedHTTPResponseStatusCodeConditionGDNode.xsl" />
    
    <xsl:template name="eventsCreateAssignGDObjectGDNodesCondition2" >
        <xsl:param name="caller" />
        <xsl:param name="totalRecursions" />
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="thisNodeIndex" />
        <xsl:param name="instancesAsString" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />
        <xsl:param name="conditionEventPosition" />
        <xsl:param name="hasParentOnceCondition" />
        <xsl:param name="alreadyUsedCondition" />
        <xsl:param name="eventAsString" />
        <xsl:param name="actionAsStringsStrings" />
        <xsl:param name="logString" />
        <xsl:param name="parentEventType" />

                <xsl:variable name="nodeList" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="conditionNodeIndex" select="number(substring(generate-id(), 2) - 65536)" />
        
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" />

                <xsl:choose>
                <xsl:when test="self::conditions and ../actions[type/value='ClearForces'] and not(../events)
                        and ../conditions[type/value='KeyPressed'] and ../conditions[type/value='MouseButtonPressed']
                        and not(../conditions[not(type/inverted='true') or (type/value!='KeyPressed' and type/value!='MouseButtonPressed')])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <!-- Keep namespaced operands inside the instruction evaluator. -->
                <xsl:when test="$typeValue='LinkTools::LinkPathFinding::HasReachedNode' or $typeValue='LinkTools::LinkPathFinding::HasReachedDestination'
                        or $typeValue='LinkTools::LinkPathFinding::IsMoving' or $typeValue='ResizableCapability::ResizableBehavior::Width' or $typeValue='ResizableCapability::ResizableBehavior::Height'
                        or $typeValue='Absorbus::AreGoingNearer' or $typeValue='PinchGesture::IsPinching'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='Turret::Turret::IsMoving' or starts-with($typeValue,'LinkTools::CanReach') or starts-with($typeValue,'Video::') or $typeValue='GlobalVariableAsBoolean'
                        or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'.String()')])
                        or ($typeValue='VarScene' and contains(parameters[3],'.String()'))
                        or ($typeValue='VarSceneTxt' and contains(parameters[1],'.') and (parameters[2]='=' or parameters[2]='!='))
                        or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'.ItemLevel(') or contains(.,'.Money(')])
                        or ($typeValue='PosY' and contains(parameters[3],'.BoundingBoxBottom()'))
                        or ($typeValue='BuiltinCommonInstructions::CompareStrings' and parameters[contains(.,'.FailureReason()') or contains(.,'.SelectedItem()')])
                        or ($typeValue='VarScene' and contains(parameters[3],'Variable('))
                        or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'.JoystickAngle()')])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='NbObjet' and ancestor::layouts[1]/variables/name=parameters[3])
                        or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and ancestor::events/variables/name=parameters[3])
                        or ($typeValue='VarObjet' and ancestor::layouts[1]/objects[name=current()/parameters[1]]/variables[name=current()/parameters[2] and type='string'])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='PosX' or $typeValue='PosY') and contains(parameters[3],'.Variable('))
                        or ($typeValue='SceneVariableAsBoolean' and ancestor::layouts[1]/variables[type='number']/name=parameters[1])
                        or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'CameraZoom(')])
                        or ($typeValue='VarObjet' and ancestor::events/variables[contains(concat(' ',normalize-space(translate(current()/parameters[4],'()+-*/,','       ')),' '),concat(' ',name,' '))])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='VarSceneTxt' or $typeValue='VarScene') and (not(ancestor::layouts[1]/variables/name=parameters[1]) or contains(parameters[3],'VariableChildCount(')))
                        or ($typeValue='VarObjet' and /game/objects/name=parameters[1] and not(/game/objects[name=current()/parameters[1]]/variables/name=parameters[2]))
                        or ($typeValue='BooleanObjectVariable' and (/game/objectsGroups/name=parameters[1] or not(ancestor::layouts[1]/objects[name=current()/parameters[1]]/variables/name=parameters[2])))
                        or (($typeValue='StringVariable' or $typeValue='BooleanVariable') and ancestor::externalEvents)
                        or ($typeValue='NbObjet' and contains(parameters[3],'Count('))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <!-- Inlined external actions can refer to a group from the sheet's
                     associated layout. Resolve against the caller's actual lists. -->
                <xsl:when test="$typeValue='CancellableDraggable::CancellableDraggable::DraggingIsCancelled' or
                        starts-with($typeValue,'PlayingCard::PlayingCard::Check') or $typeValue='ObjectStack::ObjectStack::CheckHeight'
                        or $typeValue='DungeonGenerator::IsRoomEntrance'
                        or ($typeValue='CollisionNP' and ancestor::externalEvents and /game/objects/name=parameters[1] and ../../conditions[type/value='IsCursorOnObject' and parameters[1]=current()/parameters[1]])
                        or ($typeValue='NumberObjectVariable' and contains(parameters[4],'PlayingCard::'))
                        or ($typeValue='CollisionNP' and ancestor::events[type='BuiltinCommonInstructions::Group']/name=/game/externalEvents/name and /game/layouts/objectsGroups/name=parameters[position() &lt; 3])
                        or ($typeValue='KeyFromTextPressed' and /game/variables[type='string']/name=parameters[2])
                        or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'mod(') and contains(.,'.Variable(')])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="ancestor::externalEvents and
                        (($typeValue='CollisionNP' and /game/layouts[name=current()/ancestor::externalEvents[1]/associatedLayout]/objectsGroups/name=current()/parameters[position() &lt; 3])
                        or $typeValue='NumberObjectVariable')">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="parameters[contains(.,'::this.gdUtil.')] or
                        (($typeValue='PosX' or $typeValue='PosY') and /game/objectsGroups/name=parameters[1]) or
                        ($typeValue='CollisionNP' and (/game/objectsGroups/name=parameters[1] or /game/objectsGroups/name=parameters[2])) or
                        $typeValue='GlobalVolume' or $typeValue='Toolbar::SelectedTool' or $typeValue='SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked' or
                        $typeValue='SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked' or $typeValue='SpriteToggleSwitch::SpriteToggleSwitch::IsHovered'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="starts-with($typeValue, 'DialogueTree::') or
                        ($typeValue='CollisionNP' and ../actions[type/value='DialogueTree::StartDialogueFromBranch' and contains(parameters[1],concat(current()/parameters[2],'.VariableString('))])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <!-- Compare shared delays with the scene clock that ResetTimer resets.
                     The wall clock advances even before the first playable frame. -->
                <xsl:when test="$typeValue='Timer' and ancestor::externalEvents[1]//actions[type/value='ResetTimer' and parameters[2]=current()/parameters[3]]
                        and ancestor::externalEvents[1]//*[type/value='Timer' and parameters[3]=current()/parameters[3] and parameters[2]!=current()/parameters[2]]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='ResizableCapability::ResizableBehavior::Width' or $typeValue='ResizableCapability::ResizableBehavior::Height') and
                        ../actions[type/value='RenderToSprite::RenderObject']/parameters[2]=parameters[1]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="contains($forExtension,'found') and
                                ($typeValue='Physics3D::PhysicsCharacter3D::IsJumping' or $typeValue='Scene3D::Base3DBehavior::Z' or $typeValue='ResizableCapability::ResizableBehavior::Width')">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='KeyFromTextPressed' and (/game/variables | ancestor::layouts[1]/variables)[type='structure']/name=substring-before(parameters[2],'.')) or
                                ($typeValue='BooleanVariable' and /game/variables[type='structure']/name=substring-before(parameters[1],'.'))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <!-- A group's representative and scene variables are resolved by instruction operands. -->
                <xsl:when test="($typeValue='PosX' or $typeValue='PosY') and
                                ancestor::layouts[1]/objectsGroups/name=substring-before(parameters[3],'.')">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='ObjectVariableChildCount' or $typeValue='BooleanObjectVariable') and
                                ancestor::layouts[1]/objectsGroups/name=parameters[1] and contains(parameters[2],'.')) or
                                ($typeValue='StringVariable' and contains(parameters[3],'ObjectVarToJSON(')) or
                                ($typeValue='TextContainerCapability::TextContainerBehavior::Value' and ancestor::layouts[1]/objectsGroups/name=substring-before(parameters[4],'.') and contains(substring-after(parameters[4],'.'),'.'))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='BuiltinCommonInstructions::CompareNumbers' and
                                parameters[normalize-space(substring-before(substring-after(.,'StrLength('),')'))=ancestor::events/variables[type='string']/name]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="starts-with($typeValue,'MousePointerLock::') or starts-with($typeValue,'CharacterSelector::CharacterSelector::')
                        or (ancestor::layouts[1]/objects[type='Objectives::ObjectiveTracker'] and
                            (starts-with($typeValue,'InventoryUI::') or starts-with($typeValue,'Objectives::') or starts-with($typeValue,'PauseMenu::PauseDialog::')))
                        or $typeValue='GamepadTester::GamepadTester::PlayerId' or $typeValue='WeaponHUD::WeaponHUD::WasWeaponChanged' or
                            $typeValue='FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd' or
                            starts-with($typeValue,'UpgradePicker::UpgradePicker::') or $typeValue='GameOverDialog::GameOverDialog::IsRetryClicked' or
                        (starts-with($typeValue,'DialogueBox::DialogueBox::') and not(contains($forExtension,'found')))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="ancestor::layouts[1]/objects[gdDialog] and (starts-with($typeValue,'SettingsDialog::') or starts-with($typeValue,'PauseMenu::PauseDialog::'))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='StringVariable' and contains(parameters[1],'].')) or
                                ($typeValue='NumberObjectVariable' and (contains(parameters[4],'::') or ancestor::events/conditions[(type/value='Physics2::Collision' or type/value='Physics2::CollisionStarted') and (parameters[1]=current()/parameters[1] or parameters[3]=current()/parameters[1])])) or
                                ($typeValue='NumberObjectVariable' and (ancestor::layouts[1]/variables/name=parameters[4] or /game/variables/name=parameters[4] or ancestor::events/variables/name=parameters[4] or ancestor::events/actions[type/value='SetNumberVariable']/parameters[1]=parameters[4])) or
                                ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'LastPressedKey(')]) or
                                ($typeValue='TextContainerCapability::TextContainerBehavior::Value' and starts-with(parameters[4], concat(parameters[1],'.')))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='TextContainerCapability::TextContainerBehavior::Value' and ancestor::layouts[1]/variables[type='structure' and name=substring-before(current()/parameters[4],'.')]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='KeyPressed' or $typeValue='SourisBouton' or $typeValue='MouseButtonPressed') and ../self::events[events and not(actions) and conditions[type/value='KeyPressed'] and not(conditions[type/value!='KeyPressed' and type/value!='SourisBouton' and type/value!='MouseButtonPressed']) and ancestor::layouts/objects/behaviors/type='PlatformBehavior::PlatformerObjectBehavior']">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='MouseButtonPressed' or $typeValue='IsCursorOnObject' or $typeValue='CollisionNP') and ../conditions[type/value='MouseButtonPressed'] and ../conditions[type/value='IsCursorOnObject'] and ../conditions[type/value='CollisionNP'] and ../conditions[type/value='BuiltinCommonInstructions::Once']">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='BuiltinCommonInstructions::Not' and count(subInstructions)=1 and (subInstructions/type/value='IsCursorOnObject' or subInstructions/type/value='CollisionPoint' or subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or ($typeValue='MouseButtonFromTextPressed' and (parent::conditions[type/value='BuiltinCommonInstructions::Or'] or ../conditions/subInstructions/type/value='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed')) or $typeValue='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='BuiltinCommonInstructions::Not' and count(subInstructions)=2
                    and not(subInstructions/type/inverted='true')
                    and subInstructions[type/value='Visible']/parameters[1]=subInstructions[type/value='IsCursorOnObject']/parameters[1]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='CollisionNP' and ../../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=current()/parameters[2]]
                                and ../events/events[type='BuiltinCommonInstructions::ForEach' and object=current()/parameters[2]]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='SpriteToggleSwitch::SpriteToggleSwitch::IsChecked' or $typeValue='DraggablePhysics::DraggablePhysics::IsBeingDragged'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="../conditions[type/value='CollisionNP'] and not(../conditions[type/value!='CollisionNP' or parameters[1]!=current()/parameters[1]]) and parameters[1]=ancestor::layouts[1]/objects[behaviors[type='PlatformBehavior::PlatformerObjectBehavior' and ignoreDefaultControls='true']]/name and not(../actions[parameters[1]!=current()/parameters[1] or (type/value!='ModVarObjet' and not(starts-with(type/value,'PlatformBehavior::Simulate')))]) and not(../events)">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='CollisionNP' and ../actions/parameters[contains(.,'Count(')]) or ($typeValue='BuiltinCommonInstructions::Not' and count(subInstructions)=1 and subInstructions/type/value='CollisionNP')">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='KeyPressed' or $typeValue='MouseButtonPressed') and parent::events[conditions[type/value='KeyPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and not(conditions[not(type/value='KeyPressed' or type/value='MouseButtonPressed' or type/value='BuiltinCommonInstructions::Once')]) and not(events) and actions and not(actions[not(type/value='Hide' or type/value='Show' or starts-with(type/value,'BBText::'))])]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='MouseButtonPressed' or $typeValue='IsCursorOnObject') and parent::events[count(conditions)=4 and conditions[type/value='MouseButtonPressed'] and conditions[type/value='IsCursorOnObject'] and conditions[type/value='VarObjetTxt' and parameters[1]=../conditions[type/value='IsCursorOnObject']/parameters[1]] and conditions[type/value='BuiltinCommonInstructions::Once'] and not(events)]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='KeyFromTextPressed' and (self::subInstructions or contains(parameters[2],'VariableString(') or ../actions[type/value='Physics2::ApplyPolarForce' or type/value='Physics2::ApplyTorque'])) or
                         $typeValue='Gamepads::C_Controller_X_is_connected' or $typeValue='Gamepads::C_Controller_type' or
                         $typeValue='VoiceRecognition::OnError' or $typeValue='VoiceRecognition::OnSuccess' or
                         $typeValue='Gamepads::C_Any_Button_pressed' or $typeValue='Gamepads::C_Button_released' or $typeValue='Gamepads::StickForce' or
                         $typeValue='SpriteMultitouchJoystick::StickForce' or $typeValue='SpriteMultitouchJoystick::StickAngle' or
                         $typeValue='Gamepads::IsButtonJustPressed' or
                         $typeValue='Gamepads::C_any_button_released' or
                         $typeValue='CursorMovement::CursorStayStill' or $typeValue='CursorMovement::CursorIsMoving' or
                         $typeValue='Player::IsSteppingOnFloor' or
                         $typeValue='Gamepads::C_Axis_pushed' or $typeValue='Gamepads::C_Button_pressed' or
                         $typeValue='SpriteMultitouchJoystick::HasTouchStartedOnScreenSide' or
                         $typeValue='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way' or (/game/properties/fingerControls = 'true' and $typeValue='SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way') or $typeValue='MultitouchJoystick::MultitouchJoystick::IsPressed' or $typeValue='MultitouchJoystick::MultitouchButton::IsPressed' or $typeValue='MultitouchJoystick::MultitouchButton::IsReleased' or $typeValue='SpriteMultitouchJoystick::IsDirectionPushed4Way' or $typeValue='SpriteMultitouchJoystick::IsButtonPressed' or
                         (ancestor::layouts and /game/eventsFunctionsExtensions[name=substring-before($typeValue,'::')]/eventsBasedBehaviors[name=substring-before(substring-after($typeValue,'::'),'::')]/eventsFunctions[name=substring-after(substring-after($typeValue,'::'),'::') and (functionType='Condition' or functionType='ExpressionAndCondition') and not(.//actions[type/value='Wait'])])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='NbObjet' and ancestor::layouts[1]/objects[name=current()/parameters[1]] and ancestor::events/conditions[type/value='BuiltinCommonInstructions::Once']) or
                                (($typeValue='VarObjet' or $typeValue='NumberObjectVariable') and ../actions[type/value='Delete' and parameters[1]=current()/parameters[1]] and not(../conditions[type/value='CollisionNP'])) or
                                ($typeValue='CollisionNP' and ../conditions[type/value='Raycast' or type/value='RaycastToPosition'] and ../actions[type/value='LinkedObjects::LinkObjects']) or
                                ($typeValue='LinkedObjects::PickObjectsLinkedTo' and ../conditions[type/value='PickAllInstances' or type/value='BuiltinCommonInstructions::Or']) or $typeValue='Inventories::HasItem' or $typeValue='ObjectStack::ContainsAt' or $typeValue='ObjectStack::Contains' or $typeValue='ObjectStack::HasOnTop' or $typeValue='ObjectStack::ContainsBetween' or $typeValue='ObjectStack::ObjectStack::IsEmpty' or contains('|PickRandomInstance|AjoutHasard|BoundingBoxCenterX|BoundingBoxCenterY|BoundingBoxLeft|BoundingBoxRight|BoundingBoxTop|BoundingBoxBottom|EstTourne|',concat('|',$typeValue,'|')) or
                                (($typeValue='PosX' or $typeValue='PosY') and ancestor::events[conditions[contains('|PickRandomInstance|AjoutHasard|BoundingBoxCenterX|BoundingBoxCenterY|BoundingBoxLeft|BoundingBoxRight|BoundingBoxTop|BoundingBoxBottom|EstTourne|',concat('|',type/value,'|'))] or actions[type/value='PickRandomInstance' or type/value='AjoutHasard']])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <!-- A trailing Or dispatches the actions after its alternatives match.
                     The mouse condition in front of it must only test the button. -->
                <xsl:when test="$typeValue='IsCursorOnObject' and type/inverted='true' and ../conditions[type/value='MouseButtonFromTextReleased' or type/value='MouseButtonReleased'] and ../conditions[type/value='Visible' or type/value='Invisible']">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged' or
                        ($typeValue='NbObjet' and (contains(parameters[3],'.Value(') or ancestor::events/conditions[type/value='Raycast' or type/value='RaycastToPosition'])) or
                        (($typeValue='VarObjet' or $typeValue='LinkedObjects::PickObjectsLinkedTo') and
                         (../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'] or ../actions[type/value='PathfindingBehavior::SetDestination'] or ../actions[type/value='AddForceAL' and contains(parameters[3],'.Value(')]))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='Checkbox::Checkbox::IsChecked' and ancestor::layouts//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera']">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='MouseButtonPressed' and
                        (../conditions[type/value='CompareTimer' or type/value='CompareObjectTimer'] or ../actions[type/value='FireBullet::FireBullet::FireTowardPosition'] or
                         (self::conditions and ../conditions[last()][type/value='BuiltinCommonInstructions::Or']))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='KeyPressed' and count(../conditions)=2 and ../conditions[type/value='BuiltinCommonInstructions::Once'] and ../actions[type/value='PlatformBehavior::SetCanJump' or type/value='Checkpoints::LoadCheckpoint'] and not(../events)">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='KeyPressed' or $typeValue='AnyKeyPressed' or $typeValue='NbObjet') and ../self::events[count(actions)=1 and not(events) and actions[type/value='AddForceVers' or type/value='AddForceTowardObject' or type/value='CurvedMovement::SpeedPathMovement::AccelarateAt' or (type/value='AddForceAL' and parameters[4]!='1')] and conditions[type/value='KeyPressed' or type/value='AnyKeyPressed']]) or
                                ($typeValue='NbObjet' and ancestor::events/conditions[type/value='SourisBouton'])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="contains('|SwipeGesture::IsSwipeInProgress|SwipeGesture::HasSwipeJustEnded|SwipeGesture::SwipeDirection_4way|SwipeGesture::Distance|SwipeGesture::Duration|',concat('|',$typeValue,'|')) or $typeValue='HasAnyTouchOrMouseStarted' or $typeValue='Physics2::IsStatic' or $typeValue='Physics2::LinearVelocityLength' or $typeValue='Physics2::JointReactionForce' or
                                ($typeValue='VarObjet' and ../actions[starts-with(type/value,'Physics2::')] and
                                (../actions[starts-with(type/value,'Physics2::Add')] or contains(parameters[4],'.Variable(') or ancestor::layouts/objectsGroups/name=parameters[1]))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='DraggableBehavior::Dragged' or $typeValue='DraggableBehavior::Dropped') and
                        (ancestor::layouts[1]/objectsGroups/name=parameters[1] or ancestor::layouts[1]/objects/behaviors[type='PlatformerTrajectory::PlatformerEvaluator'])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='ObjectTimerPaused' or ($typeValue='VarObjet' and contains(parameters[4],'.Variable(') and ../actions/parameters[contains(.,'.ObjectTimerElapsedTime(')]) or
                            (($typeValue='IsCursorOnObject' or $typeValue='SourisSurObjet') and ../actions[type/value='UnPauseObjectTimer' or type/value='PauseObjectTimer'])">
                    <xsl:call-template name="instructionConditionGDNode">
                       <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                       <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='CollisionNP' and ../actions[type/value='Sticker::Sticker::Stick']) or $typeValue='Sticker::IsStuck' or $typeValue='Sticker::Sticker::IsStuck' or ($typeValue='KeyReleased' and (parameters[2]='Back' or parameters[2]='Delete') and ../conditions[type/value='PickRandomInstance'])">
                    <xsl:call-template name="instructionConditionGDNode">
                       <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                       <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='BooleanObjectVariable' and ../../conditions[type/value='ButtonStates::ButtonFSM::IsClicked' and parameters[1]=current()/parameters[1]]) or
                        ($typeValue='BooleanObjectVariable' and ancestor::events[conditions[type/value='MouseButtonPressed'] and
                                   actions[type/value='SetBooleanObjectVariable' and parameters[1]=current()/parameters[1] and parameters[3]='Toggle']]) or
                        ($typeValue='BooleanObjectVariable' and ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=current()/parameters[1]] and
                                      following-sibling::conditions[type/value='CollisionNP' and parameters[2]=current()/parameters[1]]) or
                        ($typeValue='BooleanObjectVariable' and following-sibling::conditions[type/value='PickRandomInstance' and parameters[2]=current()/parameters[1]]) or
                        (($typeValue='BooleanObjectVariable' or $typeValue='NumberObjectVariable') and ancestor::events/conditions[type/value='PickNearest'])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='Opacity' or $typeValue='CollisionNP') and ../conditions[type/value='Opacity'] and ../conditions[type/value='CollisionNP'] and ../actions[type/value='SetAnimationName']">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(ancestor::events[conditions[type/value='MouseButtonPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and conditions[type/value='IsCursorOnObject']/parameters[1]=ancestor::layouts[1]/objectsGroups/name] and contains('|AnimationName|VarObjet|VarObjetTxt|',concat('|',$typeValue,'|'))) or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'AngleBetweenPositions(') or contains(.,'.AngleToObject(')]) or $typeValue='Checkpoints::CheckpointExist' or $typeValue='TopDownMovementBehavior::XVelocity' or $typeValue='TopDownMovementBehavior::YVelocity'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='CollisionNP' and ../actions[type/value='Delete'] and parameters[2]=ancestor::layouts[1]/objects[animations/directions/sprites[hasCustomCollisionMask='true' and count(customCollisionMask) &gt; 1]]/name) or ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'pow(') or (contains(.,'.Variable(') and contains(.,'*'))]) or $typeValue='LevelSelector::LevelSelector::IsAnyLevelChosen' or $typeValue='HasNoForces' or ($typeValue='Opacity' and ancestor::layouts[1]/objectsGroups/name=parameters[1]) or
                            ($typeValue='Distance' and (/game/layouts/objectsGroups/name=parameters[position() &lt;= 2] or /game/objectsGroups/name=parameters[position() &lt;= 2] or ../subInstructions[type/value='LinkedObjects::PickObjectsLinkedTo'] or ancestor::events/conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=current()/parameters[2]])) or
                            ($typeValue='LinkedObjects::PickObjectsLinkedTo' and (self::subInstructions or ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'][2] or /game/layouts/objectsGroups/name=parameters[3] or
                                    ../conditions[type/value='ObjectTimer' or type/value='BuiltinCommonInstructions::Once']))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='Physics2::CollisionStarted' or $typeValue='Physics2::Collision' or (($typeValue='MouseButtonPressed' or $typeValue='IsCursorOnObject' or $typeValue='MouseButtonReleased' or $typeValue='SourisBouton' or $typeValue='SourisSurObjet' or $typeValue='VarScene') and ../self::events[conditions[type/value='SourisBouton' or type/value='MouseButtonPressed' or type/value='SourisSurObjet' or type/value='IsCursorOnObject' or type/value='MouseButtonReleased'] and (.//actions[starts-with(type/value,'Physics2::')] or (ancestor::layouts/objects/behaviors/type='Physics2::Physics2Behavior' and conditions[type/value='MouseButtonReleased'])) and not(conditions[type/value='BuiltinCommonInstructions::Once'])])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <!-- The enclosing event dispatches nested ForEach nodes. Use a pure count predicate here. -->
                <xsl:when test="($typeValue='IsCursorOnObject' and ../actions[type/value='SetAnimationName'] and ../conditions[type/value='IsCursorOnObject'] and ancestor::events/conditions[type/value='MouseButtonPressed']) or (($typeValue = 'IsCursorOnObject' or $typeValue = 'VarScene') and ../conditions[type/value='Animation'] and ../conditions[type/value='IsCursorOnObject'] and ancestor::events/conditions[type/value='MouseButtonReleased']) or $typeValue = 'PathfindingBehavior::Speed' or $typeValue = 'PathfindingBehavior::PathFound' or
                                $typeValue = 'CameraAngle' or $typeValue = 'IsMouseInsideCanvas' or
                                $typeValue = 'CameraBorderLeft' or $typeValue = 'CameraBorderRight' or
                                $typeValue = 'CameraBorderTop' or $typeValue = 'CameraBorderBottom'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[starts-with(.,'Count(') or starts-with(.,'this.gdUtil.Count(')]) or
                                ($typeValue='SceneInstancesCount' and contains(parameters[4],'.Value()'))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SceneInstancesCount' and (key('objectsGroupsByName', string(parameters[2])) or ../events[type='BuiltinCommonInstructions::ForEach'] or contains(parameters[4],'SceneInstancesCount('))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='VarObjet' or $typeValue='CollisionNP') and ancestor::events[conditions[type/value='PlatformBehavior::IsOnFloor'] and conditions[type/value='VarObjet' and parameters[1]=../conditions[type/value='CollisionNP']/parameters[2]]]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='VarObjet' and contains(parameters[4],'.Variable(')">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue = 'PosX' or $typeValue = 'PosY') and (contains(parameters[3], '.Width(') or contains(parameters[3], '.Height(') or contains(parameters[3], '.PointX(') or contains(parameters[3], '.PointY(') or contains(parameters[3], '.Y()') or contains(parameters[3], '.X()') or ../conditions[type/value='PickedInstancesCount'] or ../actions/parameters[contains(., 'PickedInstancesCount(')])) or
                                $typeValue = 'PlatformBehavior::CanJump' or $typeValue = 'PlatformBehavior::IsFalling' or $typeValue = 'PlatformBehavior::IsOnLadder' or $typeValue = 'PlatformBehavior::IsOnFloor' or $typeValue = 'AdvancedJump::AdvancedJump::CanCoyoteJump' or
                                $typeValue = 'PlatformBehavior::IsJumping' or $typeValue = 'PlatformBehavior::IsMoving' or
                                $typeValue = 'PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle' or
                                $typeValue = 'Animation' or
                                $typeValue = 'ScalableCapability::ScalableBehavior::X' or $typeValue = 'ScalableCapability::ScalableBehavior::Y' or
                                $typeValue = 'TitleMenu::TitleMenu::WasAnyButtonClicked' or $typeValue = 'DeviceSensors::OrientationSensorActive' or $typeValue = 'BackButton::onBackButtonPressed' or
                                (self::subInstructions and ($typeValue = 'AnyKeyPressed' or $typeValue = 'KeyReleased' or $typeValue = 'MouseButtonReleased' or $typeValue = 'KeyPressed'
                                or $typeValue = 'MouseButtonPressed' or $typeValue = 'SourisSurObjet' or $typeValue = 'IsCursorOnObject')) or
                                $typeValue = 'TouchX' or $typeValue = 'TouchY' or $typeValue = 'HasTouchEnded' or
                                $typeValue = 'SystemInfo::HasTouchScreen' or $typeValue = 'SystemInfo::IsPreview' or
                                ($typeValue='AbilityBar::AbilityBar::WasTriggered' and ancestor::layouts/objects[abilityAtlas]/name=parameters[1]) or ($typeValue='ScoreCounter::ScoreCounter::Score' and ancestor::layouts/objects[scoreAtlas]/name=parameters[1]) or $typeValue = 'Tween::HasFinished' or $typeValue = 'Tween::IsPlaying' or $typeValue = 'Egal' or
                                $typeValue = 'ObjectVariableAsBoolean' or $typeValue = 'MouseX' or $typeValue = 'MouseY' or
                    $typeValue = 'SpineObject::SpineObject::Animation' or
                    $typeValue = 'FlippableCapability::FlippableBehavior::FlippedY' or
                    $typeValue = 'FlippableCapability::FlippableBehavior::FlippedX' or $typeValue = 'AnimatableCapability::AnimatableBehavior::Name' or
                                $typeValue = 'ButtonStates::ButtonFSM::IsPressed' or $typeValue = 'CollisionPoint' or
                                $typeValue = 'AnimationName' or starts-with($typeValue,'RectangleMovement::RectangleMovement::Is') or $typeValue='CurvedMovement::SpeedPathMovement::Speed' or $typeValue = 'TextObject::String' or $typeValue = 'CompareTimer' or $typeValue='RepeatEveryXSeconds::Repeat' or
                                $typeValue = 'TextInput::TextInputObject::Focused' or
                                $typeValue = 'TextInput::TextInputObject::IsInputSubmitted' or
                                $typeValue = 'TextInput::TextInputObject::Text' or
                                $typeValue = 'VarObjetTxt' or $typeValue = 'StringObjectVariable' or
                                $typeValue = 'VariableChildExists2' or
                                $typeValue = 'CenterX' or
                                $typeValue = 'SourisY' or
                                $typeValue = 'CompareArgumentAsNumber' or
                                $typeValue = 'PickedInstancesCount' or
                                $typeValue = 'HasAnyTouchStarted' or
                                $typeValue = 'CenterY' or
                                $typeValue = 'CameraCenterY' or $typeValue = 'CameraCenterX' or $typeValue = 'LayerTimeScale' or
                                $typeValue = 'IsEffectEnabled' or $typeValue='EffectCapability::EffectBehavior::IsEffectEnabled' or
                                $typeValue = 'SceneJustResumed' or
                                ($typeValue = 'Arret' and key('objectsGroupsByName', parameters[1])) or
                                $typeValue = 'Visible' or $typeValue = 'Invisible' or
                                $typeValue = 'AngleOfDisplacement' or
                                ($typeValue = 'BuiltinCommonInstructions::CompareNumbers' and contains(parameters[1], '.VariableChildCount(')) or
                                $typeValue = 'AnimationEnded' or $typeValue = 'AnimationEnded2'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="(self::whileConditions and ($typeValue = 'CollisionNP' or $typeValue = 'BooleanObjectVariable')) or
                                ($typeValue = 'BooleanObjectVariable' and ../type='BuiltinCommonInstructions::ForEach') or
                                $typeValue = 'Raycaster3D::RaycastFromCameraCenter' or $typeValue = 'RaycastToPosition' or $typeValue = 'Raycast' or
                                $typeValue = 'BoundingBoxBottom' or
                                $typeValue = 'Direction' or
                                $typeValue = 'Width' or
                                $typeValue = 'BoundingBoxCenterY' or
                                $typeValue = 'Height' or
                                $typeValue = 'IsTotalForceAngleAround' or
                                $typeValue = 'VariableChildCount' or $typeValue = 'SceneVariableChildCount' or
                                $typeValue = 'BoundingBoxRight' or
                                $typeValue = 'CursorX' or
                                $typeValue = 'TimeScale' or
                                $typeValue = 'KeyFromTextJustPressed'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='StringVariable' and ancestor::events/variables/name=parameters[1]) or $typeValue = 'AnyKeyReleased' or $typeValue = 'ButtonStates::ButtonFSM::IsHovered' or $typeValue = 'ButtonStates::ButtonFSM::IsClicked' or $typeValue = 'PanelSpriteButton::PanelSpriteButton::IsClicked' or $typeValue = 'PanelSpriteButton::PanelSpriteButton::IsPressed' or ($typeValue = 'BooleanVariable' and ancestor::events/variables/name = parameters[1]) or ($typeValue = 'BuiltinCommonInstructions::CompareStrings' and (contains(parameters[3], '].') or contains(parameters[1], 'ToString(') or (contains(parameters[1], '.ObjectName()') and ancestor::events/conditions/type/value = 'MouseButtonFromTextPressed')))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'Leaderboards::IsLeaderboardViewLoaded'" >
                    
                    <xsl:call-template name="leaderboardsIsLeaderboardViewLoadedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>
                
                <xsl:when test="contains('|Physics2::IsSleeping|Physics2::JointFirstObject|Physics2::PrismaticJointLimitsEnabled|Physics2::PrismaticJointMotorEnabled|Physics2::RevoluteJointLimitsEnabled|Physics2::RevoluteJointMotorEnabled|Physics2::WheelJointMotorEnabled|',concat('|',$typeValue,'|')) or $typeValue = 'PickNearest' or $typeValue = 'CompareObjectTimer' or $typeValue = 'TopDownMovementBehavior::IsMoving' or
                                $typeValue='NavMeshPathfinding::DestinationReached' or $typeValue='NavMeshPathfinding::PathFound' or $typeValue='CharacterMovement::IsMoving' or
                                ($typeValue='BehaviorActivated' and ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[name=current()/parameters[2]
                                    and (type='NavMeshPathfinding::NavMeshCharacterBehavior' or type='SmoothCamera::SmoothCamera' or type='SineMovement::SineMovement')]) or
                        $typeValue = 'OpacityCapability::OpacityBehavior::Value' or $typeValue = 'AnimatableCapability::AnimatableBehavior::Index' or
                        $typeValue = 'Tween::Exists' or ($typeValue = 'SceneVariableAsBoolean' and contains(parameters[1],'.')) or $typeValue = 'NumberVariable' or ($typeValue = 'TextContainerCapability::TextContainerBehavior::Value' and starts-with(parameters[4], '&quot;'))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='VarScene' and contains(parameters[3],'.MarchingSquaresBehavior::')) or
                        (starts-with($typeValue,'PathPainter::PathPainter::') and not(ancestor::eventsFunctionsExtensions)) or
                        ($typeValue='DraggableSliderControl::DraggableSliderControl::IsBeingDragged' and ancestor::layouts/objects/behaviors[type='RectangleMovement::RectangleMovement']) or
                        (ancestor::layouts/objects/behaviors[type='MarchingSquares::MarchingSquaresBehavior'] and
                        ($typeValue='DraggableSliderControl::DraggableSliderControl::IsBeingDragged' or
                         $typeValue='ToggleSwitch::ToggleSwitch::IsChecked' or $typeValue='SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled' or
                         starts-with($typeValue,'MarchingSquares::MarchingSquaresBehavior::') or
                         ($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'.Territory::')])))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'TextContainerCapability::TextContainerBehavior::Value'" >

                    <xsl:call-template name="textContainerCapabilityTextContainerBehaviorValueConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'TextInput::TextInputObject::IsInputSubmitted'" >

                    <xsl:call-template name="textInputTextInputObjectIsInputSubmittedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'GroupExists'" >

                    <xsl:call-template name="instructionConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'Inventory::Count'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Inventory::Has'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Inventory::IsFull'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Inventory::IsEquipped'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'TouchScreen::isAutoHide'" >
                    
                    <xsl:call-template name="canAutoHideConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'TouchScreen::isMultitouchSupported'" >
                    
                    <xsl:call-template name="multitouchConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'TouchScreen::isTouchSupported'" >
                    
                    <xsl:call-template name="touchConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'SystemInfo::IsNativeMobileApp' or $typeValue = 'SystemInfo::IsMobile'" >
                    
                    <xsl:call-template name="systemInfoIsNativeMobileAppConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'SystemInfo::IsNativeMobileApp'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'SystemInfo::IsNativeDesktopApp'" >
                    
                    <xsl:call-template name="systemInfoIsNativeDesktopAppConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>
                <xsl:when test="$typeValue = 'SystemInfo::IsWebGLSupported'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'SystemInfo::IsPreview'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'SystemInfo::HasTouchScreen'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'GetArgumentAsBoolean'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CompareArgumentAsString'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'MusicPlaying' or $typeValue = 'MusicPaused' or $typeValue = 'MusicChannelVolume' or $typeValue = 'SoundChannelVolume'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'MusicStopped'" >
                    
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    <xsl:call-template name="soundStoppedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>
                <xsl:when test="$typeValue = 'SoundPlaying' or $typeValue = 'SoundPaused' or $typeValue = 'SoundStopped'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'GlobalVolume'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'SoundCanalVolume'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'MusicCanalVolume'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='ButtonStates::ButtonFSM::IsIdle' or $typeValue='ButtonStates::ButtonFSM::IsPressedOutside' or
                        $typeValue='PanelSpriteButton::PanelSpriteButton::IsActivated' or
                        $typeValue='PanelSpriteButton::PanelSpriteButton::IsIdle' or $typeValue='PanelSpriteButton::PanelSpriteButton::IsHovered'">
                    <xsl:call-template name="instructionConditionGDNode"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'LayerVisible' or $typeValue = 'BBText::IsWrappingWidth' or $typeValue = 'SoundChannelPlayingOffset' or $typeValue = 'MusicChannelPlayingOffset' or $typeValue = 'SoundChannelPitch'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'MusicChannelPitch'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'Sprite'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'AnimStopped'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'AnimationEnded'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ScaleWidth'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ScaleHeight'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Opacity'" >
                    
                    <xsl:call-template name="opacityConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'LinkedObjects::PickObjectsLinkedTo'" >

                    <xsl:call-template name="linkedObjectsPickObjectsLinkedToConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>        

                <xsl:when test="$typeValue = 'FlippedX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'FlippedY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::ClearBetweenFrames'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::OutlineSize'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::FillOpacity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::OutlineOpacity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::AreCoordinatesRelative'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::ScaleX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::ScaleY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::FlippedX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                    
                <xsl:when test="$typeValue = 'PrimitiveDrawing::FlippedY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::CheckAntialiasing'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="($typeValue = 'PosX' or $typeValue = 'PosY') and ancestor::layouts/objectsGroups/name = parameters[1]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'PosX'" >

                    <xsl:call-template name="posXConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'PosY'" >
                    
                    <xsl:call-template name="posYConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="contains($forExtension,'found') and /game/eventsFunctionsExtensions[name=substring-before($typeValue,'::')]/eventsFunctions[name=substring-after($typeValue,'::') and functionType='Condition']">
                    <xsl:variable name="eventId" select="number(substring(generate-id(), 2) - 65536)"/>
                    public final GDNode NODE_<xsl:value-of select="$eventId"/> = new GDNode(<xsl:value-of select="$eventId"/>) {
                        @Override
                        public boolean processExtensionParams(final Object[] objects, final int[] ints, final long[] longs, final float[] floats) {
                            <xsl:for-each select="parameters">
                                <xsl:if test="starts-with(.,'&quot;') and substring(., string-length(.))='&quot;'">
                            objects[<xsl:value-of select="position() - 1"/>] = "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring(.,2,string-length(.)-2)"/></xsl:call-template>";
                                </xsl:if>
                            </xsl:for-each>
                            return <xsl:if test="type/inverted='true'">!</xsl:if>GDExtensionGDNodes.getInstance().<xsl:value-of select="translate($typeValue,':','_')"/>GDNode.processExtensionParams(objects,ints,longs,floats);
                        }
                    };
                </xsl:when>
                <xsl:when test="($typeValue='Timer' and (../conditions[type/value='SceneJustBegins' and type/inverted='true'] or contains(parameters[2],'Variable(') or (../conditions[type/value='BuiltinCommonInstructions::Once'] and ancestor::layouts//conditions[type/value='Timer' and parameters[3]=current()/parameters[3] and parameters[2]!=current()/parameters[2]]))) or ($typeValue='KeyFromTextReleased' and contains(parameters[2],'VariableString(')) or $typeValue = 'Angle' or $typeValue = 'TextObject::Opacity'" >
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'ZOrder' or ($typeValue='Distance' and ../conditions[type/value='ZOrder']) or ($typeValue='VarObjet' and ancestor::layouts[1]/objects[type='ParticleSystem::ParticleEmitter']/name=parameters[1])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="starts-with($typeValue,'RoomBasedCameraMovement::') or
                        ($typeValue='CollisionNP' and parameters[5] and count(../conditions)=1 and ../actions[type/value='Delete' and parameters[1]=current()/parameters[1]])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'PickedInstancesCount(')]) or
                        ($typeValue='CollisionNP' and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=current()/parameters[2]] and ../actions[type/value='Delete' and parameters[1]=current()/parameters[1]])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='DraggableBehavior::Dragged' and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name']) or
                        (($typeValue='DraggableBehavior::Dropped' or $typeValue='CollisionNP') and ../conditions[type/value='DraggableBehavior::Dropped'] and ../conditions[type/value='CollisionNP'] and ../actions[type/value='Delete'])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround' or
                        $typeValue='PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround' or
                        ($typeValue='TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsYesClicked' or $typeValue='TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsNoClicked') and parameters[1]=ancestor::layouts/objects[gdChoices]/name or
                        ($typeValue='BuiltinCommonInstructions::Or' and count(subInstructions)=2 and subInstructions[type/value='TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsYesClicked']/parameters[1]=subInstructions[type/value='TwoChoicesDialogBoxes::TwoChoicesDialogBox::IsNoClicked']/parameters[1] and subInstructions/parameters[1]=ancestor::layouts/objects[gdChoices]/name)">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='IsCursorOnObject' and ancestor::layouts[1]/objects/name=parameters[1] and ../../actions[type/value='PathfindingBehavior::SetDestination']">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="ancestor::layouts[1]/objects[gdChoices] and ($typeValue='BooleanObjectVariable' or ($typeValue='CollisionNP' and ../conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[2]]))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="ancestor::layouts[1]/objects[gdTiled]/name=parameters[1] and ($typeValue='TileMap::TilemapJsonFile' or $typeValue='TileMap::DisplayMode' or $typeValue='TileMap::LayerIndex')">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="ancestor::layouts[1]/objects[gdGrid] and ($typeValue='TileMapTools::TileIdAtObject' or ($typeValue='MouseButtonFromTextPressed' and ../conditions[type/value='TileMapTools::TileIdAtObject']))">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'Plan' or $typeValue = 'ScaleWidth'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'Layer'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                
                <xsl:when test="$typeValue = 'Arret'" >
                    <xsl:call-template name="isStoppedVelocityConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>

                <xsl:when test="$typeValue = 'Vitesse'" >
                    <xsl:call-template name="velocityConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>

                    
                    <xsl:when test="$typeValue = 'NbObjet'" >
                        //NbObjet - some are processed from eventsProcess
                        <xsl:call-template name="nbObjetConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="caller" >
                                <xsl:value-of select="$caller" />
                            </xsl:with-param>
                            <xsl:with-param name="conditionNodeIndex" >
                                <xsl:value-of select="$conditionNodeIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="thisNodeIndex" >
                                <xsl:value-of select="$thisNodeIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="objectsAsString" >
                                <xsl:value-of select="$objectsAsString" />
                            </xsl:with-param>
                            <xsl:with-param name="createdObjectsAsString" >
                                <xsl:value-of select="$createdObjectsAsString" />
                            </xsl:with-param>
                        
                        </xsl:call-template>

                    </xsl:when>

                    <xsl:when test="$typeValue = 'SceneInstancesCount'" >
                        
                        <xsl:call-template name="sceneInstancesCountConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        </xsl:call-template>

                    </xsl:when>
                    <xsl:when test="$typeValue = '(Used when using the AllBinary Collision Processing) CollisionNP'" >
                        //CollisionNP - condition is processed by the AllBinary collision processor
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CollisionNP' and (ancestor::events[type='BuiltinCommonInstructions::ForEach'] or ancestor::events/parent::events/conditions[type/value='CollisionNP'] or ../conditions[type/value='CollisionNP'][2])">
                        <xsl:call-template name="instructionConditionGDNode">
                            <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                            <xsl:with-param name="forExtension" select="$forExtension"/>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CollisionNP'" >
                        //CollisionNP - Not Pixel Perfect
                        <xsl:call-template name="collisionNPConditionGDNode" >
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="nodeList" ><xsl:value-of select="$nodeList" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>                
                    <xsl:when test="$typeValue = 'Collision'" >
                        //Collision - Pixel Perfect
                        <xsl:call-template name="collisionNPConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="nodeList" ><xsl:value-of select="$nodeList" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>                
                    <xsl:when test="$typeValue = 'Raycast'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'Distance'" >
                        
                        <xsl:call-template name="distanceConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                        
                    </xsl:when>
                    <xsl:when test="$typeValue = 'SeDirige'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>

                        


                <xsl:when test="$typeValue = 'BooleanObjectVariable'" >
                        <xsl:call-template name="objectVariableAsBooleanConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                </xsl:when>

                <xsl:when test="$typeValue = 'VarObjetDef'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'BehaviorActivated'" >
                        <xsl:call-template name="behaviorActivatedConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'CollisionPoint'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                        
                    <xsl:when test="$typeValue = 'SourisSurObjet' or $typeValue = 'IsCursorOnObject'" >
                        //IsCursorOnObject - Some are Handled by AllBinary Event Listeners?
                        <xsl:call-template name="sourisSurObjetConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    
                    </xsl:when>
                
                    <xsl:when test="($typeValue = 'KeyPressed' and parameters[2] = 'F10') or $typeValue = 'AjoutObjConcern' or $typeValue = 'PickAllInstances'" >
                        <xsl:call-template name="instructionConditionGDNode">
                            <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                            <xsl:with-param name="forExtension" select="$forExtension"/>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'AjoutHasard'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'PickNearest'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>

                    <xsl:when test="$typeValue = 'CameraX'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CameraY'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CameraCenterX'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CameraCenterY'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CameraWidth'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'CameraHeight'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                <xsl:when test="$typeValue = 'LayerVisible'" >
                    
                    <xsl:call-template name="layerVisibleConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>                

                    <xsl:when test="$typeValue = 'LayerEffectEnabled'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'LayerDefaultZOrder'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>

                    <xsl:when test="$typeValue = 'Toujours' or $typeValue = 'BuiltinCommonInstructions::Always'" >
                        <xsl:call-template name="alwaysConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="parentEventType" >
                                <xsl:value-of select="$parentEventType" />
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>

                    //xsl:when test="$typeValue = 'Egal'"
                    //xsl:when test="$typeValue = 'StrEqual'" 
                    
                    <xsl:when test="$typeValue='BuiltinCommonInstructions::CompareNumbers' and (parameters[contains(.,'TimeFromStart(')] or contains(parameters[1], 'DistanceBetweenPositions(') or contains(parameters[1],'TimerElapsedTime(') or parameters[contains(.,'::')])">
                    <xsl:call-template name="instructionConditionGDNode"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='BuiltinCommonInstructions::CompareNumbers' and parameters[contains(.,'.Distance(') or contains(.,'.DistanceToPosition(') or contains(.,'.GroundZ(') or contains(.,'.Z()')]">
                    <xsl:call-template name="instructionConditionGDNode"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'BuiltinCommonInstructions::CompareNumbers'" >

                        <xsl:call-template name="compareNumbersConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="objectsGroupsAsString" >
                                <xsl:value-of select="$objectsGroupsAsString" />
                            </xsl:with-param>
                            <xsl:with-param name="createdObjectsAsString" >
                                <xsl:value-of select="$createdObjectsAsString" />
                            </xsl:with-param>
                        </xsl:call-template>

                    </xsl:when>
  
                    <xsl:when test="$typeValue = 'BuiltinCommonInstructions::CompareStrings'" >
                        <xsl:call-template name="compareStringsConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>

                    <xsl:when test="$typeValue = 'StringVariable'" >
                        <xsl:call-template name="stringVariableConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>
      
                    <xsl:when test="$typeValue = 'BuiltinCommonInstructions::Or'" >
                        <xsl:call-template name="orConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'BuiltinCommonInstructions::And'" >
                        <xsl:call-template name="andConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'BuiltinCommonInstructions::Not'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'BuiltinCommonInstructions::Once'" >
                    
<!--                        <xsl:if test="not(contains($alreadyUsedCondition, 'found'))" >-->

                        <xsl:call-template name="onceConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>

                        <xsl:variable name="nodeId" >
                            <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />
                        </xsl:variable>
                        <xsl:for-each select=".." >
                            <xsl:call-template name="addGDNodeToOnceList" >
                                <xsl:with-param name="forExtension" >
                                    <xsl:value-of select="$forExtension" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" >
                                    <xsl:value-of select="$layoutIndex" />
                                </xsl:with-param>
                                <xsl:with-param name="iteration" >0</xsl:with-param>
                                <xsl:with-param name="nodeId" >
                                    <xsl:value-of select="$nodeId" />
                                </xsl:with-param>
                                <xsl:with-param name="objectsAsString" >
                                    <xsl:value-of select="$objectsAsString" />
                                </xsl:with-param>
                            </xsl:call-template>
                        </xsl:for-each>

<!--                        </xsl:if>-->

                    </xsl:when>

                <xsl:when test="$typeValue = 'GroupExists'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'KeyPressed'" >
                    
                    <xsl:call-template name="keyPressedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'KeyReleased'" >
                    
                    <xsl:call-template name="keyFromTextReleasedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'KeyFromTextPressed'" >
                    
                    <xsl:call-template name="keyFromTextPressedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'KeyFromTextReleased'" >
                    
                    <xsl:call-template name="keyFromTextReleasedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                    <xsl:when test="$typeValue = 'AnyKeyPressed'" >
                        
                    <xsl:call-template name="anykeyPressedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                    </xsl:call-template>

                    </xsl:when>
                    <xsl:when test="$typeValue = 'AnyKeyReleased'" >

                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
<!--                        <xsl:call-template name="anyKeyReleasedConditionGDNode" />-->

                    </xsl:when>

                    <xsl:when test="$typeValue = 'CursorY'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'MouseOnlyOnlyCursorX'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'MouseOnlyCursorY'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'MouseX'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    <xsl:when test="$typeValue = 'MouseY'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>
                    

                    <xsl:when test="$typeValue = 'SourisX'" >
                        //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                    </xsl:when>

                    <xsl:when test="$typeValue='MouseButtonFromTextPressed' and ../actions[type/value='CreateByName' and contains(parameters[3],'.Animation::')]">
                        <xsl:call-template name="instructionConditionGDNode">
                            <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                            <xsl:with-param name="forExtension" select="$forExtension"/>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'MouseButtonPressed' or $typeValue = 'MouseButtonFromTextPressed'" >
                        //<xsl:value-of select="$typeValue" /> - //MouseButtonPressed - Some Handled by AllBinary Event Listeners? should have as a sub condition //IsCursorOnObject
                        <xsl:call-template name="mouseButtonPressedConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="caller" ><xsl:value-of select="$caller" /> - //eventsCreateAssignGDObjectGDNodesCondition</xsl:with-param>
                            <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:when>

                    <xsl:when test="$typeValue = 'SourisBouton'" >
                        //MouseButton - //SourisBouton - Some Handled by AllBinary Event Listeners? This is currently for single button press without continued processing until release
                        <xsl:call-template name="sourisBoutonConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="caller" ><xsl:value-of select="$caller" /> - //eventsCreateAssignGDObjectGDNodesCondition</xsl:with-param>
                            <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        </xsl:call-template>
                    
                    </xsl:when>
                
                    <xsl:when test="$typeValue = 'MouseButtonReleased' or $typeValue = 'MouseButtonFromTextReleased'" >
                        //<xsl:value-of select="$typeValue" /> - //MouseButtonReleased - Some Handled by AllBinary Event Listeners?
                        <xsl:call-template name="mouseButtonReleasedConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    
                    </xsl:when>
                
                <xsl:when test="$typeValue = 'IsMouseWheelScrollingUp'" >

                        <xsl:call-template name="mouseWheelScrollingUpConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    
                </xsl:when>
                <xsl:when test="$typeValue = 'IsMouseWheelScrollingDown'" >

                        <xsl:call-template name="mouseWheelScrollingDownConditionGDNode" >
                            <xsl:with-param name="forExtension" >
                                <xsl:value-of select="$forExtension" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        </xsl:call-template>
                    
                </xsl:when>                
                <xsl:when test="$typeValue = 'PopStartedTouch'" >
                    
                    <xsl:call-template name="popStartedTouchConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /> - //eventsCreateAssignGDObjectGDNodesCondition</xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'PopEndedTouch'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'TouchX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'TouchY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'HasAnyTouchOrMouseStarted'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'HasTouchEnded'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Dragged'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Dropped'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'PickObjectsLinkedTo'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'EmitterAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'EmitterAngleA'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'EmitterAngleB'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ConeSprayAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ZoneRadius'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleGravityAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleGravityLength'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'ParticleRed1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleRed2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleBlue1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleBlue2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleGreen1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleGreen2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSize1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSize2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleAlpha1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleAlpha2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'NoMoreParticles'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'RendererParam1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'RendererParam2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Tank'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Flow'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Texture'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
  
                <xsl:when test="$typeValue = 'PathFound'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'DestinationReached'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CellWidth'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CellHeight'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'AngleOffset'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ExtraBorder'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'DiagonalsAllowed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ObjectRotated'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Cost'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsImpassable'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'IsDynamic'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsFixedRotation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsBullet'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'LinearVelocity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'AngularVelocity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'LinearDamping'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CollisionWith'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'AngularDamping'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
    
                <xsl:when test="$typeValue = 'IsMoving'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsOnFloor'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsOnLadder'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsJumping'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsGrabbingPlatform'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Gravity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'MaxFallingSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'LadderClimbingSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'JumpSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CanJump'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CanGrabPlatforms'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CurrentFallSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CurrentJumpSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsObjectOnGivenFloor'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'OutlineSize'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'FillOpacity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'OutlineOpacity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'CheckAntialiasing'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'DepartScene' or $typeValue = 'SceneJustBegins'" >
                    
                    <xsl:if test="$hasParentOnceCondition = 'true'" >
                    //SceneJustBegins - condition - startConditionProcessActions    
                    </xsl:if>
                    <xsl:if test="$hasParentOnceCondition != 'true' or type/inverted='true'" >
                        <xsl:call-template name="departSceneConditionGDNode" />
                    </xsl:if>

                </xsl:when>                

                <xsl:when test="$typeValue = 'HasGameJustResumed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'DoesSceneExist'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'Timer'" >
                    
                    <xsl:call-template name="timerConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" ><xsl:value-of select="$thisNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="eventAsString" ><xsl:value-of select="$eventAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                        <xsl:with-param name="logString" ><xsl:value-of select="$logString" /></xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>
                <xsl:when test="$typeValue = 'ObjectTimer'"><xsl:call-template name="instructionConditionGDNode"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template></xsl:when>
                

                <xsl:when test="$typeValue = 'TimerPaused'" >
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                    </xsl:call-template>
                </xsl:when>

                <xsl:when test="$typeValue='VarScene' and parameters[contains(.,'::') or contains(.,'[') or contains(.,'.Count(')]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'VarScene'" >

                    <xsl:call-template name="varSceneCnditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:when>                

                <xsl:when test="$typeValue = 'VarSceneTxt'" >
                    
                    <xsl:call-template name="sceneVariableAsTextConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" ><xsl:value-of select="$thisNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                                                
                        <xsl:with-param name="logString" >this.CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:with-param>

                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'SceneVariableAsBoolean' and not(ancestor::layouts/variables/name = parameters[1])">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SceneVariableAsBoolean' or $typeValue = 'BooleanVariable'" >
                    
                    <xsl:call-template name="sceneVariableAsBooleanConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" ><xsl:value-of select="$thisNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>

                        <xsl:with-param name="logString" >this.CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:with-param>

                    </xsl:call-template>
                    
                </xsl:when>
                
                <xsl:when test="$typeValue = 'NumberVariable'" >
                    <xsl:call-template name="numberVariableConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                
                <xsl:when test="$typeValue = 'VarGlobal'" >
                    <xsl:call-template name="varGlobalConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                
                <xsl:when test="$typeValue='SaveState::SaveJustSucceeded' or $typeValue='SaveState::SaveJustFailed' or
                                $typeValue='SaveState::LoadJustSucceeded' or $typeValue='SaveState::LoadJustFailed' or
                                $typeValue='SaveState::TimeSinceLastSave' or $typeValue='SaveState::TimeSinceLastLoad'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'VarGlobalTxt'">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>

                <xsl:when test="$typeValue = 'GlobalVariableAsBoolean'" >
                    <xsl:call-template name="globalVariableAsBooleanConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'VarSceneDef'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'VarGlobalDef'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ObjectVariableChildExists'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ObjectVariableChildCount'" >
                    <xsl:call-template name="objectVariableChildCountConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SceneVariableChildCount'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'GlobalVariableChildCount'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'VariableChildExists'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'GlobalVariableChildExists'" >
                    <xsl:call-template name="globalVariableChildExistsConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>

                <xsl:when test="$typeValue = 'IsFullScreen'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'IsWebGLSupported'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'FileExists'" >
                    //I think this is for Steam cloud
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>                                                                   
                
                <xsl:when test="$typeValue = 'FileSystem.PathExists'" >
                    <xsl:call-template name="fileSystemPathExistsConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="actionAsStringsStrings" ><xsl:value-of select="$actionAsStringsStrings" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>                                                                   

                //Was VarObjet
                <xsl:when test="$typeValue='NumberObjectVariable' and ancestor::layouts/objectsGroups/name=parameters[1]">
                    <xsl:call-template name="instructionConditionGDNode"><xsl:with-param name="layoutIndex" select="$layoutIndex"/><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'NumberObjectVariable' or $typeValue = 'VarObjet'" >

                    //NumberObjectVariable - some are processed from eventsProcess
                    <xsl:call-template name="numberObjectVariableConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'ObjectTimerPaused'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'Activated'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <xsl:when test="$typeValue = 'String'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ScaleX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'ScaleY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Smoothed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsBold'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsItalic'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsUnderlined'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Padding'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'TextAlignment'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'IsWrapping'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'WrappingWidth'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Acceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Deceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'MaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'Speed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'AngularMaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'XVelocity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>
                <xsl:when test="$typeValue = 'YVelocity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:when>

                <!-- Extension Actions below here -->
                <xsl:when test="$typeValue = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'" >
                    
                    <xsl:call-template name="spriteMultitouchJoystickIsPressedActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>

                <xsl:when test="$typeValue = 'PanelSpriteSlider::PanelSpriteSlider::Value'" >

                    <xsl:call-template name="panelSpriteSliderPanelSpriteSliderValueConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /></xsl:with-param>
                        <xsl:with-param name="conditionNodeIndex" ><xsl:value-of select="$conditionNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" ><xsl:value-of select="$thisNodeIndex" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>

                <xsl:when test="$typeValue='AnimatableCapability::AnimatableBehavior::HasAnimationEnded' and (parameters[1]=ancestor::layouts[1]/objects[animations and count(animations)=count(animations/directions/sprites)]/name or parameters[1]=ancestor::layouts[1]/objectsGroups[objects/name=ancestor::layouts[1]/objects[animations and count(animations)=count(animations/directions/sprites)]/name]/name)">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::HasAnimationEnded'" >
                    <xsl:call-template name="animatableCapabilityAnimatableBehaviorHasAnimationEndedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::ElapsedTime'" >
                    <xsl:call-template name="animatableCapabilityAnimatableBehaviorElapsedTimeConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:when>
                
                <xsl:when test="$typeValue = 'DraggableBehavior::Dragged'" >
                    
                    <xsl:call-template name="draggableBehaviorDraggedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                
                <xsl:when test="$typeValue = 'DraggableBehavior::Dropped'" >
                    
                    <xsl:call-template name="draggableBehaviorDroppedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                
                <xsl:when test="$typeValue = 'ResizableCapability::ResizableBehavior::Height'" >
                    
                    <xsl:call-template name="resizableCapabilityResizableBehaviorHeightConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'Scrollbar::Scrollbar::IsScrollingRequired'" >
                    
                    <xsl:call-template name="scrollbarScrollbarIsScrollingRequiredConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'Scrollbar::Scrollbar::IsThumbDragged'" >

                    <xsl:call-template name="scrollbarScrollbarIsThumbDraggedConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'AdvancedHTTP::ResponseSuccess'" >

                    <xsl:call-template name="advancedHTTPResponseSuccessConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'AdvancedHTTP::ResponseStatusCode'" >

                    <xsl:call-template name="advancedHTTPResponseStatusCodeConditionGDNode" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="ancestor::layouts and /game/eventsFunctionsExtensions[name=substring-before($typeValue,'::')]/eventsFunctions[name=substring-after($typeValue,'::') and functionType='Condition' and count(parameters)&lt;=1 and not(parameters[type!='objectList']) and .//actions[type/value='SetReturnBoolean'] and not(.//events[type='BuiltinCommonInstructions::JsCode'])]">
                    <xsl:call-template name="instructionConditionGDNode">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:otherwise>
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDC
                </xsl:otherwise>
                </xsl:choose>

    </xsl:template>

    <xsl:template name="eventsCreateAssignGDObjectGDNodesCondition" >
        <xsl:param name="caller" />
        <xsl:param name="totalRecursions" />
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="thisNodeIndex" />
        <xsl:param name="instancesAsString" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />
        <xsl:param name="conditionEventPosition" />
        <xsl:param name="hasParentOnceCondition" />
                 
        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:for-each select="events" >
            <xsl:variable name="type" select="type" />
            <xsl:variable name="eventPosition" select="position()" />
            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />

            <xsl:variable name="eventAsString" >
            //2
            private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
            <xsl:text>&#10;</xsl:text>
            </xsl:variable>

            <xsl:variable name="logString" >this.EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

            <xsl:variable name="actionTypesAsString" ><xsl:for-each select="actions" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />:<xsl:value-of select="type/value" />,</xsl:for-each></xsl:variable>
            <xsl:variable name="actionParametersAsString0" ><xsl:for-each select="actions" ><xsl:for-each select="parameters" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />:<xsl:value-of select="text()" />,</xsl:for-each></xsl:for-each></xsl:variable>
            <xsl:variable name="actionParametersAsString" ><xsl:value-of select="translate(translate($actionParametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>

            <xsl:variable name="actionAsStringsStrings" >
            <xsl:for-each select="actions" >
                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                <xsl:variable name="actionAsString" >Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        <xsl:if test="not($typeValue = 'PauseTimer' or $typeValue = 'PlaySoundCanal' or $typeValue = 'PlaySoundOnChannel')" >
<!--
                //GDNode - Strings 4
                private final String ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($actionAsString, $quote, ' ')" />";
                //private final String ACTION_AS_STRING_AT_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($actionAsString, $quote, ' ')" /> at: ";
                //private final String ACTION_AS_STRING_GD_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "processGD - " + ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
-->
                        </xsl:if>
                <xsl:text>&#10;</xsl:text>
            </xsl:for-each>
            </xsl:variable>

            <!-- conditions - START -->
            <xsl:variable name="alreadyUsedCondition" ><xsl:call-template name="alreadyUsedCondition" ></xsl:call-template></xsl:variable>
            
            <!-- whileConditions - conditions - START -->
            <xsl:for-each select="whileConditions" >
                
            <xsl:call-template name="eventsCreateAssignGDObjectGDNodesCondition2" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="thisNodeIndex" >
                    <xsl:value-of select="$thisNodeIndex" />
                </xsl:with-param>
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="instancesAsString" >
                    <xsl:value-of select="$instancesAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsAsString" >
                    <xsl:value-of select="$objectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsGroupsAsString" >
                    <xsl:value-of select="$objectsGroupsAsString" />
                </xsl:with-param>
                <xsl:with-param name="createdObjectsAsString" >
                    <xsl:value-of select="$createdObjectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>
                <xsl:with-param name="hasParentOnceCondition" >
                    <xsl:value-of select="$hasParentOnceCondition" />
                </xsl:with-param>
                <xsl:with-param name="alreadyUsedCondition" >
                    <xsl:value-of select="$alreadyUsedCondition" />
                </xsl:with-param>
                <xsl:with-param name="eventAsString" >
                    <xsl:value-of select="$eventAsString" />
                </xsl:with-param>
                <xsl:with-param name="actionAsStringsStrings" >
                    <xsl:value-of select="$actionAsStringsStrings" />
                </xsl:with-param>
                <xsl:with-param name="logString" >
                    <xsl:value-of select="$logString" />
                </xsl:with-param>
                <xsl:with-param name="parentEventType" >
                    <xsl:value-of select="$type" />
                </xsl:with-param>

            </xsl:call-template>
                
                <xsl:if test="type/value = 'PopEndedTouch'" >
                    
                    <xsl:call-template name="popEndedTouchConditionGDNode" >
                        <xsl:with-param name="caller" ><xsl:value-of select="$caller" /> - //eventsCreateAssignGDObjectGDNodesCondition</xsl:with-param>
                        <xsl:with-param name="actionParametersAsString" ><xsl:value-of select="$actionParametersAsString" /></xsl:with-param>
                        <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:if>
                
                <!-- whileConditions - subInstructions - conditions - START -->
                <xsl:for-each select="descendant::subInstructions" >
                    //whileConditions - //subInstructions - START

                    <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                    <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                    //whileConditions - //subInstructions - //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                    
            <xsl:call-template name="eventsCreateAssignGDObjectGDNodesCondition2" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="thisNodeIndex" >
                    <xsl:value-of select="$thisNodeIndex" />
                </xsl:with-param>
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="instancesAsString" >
                    <xsl:value-of select="$instancesAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsAsString" >
                    <xsl:value-of select="$objectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsGroupsAsString" >
                    <xsl:value-of select="$objectsGroupsAsString" />
                </xsl:with-param>
                <xsl:with-param name="createdObjectsAsString" >
                    <xsl:value-of select="$createdObjectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>
                <xsl:with-param name="hasParentOnceCondition" >
                    <xsl:value-of select="$hasParentOnceCondition" />
                </xsl:with-param>
                <xsl:with-param name="alreadyUsedCondition" >
                    <xsl:value-of select="$alreadyUsedCondition" />
                </xsl:with-param>
                <xsl:with-param name="eventAsString" >
                    <xsl:value-of select="$eventAsString" />
                </xsl:with-param>
                <xsl:with-param name="actionAsStringsStrings" >
                    <xsl:value-of select="$actionAsStringsStrings" />
                </xsl:with-param>
                <xsl:with-param name="logString" >
                    <xsl:value-of select="$logString" />
                </xsl:with-param>
                <xsl:with-param name="parentEventType" >
                    <xsl:value-of select="$type" />
                </xsl:with-param>

            </xsl:call-template>

                //whileConditions - //subInstructions - END
                </xsl:for-each>
                <!-- whileConditions - subInstructions - conditions - END -->
                
            </xsl:for-each>
            <!-- whileConditions - conditions - END -->

            <xsl:for-each select="conditions" >

            <xsl:call-template name="eventsCreateAssignGDObjectGDNodesCondition2" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="thisNodeIndex" >
                    <xsl:value-of select="$thisNodeIndex" />
                </xsl:with-param>
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="instancesAsString" >
                    <xsl:value-of select="$instancesAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsAsString" >
                    <xsl:value-of select="$objectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsGroupsAsString" >
                    <xsl:value-of select="$objectsGroupsAsString" />
                </xsl:with-param>
                <xsl:with-param name="createdObjectsAsString" >
                    <xsl:value-of select="$createdObjectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>
                <xsl:with-param name="hasParentOnceCondition" >
                    <xsl:value-of select="$hasParentOnceCondition" />
                </xsl:with-param>
                <xsl:with-param name="alreadyUsedCondition" >
                    <xsl:value-of select="$alreadyUsedCondition" />
                </xsl:with-param>
                <xsl:with-param name="eventAsString" >
                    <xsl:value-of select="$eventAsString" />
                </xsl:with-param>
                <xsl:with-param name="actionAsStringsStrings" >
                    <xsl:value-of select="$actionAsStringsStrings" />
                </xsl:with-param>
                <xsl:with-param name="logString" >
                    <xsl:value-of select="$logString" />
                </xsl:with-param>
                <xsl:with-param name="parentEventType" >
                    <xsl:value-of select="$type" />
                </xsl:with-param>

            </xsl:call-template>

                <!-- subInstructions - conditions - START -->
                <xsl:for-each select="descendant::subInstructions" >
                    //subInstructions - START

                    <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                    <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                    //subInstructions - //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                    
            <xsl:call-template name="eventsCreateAssignGDObjectGDNodesCondition2" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="thisNodeIndex" >
                    <xsl:value-of select="$thisNodeIndex" />
                </xsl:with-param>
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="instancesAsString" >
                    <xsl:value-of select="$instancesAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsAsString" >
                    <xsl:value-of select="$objectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsGroupsAsString" >
                    <xsl:value-of select="$objectsGroupsAsString" />
                </xsl:with-param>
                <xsl:with-param name="createdObjectsAsString" >
                    <xsl:value-of select="$createdObjectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>
                <xsl:with-param name="hasParentOnceCondition" >
                    <xsl:value-of select="$hasParentOnceCondition" />
                </xsl:with-param>
                <xsl:with-param name="alreadyUsedCondition" >
                    <xsl:value-of select="$alreadyUsedCondition" />
                </xsl:with-param>
                <xsl:with-param name="eventAsString" >
                    <xsl:value-of select="$eventAsString" />
                </xsl:with-param>
                <xsl:with-param name="actionAsStringsStrings" >
                    <xsl:value-of select="$actionAsStringsStrings" />
                </xsl:with-param>
                <xsl:with-param name="logString" >
                    <xsl:value-of select="$logString" />
                </xsl:with-param>
                <xsl:with-param name="parentEventType" >
                    <xsl:value-of select="$type" />
                </xsl:with-param>

            </xsl:call-template>

                //subInstructions - END
                </xsl:for-each>
                <!-- subInstructions - conditions - END -->
            </xsl:for-each>
            <!-- conditions - END -->

            <xsl:variable name="hasParentOnceCondition1" >
                <xsl:for-each select="conditions" >
                    <xsl:if test="type/value = 'BuiltinCommonInstructions::Once'" >found</xsl:if>
                </xsl:for-each>
                <xsl:if test="$hasParentOnceCondition = 'true'" >found</xsl:if>
            </xsl:variable>
            <xsl:variable name="hasParentOnceCondition0" ><xsl:if test="contains($hasParentOnceCondition1, 'found')" >true</xsl:if></xsl:variable>

            <xsl:call-template name="eventsCreateAssignGDObjectGDNodesCondition" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="thisNodeIndex" >
                    <xsl:value-of select="$thisNodeIndex" />
                </xsl:with-param>
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="instancesAsString" >
                    <xsl:value-of select="$instancesAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsAsString" >
                    <xsl:value-of select="$objectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="objectsGroupsAsString" >
                    <xsl:value-of select="$objectsGroupsAsString" />
                </xsl:with-param>
                <xsl:with-param name="createdObjectsAsString" >
                    <xsl:value-of select="$createdObjectsAsString" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>
                <xsl:with-param name="hasParentOnceCondition" >
                    <xsl:value-of select="$hasParentOnceCondition0" />
                </xsl:with-param>

            </xsl:call-template>

        </xsl:for-each>

    </xsl:template>

    <xsl:template name="addGDNodeToOnceList" >
        <xsl:param name="iteration" />
        <xsl:param name="nodeId" />
        <xsl:param name="objectsAsString" />
        
        <xsl:for-each select="events" >
            <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                //TWBRemove - events that were not handled before
                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
            </xsl:if>
        </xsl:for-each>
        <xsl:for-each select="actions" >
            <xsl:for-each select="parameters" >
                <xsl:if test="position() = 1 and text() != '' and not(contains(text(), $objectsAsString))" >
                    //TWBRemove - had once for
                    //<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />OnceGDNodeList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$nodeId" />]);
                </xsl:if>
                <xsl:if test="position() = 1 and text() != '' and contains(text(), $objectsAsString)" >
        <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />OnceGDNodeList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$nodeId" />]);
                </xsl:if>
            </xsl:for-each>
            
            <!--
            <xsl:call-template name="addGDNodeToOnceList" >
                <xsl:with-param name="iteration" ><xsl:value-of select="$iteration" /></xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                <xsl:with-param name="objectsAsString" ><xsl:value-of select="$objectsAsString" /></xsl:with-param>
            </xsl:call-template>
            -->
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
