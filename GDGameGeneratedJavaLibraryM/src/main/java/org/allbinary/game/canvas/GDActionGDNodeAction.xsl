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
    <xsl:import href="./action/GDTextContainerCapabilityTextContainerBehaviorSetValueActionProcess.xsl" />
    <xsl:import href="./action/GDTextObjectStringActionProcess.xsl" />
    <xsl:import href="./action/GDTextObjectChangeColorActionProcess.xsl" />
    <xsl:import href="./action/GDTextInputTextInputObjectSetTextColorActionProcess.xsl" />
    <xsl:import href="./action/GDTextInputTextInputObjectSetFillColorActionProcess.xsl" />

    <xsl:import href="./action/GDTextEntryObjectActionProcess.xsl" />

    <xsl:import href="./action/GDChangeAnimationActionProcess.xsl" />
    <xsl:import href="./action/GDAnimationSetIndexActionProcess.xsl" />
    <xsl:import href="./action/GDAnimationSetNameActionProcess.xsl" />
    <xsl:import href="./action/GDAnimationSetSpeedScaleActionProcess.xsl" />
    <xsl:import href="./action/GDAnimationSetFrameActionProcess.xsl" />
    <xsl:import href="./action/GDSetNumberObjectVariableActionProcess.xsl" />
    <xsl:import href="./action/GDSetObjectVariableAsBooleanActionProcess.xsl" />
    <xsl:import href="./action/GDSetStringObjectVariableActionProcess.xsl" />
    <xsl:import href="./action/GDModVarObjetTxtActionProcess.xsl" />
    <xsl:import href="./action/GDModVarSceneTxtActionProcess.xsl" />
    
    <xsl:import href="./action/GDLinkedObjectsLinkObjectsActionProcess.xsl" />
    
    <xsl:import href="./action/GDObjectVariablePushNumberActionProcess.xsl" />

    <xsl:import href="./action/GDShowLayerActionProcess.xsl" />
    <xsl:import href="./action/GDHideLayerActionProcess.xsl" />
    <xsl:import href="./action/GDMontreToShowActionProcess.xsl" />
    <xsl:import href="./action/GDCacheToHideActionProcess.xsl" />
    
    <xsl:import href="./action/GDPlayMusicActionProcess.xsl" />
    <xsl:import href="./action/GDPlayMusicCanalActionProcess.xsl" />
    <xsl:import href="./action/GDStopMusicCanalActionProcess.xsl" />

    <xsl:import href="./action/GDPlaySoundActionProcess.xsl" />
    <xsl:import href="./action/GDPlaySoundCanalActionProcess.xsl" />
    <xsl:import href="./action/GDStopSoundCanalActionProcess.xsl" />
    
    <xsl:import href="./action/GDResetTimerActionProcess.xsl" />

    <xsl:import href="./action/GDPauseTimerActionProcess.xsl" />
    <xsl:import href="./action/GDUnPauseTimerActionProcess.xsl" />
    
    <xsl:import href="./action/GDResetObjectTimerActionProcess.xsl" />

    <xsl:import href="./action/GDCameraXActionProcess.xsl" />
    <xsl:import href="./action/GDCameraYActionProcess.xsl" />
    
    <xsl:import href="./action/GDOpacityActionProcess.xsl" />
    <xsl:import href="./action/GDCreateActionProcess.xsl" />
    <xsl:import href="./action/GDCreateByNameActionProcess.xsl" />
    <xsl:import href="./action/GDSetAngleActionProcess.xsl" />
    <xsl:import href="./action/GDChangePlanActionProcess.xsl" />
    <xsl:import href="./action/GDChangeColorActionProcess.xsl" />
    <xsl:import href="./action/GDLeaderboardsSavePlayerScoreActionProcess.xsl" />
    <xsl:import href="./action/GDSceneActionProcess.xsl" />
    <xsl:import href="./action/GDMettreXActionProcess.xsl" />
    <xsl:import href="./action/GDMettreYActionProcess.xsl" />
    <xsl:import href="./action/GDMettreXYActionProcess.xsl" />
    <xsl:import href="./action/GDMettreAutourPosActionProcess.xsl" />
    <xsl:import href="./action/GDModVarGlobalActionProcess.xsl" />
    <xsl:import href="./action/GDModVarGlobalTxtActionProcess.xsl" />
    <xsl:import href="./action/GDModVarSceneActionProcess.xsl" />
    <xsl:import href="./action/GDDeleteActionProcess.xsl" />
    <xsl:import href="./action/GDAddForceALActionProcess.xsl" />
    <xsl:import href="./action/GDAddForceXYActionProcess.xsl" />
    <xsl:import href="./action/GDStopForceActionProcess.xsl" />
    <xsl:import href="./action/GDQuitActionProcess.xsl" />
    <xsl:import href="./action/GDSetGlobalVariableAsBooleanActionProcess.xsl" />
    <xsl:import href="./action/SetFullScreenActionProcess.xsl" />
    <xsl:import href="./action/GDSetSceneVariableAsBooleanActionProcess.xsl" />
    <xsl:import href="./action/GDSetStringVariableActionProcess.xsl" />
    <xsl:import href="./action/GDCopyArgumentToVariableActionProcess.xsl" />
    <xsl:import href="./action/GDJSONToVariableStructureActionProcess.xsl" />
    <xsl:import href="./action/GDJSONToVariableStructure2ActionProcess.xsl" />
    <xsl:import href="./action/GDRotateActionProcess.xsl" />
    <xsl:import href="./action/GDRotateTowardPositionActionProcess.xsl" />
    <xsl:import href="./action/GDChangeScaleActionProcess.xsl" />
    <xsl:import href="./action/GDScalableBehaviorSetValueActionProcess.xsl" />
    <xsl:import href="./action/GDScalableBehaviorSetXActionProcess.xsl" />
    <xsl:import href="./action/GDScalableBehaviorSetYActionProcess.xsl" />
    <xsl:import href="./action/GDResizableCapabilityResizableBehaviorSetSizeActionProcess.xsl" />
    <xsl:import href="./action/GDResizableCapabilityResizableBehaviorSetWidthActionProcess.xsl" />
    <xsl:import href="./action/GDResizableCapabilityResizableBehaviorSetHeightActionProcess.xsl" />
    <xsl:import href="./action/GDActivateBehaviorActionProcess.xsl" />
    <xsl:import href="./action/GDPathfindingBehaviorSetDestinationActionProcess.xsl" />
    <xsl:import href="./action/GDSceneBackgroundActionProcess.xsl" />
    <xsl:import href="./action/GDPrimitiveDrawingFillColorActionProcess.xsl" />
    <xsl:import href="./action/GDPrimitiveDrawingLineV2ActionProcess.xsl" />
    <xsl:import href="./action/GDPrimitiveDrawingRectangleActionProcess.xsl" />
    <xsl:import href="./action/GDEcrireFichierTxtSaveJSONActionProcess.xsl" />
    <xsl:import href="./action/GDLireFichierTxtLoadJSONActionProcess.xsl" />
    <xsl:import href="./action/GDJSONToGlobalVariableStructureActionProcess.xsl" />
    <xsl:import href="./action/GDPanelSpriteSliderPanelSpriteSliderSetValueActionProcess.xsl" />
    <xsl:import href="./action/GDTextInputVirtualKeyboardTextInputVirtualKeyboardOpenKeyboardActionProcess.xsl" />
    <xsl:import href="./action/GDTextInputVirtualKeyboardTextInputVirtualKeyboardCloseKeyboardActionProcess.xsl" />
    <xsl:import href="./action/GDFileSystemReadDirectoryActionProcess.xsl" />
    <xsl:import href="./action/GDFileSystemLoadStringFromFileSyncActionProcess.xsl" />
    <xsl:import href="./action/GDClearVariableChildrenActionProcess.xsl" />
    <xsl:import href="./action/GDGlobalVariableClearChildrenActionProcess.xsl" />
    <xsl:import href="./action/GDPushStringActionProcess.xsl" />
    <xsl:import href="./action/GDPushVariableActionProcess.xsl" />
    
    <xsl:import href="./action/GDSetReturnStringActionProcess.xsl" />
    <xsl:import href="./action/GDSetReturnBooleanActionProcess.xsl" />
    <xsl:import href="./action/GDSetReturnNumberActionProcess.xsl" />
    
    <xsl:import href="./action/GDExtensionActionProcess.xsl" />

    <xsl:template name="actionGDNodesImports" >
        <xsl:param name="caller" />
        <xsl:param name="totalRecursions" />
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="selectedNodeIds" />
        <xsl:param name="thisNodeIndex" />
        <xsl:param name="conditionEventPosition" />

        <xsl:variable name="quote" >"</xsl:variable>
        
        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />

            <xsl:variable name="logString" >this.EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                        
            <xsl:variable name="actionWithTextObjectString" >
                <xsl:for-each select="actions" >
                    <xsl:variable name="typeValue" select="type/value" />
                    <xsl:if test="$typeValue = 'TextObject::String'" >found:<xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="extensionNames" >
                <xsl:for-each select="actions" >
                    <xsl:variable name="typeValue" select="type/value" />
                    <xsl:for-each select="/game/eventsFunctionsExtensions" >
                        <xsl:if test="contains($typeValue, name)" ><xsl:value-of select="$typeValue" />,</xsl:if>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:variable>
            <xsl:if test="string-length($extensionNames) > 0" >
            </xsl:if>

            <!-- actions - START -->
            <xsl:for-each select="actions" >
                <xsl:variable name="nodeIdAsString" >nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> </xsl:variable>
                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                <xsl:variable name="thisNodeIndex" select="number(substring(generate-id(), 2) - 65536)" />
                <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>

            <xsl:variable name="selectedNodeId" select="number(substring(generate-id(), 2) - 65536)" />
            <xsl:variable name="selectedNodeIdWithSep" >,<xsl:value-of select="$selectedNodeId" />,</xsl:variable>            
                    
                <xsl:choose>

                <xsl:when test="$typeValue = 'PlayMusic' or $typeValue = 'PreloadMusic' or $typeValue = 'PreloadSound' or $typeValue = 'UnloadSound' or $typeValue = 'PlaySoundOnChannel' or $typeValue = 'PlaySoundCanal' or $typeValue = 'PlayMusicCanal' or $typeValue = 'PlayMusicOnChannel' or $typeValue = 'PlaySound'" >
                    <xsl:variable name="fileName4"><xsl:call-template name="soundClassStem"/></xsl:variable>
                        
                    import <xsl:if test="$fileName4 = 'Select' or $fileName4 = 'Error'" >org.allbinary.media.audio.</xsl:if><xsl:if test="not($fileName4 = 'Select' or $fileName4 = 'Error')" >org.allbinary.game.gd.resource.GD</xsl:if><xsl:value-of select="$fileName4" />Sound;

                </xsl:when>
                <xsl:when test="$typeValue = 'BuiltinExternalLayouts::CreateObjectsFromExternalLayout'" >
                    import org.allbinary.game.canvas.GD<xsl:value-of select="$layoutIndex" />SpecialAnimationExternalLayoutGDNodes;
                </xsl:when>                
                <xsl:otherwise>
                </xsl:otherwise>
                </xsl:choose>
            
            </xsl:for-each>
            <!-- actions - END -->

            <xsl:call-template name="actionGDNodesImports" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="selectedNodeIds" >
                    <xsl:value-of select="$selectedNodeIds" />
                </xsl:with-param>
                <xsl:with-param name="thisNodeIndex" >
                    <xsl:value-of select="$thisNodeIndex" />
                </xsl:with-param>
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>

            </xsl:call-template>

        </xsl:for-each>

    </xsl:template>
        
    <xsl:template name="actionGDNodes" >
        <xsl:param name="caller" />
        <xsl:param name="totalRecursions" />
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="selectedNodeIds" />
        <xsl:param name="thisNodeIndex" />
        <xsl:param name="instancesAsString" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />
        <xsl:param name="conditionEventPosition" />

        <xsl:variable name="quote" >"</xsl:variable>
        
<!--        //forExtension=<xsl:value-of select="$forExtension" />-->
        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />
            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />

            <xsl:variable name="eventAsString" >
            //1
            private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
            <xsl:text>&#10;</xsl:text>
            </xsl:variable>

            <xsl:variable name="logString" >this.EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                        
            <xsl:variable name="actionWithTextObjectString" >
                <xsl:for-each select="actions" >
                    <xsl:variable name="typeValue" select="type/value" />
                    <xsl:if test="$typeValue = 'TextObject::String'" >found:<xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:if>
                </xsl:for-each>
            </xsl:variable>

<!--            <xsl:variable name="actionTypesAsString" ><xsl:for-each select="actions" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />:<xsl:value-of select="type/value" />,</xsl:for-each></xsl:variable>-->

            <xsl:variable name="extensionNames" >
                <xsl:for-each select="actions" >
                    <xsl:variable name="typeValue" select="type/value" />
                    <xsl:for-each select="/game/eventsFunctionsExtensions" >
                        <xsl:if test="contains($typeValue, name)" ><xsl:value-of select="$typeValue" />,</xsl:if>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:variable>
            <xsl:if test="string-length($extensionNames) > 0" >
            //extensionNamesWithAction=<xsl:value-of select="$extensionNames" />
            </xsl:if>

            <!-- actions - START -->
            <xsl:for-each select="actions" >
                <xsl:variable name="nodeIdAsString" >nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> </xsl:variable>
                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="maskFrame" select="ancestor::layouts[1]/objects[$typeValue='SpriteMasking::Mask' and type='Sprite' and name=current()/parameters[3] and
                    count(animations/directions/sprites)=1 and not(../instances[name=current()/parameters[3] and angle!=0])]/animations/directions/sprites[hasCustomCollisionMask='true' and count(customCollisionMask)=1]"/>
                <xsl:variable name="maskCorners" select="$maskFrame/customCollisionMask/array"/>
                <!-- Instruction-based creation already inserts the new instance into the scene.
                     Only the legacy two-phase factory owns createIndex and needs processEnd. -->
                <xsl:variable name="globalCreateByName" select="$typeValue='CreateByName' and /game/objectsGroups/name=parameters[2]"/>
                <xsl:variable name="instructionCreateByName" select="$globalCreateByName or $typeValue='CreateByName' and
                    ancestor::layouts[1]/objectsGroups/name=parameters[2] and
                    (ancestor::layouts[1]/variables[type='string']/name=parameters[3] or ancestor::events/variables[type='string']/name=parameters[3] or
                     contains(parameters[3],'.Animation::') or contains(parameters[3],'.ObjectName(') or
                     contains(parameters[3],'].') or ancestor::layouts[1]/objectsGroups/name=substring-before(parameters[3],'.') or
                     starts-with(parameters[3],concat(parameters[2],'.')))"/>
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                <xsl:variable name="thisNodeIndex" select="number(substring(generate-id(), 2) - 65536)" />
                <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>

            <xsl:variable name="selectedNodeId" select="number(substring(generate-id(), 2) - 65536)" />
            <xsl:variable name="selectedNodeIdWithSep" >,<xsl:value-of select="$selectedNodeId" />,</xsl:variable>
            
<!--
            //selectedNodeIds=<xsl:value-of select="$selectedNodeIds" />
            //selectedNodeIdWithSep=<xsl:value-of select="$selectedNodeIdWithSep" />
-->
            
            <xsl:if test="contains($selectedNodeIds, $selectedNodeIdWithSep) or string-length($selectedNodeIds) = 0" >

                //Action - GDNode - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                <xsl:text>&#10;</xsl:text>

                    //Action - GDNode - for Condition totalRecursions=<xsl:value-of select="$totalRecursions" /> eventPosition=<xsl:value-of select="$eventPosition" /> conditionEventPosition=<xsl:value-of select="$conditionEventPosition" /> 
                    public class GD<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />GDNode extends GDNode {
                        private final NullUtil nullUtil = NullUtil.getInstance();
                        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();
                        private final StringUtil stringUtil = StringUtil.getInstance();
                        private final TsUtil tsUtil = TsUtil.getInstance();
                        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
                        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
                        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
                        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
                        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
                        private final GDStrings gdStrings = GDStrings.getInstance();
                        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();
                        private final AbeClientInformationInterface abeClientInformation = (AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION;
                        private final GDUtil gdUtil = GDUtil.getInstance();
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
                        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();
                        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                        private final GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory gdObjectsFactory = GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.getInstance();
                        <xsl:if test="$globalCreateByName or $typeValue='Create' and /game/objects[name=current()/parameters[2]]">
                        private final GDGlobalSpecialAnimationImageResources globalImageResources = GDGlobalSpecialAnimationImageResources.getInstance();
                        </xsl:if>
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationImageResources imageResources = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationImageResources.getInstance();
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources resources = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources.getInstance();
                        private final float scale = GD<xsl:value-of select="$layoutIndex" />LayoutUtil.getInstance().scale;
                        </xsl:if>

                    
                    public GD<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />GDNode() {
                        super(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />);
                    }
                    
                    <xsl:variable name="nodeAsString" ><xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                    <xsl:variable name="actionAsString" >Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        //GDNode - Strings 1
                        private final String ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "B: <xsl:value-of select="translate($actionAsString, $quote, ' ')" />";
                        //private final String ACTION_AS_STRING_AT_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "B: <xsl:value-of select="translate($actionAsString, $quote, ' ')" /> at: ";
                        //private final String ACTION_AS_STRING_GD_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "processGD - " + ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
                        <xsl:text>&#10;</xsl:text>

                    <xsl:variable name="groupCreate" select="$typeValue='Create' and ancestor::events[conditions[type/value='MouseButtonPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and conditions[type/value='IsCursorOnObject']/parameters[1]=ancestor::layouts[1]/objectsGroups/name] and ancestor::layouts[1]/objects/name=parameters[2]"/>
                    <xsl:variable name="useBehaviorInstruction"><xsl:call-template name="useBehaviorInstruction">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="typeValue" select="$typeValue"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template></xsl:variable>
                    <xsl:choose>
                    <xsl:when test="contains($useBehaviorInstruction,'found')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue' or $typeValue='PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue') and
                                    (ancestor::layouts[1]/objects | /game/objects)[name=current()/parameters[1] and gdContinuousBar='true']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue, 'DialogueTree::') or parameters[contains(., 'DialogueTree::')]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetStringVariable' or $typeValue='SetBooleanVariable') and
                                    /game/variables[type='structure']/name=substring-before(parameters[1],'.')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <!-- Group structures and event-local records have no field on the generated scene class. -->
                    <xsl:when test="(($typeValue='SetNumberObjectVariable' or $typeValue='ModVarObjet') and
                                    (contains(parameters[4],'.Variable(') or contains(parameters[4],'clamp(') or contains(parameters[4],'AngleBetweenPositions('))) or
                            ($typeValue='ModVarGlobal' and contains(parameters[3],'.Value()') and ancestor::layouts[1]/objects[type='PanelSpriteSlider::PanelSpriteSlider']/name=substring-before(current()/parameters[3],'.Value()')) or
                                    ($typeValue='ModVarGlobal' and contains(parameters[3],'.Variable(')) or
                                    ($typeValue='ChangeColor' and /game/layouts/objectsGroups/name=parameters[1]) or
                                    ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and
                                     ((starts-with(parameters[4],'GlobalVariableString(') and
                                       not(/game/variables/name=substring-before(substring-after(parameters[4],'GlobalVariableString('),')'))) or
                                      (starts-with(parameters[4],'this.gdUtil.GlobalVariableString(this.gameGlobals.') and
                                       not(contains(parameters[4],'[')) and
                                       not(/game/variables/name=substring-before(substring-after(parameters[4],'this.gameGlobals.'),')')))))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetNumberVariable' or $typeValue='SetStringVariable' or $typeValue='SetBooleanVariable') and
                                    ancestor::events/variables[type='structure']/name=substring-before(parameters[1],'.')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetNumberObjectVariable' and ancestor::layouts[1]/objectsGroups/name=parameters[1] and
                                    (contains(parameters[2],'.') or contains(parameters[2],'['))) or
                                    ($typeValue='SetStringVariable' and contains(parameters[3],'ObjectVarToJSON(')) or
                                    ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and ancestor::layouts[1]/objectsGroups/name=substring-before(parameters[4],'.') and contains(substring-after(parameters[4],'.'),'.'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='AnimatableCapability::AnimatableBehavior::SetIndex' and
                                    ../../conditions[type/value='CollisionNP' and parameters[2]=current()/parameters[1]] and
                                    ../../../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name' and parameters[1]=current()/parameters[1]] and
                                    ../events[type='BuiltinCommonInstructions::ForEach' and object=current()/parameters[1]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::events/conditions[type/value='PickRandomInstance' and parameters[2]=current()/parameters[1]] and
                                    ($typeValue='Show' or $typeValue='Hide' or $typeValue='ScalableCapability::ScalableBehavior::SetValue' or
                                     $typeValue='AnimatableCapability::AnimatableBehavior::SetIndex' or $typeValue='AnimatableCapability::AnimatableBehavior::PauseAnimation' or $typeValue='ChangeSprite')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='LinkedObjects::LinkObjects' and preceding-sibling::actions[type/value='Create' and parameters[2]=current()/parameters[2]] and
                                    ancestor::events/conditions[type/value='PickRandomInstance' and parameters[2]=current()/parameters[3]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <!-- Only rectangular, axis-aligned masks can use the shared viewport clip. -->
                    <xsl:when test="count($maskCorners)=4 and $maskCorners[1]/x=0 and $maskCorners[1]/y=0 and
                            $maskCorners[2]/x&gt;0 and $maskCorners[2]/y=0 and $maskCorners[3]/x=$maskCorners[2]/x and
                            $maskCorners[3]/y&gt;0 and $maskCorners[4]/x=0 and $maskCorners[4]/y=$maskCorners[3]/y">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <!-- Event-local string operands live in the instruction context, not in Java locals. -->
                    <xsl:when test="$typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and
                                    ancestor::events/variables[type='string' and contains(concat(' ',normalize-space(translate(current()/parameters[4],'+(),','    ')),' '),concat(' ',name,' '))]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdDialog] and (starts-with($typeValue,'SettingsDialog::') or starts-with($typeValue,'PauseMenu::PauseDialog::') or parameters[contains(.,'SettingsDialog::')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <!-- These conditions select live objects, without filling the legacy removal queue. -->
                    <xsl:when test="$typeValue='Delete' and
                            ((../conditions[type/value='PickAllInstances' and parameters[2]=current()/parameters[1]] and
                              ../conditions[type/value='Visible' and parameters[1]=current()/parameters[1]]) or
                             (ancestor::events/conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=current()/parameters[1]] and
                              ancestor::events[conditions[type/value='MouseButtonFromTextPressed'] and conditions[type/value='Visible'] and conditions[type/value='BuiltinCommonInstructions::Once']]))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <!-- A literal label reset must use the linked instances selected by the preceding action,
                         just as an expression-based update does. -->
                    <xsl:when test="$typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[3]='=' and
                                    preceding-sibling::actions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=current()/parameters[1]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and contains(parameters[4],'.TweenBehavior::') and contains(parameters[4],'Progress(')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetNumberVariable' or $typeValue='TextContainerCapability::TextContainerBehavior::SetValue') and parameters[contains(.,'[') and contains(.,'::')]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue='MettreXY' or $typeValue='SetXY') and contains(parameters[3],'.Variable(') and contains(parameters[5],'.Variable(')) or
                                    (($typeValue='MettreXY' or $typeValue='SetXY') and parameters[contains(.,'Raycaster3D::')]) or
                                    (($typeValue='SetNumberVariable' or $typeValue='SetStringVariable') and contains(parameters[1],'].')) or
                                    ($typeValue='SetNumberVariable' and contains(parameters[3],'mod(') and contains(parameters[3],parameters[1]))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Tween::TweenBehavior::AddObjectVariableTween3' or $typeValue='Tween::TweenBehavior::AddObjectOpacityTween3' or $typeValue='Tween::StopTween' or
                                    ($typeValue='PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue' and ancestor::layouts[1]/objects[name=current()/parameters[1] and barMaximum]) or
                                    ($typeValue='SetStringObjectVariable' and contains(parameters[2],'.')) or
                                    ($typeValue='SetNumberVariable' and contains(parameters[1],'[') and contains(parameters[1],'.') and ancestor::layouts[1]/variables[type='structure' and name=substring-before(current()/parameters[1],'[')]) or
                                    ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and ancestor::layouts[1]/variables[type='structure' and name=substring-before(current()/parameters[4],'.')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='TextObject::String' and (contains(parameters[3],'.Physics2Behavior::') or ../conditions[(type/value='VarObjetTxt' or type/value='StringObjectVariable') and parameters[1]=current()/parameters[1]])) or contains('|Physics2::DistanceJointDampingRatio|Physics2::DistanceJointFrequency|Physics2::DistanceJointLength|Physics2::EnablePrismaticJointLimits|Physics2::EnablePrismaticJointMotor|Physics2::EnableRevoluteJointMotor|Physics2::EnableWheelJointMotor|Physics2::FrictionJointMaxForce|Physics2::FrictionJointMaxTorque|Physics2::GearJointRatio|Physics2::GravityY|Physics2::MotorJointAngularOffset|Physics2::MotorJointCorrectionFactor|Physics2::MotorJointMaxForce|Physics2::MotorJointMaxTorque|Physics2::MotorJointOffset|Physics2::MouseJointDampingRatio|Physics2::MouseJointFrequency|Physics2::MouseJointMaxForce|Physics2::PrismaticJointLimits|Physics2::PrismaticJointMaxMotorForce|Physics2::PrismaticJointMotorSpeed|Physics2::RevoluteJointLimits|Physics2::RevoluteJointMaxMotorTorque|Physics2::RopeJointMaxLength|Physics2::WeldJointDampingRatio|Physics2::WeldJointFrequency|Physics2::WheelJointDampingRatio|Physics2::WheelJointFrequency|',concat('|',$typeValue,'|'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='NavMeshPathfinding::MoveTo' or $typeValue='CharacterMovement::ChooseAnimationDirection' or ($typeValue='ActivateBehavior' and ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[name=current()/parameters[2] and type='NavMeshPathfinding::NavMeshCharacterBehavior'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdSlopeEdges] and ($typeValue='HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey' or $typeValue='HedgehogPlatformer::HedgehogCharacter::SimulateRightKey' or $typeValue='HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey' or $typeValue='HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Delete' and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::HasAnimationEnded' and parameters[1]=current()/parameters[1]] and parameters[1]=ancestor::layouts[1]/objects[animations and count(animations)=count(animations/directions/sprites)]/name">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='PauseAnimation' or $typeValue='PlayAnimation' or $typeValue='AnimatableCapability::AnimatableBehavior::PauseAnimation' or $typeValue='AnimatableCapability::AnimatableBehavior::PlayAnimation' or
                                    (starts-with($typeValue,'PrimitiveDrawing::') and ancestor::layouts[1]//actions[type/value='PrimitiveDrawing::OutlineOpacity' and parameters[1]=current()/parameters[1]] and contains('|FillColor|FillOpacity|OutlineColor|OutlineOpacity|OutlineSize|Circle|Line|Rectangle|',concat('|',substring-after($typeValue,'::'),'|'))) or
                                    ($typeValue='ModVarScene' and contains(parameters[3],'.Sprite()')) or
                                    $typeValue='RenderToSprite::RenderScene' or $typeValue='AllBinaryProject::ShowScene' or $typeValue='BehaviorRemapper::RemapForPlatformer::SetCustom' or
                                    ($typeValue='TextObject::ChangeColor' and contains(parameters[2],'RandomColor::')) or
                                    ($typeValue='TextObject::String' and contains(parameters[3],'.VariableString(') and ancestor::layouts[1]//actions[type/value='RenderToSprite::RenderScene']) or
                                    $typeValue='FixCamera' or (../conditions[type/value='CollisionNP'] and not(../conditions[type/value!='CollisionNP' or parameters[1]!=current()/parameters[1]]) and parameters[1]=ancestor::layouts[1]/objects[behaviors[type='PlatformBehavior::PlatformerObjectBehavior' and ignoreDefaultControls='true']]/name and not(../actions[parameters[1]!=current()/parameters[1] or (type/value!='ModVarObjet' and not(starts-with(type/value,'PlatformBehavior::Simulate')))]) and not(../events))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='Delete' and ../conditions[type/value='CollisionNP']/parameters[2]=ancestor::layouts[1]/objects[animations/directions/sprites[hasCustomCollisionMask='true' and count(customCollisionMask) &gt; 1]]/name) or starts-with($typeValue,'OrbitingObjects::OrbitingObjectEmitter::') and ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[type='OrbitingObjects::OrbitingObjectEmitter']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Checkpoints::SaveCheckpoint' or $typeValue='Checkpoints::LoadCheckpoint' or $typeValue='RoomBasedCameraMovement::MoveCameraToActiveRoom' or
                              ($typeValue='RectangularFloodFill::RectangularFloodFill' and ancestor::layouts/objects[type='Sprite']/name=parameters[3]) or
                              ($typeValue='CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject' and ancestor::layouts[1]/objects[type='Sprite']/name=parameters[2]) or
                              $typeValue='MinesweeperFunctions::CalculateGridNeighbors' or
                              ($typeValue='Delete' and (../actions[type/value='RectangularFloodFill::RectangularFloodFill'] or ../conditions[type/value='CollisionNP' and parameters[5] and parameters[1]=current()/parameters[1]])) or
                              (ancestor::layouts//actions[type/value='RoomBasedCameraMovement::MoveCameraToActiveRoom'] and
                                  ($typeValue='SeparateFromObjects' or $typeValue='TopDownMovementBehavior::Deceleration' or $typeValue='TopDownMovementBehavior::MaxSpeed' or
                                   ($typeValue='TextObject::String' and contains(parameters[3],'Variable('))))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='ActivateBehavior' and (parameters[2]='Physics3D' or
                            (ancestor::layouts[1]/objects | /game/objects)[name=current()/parameters[1]]/behaviors[type='Physics2::Physics2Behavior' and name=current()/parameters[2]])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$instructionCreateByName">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetZOrder' or $typeValue='ScalableCapability::ScalableBehavior::SetValue') and ancestor::layouts/objectsGroups/name=parameters[1]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='SetBooleanObjectVariable' and ancestor::layouts[1]/objects/name=parameters[1] and
                              (../conditions[type/value='PickAllInstances'] or ../conditions[type/value='IsCursorOnObject']) and ../../actions[type/value='PathfindingBehavior::SetDestination']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdChoices] and ($typeValue='Delete' or $typeValue='SetBooleanObjectVariable') and ancestor::events/conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[1]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdChoices] and ($typeValue='PathfindingBehavior::SetDestination' or ($typeValue='ActivateBehavior' and parameters[2]='Pathfinding'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='RTSUnitSelection::RTSUnitSelection' and ancestor::layouts[1]/objects[type='PrimitiveDrawing::Drawer']/name=parameters[3]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarObjet' and parameters[3]='=' and contains(parameters[4],'.Variable(') and ../conditions[type/value='CollisionNP']) or
                        $typeValue='TopDownMovementBehavior::IgnoreDefaultControls' or $typeValue='TopDownMovementBehavior::Deceleration'">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdTiled]/name=parameters[1] and contains('|TileMap::SetAnimationSpeedScale|TileMap::SetLayerIndex|TileMap::SetTilemapJsonFile|TileMap::SetDisplayMode|',concat('|',$typeValue,'|'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects[gdGrid] and ($typeValue='TileMapTools::SnapOnTile' or $typeValue='TileMapTools::SetTileIdAtObject' or $typeValue='TileMapTools::RemoveTileAtObject' or $typeValue='SetCenter' or $typeValue='SetCenterY')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue='SetNumberVariable' or $typeValue='MettreX' or $typeValue='MettreY') and contains(parameters[3],'PinchGesture::')) or
                            ($typeValue='SetNumberObjectVariable' and ancestor::events/variables and contains(parameters[4],'RandomWithStep('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetX' or $typeValue='SetY' or $typeValue='SetXY') and
                        (ancestor::events/variables/name=parameters[3] or ancestor::events/variables/name=parameters[5] or
                         parameters[contains(.,'TimeFromStart(')] or contains(parameters[3],'.Variable(') or ancestor::layouts/objects[gdLight]/name=parameters[1])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='PanelSpriteButton::PanelSpriteButton::SetOpacity' or
                            $typeValue='PanelSpriteButton::PanelSpriteButton::Activate' or
                            ($typeValue='ChangeColor' and contains(parameters[2], 'ColorConversion::')) or
                            ($typeValue='Rotate' and (string-length(parameters[3]) > 0 or ancestor::layouts[1]/objects[gdLight or behaviors[type='Lighting::LightObstacleBehavior']]/name=parameters[1]))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue,'ChatBubble::ChatBubble::DrawChatBubble')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetNumberObjectVariable' and ancestor::events/conditions[(type/value='Physics2::Collision' or type/value='Physics2::CollisionStarted') and (parameters[1]=current()/parameters[1] or parameters[3]=current()/parameters[1])]) or
                            ($typeValue='SetNumberObjectVariable' and contains(parameters[4],'.Physics2::') and contains(parameters[4],'LinearVelocityAngle(')) or
                            (($typeValue='ModVarObjet' or $typeValue='SetNumberObjectVariable') and parameters[3]='=' and (contains(parameters[4],'RandomFloat(') or contains(parameters[4],'RandomFloatInRange(') or contains(parameters[4],'pow(')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue,'LevelSelector::LevelSelector::') or
                            ($typeValue='SetNumberVariable' and (contains(parameters[3],'.ChosenLevel(') or /game/variables[type='structure']/name=substring-before(parameters[1],'.'))) or
                            ($typeValue='SetStringVariable' and contains(parameters[3],'CurrentSceneName()')) or
                            ($typeValue='LireFichierTxt' and /game/variables/name=parameters[4]) or
                            ($typeValue='JSONToVariableStructure2' and /game/variables/name=parameters[2]) or
                            ($typeValue='EcrireFichierTxt' and (contains(parameters[3],'ToJSON(') or contains(parameters[2],'VariableString(')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='Delete' and count(../conditions)=1 and ../conditions[type/value='MouseButtonReleased'] and not(../../type='BuiltinCommonInstructions::Standard')) or
                            ($typeValue='SetXY' and parameters[2]='*' and parameters[4]='*') or
                            (../conditions[type/value='ZOrder' and parameters[1]=current()/parameters[1]] and contains('|SetXY|ChangeLayer|ChangeScale|Opacity|Delete|',concat('|',$typeValue,'|'))) or
                            (../conditions[type/value='VarObjet' and parameters[1]=current()/parameters[1]] and ancestor::layouts[1]/objects[type='ParticleSystem::ParticleEmitter']/name=parameters[1] and ($typeValue='SetXY' or $typeValue='SetAngle'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='TextObject::String' and contains(parameters[3],'.AnimationName()')) or
                            ($typeValue='ModVarObjet' and parameters[3]='=' and contains(parameters[4],'.Variable(') and ../actions[type/value='Create']/parameters[2]=parameters[1])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$groupCreate">
                        <xsl:variable name="item" select="parameters[2]"/>
                        @Override
                        public boolean process() throws Exception { return this.processCreate(); }
                        @Override
                        public boolean processCreate() throws Exception {
                            final GDExtensionObjectList objects = new GDExtensionObjectList(<xsl:value-of select="$layoutIndex"/>,"<xsl:value-of select="$item"/>",
                                this.gdObjectsFactory.<xsl:value-of select="$item"/>GDObjectFactory, this.resources.<xsl:value-of select="$item"/>GDGameLayerFactory,
                                this.globals.<xsl:value-of select="$item"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$item"/>Width(0),
                                this.imageResources.<xsl:value-of select="$item"/>Height(0),this.scale);
                            final GDGameLayer created = objects.create(this.globals.instructions,
                                (int)this.globals.instructions.readDecimal(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[3]"/></xsl:call-template>"),
                                (int)this.globals.instructions.readDecimal(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[4]"/></xsl:call-template>"),
                                "<xsl:value-of select="translate(parameters[5],'&quot;','')"/>");
                            this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(ancestor::layouts[1]/objects[name=$item]/preceding::objects)+count(ancestor::layouts[1]/objects[name=$item]/preceding::objectsGroups)"/>] = created;
                            return true;
                        }
                        @Override
                        public void processEnd() throws Exception { }
                        @Override
                        public boolean processGD(final GDGameLayer[] layers) throws Exception { return this.process(); }
                    </xsl:when>
                    <xsl:when test="ancestor::events[conditions[type/value='MouseButtonPressed'] and conditions[type/value='BuiltinCommonInstructions::Once'] and conditions[type/value='IsCursorOnObject']/parameters[1]=ancestor::layouts[1]/objectsGroups/name] and contains('|SetAnimationName|ChangeAnimation|ModVarObjet|ModVarObjetTxt|TextObject::String|',concat('|',$typeValue,'|'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Delete' and ../actions[type/value='TextObject::String'] and ancestor::events[conditions[type/value='MouseButtonPressed'] and conditions[type/value='IsCursorOnObject' and parameters[1]=current()/parameters[1] and not(type/inverted='true')]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetNumberObjectVariable' and ancestor::events/conditions[type/value='PickNearest']) or ($typeValue='Delete' and ../conditions[type/value='PickNearest' and parameters[1]=current()/parameters[1]])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetAnimationName' and ../conditions[type/value='Opacity'] and ../conditions[type/value='CollisionNP'] and ../actions[type/value='SetAnimationName']) or ($typeValue='Delete' and ancestor::events/actions[type/value='Noise::SetSeed'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='ActivateBehavior' and ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[type='TopDownMovementBehavior::TopDownMovementBehavior' and name=current()/parameters[2]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Noise::Create' or $typeValue='Noise::SetSeed' or
                            (($typeValue='TextObject::String' or $typeValue='Opacity') and parameters[contains(.,'Noise::')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='AddForceAL' and parameters[4]='1' and ../actions[type/value='PickAllInstances']/parameters[2]=parameters[1])
                            or $typeValue='ChangeAnimationSpeedScale' or $typeValue='PlatformBehavior::MaxSpeed' or $typeValue='FlipX' or
                            ($typeValue='TextObject::String' and contains(parameters[3], '.AnimationSpeedScale(')) or
                            ($typeValue='ResetTimer' and (ancestor::layouts//actions/parameters[contains(.,'TimerElapsedTime(')] or ancestor::layouts//events[conditions[type/value='SceneJustBegins' and type/inverted='true'] and conditions[type/value='Timer' and parameters[3]=current()/parameters[2]]]))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='Delete' and preceding-sibling::actions[(type/value='PickRandomInstance' or type/value='AjoutHasard') and parameters=current()/parameters[1]]) or
                            $typeValue='FaceForward::FaceForward::SetRotationSpeed' or
                            ($typeValue='ModVarObjet' and (../actions[type/value='AddForceAL' and contains(parameters[3],'.Value(')]
                                or (../conditions[type/value='IsCursorOnObject' and parameters[1]=current()/parameters[1] and not(type/inverted='true')] and ../../conditions[type/value='MouseButtonPressed']))) or
                            ($typeValue='AddForceAL' and contains(parameters[3],'.Value('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(ancestor::layouts[1]/objectsGroups/name=parameters[1] and ($typeValue='AddForceAL' or $typeValue='ChangeAnimation' or $typeValue='ChangeScale' or ($typeValue='Delete' and ../conditions[type/value='Opacity']))) or
                         $typeValue='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera' or $typeValue='FollowObjectsWithCamera::FollowObjectsWithCamera' or
                         $typeValue='CopyCameraSettings::CopyCameraSettings' or $typeValue='TravelToRandomPositions::TravelToRandomPositions' or
                         ($typeValue='TextObject::String' and (contains(parameters[3],'CameraCenterX(') or contains(parameters[3],'CameraCenterY(') or contains(parameters[3],'CameraZoom('))) or
                         (ancestor::layouts//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera'] and
                          ($typeValue='SetZOrder' or $typeValue='PrimitiveDrawing::OutlineSize' or $typeValue='PrimitiveDrawing::Rectangle' or $typeValue='Checkbox::Checkbox::SetChecked'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Reflection::Reflect' and ancestor::layouts/objects/name=parameters[2]">
                        <xsl:variable name="object" select="parameters[2]"/>
                        private final GDInstruction reflection = new GDInstruction(this.globals,this.gameGlobals,
                                this.gameGlobals.channelSoundArray,<xsl:call-template name="instructionParameters"/>);
                        @Override
                        public boolean process() throws Exception {
                            return this.reflection.reflect(new GDExtensionObjectList(<xsl:value-of select="$layoutIndex"/>, "<xsl:value-of select="$object"/>",
                                    this.gdObjectsFactory.<xsl:value-of select="$object"/>GDObjectFactory, this.resources.<xsl:value-of select="$object"/>GDGameLayerFactory,
                                    this.globals.<xsl:value-of select="$object"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$object"/>Rectangle.getWidth(),
                                    this.imageResources.<xsl:value-of select="$object"/>Rectangle.getHeight(), this.scale));
                        }
                    </xsl:when>
                    <xsl:when test="$typeValue='ObjectSpawner::ObjectSpawner::SpawnObject' and ancestor::layouts/objects/name=parameters[3]">
                        <xsl:variable name="object" select="parameters[3]"/>
                        private boolean spawn(final int index, final GDGameLayer[] picked) throws Exception {
                            final GDInstruction instruction=new GDInstruction(this.globals,this.gameGlobals,
                                    this.gameGlobals.channelSoundArray,<xsl:call-template name="instructionParameters"/>);
                            return instruction.spawn(index,picked,new GDExtensionObjectList(<xsl:value-of select="$layoutIndex"/>, "<xsl:value-of select="$object"/>",
                                    this.gdObjectsFactory.<xsl:value-of select="$object"/>GDObjectFactory, this.resources.<xsl:value-of select="$object"/>GDGameLayerFactory,
                                    this.globals.<xsl:value-of select="$object"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$object"/>Width(0)<xsl:if test="count(ancestor::layouts/objects[name=$object]/animations[1]/directions[1]/sprites)>1"> / <xsl:value-of select="count(ancestor::layouts/objects[name=$object]/animations[1]/directions[1]/sprites)"/></xsl:if>,
                                    this.imageResources.<xsl:value-of select="$object"/>Height(0), this.scale));
                        }
                        @Override
                        public boolean process() throws Exception { return this.spawn(-1,new GDGameLayer[0]); }
                        @Override
                        public boolean processIndex(final int index) throws Exception { return this.spawn(index,new GDGameLayer[0]); }
                        @Override
                        public boolean processGD(final GDGameLayer[] picked) throws Exception { return this.spawn(-1,picked); }
                    </xsl:when>
                    <xsl:when test="($typeValue='SetX' or $typeValue='SetY') and ../../conditions[type/value='PosX' or type/value='PosY'] and ../conditions[type/value='PickedInstancesCount' and parameters[1]=current()/parameters[1]] and not(../conditions[type/value='PickAllInstances'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue,'Turret::Turret::') and not(contains($forExtension,'found'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='ObjectSpawner::ObjectSpawner::SetSpawnerCapacity' or $typeValue='ObjectSpawner::ObjectSpawner::SetSpawnPeriod'">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarScene' and (contains(parameters[3],'TimeDelta(') or (ancestor::externalEvents and (contains(parameters[3],'.X()') or contains(parameters[3],'.Y()'))))) or
                                    ($typeValue='SetXY' and parameters[2]='+' and parameters[4]='+' and contains(parameters[3],'TimeDelta(') and contains(parameters[5],'TimeDelta('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(contains('|MettreXY|SetXY|',concat('|',$typeValue,'|')) and parameters[2]='=' and parameters[4]='=' and
                                     (../conditions[type/value='CollisionNP'] or (contains(parameters[3],'TouchX(') and contains(parameters[5],'TouchY(') and contains(parameters[3],'.Variable(')))) or
                                    $typeValue='PanelSpriteSlider::PanelSpriteSlider::SetValue' or
                                    ($typeValue='RotateTowardPosition' and contains(parameters[2], 'CursorX('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]//actions[type/value='CurvedMovement::SpeedPathMovement::SetPath'] and contains('|CurvedMovement::CreatePathFromSvg|CurvedMovement::ScalePath|CurvedMovement::SpeedPathMovement::SetPath|CurvedMovement::SpeedPathMovement::SetPositionOnPath|CurvedMovement::SpeedPathMovement::AccelarateAt|',concat('|',$typeValue,'|'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='SetZOrder' and parameters[2]='=' and number(parameters[3])=number(parameters[3]) and
                            (ancestor::layouts/objectsGroups/name=parameters[1] or ancestor::layouts/objects/name=parameters[1] or /game/objects/name=parameters[1])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts/objects/behaviors[type='RectangleMovement::RectangleMovement'] and
                        ((contains('|SetXY|PrimitiveDrawing::Rectangle|PrimitiveDrawing::LineV2|TextObject::String|',concat('|',$typeValue,'|')) and parameters[contains(.,'.RectangleMovement::')]) or
                        (starts-with($typeValue,'RectangleMovement::RectangleMovement::') and contains('|SetLeft|SetRight|SetTop|SetBottom|SetHorizontalEdgeDuration|SetVerticalEdgeDuration|ToogleClockwise|TeleportToCorner|',concat('|',substring-after($typeValue,'RectangleMovement::RectangleMovement::'),'|'))))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='AnimatableCapability::AnimatableBehavior::SetIndex' or $typeValue='SetNumberObjectVariable') and ancestor::events/conditions[type/value='BuiltinCommonInstructions::Or' and subInstructions[type/value='Raycast' and parameters[1]=current()/parameters[1]] and not(subInstructions[type/value!='Raycast'])]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='MagneticEffect::MagneticEffect::Attraction' or $typeValue='MagneticEffect::MagneticEffect::StopAttraction' or $typeValue='AddForceVers' or $typeValue='AddForceTowardObject' or ($typeValue='AddForceAL' and ../self::events[count(actions)=1 and not(events) and actions[type/value='AddForceVers' or type/value='AddForceTowardObject' or (type/value='AddForceAL' and parameters[4]!='1')] and conditions[type/value='KeyPressed' or type/value='AnyKeyPressed']])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue='SetX' or $typeValue='SetY') and parameters[2]='=' and (contains(parameters[3],'.PointX(') or contains(parameters[3],'.PointY('))) or
                                    ($typeValue='OpacityCapability::OpacityBehavior::SetValue' and ancestor::layouts/objectsGroups/name=parameters[1]) or
                                    ($typeValue='SetXY' and parameters[2]='=' and parameters[4]='=' and parameters[contains(.,'lerp(')]) or
                                    (($typeValue='SetX' or $typeValue='SetY') and contains(parameters[3],'lerp(')) or
                                    ($typeValue='SetNumberVariable' and contains(parameters[3],'TimerElapsedTime('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarScene' and ../actions[starts-with(type/value,'Physics2::Add')] and (contains(parameters[3],'.PointX(') or contains(parameters[3],'.PointY('))) or
                                    ($typeValue='SetNumberVariable' and (contains(parameters[3], 'StartedTouchOrMouseId(') or contains(parameters[3], 'JointReactionForce('))) or
                                    ($typeValue='ModVarObjet' and ancestor::layouts/objectsGroups/name=parameters[1] and ../actions[starts-with(type/value,'Physics2::')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarObjet' and ../conditions[type/value='PlatformBehavior::IsOnFloor'] and ../conditions[type/value='CollisionNP' and parameters[2]=current()/parameters[1]]) or
                                    ($typeValue='LinkedObjects::LinkObjects' and ../actions[type/value='Create'][2]) or
                                    ($typeValue='PathfindingBehavior::SetDestination' and ../conditions[type/value='ObjectTimer' or type/value='PathfindingBehavior::PathFound']) or
                                    ($typeValue='Delete' and ../conditions[type/value='BuiltinCommonInstructions::Or' and descendant::subInstructions[type/value='MouseButtonReleased'] and descendant::subInstructions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=current()/parameters[1]]]) or
                                    $typeValue='PutAroundPosition' or ($typeValue='ModVarScene' and (contains(parameters[3],'Count(') or contains(parameters[3],'.Width(') or contains(parameters[3],'.Height(')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='SnapToGrid::SnapObjectToVirtualGrid' or
                                    $typeValue='Toolbar::UpdateToolSelection' or $typeValue='Toolbar::SetTool' or
                                    ($typeValue='SetNumberObjectVariable' and ancestor::layouts[1]/objectsGroups/name=parameters[1] and parameters[3]='=' and ancestor::layouts[1]//conditions[type/value='DraggableBehavior::Dropped' and parameters[1]=current()/parameters[1]]) or
                                    ($typeValue='SetXY' and parameters[2]='=' and parameters[4]='=' and ancestor::events/conditions[type/value='DraggableBehavior::Dropped'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='PauseObjectTimer' or $typeValue='UnPauseObjectTimer' or
                                  (($typeValue='ChangeColor' or $typeValue='ChangeScale') and ../conditions[type/value='ObjectTimer' and parameters[1]=current()/parameters[1]]) or
                                  ($typeValue='ModVarObjet' and parameters[3]='=' and contains(parameters[4],'/') and ancestor::layouts[1]//conditions[type/value='ObjectTimer' and contains(parameters[3],current()/parameters[2])])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetZOrder' and ../conditions[type/value='CollisionNP'] and ../actions[type/value='Sticker::Sticker::Stick']) or
                            ($typeValue='ChangeScale' and parameters[2]='=' and contains(parameters[3],'cos(')) or
                            ($typeValue='Delete' and ../conditions[type/value='PickRandomInstance'] and ../conditions[type/value='KeyReleased'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="contains('|Sticker::Sticker::Stick|SwipeGesture::EnableSwipeDetection|SwipeGesture::SetLayer|SwipeGesture::DrawSwipe|SetObjectVariableAsBoolean|',concat('|',$typeValue,'|')) or
                        (($typeValue='Rotate' or $typeValue='TextObject::String') and parameters[contains(.,'SwipeGesture::') or contains(.,'.Swipe::')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="contains('|Physics2::SetFixedRotation|Physics2::AddDistanceJoint|Physics2::AddRevoluteJointBetweenTwoBodies|Physics2::AddPrismaticJoint|Physics2::AddPulleyJoint|Physics2::AddGearJoint|Physics2::AddWheelJoint|Physics2::AddWeldJoint|Physics2::AddRopeJoint|Physics2::AddFrictionJoint|Physics2::AddMotorJoint|Physics2::RevoluteJointMotorSpeed|Physics2::EnableRevoluteJointLimits|Physics2::WheelJointMaxMotorTorque|Physics2::WheelJointMotorSpeed|Physics2::AddMouseJoint|Physics2::MouseJointTarget|Physics2::Remove joint|Physics2::AddRevoluteJoint|Physics2::SetDynamic|Physics2::ApplyForceTowardPosition|Physics2::SetStatic|Physics2::LinearVelocityX|Physics2::LinearVelocityY|Physics2::LinearVelocityAngle|Physics2::LinearDamping|Physics2::ApplyPolarImpulse|Physics2::ApplyPolarForce|Physics2::ApplyForce|Physics2::ApplyTorque|Physics2::TimeScale|Physics2::Gravity|', concat('|',$typeValue,'|')) or
                                    ($typeValue='ModVarScene' and ../actions[starts-with(type/value,'Physics2::')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='PickRandomInstance' or $typeValue='AjoutHasard' or
                            (contains('|SetX|SetY|MettreX|MettreY|SetAngle|SetAnimationName|ChangeAnimation|SetBooleanObjectVariable|SetStringObjectVariable|SetNumberObjectVariable|ModVarObjet|SetNumberVariable|ModVarScene|SetStringVariable|TextObject::String|Opacity|SetCenter|SetCenterX|SetCenterY|',concat('|',$typeValue,'|')) and ancestor::events[conditions[contains('|PickRandomInstance|AjoutHasard|BoundingBoxCenterX|BoundingBoxCenterY|BoundingBoxLeft|BoundingBoxRight|BoundingBoxTop|BoundingBoxBottom|EstTourne|',concat('|',type/value,'|'))] or actions[type/value='PickRandomInstance' or type/value='AjoutHasard']])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue = 'AnimatableCapability::AnimatableBehavior::SetName' and parameters[3] = '=' and starts-with(parameters[4], '&quot;') and substring(parameters[4], string-length(parameters[4])) = '&quot;') or
                                ($typeValue = 'AnimatableCapability::AnimatableBehavior::SetSpeedScale' and parameters[3] = '=' and number(parameters[4]) = number(parameters[4])) or
                            ($typeValue = 'AddForceXY' and (not(string(parameters[2])) or not(string(parameters[3])) or
                            contains(parameters[2],'.ForceX(') or contains(parameters[2],'.ForceY(') or
                            contains(parameters[3],'.ForceX(') or contains(parameters[3],'.ForceY(')))">
                        <xsl:call-template name="instructionMethods">
                            <xsl:with-param name="forExtension" select="$forExtension"/>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue = 'OpacityCapability::OpacityBehavior::SetValue' and contains(parameters[4], 'Variable(')) or
                            ($typeValue = 'ModVarScene' and parameters[2]='=' and (contains(parameters[3], 'Variable(') or contains(parameters[3], '.Angle()'))) or
                            ($typeValue = 'ModVarObjet' and parameters[3]='=' and contains(parameters[4], '][')) or
                            ($typeValue = 'VariableClearChildren' and ancestor::layouts/variables[type='array']/name=parameters[1]) or
                            (($typeValue='ArrayTools::AppendAll' or $typeValue='ArrayTools::Shuffle' or $typeValue='ArrayTools::Sort') and ancestor::layouts/variables[type='array']/name=parameters[2])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue = 'TextObject::String' and parameters[2] = '=' and
                                (contains(parameters[3], 'Count(') or ancestor::layouts[1]/objectsGroups/name = parameters[1] or /game/objectsGroups/name = parameters[1] or
                                 starts-with(parameters[3], concat(parameters[1], '.VariableString(')) or
                                /game/eventsFunctionsExtensions/eventsFunctions[functionType = 'Expression' and count(parameters) = 1 and count(events) = 1 and
                                not(events/conditions) and count(events/actions) = 1 and events/actions/type/value = 'SetReturnNumber' and
                                contains(events/actions/parameters[1], 'SceneInstancesCount(') and (contains(current()/parameters[3], concat(../name, '::', name, '(')) or contains(current()/parameters[3], concat(../name, '::this.gdUtil.', name, '(')))]))">
                        <xsl:call-template name="instructionMethods">
                            <xsl:with-param name="forExtension" select="$forExtension"/>
                        </xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'EffectCapability::EffectBehavior::EnableEffect' or $typeValue = 'EnableEffect' or
                                $typeValue = 'BuiltinAsync::ResolveAsyncEventsFunction' or
                                $typeValue = 'PlatformBehavior::SetCanJump' or $typeValue = 'PlatformBehavior::JumpSpeed' or $typeValue = 'PlatformBehavior::SimulateControl' or
                                (($typeValue = 'MettreX' or $typeValue = 'MettreY') and ../conditions[parameters[1]=current()/parameters[1] and (type/value='BoundingBoxRight' or type/value='BoundingBoxBottom' or type/value='CenterX' or type/value='CenterY')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='AddForceXY' and parameters[4]='0' and ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[type='TopDownMovementBehavior::TopDownMovementBehavior']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Delete' and ancestor::externalEvents and count(../conditions)=1 and
                            (../conditions[type/value='AnimationEnded' and parameters[1]=current()/parameters[1]] or
                             (../conditions[type/value='VarObjet'] and ../actions[type/value='Delete' and parameters[1]=../conditions/parameters[1]]))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='AddForceXY' and ancestor::externalEvents and ../conditions[type/value='KeyPressed']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue = 'AddForceXY' and parameters[4]='1' and preceding-sibling::actions[type/value='Create']/parameters[2] = parameters[1]) or
                                ($typeValue = 'AddForceXY' and ancestor::layouts/objectsGroups/name = parameters[1]) or
                                ($typeValue = 'ChangeAnimation' and (parameters[2] != '=' or contains(parameters[3], '.Animation()') or contains(parameters[3], '.Variable(') or contains(parameters[3],'PathMovement::'))) or
                                ($typeValue = 'TextObject::String' and parameters[2] = '=' and (contains(parameters[3], '.Animation()') or contains(parameters[3], '.String()') or contains(parameters[3], '.DraggableSliderControl::') or contains(parameters[3], '.Health::'))) or
                                (($typeValue='ChangeAnimation' or $typeValue='Opacity') and ancestor::externalEvents[associatedLayout=/game/layouts[objectsGroups/name=current()/parameters[1]]/name]) or
                                ($typeValue = 'Opacity' and /game/objects/name = parameters[1]) or
                                ($typeValue = 'ModVarGlobal' and parameters[2] = '=' and number(parameters[3]) = number(parameters[3]) and number(parameters[3]) != floor(number(parameters[3])))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue = 'TextObject::String' or $typeValue = 'ChangeColor') and parameters[contains(., 'ReadPixels::')]) or
                            ($typeValue = 'ModVarScene' and parameters[2]='=' and contains(parameters[3], '.DraggableSliderControl::')) or
                            $typeValue = 'DraggableSliderControl::DraggableSliderControl::SetValue'">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='ChangeScale' and parameters[2]='=' and contains(parameters[3],'.ScaleX()')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Delete' and ../actions[type/value='AddForceTowardObject' and parameters[4]='1'] and ancestor::events/conditions[type/value='NbObjet' and parameters[1]=current()/parameters[1]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Delete' and ../conditions[type/value='SystemInfo::IsMobile' or type/value='SystemInfo::HasTouchScreen'] and parameters[1]=ancestor::layouts[1]/objectsGroups/name">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetStringObjectVariable' and (../whileConditions[type/value='CollisionNP' and parameters[2]=current()/parameters[1]] or ../conditions[type/value='PickAllInstances'])) or
                            ($typeValue='Delete' and parameters[1]=ancestor::layouts[1]//whileConditions[type/value='CollisionNP']/parameters[1]) or
                            ($typeValue='Delete' and ../conditions[type/value='CollisionNP' and parameters[1]=current()/parameters[1]] and ../conditions[type/value='AnimatableCapability::AnimatableBehavior::Name'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='ArrayTools::ObjectShuffle' or ($typeValue='SetZOrder' and contains(parameters[3],'SceneInstancesCount(')) or
                            ($typeValue='Delete' and ../conditions[type/value='DraggableBehavior::Dropped' and parameters[1]=current()/parameters[1]] and ../conditions[type/value='CollisionNP'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and starts-with(normalize-space(parameters[4]),'&quot;') and
                                    normalize-space(substring-after(parameters[4],'+'))=(ancestor::layouts[1]/variables/name | /game/layouts[name=current()/ancestor::externalEvents[1]/associatedLayout]/variables/name)">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='ModVarScene' and contains(parameters[3],'.Animation()') and
                                    ancestor::events/conditions[type/value='IsCursorOnObject' and parameters[1]=substring-before(current()/parameters[3],'.Animation()')]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetXY' or $typeValue='AddForceAL' or $typeValue='SetAnimationName') and
                                    ancestor::events[conditions[type/value='RepeatEveryXSeconds::Repeat'] and actions[type/value='Create' and parameters[2]=current()/parameters[1]]]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Delete' and not(../conditions) and ../whileConditions[type/value='SceneInstancesCount' and parameters[2]=current()/parameters[1] and parameters[3]='&gt;' and contains(parameters[4],'.Value()')]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='TextObject::Text::SetFontSize' or $typeValue='TextObject::Scale' or $typeValue='TextObject::WrappingWidth'">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='SaveState::CreateGameSaveStateInStorage' or $typeValue='SaveState::RestoreGameSaveStateFromStorage' or
                                    $typeValue='SaveState::SetVariableSaveConfiguration' or
                                    ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and contains(parameters[4],'SaveState::'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='BoidsMovement::BoidsMovement::MoveToObject' or
                                    $typeValue='BoidsMovement::BoidsMovement::MoveToPosition' or
                                    $typeValue='BoidsMovement::BoidsMovement::AvoidObject' or
                                    starts-with($typeValue,'BoidsMovement::BoidsMovement::SetMax') or
                                    starts-with($typeValue,'BoidsMovement::BoidsMovement::SetCohesion') or
                                    starts-with($typeValue,'BoidsMovement::BoidsMovement::SetSeparation') or
                                    starts-with($typeValue,'BoidsMovement::BoidsMovement::SetAlignment')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='TitleMenu::TitleMenu::ShowMenu' or $typeValue='TitleMenu::TitleMenu::HideMenu' or $typeValue='TitleMenu::TitleMenu::SetButtonEnabled') or
                                    (($typeValue='SetStringVariable' or $typeValue='TextContainerCapability::TextContainerBehavior::SetValue') and parameters[contains(.,'.ClickedButtonId()')]) or
                                    $typeValue='DeviceSensors::ActivateOrientationListener' or $typeValue='DeviceSensors::DeactivateOrientationListener' or
                                    (($typeValue='SetAngle' or $typeValue='AddForceXY') and parameters[contains(.,'DeviceSensors::Orientation') or contains(.,'DeviceSensors::this.gdUtil.Orientation')]) or
                                    $typeValue='DeviceVibration::StartVibration' or $typeValue='DeviceVibration::StartVibrationPattern' or $typeValue='DeviceVibration::StopVibration' or
                                    $typeValue='PutAroundObject' or ($typeValue='ChangeDirection' and ancestor::layouts[1]/objects[name=current()/parameters[1] and not(animations[useMultipleDirections='true'])]) or
                                    ($typeValue='Delete' and ancestor::events/conditions[type/value='Raycast' or type/value='RaycastToPosition'] and ../conditions[type/value='NbObjet' and parameters[1]=current()/parameters[1]]) or ($typeValue='SetAngle' and contains(parameters[3],'.AngleToPosition('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='SetAngle' and ((parameters[2]='=' and contains(parameters[3],'.Angle()')) or contains(parameters[3],'TimeDelta('))) or
                            ($typeValue='ModVarScene' and parameters[2]='=' and contains(parameters[3],'.SpeedPathMovement::')) or
                            ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[3]='=' and (contains(parameters[4],'TimeFormatter::') or contains(parameters[4],'PlayerAuthentication::')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarGlobalTxt' and parameters[2]='=' and contains(parameters[1], '.VariableString(')) or
                            ($typeValue='ModVarGlobalTxt' and parameters[2]='=' and contains(parameters[1],'.') and not(/game/variables/name=substring-before(current()/parameters[1],'.'))) or
                                    ($typeValue='TextObject::String' and parameters[2]='+') or
                                    ($typeValue='ModVarGlobal' and parameters[2]='=' and contains(parameters[3],'.DraggableSliderControl::')) or
                                    ($typeValue='JSONToGlobalVariableStructure' and contains(parameters[1],'VariableString(')) or
                                    ($typeValue='ModVarGlobalTxt' and parameters[2]='=' and contains(parameters[3],'VariableString('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarGlobalTxt' and parameters[2]='=' and contains(parameters[3],'GDGameLayer.Text(')) or
                            ($typeValue='ModVarGlobal' and parameters[2]='=' and contains(parameters[3],'TimerElapsedTime(')) or
                            ($typeValue='SetAngle' and ancestor::layouts/variables/name=parameters[3])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarObjet' and parameters[3]='=' and contains(parameters[4],'::')) or
                            ($typeValue='ModVarScene' and (contains(parameters[3],'::') or contains(parameters[3],'TimerElapsedTime('))) or
                            ($typeValue='TextObject::String' and parameters[2]='=' and (contains(parameters[3],'ToLocaleString(') or contains(parameters[3],'][')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue='ModVarScene' or $typeValue='ModVarSceneTxt') and contains(parameters[1],'[')) or
                            ($typeValue='ModVarSceneTxt' and contains(parameters[1],'.') and contains('0123456789',substring(substring-after(parameters[1],'.'),1,1))) or
                            ($typeValue='ModVarScene' and number(parameters[3])=number(parameters[3]) and number(parameters[3]) != floor(number(parameters[3]))) or
                            ($typeValue='ModVarObjetTxt' and (contains(parameters[4],'VariableString(') or contains(parameters[4],'.Variable(')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ModVarSceneTxt' and (contains(parameters[3],'.String()') or contains(parameters[3],'LastPressedKey('))) or
                             ($typeValue='ModVarScene' and contains(parameters[3],'[')) or ($typeValue='TextEntryObject::String' and parameters[2]='=')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ChangePlan' and (parameters[2]='-' or parameters[2]='+') and contains(parameters[3],'TimeDelta(')) or
                            ($typeValue='ModVarObjet' and parameters[3]='=' and contains(parameters[4],'WithThreeJS::')) or
                            ($typeValue='WithThreeJS::Rotate3DCameraLikeHead' and (not(string(parameters[5])) or parameters[5]='0'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue = 'ChangeAnimation' or $typeValue = 'ModVarScene') and ../conditions[type/value='Animation'] and ../conditions[type/value='IsCursorOnObject'] and ancestor::events/conditions[type/value='MouseButtonReleased'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Health::Health::Hit' and ancestor::layouts and /game/eventsFunctionsExtensions[name='Health']/eventsBasedBehaviors[name='Health']/eventsFunctions[name='Hit']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="ancestor::layouts/objects/behaviors[type='MarchingSquares::MarchingSquaresBehavior'] and
                            (type/value='SpriteMasking::MaskWithShapePainter' or parameters[1]=ancestor::layouts/events//actions[type/value='SpriteMasking::MaskWithShapePainter']/parameters[3] or
                             parameters[1]=ancestor::layouts/events//actions[type/value='MarchingSquares::MarchingSquaresBehavior::ClearField']/parameters[1]) and
                            ($typeValue='SpriteMasking::MaskWithShapePainter' or $typeValue='MarchingSquares::MarchingSquaresBehavior::ClearField' or $typeValue='MarchingSquares::MarchingSquaresBehavior::AddLine' or
                             $typeValue='MarchingSquares::MarchingSquaresBehavior::AddDisk' or $typeValue='MarchingSquares::MarchingSquaresBehavior::MaskDisk' or
                             $typeValue='MarchingSquares::MarchingSquaresBehavior::DrawField' or $typeValue='MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='PathfindingBehavior::SetDestination' and ../conditions[type/value='VarObjet']) or
                            ($typeValue='ModVarObjet' and ancestor::events/conditions[type/value='Raycast' or type/value='RaycastToPosition']) or
                            (($typeValue='SetXY' or $typeValue='Delete' or $typeValue='LinkedObjects::RemoveAllLinksOf') and ../conditions[type/value='VarObjet'] and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo'])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='ActivateBehavior' and parameters[2]='Anchor') or starts-with($typeValue,'TopDownMovementBehavior::Simulate') or $typeValue='ObjectStack::ObjectStack::AddOnTop' or $typeValue='ObjectStack::ObjectStack::Remove' or $typeValue='ObjectStack::ObjectStack::Clear' or
                                    $typeValue='ThreeDFlip::ThreeDFlip::FlipToSecond' or (($typeValue='LinkedObjects::LinkObjects' or $typeValue='SetStringObjectVariable' or $typeValue='AnimatableCapability::AnimatableBehavior::SetName') and ancestor::events/conditions[type/value='IsCursorOnObject']) or (($typeValue='LinkedObjects::LinkObjects' or $typeValue='Opacity') and ../conditions[type/value='Raycast' or type/value='RaycastToPosition']) or
                                    ($typeValue='SetXY' and ../conditions[type/value='LinkedObjects::PickObjectsLinkedTo']) or
                                    $typeValue='RemoveObjectTimer' or
                                    ($typeValue='Delete' and ../conditions[type/value='BuiltinCommonInstructions::Once'] and
                                     not(ancestor::events[type='BuiltinCommonInstructions::ForEach' or conditions[not(type/value='BuiltinCommonInstructions::Once' or type/value='VarSceneTxt' or type/value='StringVariable' or type/value='VarScene' or type/value='NumberVariable')]])) or
                                    ($typeValue='Delete' and ../conditions[(type/value='ObjectTimer' or type/value='VarObjet' or type/value='NumberObjectVariable') and parameters[1]=current()/parameters[1]] and not(../conditions[type/value='CollisionNP'])) or $typeValue='AdvancedJump::HorizontalDash::SimulateDashKey' or $typeValue='AdvancedJump::DiveDash::SimulateDiveKey' or $typeValue='Physics2::ApplyImpulse' or $typeValue='LinkedObjects::RemoveLinkBetween' or $typeValue='LinkedObjects::RemoveAllLinksOf' or $typeValue='LinkedObjects::PickObjectsLinkedTo' or $typeValue='Inventories::AddItem' or $typeValue='Inventories::RemoveItem' or $typeValue='TextInput::TextInputObject::SetText' or $typeValue='TextInput::TextInputObject::Focus' or $typeValue='TiledUnitsBar::TiledUnitsBar::SetValue' or $typeValue='TiledSpriteObject::Width' or $typeValue='TiledSpriteObject::SetOpacity' or $typeValue='TiledSpriteObject::XOffset' or $typeValue='TiledSpriteObject::YOffset' or $typeValue='MultitouchJoystick::MultitouchJoystick::ActivateJoystick' or $typeValue='RotateTowardAngle' or ($typeValue='AddForceAL' and parameters[contains(.,'::this.gdUtil.Joystick')])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(starts-with($typeValue,'Flash::Flash') and (substring-after(substring-after($typeValue,'::'),'::')='Flash' or contains($typeValue,'::Stop') or contains($typeValue,'::SetHalfPeriodTime'))) or $typeValue='SpriteToggleSwitch::SpriteToggleSwitch::SetChecked' or $typeValue='DraggablePhysics::DraggablePhysics::SetMaxForce' or
                                $typeValue='DraggablePhysics::DraggablePhysics::SetMouseButton' or
                                $typeValue='DraggablePhysics::DraggablePhysics::SetFrequency' or
                                $typeValue='DraggablePhysics::DraggablePhysics::SetDamping' or $typeValue='DraggablePhysics::DraggablePhysics::ReleaseDrag'">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='Rotate' and ../conditions[type/value='KeyFromTextPressed' and contains(parameters[2],'VariableString(')]) or
                                    (($typeValue='Rotate' or $typeValue='SetAngle' or $typeValue='ScalableCapability::ScalableBehavior::SetValue') and key('objectsGroupsByName', string(parameters[1]))) or
                                    ($typeValue='AddForceAL' and ancestor::layouts[1]/variables[contains(current()/parameters[3], concat(' ',name))]) or
                                    $typeValue = 'RotateTowardPosition' or $typeValue = 'TourneVersPos' or $typeValue = 'AddForceTowardPosition' or (($typeValue = 'MettreX' or $typeValue = 'MettreY') and contains(parameters[3], '.Variable('))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress' or
                                    $typeValue='SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl' or
                                    ($typeValue='ActivateBehavior' and ancestor::layouts[1]/objects[name=current()/parameters[1]]/behaviors[name=current()/parameters[2] and type=/game/eventsFunctionsExtensions/eventsBasedBehaviors/type]) or
                                    ($typeValue='ActivateBehavior' and /game/eventsFunctionsExtensions/eventsBasedBehaviors/name = parameters[2])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue='Rotate' and ../conditions[type/value='Raycast' or type/value='RaycastToPosition']">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue='Rotate' or $typeValue='SetAngle') and parameters[contains(., '::')]">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="($typeValue = 'MettreX' or $typeValue = 'MettreY' or $typeValue = 'SetX' or $typeValue = 'SetY') and contains(parameters[3], '.VariableChildCount(')">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="(($typeValue = 'MettreXY' or $typeValue = 'SetXY') and parameters[2]='=' and parameters[4]='=' and contains(parameters[5], '.Y()') and (contains(parameters[5], ' + ') or contains(parameters[5], ' - '))) or
                                (($typeValue = 'Opacity' or $typeValue = 'ChangeColor') and (ancestor::layouts[1]/objectsGroups/name | /game/objectsGroups/name) = parameters[1]) or
                                ($typeValue = 'SetAngle' and (contains(parameters[3], 'AngleBetweenPositions(') or contains(parameters[3], 'floor(') or contains(parameters[3], ' / '))) or
                                ($typeValue = 'RotateTowardPosition' and parameters[4] = '0') or
                                ($typeValue = 'TextObject::String' and contains(parameters[3], 'SubStr(')) or
                                $typeValue = 'SetAnimationName'">
                    <xsl:call-template name="instructionMethods">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="
                                $typeValue = 'CentreCamera' or $typeValue = 'CenterCameraOnObject' or
                                $typeValue = 'SetCenter' or $typeValue = 'SetCenterX' or $typeValue = 'SetCenterY' or
                                $typeValue = 'Tween::TweenBehavior::AddObjectOpacityTween2' or
                                $typeValue = 'Tween::TweenBehavior::AddObjectScaleTween2' or
                                $typeValue = 'Tween::TweenSceneVariableNumber3' or $typeValue = 'Tween::TweenCameraPosition' or
                                $typeValue='Tween::TweenBehavior::AddObjectPositionYTween2' or $typeValue='Tween::TweenBehavior::AddObjectPositionXTween2' or
                                $typeValue='PlatformBehavior::SimulateUpKey' or $typeValue='PlatformBehavior::SimulateDownKey' or $typeValue='PlatformBehavior::SimulateLadderKey' or
                                $typeValue = 'Tween::TweenBehavior::AddObjectPositionTween2' or
                                $typeValue = 'Tween::AddObjectOpacityTween' or ($typeValue='ResourceBar::ResourceBar::SetValue' and ancestor::layouts/objects/barMaximum) or ($typeValue='ScoreCounter::ScoreCounter::SetScore' and ancestor::layouts/objects[scoreAtlas]/name=parameters[1]) or $typeValue = 'Tween::AddObjectScaleTween' or $typeValue = 'Tween::AddObjectAngleTween' or $typeValue = 'Tween::AddObjectPositionTween' or $typeValue = 'Tween::AddObjectPositionXTween' or $typeValue = 'Tween::AddObjectPositionYTween' or
                                $typeValue = 'FlippableCapability::FlippableBehavior::FlipX' or
                                $typeValue = 'FlippableCapability::FlippableBehavior::FlipY' or
                                ($typeValue = 'ActivateBehavior' and parameters[2]='PlatformerObject') or
                                ($typeValue='ActivateBehavior' and parameters[2]='CurvedMovement') or
                                $typeValue = 'PlatformBehavior::SimulateLeftKey' or $typeValue = 'PlatformBehavior::SimulateRightKey' or
                                $typeValue = 'PlatformBehavior::SimulateJumpKey' or ($typeValue = 'SetNumberVariable' and ancestor::events/variables/name = parameters[1]) or
                                (($typeValue = 'SetNumberObjectVariable' or $typeValue = 'ModVarObjet') and parameters[3] = '=' and (contains(parameters[4], 'StartedTouchId(') or contains(parameters[4], 'StartedTouchOrMouseId('))) or
                                $typeValue = 'Bounce::Bounce::BounceOff' or $typeValue = 'Bounce::Bounce::BounceOffHorizontally' or
                                $typeValue = 'Bounce::Bounce::BounceOffVertically' or $typeValue = 'ChangeTimeScale' or
                                $typeValue = 'ChangeLayerTimeScale' or
                                $typeValue = 'SetSceneVariableAsBoolean' or $typeValue = 'ToggleSceneVariableAsBoolean' or
                                $typeValue = 'ToggleGlobalVariableAsBoolean' or
                                $typeValue = 'CopyArgumentToVariable2' or $typeValue = 'CopyVariableToArgument' or $typeValue = 'CopyVariableToArgument2'">
                    <xsl:call-template name="instructionMethods">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='SpatialSound::SetSoundPosition' or $typeValue='SpatialSound::SetListenerPosition' or
                        ($typeValue='SetGlobalVariableAsBoolean' and parameters[2]='=' and not(parameters[3]))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='ChangeScaleWidth' or $typeValue='ChangeScaleHeight' or
                        ($typeValue='SetXY' and parameters[2]='=' and parameters[4]='=' and contains(parameters[3],'.PointX(') and contains(parameters[5],'.PointY('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='ModVarGlobalTxt' or $typeValue='TextObject::String') and parameters[2]='=' and contains(parameters[3],'LastPressedKey(')) or
                        ($typeValue='Rotate' and number(parameters[2])=number(parameters[2]) and contains(parameters[3],'LastPressedKey('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='BBText::SetBBText' or $typeValue='BBText::SetWrappingWidth' or $typeValue='BBText::SetColor' or $typeValue='BBText::SetOpacity'">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='ChangeAnimation' and ancestor::layouts[1]/objectsGroups/name=parameters[1] and ../conditions[type/value='VarObjetTxt']) or
                        ($typeValue='TextObject::String' and contains(parameters[3],'TimeFromStart('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='TextObject::Opacity' or ($typeValue='TextObject::String' and parameters[2]='=' and contains(parameters[3], 'TimerElapsedTime('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='Screenshot::TakeScreenshot' or $typeValue='FileSystem::MakeDirectory' or $typeValue='FileSystem.MakeDirectory' or
                        ($typeValue='TextObject::String' and parameters[2]='=' and
                        (contains(parameters[3],'FileSystem::') or preceding-sibling::actions[1][type/value='FileSystem::MakeDirectory' or type/value='FileSystem.MakeDirectory']))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='PanelSpriteButton::PanelSpriteButton::SetLabelText' and ancestor::layouts[1]/objects[name=current()/parameters[1] and dynamicButtonLabels='true']) or
                        (($typeValue='Rotate' or $typeValue='ChangeScale' or $typeValue='ChangeColor') and ../conditions[starts-with(type/value,'ButtonStates::ButtonFSM::Is') and parameters[1]=current()/parameters[1]])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='TextObject::String' or $typeValue='ModVarSceneTxt') and parameters[2]='=' and (contains(parameters[3],'.VariableString(') or contains(parameters[3],'Choose::'))) or ($typeValue='ChangeColor' and contains(parameters[2],'.VariableString('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='ShowLayer' or $typeValue='HideLayer'">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='SetGlobalVolume' or $typeValue='ModGlobalVolume' or $typeValue='SetMusicChannelVolume' or $typeValue='PauseMusicChannel' or $typeValue='ResumeMusicChannel'">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue='UnloadAllAudio' or $typeValue='ModPlayingOffsetSoundChannel' or
                                $typeValue='SetSoundChannelPitch' or $typeValue='SetSoundChannelVolume' or $typeValue='ModPitchMusicChannel' or $typeValue='FadeSoundVolume' or $typeValue='StopMusicChannel' or $typeValue='StopSoundChannel'">
                    <xsl:call-template name="instructionMethods">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue = 'SetNumberObjectVariable' and contains(parameters[4], ' / ') and (contains(parameters[4],'round(') or ancestor::layouts[1]//actions[type/value='PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue' and parameters[3]=concat(current()/parameters[1],'.',current()/parameters[2])]))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="(starts-with($typeValue,'AbilityBar::AbilityBar::') and ancestor::layouts/objects[abilityAtlas]/name=parameters[1]) or
                        ($typeValue='SetStringVariable' and contains(parameters[3],'.Charges(')) or
                        ($typeValue='SetNumberVariable' and parameters[2]='=' and ancestor::layouts/variables/name=parameters[1] and (contains(parameters[3],'TimeDelta()') or (number(parameters[3])=number(parameters[3]) and contains(parameters[3],'.')))) or
                        (($typeValue='SetX' or $typeValue='SetY') and parameters[2]='=' and contains(parameters[3],'TimeDelta()'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="
                                $typeValue = 'EcrireFichierExp' or $typeValue = 'LireFichierExp' or $typeValue = 'UnloadFile' or $typeValue = 'DeleteFichier' or
                                $typeValue = 'ModVolumeMusicCanal' or $typeValue = 'ModPlayingOffsetMusicChannel' or
                                $typeValue = 'ReadNumberFromStorage' or
                                $typeValue = 'BitmapText::SetTint' or $typeValue = 'BitmapText::BitmapTextObject::SetText' or
                                $typeValue = 'SetEffectStringParameter' or $typeValue = 'SetEffectDoubleParameter' or
                                $typeValue = 'PushString' or $typeValue = 'ClearVariableChildren' or
                                ($typeValue = 'TextContainerCapability::TextContainerBehavior::SetValue' and (contains(parameters[4], 'ArrayTools::') or contains(parameters[4], 'Inventories::'))) or
                                ($typeValue = 'SetStringVariable' and (ancestor::layouts/objectsGroups/name=substring-before(parameters[3], '.') or ancestor::events/variables/name=parameters[1])) or
                                ($typeValue = 'SetNumberObjectVariable' and parameters[3]='=' and ancestor::events/variables/name=parameters[4]) or
                                ($typeValue = 'SetStringObjectVariable' and parameters[3]='=' and (ancestor::events/variables/name=parameters[4] or contains(parameters[4],'.'))) or
                                ($typeValue = 'AnimatableCapability::AnimatableBehavior::SetName' and parameters[3]='=' and not(starts-with(parameters[4],'&quot;'))) or
                                (($typeValue='ReadStringFromStorage' or $typeValue='EcrireFichierTxt') and contains(parameters[2],'+'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="
                                $typeValue = 'VariableRemoveChild' or
                                $typeValue = 'SetWindowTitle' or
                                (contains('|ChangePlan|SetZOrder|',concat('|',$typeValue,'|')) and parameters[2] = '=' and (contains(parameters[3], '.ZOrder()') or contains(parameters[3], '.Y()'))) or
                                $typeValue = 'ClearForces' or
                                ($typeValue = 'Arreter' and ancestor::layouts/objectsGroups/name=parameters[1]) or
                                (($typeValue = 'PauseTimer' or $typeValue = 'UnPauseTimer') and not(ancestor::layouts//conditions[type/value='Timer' and parameters[3]=current()/parameters[2]])) or
                                $typeValue = 'RePlaySoundCanal' or
                                $typeValue = 'ToggleObjectVariableAsBoolean' or
                                $typeValue = 'DragCameraWithPointer::DragCameraWithPointer' or
                                $typeValue = 'ClampCamera' or ($typeValue = 'PathfindingBehavior::SetDestination' and (contains(parameters[4], 'CursorX(') or contains(parameters[4], 'MouseX('))) or
                                $typeValue = 'SetCameraCenterX' or $typeValue = 'PathfindingBehavior::MaxSpeed' or $typeValue = 'DrawPathfinding::DrawPathfinding::DrawPathfinding' or $typeValue = 'SetCameraCenterY' or $typeValue = 'ZoomCamera' or
                                $typeValue = 'PauseSoundCanal' or
                                $typeValue = 'SendAsyncRequest' or
                                $typeValue = 'LoadFile' or
                                $typeValue = 'SetGameResolutionSize' or
                                $typeValue = 'SetCameraAngle' or $typeValue = 'RotateCamera' or
                                $typeValue = 'SetAdaptGameResolutionAtRuntime' or $typeValue = 'SetGameResolutionResizeMode' or
                                $typeValue = 'FadeMusicVolume' or
                                $typeValue = 'RemoveVariableAt' or $typeValue = 'SceneVariableRemoveAt' or $typeValue = 'GlobalVariableRemoveAt' or
                                $typeValue = 'GlobalVariablePushString' or $typeValue = 'PushStringToObjectVariable' or
                                $typeValue = 'PushNumberToObjectVariable' or
                                $typeValue = 'PushNumber' or
                                $typeValue = 'SceneVariablePushNumber'">
                    <xsl:call-template name="instructionMethods">
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                    </xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'TextObject::String' and parameters[2]='=' and (contains(parameters[3], 'Gamepads::') or contains(parameters[3],'LastButtonString('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:call-template name="expressionActionMethods">
                        <xsl:with-param name="actionWithTextObjectString" select="$actionWithTextObjectString"/>
                        <xsl:with-param name="createdObjectsAsString" select="$createdObjectsAsString"/>
                        <xsl:with-param name="extensionNames" select="$extensionNames"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                        <xsl:with-param name="instancesAsString" select="$instancesAsString"/>
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="nodeAsString" select="$nodeAsString"/>
                        <xsl:with-param name="objectsAsString" select="$objectsAsString"/>
                        <xsl:with-param name="objectsGroupsAsString" select="$objectsGroupsAsString"/>
                        <xsl:with-param name="param" select="$param"/>
                        <xsl:with-param name="typeValue" select="$typeValue"/>
                    </xsl:call-template>
                </xsl:otherwise>
                </xsl:choose>

                <xsl:if test="not(contains($forExtension, 'found'))" >

                <xsl:if test="$typeValue = 'Create' and not($groupCreate)" >

                        <xsl:call-template name="createEndActionProcess" >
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
                            <xsl:with-param name="nodeIdAsString" >
                                <xsl:value-of select="$nodeIdAsString" />
                            </xsl:with-param>
                        </xsl:call-template>

                </xsl:if>

                <xsl:if test="$typeValue = 'CreateByName' and not($instructionCreateByName)" >

                        <xsl:call-template name="createByNameEndActionProcess" >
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
                            <xsl:with-param name="nodeIdAsString" >
                                <xsl:value-of select="$nodeIdAsString" />
                            </xsl:with-param>
                        </xsl:call-template>

                </xsl:if>

                            <xsl:for-each select="../conditions" >
                                <xsl:variable name="typeValue" select="type/value" />
                                <xsl:if test="$typeValue = 'SourisSurObjet' or $typeValue = 'IsCursorOnObject'" >
                    <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                    <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                    <xsl:variable name="conditionAsString" >Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" /></xsl:variable>
                        private final String CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="translate($conditionAsString, $quote, ' ')" /> ";
                                </xsl:if>
                            </xsl:for-each>

<!--                            <xsl:for-each select="../events" >
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //private final String EVENTS_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Events nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type" /> parameters=<xsl:value-of select="$parametersAsString" />";
                            </xsl:for-each>
-->

                        <!--
                        ../events
                        -->
                        <xsl:variable name="childEventWithUsedEvent" ><xsl:for-each select="../events" ><xsl:call-template name="childEventWithUsedEvent" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="motionGestureEvent" >true</xsl:with-param></xsl:call-template></xsl:for-each></xsl:variable>
                        <xsl:variable name="hasSourisSurObjetCondition" ><xsl:for-each select="../conditions" ><xsl:variable name="typeValue" select="type/value" /><xsl:if test="$typeValue = 'SourisSurObjet' or $typeValue = 'IsCursorOnObject'" >found</xsl:if></xsl:for-each></xsl:variable>

                        <!-- Actions with a motion handler already dispatch themselves. -->
                        <xsl:if test="contains($childEventWithUsedEvent, 'found') and contains($hasSourisSurObjetCondition, 'found')
                                and not($typeValue='SetBooleanObjectVariable' and parameters[3]='Toggle')
                                and not($typeValue = 'ResetTimer' or $typeValue = 'PlaySound' or $typeValue = 'CameraShake::ShakeCamera')
                                and not($typeValue = 'ModVarGlobal' or $typeValue = 'TextObject::String' or $typeValue = 'Delete' or $typeValue = 'SetSceneVariableAsBoolean' or $typeValue = 'ScalableCapability::ScalableBehavior::SetValue' or $typeValue = 'AnimatableCapability::AnimatableBehavior::SetName')" >
                        //IsCursorOnObject - motionGestureEvent
                        @Override
                        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                            super.processMotionStats(motionGestureEvent);

                            //Conditions - START
                            <xsl:for-each select="../conditions" >
                                <xsl:variable name="typeValue" select="type/value" />
                                <xsl:if test="$typeValue = 'SourisSurObjet' or $typeValue = 'IsCursorOnObject'" >
                            //Condition - //IsCursorOnObject - call - motionGestureEvent
                            //this.logUtil.putF(CONDITION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                                </xsl:if>
                            </xsl:for-each>
                            //Conditions - END

                            return true;
                        }
                        </xsl:if>

                </xsl:if>

                    };

                    public final GD<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GD<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />GDNode();

            </xsl:if>

            </xsl:for-each>
            <!-- actions - END -->

            <xsl:call-template name="actionGDNodes" >
                <xsl:with-param name="caller" >
                    <xsl:value-of select="$caller" />
                </xsl:with-param>
                <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
                <xsl:with-param name="selectedNodeIds" >
                    <xsl:value-of select="$selectedNodeIds" />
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

            </xsl:call-template>

        </xsl:for-each>

    </xsl:template>

    <!-- Keep compiled XSLTC dispatch methods below the JVM method size limit. -->
<xsl:template name="expressionActionMethods">
        <xsl:param name="actionWithTextObjectString"/>
        <xsl:param name="createdObjectsAsString"/>
        <xsl:param name="extensionNames"/>
        <xsl:param name="forExtension"/>
        <xsl:param name="instancesAsString"/>
        <xsl:param name="layoutIndex"/>
        <xsl:param name="nodeAsString"/>
        <xsl:param name="objectsAsString"/>
        <xsl:param name="objectsGroupsAsString"/>
        <xsl:param name="param"/>
        <xsl:param name="typeValue"/>
        <xsl:choose>
                <!-- Resolve scene-local values for shared event sheets against the caller.
                     The source scene can have different groups and variables. -->
                <xsl:when test="($typeValue='SetNumberVariable' and (ancestor::externalEvents or /game/layouts/variables/name=parameters[1] and not(ancestor::layouts[1]/variables/name=parameters[1])))
                        or (($typeValue='SetBooleanVariable' or $typeValue='ToggleSceneVariableAsBoolean') and ancestor::externalEvents)
                        or ($typeValue='ModVarScene' and (contains(parameters[3], 'Variable(__') or not(ancestor::layouts[1]/variables/name=parameters[1]) and not(contains(parameters[1],'.'))))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="(($typeValue='TextObject::ChangeColor' or $typeValue='ChangeColor') and /game/layouts/objectsGroups/name=parameters[1])
                        or ($typeValue='ModVarObjet' and /game/objects/name=parameters[1] and not(/game/objects[name=current()/parameters[1]]/variables/name=parameters[2]))
                        or ($typeValue='SetNumberObjectVariable' and contains(parameters[4],'PickedInstancesCount('))
                        or ($typeValue='ChangeAnimation' and parameters[2]='=' and starts-with(parameters[3],'&quot;'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='SetNumberObjectVariable' and contains(parameters[4],'lerp('))
                        or (($typeValue='ScalableCapability::ScalableBehavior::SetX' or $typeValue='ScalableCapability::ScalableBehavior::SetY' or $typeValue='ScalableCapability::ScalableBehavior::SetValue')
                            and contains(parameters[4],concat(parameters[1],'.')))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='ModVarGlobal' and contains(parameters[3],'PickedInstancesCount('))
                        or ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[3]='=' and contains(parameters[4],'[') and contains(parameters[4],'RandomInRange('))
                        or ($typeValue='SetZOrder' and starts-with(parameters[3],concat(parameters[1],'.')) and (contains(parameters[3],'.Variable(') or not(contains(parameters[3],'('))))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='SetNumberVariable' and parameters[3][contains(.,'.ItemLevel(') or contains(.,'.Money(')])
                        or ($typeValue='SetXY' and parameters[contains(.,'.XOffset()') or contains(.,'.YOffset()')])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='SetStringVariable' and contains(parameters[3],'.SelectedItem()'))
                        or ($typeValue='SetNumberVariable' and parameters[3][contains(.,'.ClaimedReward()') or contains(.,'.ActiveSlot()')])
                        or ($typeValue='ModVarGlobalTxt' and parameters[2]='=' and not(/game/variables/name=parameters[1]) and not(contains(parameters[1],'.')))
                        or ($typeValue='ModVarSceneTxt' and not(ancestor::layouts[1]/variables[name=current()/parameters[1]]) and not(contains(parameters[1],'.')))
                        or ($typeValue='ModVarScene' and contains(parameters[3],' / ') and ancestor::layouts[1]/variables/name=substring-before(current()/parameters[3],' / '))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <!-- The GDUtil prefix marks a call, including after a GDevelop namespace.
                     A namespaced call is expression data, never a Java method reference.
                     The legacy two-phase creation nodes still need their processEnd state. -->
                <xsl:when test="(($typeValue='ScalableCapability::ScalableBehavior::SetX' or $typeValue='ScalableCapability::ScalableBehavior::SetY') and contains(parameters[4],'.Value()'))
                        or ($typeValue='ModVarObjet' and contains(parameters[4],'RandomInRange('))
                        or ($typeValue='SetNumberObjectVariable' and (contains(parameters[4],'.StickAngle()') or contains(parameters[4],'RandomInRange(')))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='ChangeColor' and contains(parameters[2],';') and not(contains(parameters[2],'+')))
                        or (($typeValue='ChangeColor' or $typeValue='TextObject::ChangeColor') and contains(parameters[2],'.Color'))
                        or ($typeValue='ModVarObjet' and contains(parameters[4],'.Variable('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='ResizableCapability::ResizableBehavior::SetWidth' or $typeValue='ResizableCapability::ResizableBehavior::SetHeight')
                            and (ancestor::events/variables/name=parameters[4] or contains(parameters[4],'.Width(') or contains(parameters[4],'.Height('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='SetBooleanObjectVariable' and parameters[3]='Toggle')
                        or ($typeValue='SetNumberVariable' and parameters[contains(.,'Count(') or contains(.,'.Variable(')])
                        or ($typeValue='SetStringVariable' and (ancestor::events/variables/name=parameters[3] or ancestor::externalEvents))
                        or ($typeValue='PrimitiveDrawing::FillColor' and not(starts-with(parameters[2],'&quot;')))
                        or ($typeValue='PrimitiveDrawing::OutlineColor' and not(starts-with(parameters[2],'&quot;')))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='ChangePlan' or $typeValue='SetZOrder' or $typeValue='SetNumberVariable')
                        and (ancestor::events/variables|ancestor::layouts[1]/variables|/game/variables)
                        [type='number' and contains(concat(' ',normalize-space(translate(current()/parameters[3],'()+-*/,','       ')),' '),concat(' ',name,' '))]">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <!-- Fire and FireTowardPosition need the behavior's bullet factory even when the angle is an expression. -->
                <xsl:when test="($typeValue!='Create' and $typeValue!='CreateByName' and not(starts-with($typeValue,'FireBullet::FireBullet::Fire')) and parameters[contains(.,'::this.gdUtil.')])
                        or $typeValue='PanelSpriteSlider::PanelSpriteSlider::Activate'
                        or ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and contains(parameters[4],'.ObjectName()'))
                        or ($typeValue='SetNumberVariable' and contains(parameters[3],'.ZOrder()'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue='TextObject::String' and contains(parameters[3],'Variable(')
                            and preceding-sibling::actions[type/value='LireFichierExp' or type/value='ReadNumberFromStorage'])
                        or ($typeValue='SetAngle' and (contains(parameters[3],'.Value()') or contains(parameters[3],'.JoystickAngle()')))
                        or ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and contains($forExtension,'found') and contains(parameters[4],'&quot;'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="(/game/objectsGroups/name=parameters[1] and contains('|Delete|AddForceAL|SetBooleanObjectVariable|SetNumberObjectVariable|',concat('|',$typeValue,'|')))
                        or ($typeValue='AddForceAL' and parameters[contains(.,'.Variable(')])
                        or ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[contains(.,'&#10;') or contains(.,'&#13;')])
                        or ($typeValue='SetAngle' and not(contains(parameters[3],'(')) and
                            ancestor::layouts[1]/objects[name=substring-before(current()/parameters[3],'.')]/variables/name=substring-after(parameters[3],'.'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:call-template name="remainingActionMethods">
                        <xsl:with-param name="actionWithTextObjectString" select="$actionWithTextObjectString"/>
                        <xsl:with-param name="createdObjectsAsString" select="$createdObjectsAsString"/>
                        <xsl:with-param name="extensionNames" select="$extensionNames"/>
                        <xsl:with-param name="forExtension" select="$forExtension"/>
                        <xsl:with-param name="instancesAsString" select="$instancesAsString"/>
                        <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                        <xsl:with-param name="nodeAsString" select="$nodeAsString"/>
                        <xsl:with-param name="objectsAsString" select="$objectsAsString"/>
                        <xsl:with-param name="objectsGroupsAsString" select="$objectsGroupsAsString"/>
                        <xsl:with-param name="param" select="$param"/>
                        <xsl:with-param name="typeValue" select="$typeValue"/>
                    </xsl:call-template>
                </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

<xsl:template name="remainingActionMethods">
        <xsl:param name="actionWithTextObjectString"/>
        <xsl:param name="createdObjectsAsString"/>
        <xsl:param name="extensionNames"/>
        <xsl:param name="forExtension"/>
        <xsl:param name="instancesAsString"/>
        <xsl:param name="layoutIndex"/>
        <xsl:param name="nodeAsString"/>
        <xsl:param name="objectsAsString"/>
        <xsl:param name="objectsGroupsAsString"/>
        <xsl:param name="param"/>
        <xsl:param name="typeValue"/>
                <xsl:choose>
                <xsl:when test="$typeValue = 'TextObject::String'" >

                        <xsl:if test="contains($actionWithTextObjectString, 'found')" >
                        <xsl:call-template name="textObjectStringActionProcess" >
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
                        </xsl:if>

                    </xsl:when>

                    <xsl:when test="($typeValue = 'TextContainerCapability::TextContainerBehavior::SetValue' and contains(parameters[4], '].')) or ($typeValue = 'SetBooleanVariable' and ancestor::events/variables/name = parameters[1])">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <!-- Parse a quoted label and its variable separately so the label is never qualified. -->
                    <xsl:when test="$typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[3]='=' and starts-with(normalize-space(parameters[4]),'&quot;')
                                    and (ancestor::layouts/variables/name=normalize-space(substring-after(parameters[4],'&quot; +')) or /game/variables/name=normalize-space(substring-after(parameters[4],'&quot; +')))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'TextContainerCapability::TextContainerBehavior::SetValue' and parameters[3] = '=' and contains(parameters[4], 'ToString(') and (not(contains(parameters[4], '::')) or contains(parameters[4], '.Physics2::this.gdUtil.LinearVelocity'))">
                        <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                    </xsl:when>
                    <xsl:when test="$typeValue = 'TextContainerCapability::TextContainerBehavior::SetValue'" >
                        
                        <xsl:call-template name="textContainerCapabilityTextContainerBehaviorSetValueActionProcess" >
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

                <xsl:when test="$typeValue='TextObject::ChangeColor' and (ancestor::layouts/objectsGroups/name=parameters[1] or /game/objectsGroups/name=parameters[1])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'TextObject::ChangeColor'" >

                    <xsl:call-template name="textObjectChangeColorActionProcess" >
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
                
                <xsl:when test="$typeValue = 'SceneBackground'" >

                    <xsl:call-template name="sceneBackgroundActionProcess" >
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
                <xsl:when test="$typeValue = 'ChangeAnimation'" >
                    
                    <xsl:call-template name="changeAnimationActionProcess" >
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
                
                <xsl:when test="$typeValue = 'SetNumberObjectVariable' or $typeValue = 'ModVarObjet'" >
                    
                    <xsl:call-template name="setNumberObjectVariableActionProcess" >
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
                <xsl:when test="($typeValue = 'SetStringObjectVariable' and (../conditions[type/value='CollisionPoint'] or ../conditions[type/value='StringObjectVariable' and parameters[1]=current()/parameters[1]])) or
                                ($typeValue = 'SetBooleanObjectVariable' and /game/layouts/objectsGroups/name = parameters[1])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SetStringObjectVariable'" >
                    
                    <xsl:call-template name="setStringObjectVariableActionProcess" >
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
                <xsl:when test="$typeValue = 'SetBooleanObjectVariable'" >
                    
                    <xsl:call-template name="setObjectVariableAsBooleanActionProcess" >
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
                
                <xsl:when test="$typeValue = 'ModVarSceneTxt'" >

                    <xsl:call-template name="modVarSceneTxtActionProcess" >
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
                <xsl:when test="$typeValue = 'ModVarObjetTxt' and not(/game/layouts/objects[name=current()/parameters[1]]/variables[name=current()/parameters[2]]) and not(contains(parameters[2],'.'))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'ModVarObjetTxt'" >

                    <xsl:call-template name="modVarObjetTxtActionProcess" >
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

                <xsl:when test="$typeValue = 'ObjectSlicer::SliceObjectIntoPieces' or $typeValue = 'SpineObject::SpineObject::SetAnimation'">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SetNumberObjectVariableTxt'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'LinkedObjects::LinkObjects' and ../conditions[type/value='DepartScene' or type/value='SceneJustBegins' or type/value='PickNearest'] and not(../actions[type/value='Create' or type/value='CreateByName'])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'LinkedObjects::LinkObjects'" >
                    
                    <xsl:call-template name="linkedObjectsLinkObjectsActionProcess" >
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
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>                        
                    
                </xsl:when>

                <xsl:when test="$typeValue = 'BuiltinExternalLayouts::CreateObjectsFromExternalLayout'" >
                //BuiltinExternalLayouts::CreateObjectsFromExternalLayout
                <xsl:if test="../conditions[type/value='MouseButtonReleased']">
                private long placementPress = -1;
                @Override
                public boolean processMotion(final MotionGestureEvent event, final MotionGestureInput previous) throws Exception {
                    if (!this.globals.instructions.pointerReleased("<xsl:value-of select="translate(../conditions[type/value='MouseButtonReleased']/parameters[2],'&quot;','')"/>")
                            || this.placementPress == this.globals.instructions.pressNumber()) { return false; }
                    this.placementPress = this.globals.instructions.pressNumber();
                    return this.process();
                }
                </xsl:if>
                @Override
                public boolean process() throws Exception {
                    super.processStats();

                    final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationExternalLayoutGDNodes gdLayoutGDNodes = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationExternalLayoutGDNodes.getInstance();
                    <xsl:variable name="layoutKey" select="normalize-space(substring-after(parameters[2], '+'))"/>
                    final String LAYOUT = <xsl:choose>
                        <xsl:when test="contains($layoutKey,'ToString(')">this.globals.instructions.readText(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[2]"/></xsl:call-template>")</xsl:when>
                        <xsl:when test="ancestor::layouts[1]/variables[name=current()/parameters[2] and type='string']">this.globals.<xsl:value-of select="parameters[2]"/></xsl:when>
                        <xsl:when test="/game/variables[name=current()/parameters[2] and type='string']">this.gameGlobals.<xsl:value-of select="parameters[2]"/></xsl:when>
                        <xsl:when test="$layoutKey != '' and (ancestor::layouts/variables/name = $layoutKey or /game/layouts[name=current()/ancestor::externalEvents/associatedLayout]/variables/name=$layoutKey)"><xsl:value-of select="substring-before(parameters[2], '+')"/> + this.globals.<xsl:value-of select="$layoutKey"/></xsl:when>
                        <xsl:when test="$layoutKey != '' and /game/variables/name = $layoutKey"><xsl:value-of select="substring-before(parameters[2], '+')"/> + this.gameGlobals.<xsl:value-of select="$layoutKey"/></xsl:when>
                        <xsl:otherwise><xsl:value-of select="parameters[2]"/></xsl:otherwise>
                    </xsl:choose>;
                    final int size = gdLayoutGDNodes.layoutNameList.size();
                    String key;
                    int index = 0;
                    while(index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size) {
                        key = (String) gdLayoutGDNodes.layoutNameList.get(index);
                        //stringMaker.append(key);
                        if(this.tsUtil.compareTo(key, LAYOUT) == 0) {
                            break;
                        }
                        index++;
                    }
                    //+ stringMaker.toString()
                    //logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + LAYOUT, this, commonStrings.PROCESS);
                    if (index == size) {
                        this.logUtil.putF("Unknown external layout " + LAYOUT, this, this.commonStrings.PROCESS);
                        return false;
                    }
                    final GDNode layoutGDNode = (GDNode) gdLayoutGDNodes.layoutGDNodeList.get(index);
                    //externalLinkLayoutGDNode - process
                    <xsl:choose>
                    <xsl:when test="parameters[3] and parameters[4] and (parameters[3]!='0' or parameters[4]!='0')">
                    this.globals.instructions.placeExternalLayout(this.globals, this.gameGlobals, layoutGDNode,
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[3]"/></xsl:call-template>",
                        "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[4]"/></xsl:call-template>");
                    </xsl:when>
                    <xsl:otherwise>
                    layoutGDNode.process();
                    </xsl:otherwise>
                    </xsl:choose>
                    
                    return true;
                }

                @Override      
                public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                    super.processGDStats(gameLayerArray);

                    //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, commonStrings.PROCESS);
                    
                    return this.process();
                }

                </xsl:when>

                <xsl:when test="$typeValue = 'LinkedObjects::RemoveLinkBetween'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'LinkedObjects::RemoveAllLinksOf'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                        
                <xsl:when test="$typeValue='PrimitiveDrawing::Circle' or $typeValue='PrimitiveDrawing::Line' or $typeValue='PrimitiveDrawing::OutlineColor' or
                           ($typeValue='PrimitiveDrawing::FillColor' and ancestor::layouts[1]//actions[(type/value='PrimitiveDrawing::Circle' or type/value='PrimitiveDrawing::Line') and parameters[1]=current()/parameters[1]] and not(ancestor::layouts[1]//actions[(type/value='PrimitiveDrawing::Rectangle' or type/value='PrimitiveDrawing::LineV2') and parameters[1]=current()/parameters[1]]))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>

                <!-- PrimitiveDrawing::Circle is handled by instructionMethods above. -->
        
                <!-- PrimitiveDrawing::Line is handled by instructionMethods above. -->
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::LineV2'" >

                    <xsl:call-template name="primitiveDrawingLineV2ActionProcess" >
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
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Ellipse'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::RoundedRectangle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::ChamferRectangle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::RegularPolygon'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Torus'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Star'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Arc'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
            
                <xsl:when test="$typeValue = 'PrimitiveDrawing::BezierCurve'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::QuadraticCurve'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::BeginFillPath'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::EndFillPath'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::PathMoveTo'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::PathLineTo'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::PathBezierCurveTo'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::PathArc'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::PathQuadraticCurveTo'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::ClosePath'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Arc'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::ArcTo'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::Drawer::ClearShapes'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::ClearBetweenFrames'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::FillColor'" >
                    
                    <xsl:call-template name="primitiveDrawingFillColorActionProcess" >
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
        
                <!-- PrimitiveDrawing::OutlineColor is handled by instructionMethods above. -->
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::OutlineSize'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::FillOpacity'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::OutlineOpacity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::UseRelativeCoordinates'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
            
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Scale'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Drawer::SetScaleX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Drawer::SetScaleX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::FlipX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::FlipY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Width'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::Height'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::SetRotationCenter'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
        
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Drawer'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PrimitiveDrawing::SetAntialiasing'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PrimitiveDrawing::Rectangle'" >
                    
                    <xsl:call-template name="primitiveDrawingRectangleActionProcess" >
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

                <xsl:when test="$typeValue = 'AjoutObjConcern'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'AjoutHasard'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

  
                <xsl:when test="$typeValue = 'ObjectVariablePush'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
  
                <xsl:when test="$typeValue = 'ObjectVariablePushString'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
  
                <xsl:when test="$typeValue = 'ObjectVariablePushNumber'" >

                    <xsl:call-template name="objectVariablePushNumberActionProcess" >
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
  
                <xsl:when test="$typeValue = 'ObjectVariablePushBool'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
  
                <xsl:when test="$typeValue = 'ObjectVariableRemoveAt'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>

                <xsl:when test="$typeValue = 'HideLayer'" >

                    <xsl:call-template name="hideLayerActionProcess" >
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
                <xsl:when test="$typeValue = 'ShowLayer'" >

                    <xsl:call-template name="showLayerActionProcess" >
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
                
                <xsl:when test="$typeValue = 'Montre' or $typeValue = 'Show'" >

                    <xsl:call-template name="montreAsShowActionProcess" >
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
                <xsl:when test="$typeValue = 'CacheSouris' or $typeValue = 'HideCursor'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'MontreSouris' or $typeValue = 'ShowCursor'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'Cache' or $typeValue = 'Hide'" >

                    <xsl:call-template name="cacheAsHideActionProcess" >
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
                <xsl:when test="$typeValue = 'TextEntryObject::String'" >

                    <xsl:call-template name="textEntryObjectAsStringActionProcess" >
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
                <xsl:when test="$typeValue = 'PlaySound'" >
                    
                    <xsl:call-template name="playSoundActionProcess" >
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
                <xsl:when test="$typeValue = 'PlayMusic' or $typeValue = 'PreloadMusic' or $typeValue = 'PreloadSound' or $typeValue = 'UnloadSound'" >
                    
                    <xsl:call-template name="playMusicActionProcess" >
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
                <xsl:when test="$typeValue = 'PlayMusicCanal' or $typeValue = 'PlayMusicOnChannel'" >
                    
                    <xsl:call-template name="playMusicCanalActionProcess" >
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
                <xsl:when test="$typeValue = 'StopMusicCanal'" >
                    
                    <xsl:call-template name="stopMusicCanalActionProcess" >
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
                <xsl:when test="$typeValue = 'PlaySoundCanal' or $typeValue = 'PlaySoundOnChannel'" >
                    
                    <xsl:call-template name="playSoundCanalActionProcess" >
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
                <xsl:when test="$typeValue = 'StopSoundCanal'" >
                    
                    <xsl:call-template name="stopSoundCanalActionProcess" >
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
                
                <xsl:when test="$typeValue = 'ResetTimer'" >
                    
                    <xsl:call-template name="resetTimerActionProcess" >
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
                <xsl:when test="$typeValue = 'PauseTimer'" >
                    
                    <xsl:call-template name="pauseTimerActionProcess" >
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
                <xsl:when test="$typeValue = 'UnPauseTimer'" >

                    <xsl:call-template name="unPauseTimerActionProcess" >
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

                <xsl:when test="$typeValue = 'ChangeScale'" >
                    
                    <xsl:call-template name="changeScaleActionProcess" >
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

                <xsl:when test="$typeValue = 'ResetObjectTimer'"><xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template></xsl:when>

                <xsl:when test="$typeValue = 'Opacity' or $typeValue = 'OpacityCapability::OpacityBehavior::SetValue'" >
                    
                    <xsl:call-template name="opacityActionProcess" >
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
                <xsl:when test="$typeValue = 'Create'" >

                    <xsl:call-template name="createActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="param" >
                            <xsl:value-of select="$param" />
                        </xsl:with-param>
                        <xsl:with-param name="nodeAsString" >
                            <xsl:value-of select="$nodeAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>

                <xsl:when test="$typeValue = 'CreateByName'" >

                    <xsl:call-template name="createByNameActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="param" >
                            <xsl:value-of select="$param" />
                        </xsl:with-param>
                        <xsl:with-param name="nodeAsString" >
                            <xsl:value-of select="$nodeAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>                        
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>

                <xsl:when test="$typeValue = 'SetAngle' and (parameters[2]='+' or parameters[2]='-')">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SetAngle'" >
                    
                    <xsl:call-template name="setAngleActionProcess" >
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

                <xsl:when test="$typeValue = 'SetZOrder' or $typeValue = 'ChangePlan'" >
                    
                    <xsl:call-template name="setZOrderActionProcess" >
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

                <xsl:when test="$typeValue = 'ChangeColor'" >
                    
                    <xsl:call-template name="changeColorActionProcess" >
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

                <xsl:when test="$typeValue = 'Scene'" >

                    <xsl:call-template name="sceneActionProcess" >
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

                <xsl:when test="$typeValue = 'SetFullScreen'" >

                    <xsl:call-template name="setFullScreenActionProcess" >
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

                <xsl:when test="$typeValue = 'LaunchFile'" >

                    <xsl:call-template name="launchFileActionProcess" >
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

                <xsl:when test="$typeValue = 'MettreX' or $typeValue = 'SetX'" >

                    <xsl:call-template name="mettreXActionProcess" >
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
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'MettreY' or $typeValue = 'SetY'" >

                    <xsl:call-template name="mettreYActionProcess" >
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
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'MettreXY' or $typeValue = 'SetXY'" >

                    <xsl:call-template name="mettreXYActionProcess" >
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
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                                
                <xsl:when test="$typeValue = 'MettreAutourPos' or $typeValue = 'PutAroundPosition'" >

                    <xsl:call-template name="mettreAutourPosActionProcess" >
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
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'ModVarScene'" >

                    <xsl:call-template name="modVarSceneActionProcess" >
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
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                
                <xsl:when test="$typeValue = 'SetNumberVariable' and parameters[2] = '=' and number(parameters[3]) = number(parameters[3]) and number(parameters[3]) != floor(number(parameters[3])) and ancestor::layouts/variables/name = parameters[1]">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="($typeValue = 'SetNumberVariable' and (contains(parameters[3], 'ToNumber(') or contains(parameters[3], 'pow(') or contains(parameters[3], 'sqrt(') or contains(parameters[3], ' / '))) or ($typeValue = 'SetStringVariable' and ancestor::layouts/variables[name = current()/parameters[1] and type = 'string' and number(value) = value])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'SetNumberVariable' or $typeValue = 'ModVarGlobal'" >

                    <xsl:call-template name="modVarGlobalActionProcess" >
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

                <xsl:when test="$typeValue = 'ModVarGlobalTxt'" >

                    <xsl:call-template name="modVarGlobalTxtActionProcess" >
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

                <xsl:when test="$typeValue = 'Delete'" >
                    
                    <xsl:call-template name="deleteActionProcess" >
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

                <xsl:when test="$typeValue = 'Quit'" >

                    <xsl:call-template name="quitActionProcess" >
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

                <xsl:when test="$typeValue = 'SetGlobalVariableAsBoolean'" >

                    <xsl:call-template name="setGlobalVariableAsBooleanActionProcess" >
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

                <xsl:when test="$typeValue = 'SetBooleanVariable'" >

                    <xsl:call-template name="setSceneVariableAsBooleanActionProcess" >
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

                <xsl:when test="$typeValue = 'SetStringVariable'" >

                    <xsl:call-template name="setStringVariableActionProcess" >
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

                <xsl:when test="$typeValue = 'CopyArgumentToVariable'" >
                    
                    <xsl:call-template name="copyArgumentToVariableActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>

                <xsl:when test="$typeValue = 'JSONToVariableStructure'" >

                    <xsl:call-template name="jsonToVariableStructureActionProcess" >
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

                <xsl:when test="$typeValue = 'JSONToVariableStructure2'" >

                    <xsl:call-template name="jsonToVariableStructure2ActionProcess" >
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

                <xsl:when test="$typeValue = 'JSONToGlobalVariableStructure'" >
                    //JSON to global variable from scene variable - JSONPersistance
                    <xsl:call-template name="jsonToGlobalVariableStructureActionProcess" >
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

                <xsl:when test="$typeValue = 'RotateTowardPosition'" >

                    <xsl:call-template name="rotateTowardPositionActionProcess" >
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

                <xsl:when test="$typeValue = 'Rotate'" >

                    <xsl:call-template name="rotateActionProcess" >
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

                <xsl:when test="$typeValue = 'SetCenterX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'SetCenterY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'RotateTowardAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'RotateTowardPosition'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeLayer'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'MettreAutour'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="($typeValue='Health::Health::SetHealth' and ancestor::layouts/objectsGroups/name=parameters[1] and /game/eventsFunctionsExtensions[name='Health']/eventsBasedBehaviors[name='Health']/eventsFunctions[name='SetHealth']) or
                                ($typeValue='AddForceAL' and contains(parameters[2],'RandomFloatInRange(') and ../actions[type/value='Create']/parameters[2]=parameters[1])">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'AddForceAL' and starts-with(parameters[2],concat(parameters[1], '.TopDownMovement::')) and contains(parameters[2], 'Angle()')">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'AddForceAL'" >

                    <xsl:call-template name="addForceALActionProcess" >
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

                <xsl:when test="$typeValue = 'AddForceXY'" >
                    
                    <xsl:call-template name="addForceXYActionProcess" >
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
                
                <xsl:when test="$typeValue = 'AddForceVersPos'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'Arreter'" >

                    <xsl:call-template name="stopForceActionProcess" >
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

                <xsl:when test="$typeValue = 'SeparateFromObjects'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'Ecarter'" >
                    //Deprecated
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'Rebondir'" >
                    //Deprecated
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ActivateBehavior'" >
                    
                    <xsl:call-template name="activateBehaviorActionProcess" >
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
                <xsl:when test="$typeValue = 'ObjectVariableRemoveChild'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>  
                <xsl:when test="$typeValue = 'ObjectVariableClearChildren'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'ClearVariableChildren'" >
                    
                    <xsl:call-template name="clearVariableChildrenActionProcess" >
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
                <xsl:when test="$typeValue = 'GlobalVariableClearChildren'" >
                    
                    <xsl:call-template name="globalVariableClearChildrenActionProcess" >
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
                <xsl:when test="$typeValue = 'PushString'" >
                    
                    <xsl:call-template name="pushStringActionProcess" >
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
                <xsl:when test="$typeValue = 'PushVariable'" >
                    
                    <xsl:call-template name="pushVariableActionProcess" >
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

                <xsl:when test="$typeValue = 'PauseObjectTimer'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'UnPauseObjectTimer'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'RemoveObjectTimer'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                              
                <xsl:when test="$typeValue = 'SetEffectBooleanParameter'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'SetIncludedInParentCollisionMask'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::SetIndex' and parameters[3] = '=' and not(number(parameters[4]) = number(parameters[4])) and (not(contains(parameters[4], '(')) or contains(parameters[4], '.Variable('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::SetIndex'" >
                    <xsl:call-template name="animatableCapabilityAnimatableBehaviorSetIndexActionProcess" >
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
  
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::SetName'" >
                    <xsl:call-template name="animatableCapabilityAnimatableBehaviorSetNameActionProcess" >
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
  
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::SetSpeedScale'" >
                    <xsl:call-template name="animatableCapabilityAnimatableBehaviorSetSpeedScaleActionProcess" >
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
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::PauseAnimation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'AnimatableCapability::AnimatableBehavior::PlayAnimation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'ParticleSystem::EmitterForceMin'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::EmitterForceMax'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::EmitterAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::EmitterAngleA'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::EmitterAngleB'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ConeSprayAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ZoneRadius'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleLifeTimeMin'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleLifeTimeMax'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleGravityX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleGravityY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleGravityAngle'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleGravityLength'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleColor1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleColor2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleRed1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleRed2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleBlue1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleBlue2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleGreen1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleGreen2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleSize1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleSize2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleAlpha1'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::ParticleAlpha2'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::RecreateParticleSystem'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::SetTank'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::Tank'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::StartEmission'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::StopEmission'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::SetFlow'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::Flow'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::SetTextureFromResource'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::Texture'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ParticleSystem::JumpEmitterForwardInTime'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'EffectCapability::EffectBehavior::SetEffectDoubleParameter'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>                       
                <xsl:when test="$typeValue = 'EffectCapability::EffectBehavior::SetEffectStringParameter'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'EffectCapability::EffectBehavior::SetEffectBooleanParameter'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                                
                <xsl:when test="$typeValue = 'ScalableCapability::ScalableBehavior::SetValue'" >
                    //TWB - does this work?
                    <xsl:call-template name="scalableBehaviorSetValueActionProcess" >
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
                <xsl:when test="$typeValue = 'ScalableCapability::ScalableBehavior::SetX'" >
                    //TWB - does this work?
                    <xsl:call-template name="scalableBehaviorSetXActionProcess" >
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
                <xsl:when test="$typeValue = 'ScalableCapability::ScalableBehavior::SetY'" >
                    //TWB - does this work?
                    <xsl:call-template name="scalableBehaviorSetYActionProcess" >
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
                
                <xsl:when test="$typeValue = 'ResizableCapability::ResizableBehavior::SetWidth'" >

                    <xsl:call-template name="resizableCapabilityResizableBehaviorSetWidthActionProcess" >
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
                <xsl:when test="$typeValue = 'ResizableCapability::ResizableBehavior::SetHeight'" >
                    
                    <xsl:call-template name="resizableCapabilityResizableBehaviorSetHeightActionProcess" >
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
                <xsl:when test="$typeValue = 'ResizableCapability::ResizableBehavior::SetSize'" >
 
                    <xsl:call-template name="resizableCapabilityResizableBehaviorSetSizeActionProcess" >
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
                
                <xsl:when test="$typeValue = 'FlippableCapability::FlippableBehavior::FlipX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'FlippableCapability::FlippableBehavior::FlipY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'ChangeBlendMode'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'ChangeDirection'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeSprite' and parameters[2]='=' and (number(parameters[3])=number(parameters[3]) or contains(parameters[3], '.Variable('))">
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeSprite'" >
                    
                    <xsl:call-template name="changeSpriteActionProcess" >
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
                <xsl:when test="$typeValue = 'PauseAnimation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlayAnimation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeAnimationSpeedScale'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeScaleWidth'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeScaleHeight'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeScale'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeWidth'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeHeight'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'SetSize'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TourneVersPos'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TourneVers'" >
                    <xsl:call-template name="instructionMethods"><xsl:with-param name="forExtension" select="$forExtension"/></xsl:call-template>
                </xsl:when>
                <xsl:when test="$typeValue = 'ChangeColor'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'FlipX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'FlipY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetStatic'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetDynamic'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetFixedRotation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetFreeRotation'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::AddRevoluteJoint'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::AddRevoluteJointBetweenObjects'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ActAddGearJointBetweenObjects'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetAsBullet'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::DontSetAsBullet'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyImpulse'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyImpulseUsingPolarCoordinates'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyImpulseTowardPosition'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyForce'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyForceUsingPolarCoordinates'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyForceTowardPosition'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::ApplyTorque'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetLinearVelocity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetAngularVelocity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetLinearDamping'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PhysicsBehavior::SetAngularDamping'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                
                <xsl:when test="$typeValue = 'PlatformBehavior::Gravity'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>                  
                <xsl:when test="$typeValue = 'PlatformBehavior::MaxFallingSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::LadderClimbingSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::Acceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::Deceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::MaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::JumpSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::JumpSustainTime'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::PlatformerObjectBehavior::SetCurrentFallSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::PlatformerObjectBehavior::SetCurrentSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::CanGrabPlatforms'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PlatformBehavior::PlatformerObjectBehavior::SetCanNotAirJump'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::PlatformerObjectBehavior::AbortJump'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateLeftKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateRightKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateUpKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateDownKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateLadderKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateReleaseLadderKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PlatformBehavior::SimulateReleasePlatformKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'PathfindingBehavior::SetDestination'" >

                    <xsl:call-template name="pathfindingBehaviorSetDestinationActionProcess" >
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
                <xsl:when test="$typeValue = 'PathfindingBehavior::CellWidth'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::CellHeight'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::PathfindingBehavior::SetGridOffsetX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::PathfindingBehavior::SetGridOffsetY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::Acceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::MaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::Speed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::AngularMaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::AngleOffset'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::ExtraBorder'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::AllowDiagonals'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::RotateObject'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::Cost'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'PathfindingBehavior::SetImpassable'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'TopDownMovementBehavior::Acceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::Deceleration'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::MaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::AngularMaxSpeed'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::AngleOffset'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::AllowDiagonals'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::RotateObject'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::SimulateLeftKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::SimulateRightKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::SimulateUpKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::SimulateDownKey'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::SimulateControl'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::IgnoreDefaultControls'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::SimulateStick'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::TopDownMovementBehavior::SetVelocityX'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>
                <xsl:when test="$typeValue = 'TopDownMovementBehavior::TopDownMovementBehavior::SetVelocityY'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <xsl:when test="$typeValue = 'FileSystem::ReadDirectory'" >
                    <xsl:call-template name="fileSystemReadDirectoryActionProcess" >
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
                <xsl:when test="$typeValue = 'FileSystem.LoadStringFromFileSync'" >
                    <xsl:call-template name="fileSystemLoadStringFromFileSyncActionProcess" >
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

                <xsl:when test="$typeValue = 'EcrireFichierTxt'" >
                    //Save JSON - JSONPersistance
                    <xsl:call-template name="ecrireFichierTxtSaveJSONActionProcess" >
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
                <xsl:when test="$typeValue = 'ReadStringFromStorage' or $typeValue = 'LireFichierTxt'" >
                    //Load JSON - JSONPersistance
                    <xsl:call-template name="lireFichierTxtLoadJSONActionProcess" >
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

                <xsl:when test="$typeValue = 'Leaderboards::SavePlayerScore'" >

                    <xsl:call-template name="leaderboardsSavePlayerScoreActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'Leaderboards::DisplayLeaderboard'" >
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
                </xsl:when>

                <!-- Function Specific Actions below here -->
                <xsl:when test="$typeValue = 'SetReturnString'" >
                    
                    <xsl:call-template name="setReturnStringActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>
                <xsl:when test="$typeValue = 'SetReturnBoolean'" >
                    
                    <xsl:call-template name="setReturnBooleanActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>
                <xsl:when test="$typeValue = 'SetReturnNumber'" >
                    
                    <xsl:call-template name="setReturnNumberActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>
                    
                </xsl:when>

                <!-- Extension Actions below here -->
                <xsl:when test="$typeValue = 'PanelSpriteSlider::PanelSpriteSlider::SetValue'" >
                    
                    <xsl:call-template name="panelSpriteSliderPanelSpriteSliderSetValueActionProcess" >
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

                <xsl:when test="$typeValue = 'TextInput::TextInputObject::SetTextColor'" >
                    
                    <xsl:call-template name="textInputTextInputObjectSetTextColorActionProcess" >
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
                <xsl:when test="$typeValue = 'TextInput::TextInputObject::SetFillColor'" >
                    
                    <xsl:call-template name="textInputTextInputObjectSetFillColorActionProcess" >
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
                <xsl:when test="$typeValue = 'TextInputVirtualKeyboard::TextInputVirtualKeyboard::closeKeyboard'" >
                    
                    <xsl:call-template name="textInputVirtualKeyboardTextInputVirtualKeyboardCloseKeyboardActionProcess" >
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
                <xsl:when test="$typeValue = 'TextInputVirtualKeyboard::TextInputVirtualKeyboard::openKeyboard'" >
                    
                    <xsl:call-template name="textInputVirtualKeyboardTextInputVirtualKeyboardOpenKeyboardActionProcess" >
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

                <xsl:when test="$typeValue = 'CameraX'" >
                    
                    <xsl:call-template name="cameraXActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                <xsl:when test="$typeValue = 'CameraY'" >
                    
                    <xsl:call-template name="cameraYActionProcess" >
                        <xsl:with-param name="forExtension" >
                            <xsl:value-of select="$forExtension" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                
                <xsl:when test="not(contains($forExtension,'found')) and ../conditions[type/value='ObjectStack::Contains' and parameters[4]=current()/parameters[2]] and /game/eventsFunctionsExtensions[name=substring-before($typeValue,'::')]/eventsFunctions[name=substring-after($typeValue,'::') and count(parameters)=3 and parameters[1]/type='objectList' and parameters[2]/type='behavior' and parameters[3]/type='objectList'] and ancestor::layouts[1]/objects[name=current()/parameters[4]]">
                    <xsl:variable name="created" select="parameters[4]"/>
                    <xsl:variable name="selection" select="../conditions[type/value='ObjectStack::Contains' and parameters[4]=current()/parameters[2]][1]"/>
                    @Override
                    public boolean process() throws Exception {
                        final GDGameLayer[] selected = this.globals.instructions.selectedLayers(this.globals, "<xsl:value-of select="parameters[2]"/>", <xsl:value-of select="number(substring(generate-id($selection),2)-65536)"/>);
                        if (selected.length == 0) { return false; }
                        return ((GDExtensionExpression) this.gdExtensionGDNodes.<xsl:value-of select="translate($typeValue, ':', '_')"/>GDNode).processBehavior(
                            this.globals, new String[]{"<xsl:value-of select="parameters[2]"/>","<xsl:value-of select="parameters[3]"/>","<xsl:value-of select="$created"/>"},
                            new String[]{"objectList","behavior","objectList"}, -1, selected,
                            new GDExtensionObjectList(<xsl:value-of select="$layoutIndex"/>, "<xsl:value-of select="$created"/>",
                                    this.gdObjectsFactory.<xsl:value-of select="$created"/>GDObjectFactory, this.resources.<xsl:value-of select="$created"/>GDGameLayerFactory,
                                    this.globals.<xsl:value-of select="$created"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$created"/>Rectangle.getWidth(),
                                    this.imageResources.<xsl:value-of select="$created"/>Rectangle.getHeight(), this.scale));
                    }
                </xsl:when>
                <xsl:when test="not(contains($forExtension,'found')) and /game/eventsFunctionsExtensions[name=substring-before($typeValue,'::')]/eventsFunctions[name=substring-after($typeValue,'::') and count(parameters)=2 and parameters[1]/type='objectList' and parameters[2]/type='string' and .//conditions[type/value='CompareArgumentAsString'] and not(.//actions[not(type/value='SetObjectVariableAsBoolean')])]">
                    private boolean invokeObjectAction(final int index, final GDGameLayer[] picked) throws Exception {
                        return ((GDExtensionExpression) this.gdExtensionGDNodes.<xsl:value-of select="translate($typeValue, ':', '_')"/>GDNode).processBehavior(
                            this.globals, new String[] {
                                "<xsl:value-of select="parameters[2]"/>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="parameters[3]"/></xsl:call-template>"
                            }, new String[] {"objectList", "string"}, index, picked);
                    }
                    @Override
                    public boolean process() throws Exception { return this.invokeObjectAction(-1, new GDGameLayer[0]); }
                    @Override
                    public boolean processIndex(final int index) throws Exception { return this.invokeObjectAction(index, new GDGameLayer[0]); }
                    @Override
                    public boolean processGD(final GDGameLayer[] picked) throws Exception { return this.invokeObjectAction(-1, picked); }
                </xsl:when>
                <xsl:when test="not(contains($forExtension, 'found')) and /game/eventsFunctionsExtensions[name = substring-before($typeValue, '::')]/eventsBasedBehaviors[name = substring-before(substring-after($typeValue, '::'), '::')]/eventsFunctions[name = substring-after(substring-after($typeValue, '::'), '::') and ($typeValue='ShadowClones::ShadowCloneEmitter::AnimateClones' or $typeValue='EllipseMovement::EllipseMovement::ToggleTurningLeft' or $typeValue='FireBullet::FireBullet::FireTowardPosition' or $typeValue='FireBullet::FireBullet::Fire' or parameters/type='objectListOrEmptyIfJustDeclared' or
                                    (functionType='ActionWithOperator' and count(parameters)=2 and parameters[1]/type='object' and
                                     parameters[2]/type='behavior' and current()/parameters[3]='=' and
                                     .//actions[substring-after(substring-after(type/value,'::'),'::')=concat('SetProperty',ancestor::eventsFunctions[1]/getterName) and parameters[4]='Value']) or
                                    (functionType='ActionWithOperator' and .//actions[type/value='SetNumberVariable'] and not(.//actions[not(type/value='SetNumberVariable')])) or parameters/type = 'objectEffectName' or (.//actions[type/value='SetBooleanVariable'] and not(.//actions[not(type/value='SetBooleanVariable')])))]">
                    private boolean callBehavior(final int index, final GDGameLayer[] picked) throws Exception {
                        return ((GDExtensionExpression) this.gdExtensionGDNodes.<xsl:value-of select="translate($typeValue, ':', '_')"/>GDNode).processBehavior(
                            this.globals, new String[] {
                                <xsl:for-each select="parameters">
                                    <xsl:if test="position() != 1">, </xsl:if>
                                    "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(., '&#13;&#10;', '  ')"/></xsl:call-template>"
                                </xsl:for-each>
                            }, new String[] {
                                <xsl:for-each select="/game/eventsFunctionsExtensions[name = substring-before($typeValue, '::')]/eventsBasedBehaviors[name = substring-before(substring-after($typeValue, '::'), '::')]/eventsFunctions[name = substring-after(substring-after($typeValue, '::'), '::')]/parameters">
                                    <xsl:if test="position() != 1">, </xsl:if>"<xsl:value-of select="type"/>"
                                </xsl:for-each>
                            }, index, picked<xsl:if test="$typeValue='FireBullet::FireBullet::FireTowardPosition' or $typeValue='FireBullet::FireBullet::Fire' or $typeValue='ShadowClones::ShadowCloneEmitter::AnimateClones'">
                            <xsl:variable name="bullet" select="parameters[3][$typeValue='ShadowClones::ShadowCloneEmitter::AnimateClones'] | parameters[5][starts-with($typeValue,'FireBullet::')]"/>
                            , new GDExtensionObjectList(<xsl:value-of select="$layoutIndex"/>, "<xsl:value-of select="$bullet"/>",
                                    this.gdObjectsFactory.<xsl:value-of select="$bullet"/>GDObjectFactory, this.resources.<xsl:value-of select="$bullet"/>GDGameLayerFactory,
                                    this.globals.<xsl:value-of select="$bullet"/>GDGameLayerList, this.imageResources.<xsl:value-of select="$bullet"/>Width(0)<xsl:if test="count(ancestor::layouts/objects[name=$bullet]/animations[1]/directions[1]/sprites)>1"> / <xsl:value-of select="count(ancestor::layouts/objects[name=$bullet]/animations[1]/directions[1]/sprites)"/></xsl:if>,
                                    this.imageResources.<xsl:value-of select="$bullet"/>Height(0), this.scale)
                            </xsl:if>);
                    }
                    @Override
                    public boolean process() throws Exception { return this.callBehavior(-1, new GDGameLayer[0]); }
                    @Override
                    public boolean processIndex(final int index) throws Exception { return this.callBehavior(index, new GDGameLayer[0]); }
                    @Override
                    public boolean processGD(final GDGameLayer[] picked) throws Exception { return this.callBehavior(-1, picked); }
                    @Override
                    public boolean processMotion(final MotionGestureEvent event, final MotionGestureInput previous) throws Exception {
                        return this.process();
                    }
                </xsl:when>

                <xsl:when test="contains($extensionNames, $typeValue)" >

                    <xsl:call-template name="extensionActionProcess" >
                        <xsl:with-param name="forExtension" ><xsl:value-of select="$forExtension" /></xsl:with-param>
                        <xsl:with-param name="extensionNameAndExtensionFunction" >
                            <xsl:value-of select="$typeValue" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>

                </xsl:when>
                
                <xsl:otherwise>
                    //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTEDA
<!--                    //<xsl:value-of select="$extensionNames" />-->
                </xsl:otherwise>
                </xsl:choose>
    </xsl:template>

    <!-- Keep the main action dispatcher below the JVM method size limit when XSLTC compiles it. -->
    <xsl:template name="useBehaviorInstruction">
        <xsl:param name="typeValue"/>
        <xsl:param name="forExtension"/>
        <xsl:param name="layoutIndex"/>
        <xsl:choose>
                    <xsl:when test="$typeValue='BitmapText::BitmapTextObject::SetOpacity'">found</xsl:when>
                    <!-- A delayed delete must resolve its own target after the parent selection has expired. -->
                    <xsl:when test="$typeValue='Delete' and preceding-sibling::actions[type/value='Wait']
                                    and parameters[1]=/game/objects/name and not(ancestor::events/conditions/parameters=parameters[1])">found</xsl:when>
                    <!-- External events inherit picked objects from the caller, including group members. -->
                    <xsl:when test="$typeValue='SetStringObjectVariable' and ancestor::externalEvents">found</xsl:when>
                    <xsl:when test="($typeValue='Show' or $typeValue='Hide' or $typeValue='Delete') and
                                    (/game/layouts[position()=number($layoutIndex)+1]/objectsGroups/name=parameters[1] or /game/objectsGroups/name=parameters[1] or
                                    (ancestor::externalEvents and ancestor::events/conditions[type/value='IsCursorOnObject' and parameters[1]!=current()/parameters[1]]) or
                                    (($typeValue='Show' or $typeValue='Hide') and not(../conditions) and ancestor::events/conditions
                                     and not(ancestor::events/conditions/parameters=parameters[1]) and not(ancestor::events/object=parameters[1])))">found</xsl:when>
                    <xsl:when test="($typeValue='SetY' or $typeValue='SetX') and ../conditions/subInstructions/type/value='KeyFromTextPressed'
                            and ../conditions[type/value='StringObjectVariable' and parameters[1]=ancestor::layouts[1]/objectsGroups/name]">found</xsl:when>
                    <xsl:when test="not(ancestor::eventsFunctionsExtensions) and
                            (starts-with($typeValue,'CancellableDraggable::CancellableDraggable::CancelLastDragging') or
                            $typeValue='Sticker::Sticker::Unstick' or
                            ($typeValue='ActivateBehavior' and ../conditions[type/value='Sticker::IsStuck']) or
                            (contains('|PickAllInstances|ChangeLayer|',concat('|',$typeValue,'|')) and
                             /game/layouts/objects/behaviors/type='CancellableDraggable::CancellableDraggable'))">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and (starts-with($typeValue,'MousePointerLock::')
                            or (($typeValue='TextObject::String' or $typeValue='Rotate') and
                                (parameters[contains(.,'MousePointerLock::')] or ../conditions[starts-with(type/value,'MousePointerLock::')])))">found</xsl:when>
                    <!-- The referenced object may not exist until a child action loads an external layout. -->
                    <xsl:when test="$typeValue='SetNumberObjectVariable' and ancestor::externalEvents and
                            ../conditions[type/value='SceneJustBegins'] and starts-with(parameters[4],concat(parameters[1],'.'))">found</xsl:when>
                    <xsl:when test="starts-with($typeValue,'JointConnector::') and not(contains($forExtension,'found'))">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and ($typeValue='DungeonGenerator::GenerateDungeonRooms' or $typeValue='DungeonGenerator::GenerateDungeonCave' or parameters[contains(.,'DungeonGenerator::') or contains(.,'FindCenterOfObjects::')])">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and (starts-with($typeValue,'CharacterSelector::CharacterSelector::')
                            or (ancestor::layouts[1]/objects[type='Objectives::ObjectiveTracker'] and
                            (starts-with($typeValue,'InventoryUI::') or starts-with($typeValue,'Objectives::') or starts-with($typeValue,'ObjectiveMarker::')
                             or starts-with($typeValue,'PauseMenu::PauseDialog::') or starts-with($typeValue,'FloatingText::')
                             or $typeValue='Inventories::SetItemCount' or $typeValue='Inventories::SetIsItemEquipped'
                             or $typeValue='TopDownMovementBehavior::IgnoreDefaultControls' or $typeValue='AnimatableCapability::AnimatableBehavior::SetName')))">found</xsl:when>
                    <xsl:when test="$typeValue='FlashTransitionPainter::FlashTransitionPainter::PaintEffect'">found</xsl:when>
                    <xsl:when test="$typeValue='LinkTools::LinkPathFinding::MoveTo' or $typeValue='LinkTools::LinkPathFinding::ForgetPath'
                            or ($typeValue='Delete' and parameters[1]=ancestor::layouts[1]//actions[type/value='LinkTools::LinkPathFinding::MoveTo']/parameters[4])
                            or ($typeValue='LinkedObjects::LinkObjects' and ancestor::layouts[1]/objects/behaviors/type='LinkTools::LinkPathFinding')">found</xsl:when>
                    <xsl:when test="($typeValue='SetBooleanObjectVariable' or $typeValue='ActivateBehavior') and
                            ../conditions[type/value='BooleanObjectVariable' and parameters[1]=current()/parameters[1]] and
                            ../../conditions[type/value='ButtonStates::ButtonFSM::IsClicked' and parameters[1]=current()/parameters[1]]">found</xsl:when>
                    <xsl:when test="$typeValue='Physics2::ApplyImpulseTowardPosition'">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and
                            ($typeValue='Isometry::SnapObjectToIsometricVirtualGrid' or $typeValue='LinkTools::LinkIsometricRectangularNeighbors'
                             or ($typeValue='ExtendedVariables::A_CopyAllObjectVariables' and ../type='BuiltinCommonInstructions::ForEach'
                                 and ancestor::layouts[1]//actions[type/value='LinkTools::LinkHexagonalNeighbors'])
                             or parameters[contains(.,'LinkTools::CostSum(') or contains(.,'LinkTools::this.gdUtil.CostSum(')]
                             or (($typeValue='ModVarObjetTxt' or $typeValue='SetAnimationName') and ../conditions[starts-with(type/value,'LinkTools::CanReachWithMax')]))">found</xsl:when>
                    <xsl:when test="$typeValue='SetBooleanObjectVariable' and ../conditions[type/value='Distance' and parameters[2]=current()/parameters[1]]
                            and ../conditions[type/value='CompareObjectTimer' and parameters[1]=current()/parameters[1]]
                            and ancestor::events/conditions[type/value='PickNearest']">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and
                            (($typeValue='Delete' and ../conditions[type/value='Player::PlayerBehavior::Id' and parameters[1]=current()/parameters[1]]) or
                             $typeValue='Player::PlayerBehavior::PutBomb' or $typeValue='Player::PlayerBehavior::AllowToWalkOnBomb' or
                             $typeValue='Player::PlayerBehavior::SeparateFromBomb')">found</xsl:when>
                    <xsl:when test="$typeValue='ObjectStack::ObjectStack::Shuffle' or
                            ($typeValue='ThreeDFlip::ThreeDFlip::Flip' and parameters[1]=/game/layouts/objects[behaviors/type='PlayingCard::PlayingCard']/name) or
                            (ancestor::events/conditions[starts-with(type/value,'ObjectStack::Contains') or type/value='ObjectStack::HasOnTop' or type/value='FlippableCapability::FlippableBehavior::FlippedX'] and
                             contains('|SetXY|SetZOrder|Show|Hide|ActivateBehavior|AnimatableCapability::AnimatableBehavior::SetName|AnimatableCapability::AnimatableBehavior::SetIndex|FlippableCapability::FlippableBehavior::FlipX|',concat('|',$typeValue,'|')))">
                        found
                    </xsl:when>
                    <xsl:when test="$typeValue='Absorbus::PlaceImage' or $typeValue='Absorbus::RemoveWithImage' or $typeValue='Absorbus::Absorb'">found</xsl:when>
                    <xsl:when test="ancestor::layouts[1]//actions[type/value='RenderToSprite::RenderObject' and parameters[2]=ancestor::layouts[1]/objects[type='PrimitiveDrawing::Drawer' and absoluteCoordinates='true']/name] and
                            ($typeValue='RenderToSprite::RenderObject' or $typeValue='DraggableSliderControl::DraggableSliderControl::SetValue' or
                             $typeValue='ChangeColor' or $typeValue='SetSceneVariableAsBoolean' or
                             ($typeValue='ModVarScene' and parameters[contains(.,'DraggableSliderControl::')]) or
                             (($typeValue='SetZOrder' or $typeValue='Delete') and parameters[1]=ancestor::layouts[1]//actions[type/value='RenderToSprite::RenderObject']/parameters[3]) or
                             (starts-with($typeValue,'PrimitiveDrawing::') and parameters[1]=ancestor::layouts[1]//actions[type/value='RenderToSprite::RenderObject']/parameters[2]))">
                        found
                    </xsl:when>
                    <xsl:when test="not(ancestor::eventsFunctionsExtensions) and
                            ($typeValue='RectangleMovement::MoveAlongBorderOfObject' or $typeValue='RectangleMovement::MoveToNearestCorner')">found</xsl:when>
                    <xsl:when test="$typeValue='PlayingCard::PlayingCard::SetCardId' or
                            (contains('|SetZOrder|SetNumberVariable|AnimatableCapability::AnimatableBehavior::SetIndex|',concat('|',$typeValue,'|')) and parameters[contains(.,'PlayingCard::')]) or
                            (../actions[type/value='PlayingCard::PlayingCard::SetCardId'] and
                            contains('|SetStringObjectVariable|AnimatableCapability::AnimatableBehavior::SetIndex|SetNumberVariable|',concat('|',$typeValue,'|')))">
                        found
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue,'Recolorizer::') and (contains($typeValue,'::Recolorize') or contains($typeValue,'::ResetColor'))">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and
                            ($typeValue='LinkTools::LinkHexagonalNeighbors' or
                            ($typeValue='LinkedObjects::LinkObjects' and ancestor::externalEvents and ../conditions[type/value='CollisionPoint']))">found</xsl:when>
                    <xsl:when test="not(ancestor::eventsFunctionsExtensions) and /game/layouts/objects/behaviors[type='MarchingSquares::MarchingSquaresBehavior'] and
                            (starts-with($typeValue,'MarchingSquares::MarchingSquaresBehavior::') or
                             $typeValue='Territory::Territory::Initialize' or
                             starts-with($typeValue,'PathPainter::PathPainter::') or
                             $typeValue='SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked' or
                             contains('|Noise::SetOctaves|Noise::SetFrequency|Noise::SetPersistence|Noise::SetLacunarity|',concat('|',$typeValue,'|')) or
                             ($typeValue='ModVarScene' and (parameters[contains(.,'ExtendedMath::Map(')] or
                                ../actions[starts-with(type/value,'MarchingSquares::MarchingSquaresBehavior::')])) or
                             (ancestor::externalEvents and /game/layouts/objects/behaviors[type='Territory::Territory'] and
                                contains('|SetStringVariable|SetNumberVariable|ResizableCapability::ResizableBehavior::SetWidth|ResizableCapability::ResizableBehavior::SetHeight|',concat('|',$typeValue,'|'))) or
                             ($typeValue='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[contains(.,'.Territory::')]) or
                             (contains('|PrimitiveDrawing::Drawer::ClearShapes|PrimitiveDrawing::FillColor|PrimitiveDrawing::FillOpacity|',concat('|',$typeValue,'|')) and
                                parameters[1]=/game/layouts/objects[behaviors/type='MarchingSquares::MarchingSquaresBehavior']/name))">
                        found
                    </xsl:when>
                    <xsl:when test="ancestor::layouts[1]/objects/behaviors[type='MarchingSquares::MarchingSquaresBehavior'] and
                            (starts-with($typeValue,'MarchingSquares::MarchingSquaresBehavior::') or
                            (contains('|SetZOrder|PrimitiveDrawing::FillColor|',concat('|',$typeValue,'|')) and
                                parameters[1]=ancestor::layouts[1]/objects[behaviors/type='MarchingSquares::MarchingSquaresBehavior']/name) or
                            (contains('|PrimitiveDrawing::Drawer::ClearShapes|PrimitiveDrawing::Circle|PrimitiveDrawing::LineV2|',concat('|',$typeValue,'|')) and
                                ancestor::layouts[1]//actions[type/value='MarchingSquares::MarchingSquaresBehavior::AddHill']) or
                            (contains('|Physics2::ApplyForce|ModVarScene|TextContainerCapability::TextContainerBehavior::SetValue|',concat('|',$typeValue,'|')) and
                                parameters[contains(.,'.MarchingSquaresBehavior::')]) or
                            ($typeValue='PrimitiveDrawing::FillOpacity' and parameters[1]=ancestor::layouts[1]/objects[behaviors/type='MarchingSquares::MarchingSquaresBehavior']/name) or
                            $typeValue='DraggableSliderControl::DraggableSliderControl::SetValue' or
                            ($typeValue='TextObject::String' and (contains(parameters[3],'.MarchingSquaresBehavior::') or contains(parameters[3],'.DraggableSliderControl::'))))">
                        found
                    </xsl:when>
                    <xsl:when test="$typeValue='PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight' or
                            $typeValue='PlatformerTrajectory::PlatformerEvaluator::DrawJump' or
                            $typeValue='PlatformBehavior::Gravity' or $typeValue='PlatformBehavior::MaxFallingSpeed' or
                            $typeValue='PlatformBehavior::JumpSustainTime' or
                            (contains('|SetXY|TextObject::String|DraggableSliderControl::DraggableSliderControl::SetValue|',concat('|',$typeValue,'|'))
                            and parameters[contains(.,'.PlatformerEvaluator::') or contains(.,'.PlatformerObject::')]) or
                            (($typeValue='PrimitiveDrawing::Drawer::ClearShapes' or $typeValue='PrimitiveDrawing::LineV2')
                            and /game/layouts/objects/behaviors[type='PlatformerTrajectory::PlatformerEvaluator'])">
                        found
                    </xsl:when>
                    <xsl:when test="$typeValue='VoiceRecognition::StartListening' or ($typeValue='TextObject::String' and contains(parameters[3],'VoiceRecognition::'))">found</xsl:when>
                    <xsl:when test="not(contains($forExtension,'found')) and ($typeValue='GamepadTester::GamepadTester::SetPlayerId' or
                        ($typeValue='OpacityCapability::OpacityBehavior::SetValue' and ancestor::events/conditions[type/value='GamepadTester::GamepadTester::PlayerId' and parameters[1]=current()/parameters[1]]))">found</xsl:when>
                    <xsl:when test="(starts-with($typeValue,'WeaponHUD::WeaponHUD::') and not(contains($forExtension,'found'))) or
                              starts-with($typeValue,'UpgradePicker::UpgradePicker::') or $typeValue='GameOverDialog::GameOverDialog::SetScore' or
                            (starts-with($typeValue,'DialogueBox::DialogueBox::') and not(contains($forExtension,'found')))">
                        found
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue,'Video::') or
                            ($typeValue='TextObject::String' and contains(parameters[3],'TimeFormatter::')) or
                            ($typeValue='SetXY' and parameters[2]='=' and parameters[4]='=' and ancestor::layouts[1]/objects/gdVideoFrames and contains(parameters[3],'/100')) or
                            (($typeValue='ModVarScene' or $typeValue='ModVarObjet') and
                            (parameters[contains(.,'.Duration()') or contains(.,'.CurrentTime()') or contains(.,'.Volume()') or contains(.,'.PlaybackSpeed()') or contains(.,'.Opacity()')]
                            or parameters[contains(.,'MouseX(') and contains(.,'.X()')]))">
                        found
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue,'FireBullet::FireBullet::') and not(contains($forExtension,'found')) and
                            /game/eventsFunctionsExtensions[name='FireBullet']/eventsBasedBehaviors[name='FireBullet']/eventsFunctions[
                            name=substring-after($typeValue,'FireBullet::FireBullet::') and functionType='Action' and
                            not(parameters[type='objectList' or type='objectListOrEmptyIfJustDeclared']) and not(.//events[type='BuiltinCommonInstructions::JsCode'])]">
                        found
                    </xsl:when>
                    <xsl:when test="starts-with($typeValue, 'Health::Health::') and not(contains($forExtension, 'found')) and
                                    /game/eventsFunctionsExtensions[name='Health']/eventsBasedBehaviors[name='Health' and propertyDescriptors[name='CurrentHealth']]/eventsFunctions[name=substring-after($typeValue,'Health::Health::') and functionType='Action' and not(.//events[type='BuiltinCommonInstructions::JsCode'])]">
                        found
                    </xsl:when>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
