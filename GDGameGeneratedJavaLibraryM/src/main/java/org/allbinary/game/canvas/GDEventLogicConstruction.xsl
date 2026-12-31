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

    <xsl:import href="./condition/GDCollisionNPConditionGDNode.xsl" />

    <!-- Keep a document-order snapshot for computing object slots across sibling events. -->
    <xsl:variable name="gdSlotGroups" select="//objectsGroups"/>
    <xsl:variable name="gdSlotObjects" select="//objects"/>

    <xsl:template name="firstParamFound" >
        <xsl:param name="nodeId" />
        
        <xsl:variable name="firstParam" >
            <xsl:for-each select="parameters" >
                <xsl:if test="position() = 1" >
                    <xsl:value-of select="text()" />
                </xsl:if>
            </xsl:for-each>
        </xsl:variable>
        <xsl:variable name="hasObject1" >
<!--            <xsl:for-each select="//objects" ><xsl:if test="name = $firstParam" >found</xsl:if></xsl:for-each>-->
            <xsl:for-each select="key('objectsByName', $firstParam)" >found</xsl:for-each>
        </xsl:variable>
        <xsl:variable name="hasObjectGroup1" >
<!--            <xsl:for-each select="//objectsGroups" ><xsl:if test="name = $firstParam" >found</xsl:if></xsl:for-each>-->
            <xsl:for-each select="key('objectsGroupsByName', $firstParam)" >found</xsl:for-each>
        </xsl:variable>
        <xsl:variable name="isInObjectGroup" >
            <xsl:for-each select="//objectsGroups/objects" >
                <xsl:if test="name = $firstParam" >found</xsl:if>
            </xsl:for-each>
        </xsl:variable>
        <xsl:variable name="objectGroup" >
            <xsl:for-each select="//objectsGroups" >
                <xsl:variable name="name" >
                    <xsl:value-of select="name" />
                </xsl:variable>
                <xsl:for-each select="objects" >
                    <xsl:if test="name = $firstParam" >
                        <xsl:value-of select="$name" />
                    </xsl:if>
                </xsl:for-each>
            </xsl:for-each>
        </xsl:variable>
        <xsl:variable name="collisionProcessGDParamOne" >
            <xsl:call-template name="collisionProcessGDParamOne" >
                <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
        </xsl:variable>
        
        <xsl:if test="contains($isInObjectGroup, 'found') and $objectGroup = $collisionProcessGDParamOne" ><xsl:value-of select="$objectGroup" /></xsl:if><xsl:if test="not(contains($isInObjectGroup, 'found') and $objectGroup = $collisionProcessGDParamOne)" ><xsl:value-of select="$firstParam" /></xsl:if>
    </xsl:template>

    <xsl:template name="hasChildNode" >
        <xsl:param name="childNodeId" />

        <!-- found when the element with the childNodeId is a descendant (one search instead of a template call for each descendant) -->
<!-- 
        <xsl:for-each select="*" >
            <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
           
            <xsl:if test="$childNodeId = $nodeId" >found</xsl:if>

            <xsl:call-template name="hasChildNode" >
                <xsl:with-param name="childNodeId" ><xsl:value-of select="$childNodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
-->        
        <xsl:if test="descendant::*[string(number(substring(generate-id(), 2) - 65536)) = string($childNodeId)]" >found</xsl:if>

    </xsl:template>

    <xsl:template name="parentObjectsGroupsOrObjectOrCreateSibling" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                <xsl:if test="$parentNodeId != $nodeId" >
<!--                 and type/value != 'GlobalVariableAsBoolean'-->
                <xsl:if test="type/value != 'DepartScene' and type/value != 'SceneJustBegins' and type/value != 'AnyKeyPressed' and type/value != 'KeyPressed' and type/value != 'KeyReleased' and type/value != 'MusicStopped' and type/value != 'BuiltinCommonInstructions::Always'" >
                <xsl:if test="count(parameters) > 0" >
                    <xsl:variable name="hasObjectsGroupsOrObjectInParameters" >
                        <xsl:for-each select="parameters" >
                            <xsl:variable name="text" ><xsl:value-of select="text()" /></xsl:variable>
<!--                            <xsl:for-each select="//objectsGroups" ><xsl:if test="name = $text" >found</xsl:if></xsl:for-each>-->
                            <xsl:for-each select="key('objectsGroupsByName', $text)" >found</xsl:for-each>
<!--                            <xsl:for-each select="//objects" ><xsl:if test="name = $text" >found</xsl:if></xsl:for-each>-->
                            <xsl:for-each select="key('objectsByName', $text)" >found</xsl:for-each>
                        </xsl:for-each>
                    </xsl:variable>
                    <xsl:if test="contains($hasObjectsGroupsOrObjectInParameters, 'found')" >
                    <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                    <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                    
                    <xsl:if test="$totalRecursions = 0" >
                    //Sibling - //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" />
                    </xsl:if>
                    <xsl:if test="$totalRecursions > 0" >
                        <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                                
                    <xsl:if test="contains($hasChildNode, 'found')" >                                    
                    //Parent - //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" />
                    </xsl:if>
                </xsl:if>
                
                </xsl:if>
                </xsl:if>
                </xsl:if>
                </xsl:if>
            </xsl:for-each>

            <xsl:for-each select="actions" >
                <xsl:if test="type/value = 'Create' and type/value != 'CreateByName'" >
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>

                <xsl:if test="$totalRecursions = 0" >
                //Sibling - //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                </xsl:if>
                <xsl:if test="$totalRecursions > 0" >
                    <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                                
                <xsl:if test="contains($hasChildNode, 'found')" >
                //Parent - //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                </xsl:if>
                </xsl:if>
                </xsl:if>
            </xsl:for-each>

            <xsl:for-each select="events" >
                
                <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:if test="$totalRecursions = 0" >
                //Sibling - //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                </xsl:if>
                <xsl:if test="$totalRecursions > 0" >
                    <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                                
                <xsl:if test="contains($hasChildNode, 'found')" >                
                //Parent - //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                </xsl:if>
                </xsl:if>
                </xsl:if>
            </xsl:for-each>
            
            <xsl:call-template name="parentObjectsGroupsOrObjectOrCreateSibling" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasChildActionThatSetsSecondParam" >
        <xsl:param name="secondParam" />
        
        <xsl:for-each select="actions" >
            <xsl:if test="type/value = 'Create'" >found</xsl:if>
            <xsl:if test="type/value = 'CreateByName'" >found</xsl:if>
        </xsl:for-each>
        
        <xsl:for-each select="events" >
            <xsl:call-template name="hasChildActionThatSetsSecondParam" ><xsl:with-param name="secondParam" ><xsl:value-of select="$secondParam" /></xsl:with-param></xsl:call-template>
        </xsl:for-each>
        
    </xsl:template>

    <xsl:template name="parentSelectionNodeProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        <xsl:param name="secondGameLayer" />
        <xsl:param name="secondGameLayer2" />
        <xsl:param name="callEnding" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
                
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >
                <xsl:variable name="secondParam" ><xsl:if test="object != $secondGameLayer" ><xsl:value-of select="$secondGameLayer" /></xsl:if><xsl:if test="object = $secondGameLayer and object != $secondGameLayer2" ><xsl:value-of select="$secondGameLayer2" /></xsl:if></xsl:variable>
                <xsl:variable name="hasChildActionThatSetsSecondParam" ><xsl:call-template name="hasChildActionThatSetsSecondParam" ><xsl:with-param name="secondParam" ><xsl:value-of select="$secondParam" /></xsl:with-param></xsl:call-template></xsl:variable>

                //secondGameLayer=<xsl:value-of select="$secondGameLayer" />, //secondGameLayer2=<xsl:value-of select="$secondGameLayer2" />
                //hasChildActionThatSetsSecondParam=<xsl:value-of select="$hasChildActionThatSetsSecondParam" />
                
                //From parent BuiltinCommonInstructions::ForEach - <xsl:text>&#10;</xsl:text>
                <xsl:if test="contains($hasChildActionThatSetsSecondParam, 'found')" >//Using second param from child action (this should be sibling, but for now it is any child action)</xsl:if>
                //totalRecursions=<xsl:value-of select="$totalRecursions" />
                <xsl:if test="string-length($callEnding) != 0" ><xsl:text>&#10;</xsl:text>@Override</xsl:if>
                //(final GDGameLayer <xsl:value-of select="object" />GDGameLayer, final GDGameLayer <xsl:if test="contains($hasChildActionThatSetsSecondParam, 'found') and string-length($secondParam) > 0" ><xsl:value-of select="$secondParam" />GDGameLayer</xsl:if><xsl:if test="not(contains($hasChildActionThatSetsSecondParam, 'found') and string-length($secondParam) > 0)" >gdGameLayer</xsl:if>)
                public boolean process<xsl:value-of select="$callEnding" />GD<xsl:if test="string-length($callEnding) = 0" >2</xsl:if>(final GDGameLayer[] gameLayerArray) throws Exception {

                    //super.processGDStats(<xsl:value-of select="object" />GDGameLayer);
                </xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <!-- All collision conditions pass the same layer array to this method. -->
                <xsl:if test="contains($hasChildNode, 'found') and not(preceding-sibling::conditions[type/value = 'CollisionNP' or type/value = 'Collision'])" >
                //From parent CollisionNP - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]
                //totalRecursions=<xsl:value-of select="$totalRecursions" />
                <xsl:if test="string-length($callEnding) != 0" ><xsl:text>&#10;</xsl:text>@Override</xsl:if>
                <xsl:if test="parameters[1] = parameters[2]" >
                //(final GDGameLayer <xsl:value-of select="parameters[1]" />GDGameLayer, final GDGameLayer <xsl:value-of select="parameters[2]" />2GDGameLayer)
                public boolean process<xsl:value-of select="$callEnding" />GD<xsl:if test="string-length($callEnding) = 0" >2</xsl:if>(final GDGameLayer[] gameLayerArray) throws Exception {
                </xsl:if>
                <xsl:if test="parameters[1] != parameters[2]" >
                //(final GDGameLayer <xsl:value-of select="parameters[1]" />GDGameLayer, final GDGameLayer <xsl:value-of select="parameters[2]" />GDGameLayer)
                public boolean process<xsl:value-of select="$callEnding" />GD<xsl:if test="string-length($callEnding) = 0" >2</xsl:if>(final GDGameLayer[] gameLayerArray) throws Exception {
                </xsl:if>
                   //super.processGDStats(<xsl:value-of select="parameters[1]" />GDGameLayer);
                </xsl:if>
            </xsl:if>

            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >
                //From parent Distance - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]
                //totalRecursions=<xsl:value-of select="$totalRecursions" />
                <xsl:if test="string-length($callEnding) != 0" ><xsl:text>&#10;</xsl:text>@Override</xsl:if>
                //(final GDGameLayer <xsl:value-of select="parameters[1]" />GDGameLayer, final GDGameLayer <xsl:value-of select="parameters[2]" />GDGameLayer)
                public boolean process<xsl:value-of select="$callEnding" />GD<xsl:if test="string-length($callEnding) = 0" >2</xsl:if>(final GDGameLayer[] gameLayerArray) throws Exception {
                
                    //super.processGDStats(<xsl:value-of select="parameters[1]" />GDGameLayer);
                </xsl:if>
            </xsl:if>

            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >
                //From parent LinkedObjects::PickObjectsLinkedTo - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]
                //totalRecursions=<xsl:value-of select="$totalRecursions" />
                <xsl:if test="string-length($callEnding) != 0" ><xsl:text>&#10;</xsl:text>@Override</xsl:if>
                //(final GDGameLayer <xsl:value-of select="parameters[2]" />GDGameLayer, final GDGameLayer <xsl:value-of select="parameters[3]" />GDGameLayer)
                public boolean process<xsl:value-of select="$callEnding" />GD<xsl:if test="string-length($callEnding) = 0" >2</xsl:if>(final GDGameLayer[] gameLayerArray) throws Exception {

                    //super.processGDStats(<xsl:value-of select="parameters[2]" />GDGameLayer);
                </xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasForEachEvent" >
                <xsl:for-each select="events" >
                    <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                        <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                        <xsl:variable name="hasChildNode" >
                            <xsl:if test="$parentNodeId != $nodeId" >
                            <xsl:call-template name="hasChildNode" >
                                <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>
                        </xsl:variable>
                        <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
                    </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="hasCollisionNPCondition" >
                <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
                
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
                 </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="hasDistanceCondition" >
                <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="hasLinkedObjectsPickObjectsLinkedToCondition" >
                <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasForEachEvent, 'found') or contains($hasCollisionNPCondition, 'found') or contains($hasDistanceCondition, 'found') or contains($hasLinkedObjectsPickObjectsLinkedToCondition, 'found'))" >
            <xsl:call-template name="parentSelectionNodeProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                <xsl:with-param name="secondGameLayer" ><xsl:value-of select="$secondGameLayer" /></xsl:with-param>
                <xsl:with-param name="secondGameLayer2" ><xsl:value-of select="$secondGameLayer2" /></xsl:with-param>
                <xsl:with-param name="callEnding" ><xsl:value-of select="$callEnding" /></xsl:with-param>
               
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="printLineageWithObjectsAndObjectsGroupsUsage" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:if test="type != 'BuiltinCommonInstructions::Standard'" > - //<xsl:value-of select="type" /> r=<xsl:value-of select="$totalRecursions" /> </xsl:if><xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" ><xsl:value-of select="object" />, </xsl:if>
            <xsl:for-each select="conditions" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:if test="type/value = 'Distance' or type/value = 'LinkedObjects::PickObjectsLinkedTo' or type/value = 'CollisionNP' or type/value = 'Collision'" ><xsl:text>//c=</xsl:text><xsl:value-of select="type/value" /> - </xsl:if><xsl:if test="type/value = 'Distance'" >(<xsl:value-of select="parameters[1]" />, <xsl:value-of select="parameters[2]" />)</xsl:if><xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >(<xsl:value-of select="parameters[2]" />, <xsl:value-of select="parameters[3]" />)</xsl:if><xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >(<xsl:value-of select="parameters[1]" />, <xsl:value-of select="parameters[2]" />)</xsl:if>
                <xsl:if test="type/value = 'BuiltinCommonInstructions::And'" >
                    <xsl:for-each select="subInstructions" >
                        <xsl:if test="type/value = 'Distance' or type/value = 'LinkedObjects::PickObjectsLinkedTo' or type/value = 'CollisionNP' or type/value = 'Collision'" ><xsl:text>//sc=</xsl:text><xsl:value-of select="type/value" /> - </xsl:if><xsl:if test="type/value = 'Distance'" >(<xsl:value-of select="parameters[1]" />, <xsl:value-of select="parameters[2]" />)</xsl:if><xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >(<xsl:value-of select="parameters[2]" />, <xsl:value-of select="parameters[3]" />)</xsl:if><xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >(<xsl:value-of select="parameters[1]" />, <xsl:value-of select="parameters[2]" />)</xsl:if>
                    </xsl:for-each>
                </xsl:if>
                <xsl:if test="type/value = 'BuiltinCommonInstructions::Or'" >
                    <xsl:for-each select="subInstructions" >
                        <xsl:if test="type/value = 'Distance' or type/value = 'LinkedObjects::PickObjectsLinkedTo' or type/value = 'CollisionNP' or type/value = 'Collision'" ><xsl:text>//sc=</xsl:text><xsl:value-of select="type/value" /> - </xsl:if><xsl:if test="type/value = 'Distance'" >(<xsl:value-of select="parameters[1]" />, <xsl:value-of select="parameters[2]" />)</xsl:if><xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >(<xsl:value-of select="parameters[2]" />, <xsl:value-of select="parameters[3]" />)</xsl:if><xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >(<xsl:value-of select="parameters[1]" />, <xsl:value-of select="parameters[2]" />)</xsl:if>
                    </xsl:for-each>
                </xsl:if>
                </xsl:if>
            </xsl:for-each>
                </xsl:if>            
            
            </xsl:for-each>

            <xsl:call-template name="printLineageWithObjectsAndObjectsGroupsUsage" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="declarationOfGDGameLayerList" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="name" />
        <xsl:param name="params" />
        <xsl:param name="offset" />
        <xsl:param name="readOffset" />
        <xsl:param name="includeList" />

                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:if test="$name = name" >
                                    <xsl:if test="contains($includeList, 'found')" ></xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:if test="$name = name" >
                                    <xsl:if test="contains($includeList, 'found')" >found</xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>

                            <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
                                <xsl:if test="$name = name" >
                                    <xsl:if test="contains($includeList, 'found')" ></xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:if test="$name = name" >
                                    <xsl:if test="contains($includeList, 'found')" >found</xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>
                                
    </xsl:template>

    <xsl:template name="declarationOfGDGameLayer" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="name" />
        <xsl:param name="params" />
        <xsl:param name="offset" />
        <xsl:param name="readOffset" />
        <xsl:param name="includeList" />
        <xsl:param name="loopIndex" />

                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
<!--                                contains($params, name) and -->
                                <xsl:if test="$name = name" >
                                    <xsl:variable name="id" ><xsl:for-each select="../objects" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Parent - Object - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" /> readOffset=<xsl:value-of select="$readOffset" />
                                    <xsl:if test="contains($includeList, 'found')" ><xsl:text>&#10;</xsl:text>final BasicArrayList <xsl:value-of select="name" />GDGameLayerList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;</xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset + $readOffset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;

                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
<!--                                contains($params, name) and -->
                                <xsl:if test="$name = name" >
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Parent - ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" /> readOffset=<xsl:value-of select="$readOffset" />
                                    <xsl:if test="contains($includeList, 'found')" >
                                    final int size<xsl:if test="$loopIndex > 0" ><xsl:value-of select="$loopIndex" /></xsl:if>G<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.size();
                                    for(int index<xsl:if test="$loopIndex > 0" ><xsl:value-of select="$loopIndex" /></xsl:if>G<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling = 0; index<xsl:if test="$loopIndex > 0" ><xsl:value-of select="$loopIndex" /></xsl:if>G<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size<xsl:if test="$loopIndex > 0" ><xsl:value-of select="$loopIndex" /></xsl:if>G<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling; index<xsl:if test="$loopIndex > 0" ><xsl:value-of select="$loopIndex" /></xsl:if>G<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling++) {
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.get(index<xsl:if test="$loopIndex > 0" ><xsl:value-of select="$loopIndex" /></xsl:if>G<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling);
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset + $readOffset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>

                            <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
<!--                                contains($params, name) and -->
                                <xsl:if test="$name = name" >
                                    <xsl:variable name="id" ><xsl:for-each select="../objects" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Parent - Globals - Object - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" /> readOffset=<xsl:value-of select="$readOffset" />
                                    <xsl:if test="contains($includeList, 'found')" ><xsl:text>&#10;</xsl:text>final BasicArrayList <xsl:value-of select="name" />GDGameLayerList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;</xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset + $readOffset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;

                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
<!--                                contains($params, name) and -->
                                <xsl:if test="$name = name" >
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Parent - Globals - ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" /> readOffset=<xsl:value-of select="$readOffset" />
                                    <xsl:if test="contains($includeList, 'found')" >
                                    final int sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.size();
                                    for(int indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling = 0; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling++) {
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.get(indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>Sibling);
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset + $readOffset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>
                                
    </xsl:template>

    <xsl:template name="mappedParamsParents" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="name" />
        <xsl:param name="params" />

                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:if test="contains($params, name) and $name = name" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:if test="contains($params, name) and $name = name" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>

                            <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
                                <xsl:if test="contains($params, name) and $name = name" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:if test="contains($params, name) and $name = name" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>

    </xsl:template>

    <xsl:template name="declarationOfGDGameLayerSiblings" >
        <xsl:param name="operands" select="''"/>
        <xsl:param name="layoutIndex" />
        <xsl:param name="params" />
        <xsl:param name="offset" />
        <xsl:param name="includeList" />

<!--                                   //declarationOfGDGameLayerSiblings - //params=<xsl:value-of select="$params" />-->

                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <!-- Only read a previously created object if the current instruction uses it. -->
                                <xsl:if test="(not(string-length($operands)) or contains($operands,$name_sep) or contains($operands,$name_dot) or contains($operands,$name_layer_dot)) and (contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep))" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objects" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
<!--
                                    //params=<xsl:value-of select="$params" /> name_dot=<xsl:value-of select="$name_dot" /> name_sep=<xsl:value-of select="$name_sep" /> <xsl:value-of select="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot))" /> <xsl:value-of select="contains($params, $name_sep)" />
                                    //<xsl:for-each select="//objects" ><xsl:value-of select="name" />=<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:for-each>
                                    //g=<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id])" /> o=<xsl:value-of select="count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />
-->
                                    //Sibling - Object - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" />
                                    <xsl:if test="contains($includeList, 'found')" ><xsl:text>&#10;</xsl:text>final BasicArrayList <xsl:value-of select="name" />GDGameLayerList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;</xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;

                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Sibling - ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" />
                                    <xsl:if test="contains($includeList, 'found')" >
                                    final int sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.size();
                                    for(int indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = 0; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>++) {
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.get(indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>);
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>

                             <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objects" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Sibling - Globals - Object - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" />
                                    <xsl:if test="contains($includeList, 'found')" ><xsl:text>&#10;</xsl:text>final BasicArrayList <xsl:value-of select="name" />GDGameLayerList = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;</xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;

                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Sibling - Globals - ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" />
                                    <xsl:if test="contains($includeList, 'found')" >
                                    final int sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.size();
                                    for(int indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = 0; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>++) {
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.get(indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>);
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = gameLayerArray[<xsl:value-of select="count($gdSlotGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count($gdSlotObjects[number(substring(generate-id(), 2) - 65536) &lt; $id]) + $offset" />];
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>

    </xsl:template>

    <xsl:template name="endingSiblings" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="params" />
        <xsl:param name="offset" />
        <xsl:param name="includeList" />

<!--                                   //declarationOfGDGameLayerSiblings - //params=<xsl:value-of select="$params" />-->

                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Sibling - ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" />
                                    <xsl:if test="contains($includeList, 'found')" >
                                    } //ObjectGroup - END - from Sibling 1
                                    </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>

                             <xsl:for-each select="/game" >
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Sibling - Globals - ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> offset=<xsl:value-of select="$offset" />
                                    <xsl:if test="contains($includeList, 'found')" >
                                    } //ObjectGroup - END - from Sibling 2
                                    </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>

    </xsl:template>

    <xsl:template name="mappedParamsSiblings" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="params" />

                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep))" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep))" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>

                            <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep))" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep))" >//<xsl:value-of select="name" />,</xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>

    </xsl:template>
    
    <xsl:template name="paramsMappedFromParents" >
        <xsl:param name="closestParentEventWithParams" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="params" />
        <xsl:param name="nodeId" />

                        <xsl:choose>
                        <xsl:when test="contains($closestParentEventWithParams, 'BuiltinCommonInstructions::ForEach')" >
                            <xsl:variable name="forEachGDParamOne" ><xsl:call-template name="forEachGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>

                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$forEachGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                            </xsl:call-template>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'Collision')" >
                            <xsl:variable name="collisionProcessGDParamOne" ><xsl:call-template name="collisionProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$collisionProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                            </xsl:call-template>
                            
                            <xsl:variable name="collisionProcessGDParamTwo" ><xsl:call-template name="collisionProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$collisionProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>                                
                            </xsl:call-template>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'Distance')" >
                            <xsl:variable name="distanceProcessGDParamOne" ><xsl:call-template name="distanceProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$distanceProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                            </xsl:call-template>
                            
                            <xsl:variable name="distanceProcessGDParamTwo" ><xsl:call-template name="distanceProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>

                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$distanceProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                            </xsl:call-template>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'LinkedObjects::PickObjectsLinkedTo')" >

                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" ><xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                            </xsl:call-template>
                            
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:call-template name="mappedParamsParents" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                            </xsl:call-template>
                            
                        </xsl:when>
                        <xsl:otherwise>
                        </xsl:otherwise>

                        </xsl:choose>
                
    </xsl:template>
    
    <xsl:template name="siblingOrParentOrList" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="params" />
        <xsl:param name="nodeId" />
        <xsl:param name="offset" />
        <xsl:param name="offsetRequestForOtherParam" />
        <xsl:param name="includeList" />
        <xsl:variable name="clickedSource" select="../conditions[(type/value='ButtonStates::ButtonFSM::IsClicked' or type/value='PanelSpriteButton::PanelSpriteButton::IsClicked') and not(type/inverted='true')]/parameters[1]"/>
        <xsl:variable name="repeatedPick" select="ancestor::events[type='BuiltinCommonInstructions::Repeat'][1]/conditions[type/value='AjoutHasard']/parameters[2]"/>
        
                    <xsl:variable name="hasForEachProcessGD" >
                        <xsl:call-template name="hasBuiltinCommonInstructionsForEachToProcessGD" >
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                            <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:variable>
                    <xsl:variable name="hasCollisionProcessGD" >
                        <xsl:call-template name="hasCollisionProcessGD" >
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                            <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:variable>
                    <xsl:variable name="hasDistanceProcessGD" >
                        <xsl:call-template name="hasDistanceProcessGD" >
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                            <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:variable>
                    <xsl:variable name="hasLinkedObjectsPickObjectsLinkedToProcessGD" >
                        <xsl:call-template name="hasLinkedObjectsPickObjectsLinkedToProcessGD" >
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                            <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                        </xsl:call-template>
                    </xsl:variable>
                    
                    /*hasForEachProcessGD=<xsl:value-of select="$hasForEachProcessGD" /> hasCollisionProcessGD=<xsl:value-of select="$hasCollisionProcessGD" /> hasDistanceProcessGD=<xsl:value-of select="$hasDistanceProcessGD" /> hasLinkedObjectsPickObjectsLinkedToProcessGD=<xsl:value-of select="$hasLinkedObjectsPickObjectsLinkedToProcessGD" />*/
        
                    //includeList=<xsl:value-of select="$includeList" />
                    //params=<xsl:value-of select="$params" />
                    <xsl:text>&#10;</xsl:text>
                    <xsl:variable name="printLineageWithObjectsAndObjectsGroupsUsage" ><xsl:call-template name="printLineageWithObjectsAndObjectsGroupsUsage" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                    <xsl:if test="string-length($printLineageWithObjectsAndObjectsGroupsUsage) > 0" >//Lineage=<xsl:value-of select="$printLineageWithObjectsAndObjectsGroupsUsage" /></xsl:if>
                    <xsl:text>&#10;</xsl:text>

        <xsl:variable name="closestParentEventWithParams" >
            <xsl:call-template name="closestParentEventWithParams" >
                <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
        </xsl:variable>
                    //closestParentEventWithParams=<xsl:value-of select="$closestParentEventWithParams" />
        
                    <xsl:variable name="hasSiblingCreateOrCreateByName" ><xsl:call-template name="hasCreateProcessGD" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                    <xsl:variable name="siblingCreateOrCreateByNameObjectOrObjectGroup" ><xsl:call-template name="createNodeId" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                    <xsl:variable name="isNeededParamSiblingCreateOrCreateByName" ><xsl:call-template name="createWithParam" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param></xsl:call-template></xsl:variable>
                    //hasSiblingCreateOrCreateByName=<xsl:value-of select="$hasSiblingCreateOrCreateByName" />
                    //siblingCreateOrCreateByNameObjectOrObjectGroup=<xsl:value-of select="$siblingCreateOrCreateByNameObjectOrObjectGroup" />
                    //isNeededParamSiblingCreateOrCreateByName=<xsl:value-of select="$isNeededParamSiblingCreateOrCreateByName" />

                        <xsl:if test="contains($isNeededParamSiblingCreateOrCreateByName, 'found')" >

                            //Sibling
                            <xsl:call-template name="declarationOfGDGameLayerSiblings" >
                                <xsl:with-param name="operands" select="$params"/>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="params" ><xsl:value-of select="$siblingCreateOrCreateByNameObjectOrObjectGroup" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                        
                        </xsl:if>

<!--                        //Same as above, but as variable-->
                        <xsl:variable name="paramsMappedFromSiblings" >
                        <xsl:if test="contains($isNeededParamSiblingCreateOrCreateByName, 'found')" >

                            <xsl:call-template name="mappedParamsSiblings" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="params" >
<!--                                    <xsl:value-of select="$params" />-->
                                    <xsl:value-of select="$siblingCreateOrCreateByNameObjectOrObjectGroup" />
                                </xsl:with-param>
                            </xsl:call-template>
                        
                        </xsl:if>
                        </xsl:variable>

                        <xsl:choose>
                        <xsl:when test="contains($closestParentEventWithParams, 'BuiltinCommonInstructions::ForEach')" >
                            <xsl:variable name="forEachGDParamOne" ><xsl:call-template name="forEachGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>

                            //BuiltinCommonInstructions::ForEach - <xsl:value-of select="$forEachGDParamOne" />
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $forEachGDParamOne))" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$forEachGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            <!-- ForEach picked the ordinary slot. A distinct second operand also needs the requested alias. -->
                            <xsl:if test="$offsetRequestForOtherParam = concat('found', $forEachGDParamOne) and parameters[1] != parameters[2] and not($offset &gt; 0)">
                                final GDGameLayer <xsl:value-of select="$forEachGDParamOne"/>GDGameLayer<xsl:value-of select="count(//objectsGroups) + count(//objects)"/> = <xsl:value-of select="$forEachGDParamOne"/>GDGameLayer;
                            </xsl:if>
                            </xsl:if>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'Collision')" >
                            <xsl:variable name="collisionProcessGDParamOne" ><xsl:call-template name="collisionProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            //Collision - //collisionProcessGDParamOne=<xsl:value-of select="$collisionProcessGDParamOne" />
                            <xsl:variable name="collisionProcessGDParamOne_sep" >//<xsl:value-of select="$collisionProcessGDParamOne" />,</xsl:variable>
                            <!-- A variable check can run before the sibling collision selects either layer. -->
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $collisionProcessGDParamOne_sep))
                                and (not(type/value = 'VarObjet' or type/value = 'NumberObjectVariable')
                                    or contains($params, $collisionProcessGDParamOne_sep)
                                    or contains($params, concat($collisionProcessGDParamOne, '.')))" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$collisionProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>
                            
                            <xsl:variable name="collisionProcessGDParamTwo" ><xsl:call-template name="collisionProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:variable name="offset2" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') or $collisionProcessGDParamOne = $collisionProcessGDParamTwo" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                            //Collision - //collisionProcessGDParamTwo=<xsl:value-of select="$collisionProcessGDParamTwo" /> <xsl:if test="$offset2 > 0" > offset2=<xsl:value-of select="$offset2" /></xsl:if>
                            <xsl:variable name="collisionProcessGDParamTwo_sep" >//<xsl:value-of select="$collisionProcessGDParamTwo" />,</xsl:variable>
                            <!-- A variable check can run before the sibling collision selects either layer. -->
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $collisionProcessGDParamTwo_sep))
                                and (not(type/value = 'VarObjet' or type/value = 'NumberObjectVariable')
                                    or contains($params, $collisionProcessGDParamTwo_sep)
                                    or contains($params, concat($collisionProcessGDParamTwo, '.')))" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$collisionProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="$offset2 > 0" ><xsl:value-of select="$offset2" /></xsl:if><xsl:if test="string-length($offset) = 0 and string-length($offset2) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" ><xsl:if test="not($offset > 0 or $offset2 > 0)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if><xsl:if test="$offset > 0 or $offset2 > 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                                <xsl:with-param name="loopIndex" >2</xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'Distance')" >
                            <xsl:variable name="distanceProcessGDParamOne" ><xsl:call-template name="distanceProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            //Distance - //distanceProcessGDParamOne=<xsl:value-of select="$distanceProcessGDParamOne" />
                            <xsl:variable name="distanceProcessGDParamOne_sep" >//<xsl:value-of select="$distanceProcessGDParamOne" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $distanceProcessGDParamOne_sep))" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$distanceProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>
                            
                            <xsl:variable name="distanceProcessGDParamTwo" ><xsl:call-template name="distanceProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>

                            <xsl:variable name="offset2" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') or $distanceProcessGDParamOne = $distanceProcessGDParamTwo" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                            //Distance - //distanceProcessGDParamTwo=<xsl:value-of select="$distanceProcessGDParamTwo" /> <xsl:if test="$offset2 > 0" > offset2=<xsl:value-of select="$offset2" /></xsl:if>
                            <xsl:variable name="distanceProcessGDParamTwo_sep" >//<xsl:value-of select="$distanceProcessGDParamTwo" />,</xsl:variable>
                            <!-- An inverted Distance condition need not pick a second object.
                                 ActivateBehavior on the first object uses only its own layer. -->
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $distanceProcessGDParamTwo_sep)) and not(type/value='ActivateBehavior' and parameters[1]=$distanceProcessGDParamOne)" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$distanceProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="$offset2 > 0" ><xsl:value-of select="$offset2" /></xsl:if><xsl:if test="string-length($offset) = 0 and string-length($offset2) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" ><xsl:if test="not($offset > 0 or $offset2 > 0)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if><xsl:if test="$offset > 0 or $offset2 > 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                                <xsl:with-param name="loopIndex" >2</xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'LinkedObjects::PickObjectsLinkedTo')" >

                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" ><xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            //LinkedObjects::PickObjectsLinkedTo - //linkedObjectsPickObjectsLinkedToProcessGDParamOne=<xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamOne" />
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamOne_sep" >//<xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamOne" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $linkedObjectsPickObjectsLinkedToProcessGDParamOne_sep))" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>
                            
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:variable name="offset2" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') or $linkedObjectsPickObjectsLinkedToProcessGDParamOne = $linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo_sep" >//<xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamTwo" />,</xsl:variable>
                            //LinkedObjects::PickObjectsLinkedTo - //linkedObjectsPickObjectsLinkedToProcessGDParamTwo=<xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamTwo" /> <xsl:if test="$offset2 > 0" > offset2=<xsl:value-of select="$offset2" /></xsl:if>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $linkedObjectsPickObjectsLinkedToProcessGDParamTwo_sep))" >
                            <xsl:call-template name="declarationOfGDGameLayer" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="$offset2 > 0" ><xsl:value-of select="$offset2" /></xsl:if><xsl:if test="string-length($offset) = 0 and string-length($offset2) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                                <xsl:with-param name="loopIndex" >2</xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>
                            
                        </xsl:when>
                        <xsl:otherwise>
                            //Did not have a param mapped from a parent
                        </xsl:otherwise>

                        </xsl:choose>

<!--                        //Same as above, but as variable-->
                        <xsl:variable name="paramsMappedFromParents" >
                            <xsl:call-template name="paramsMappedFromParents" >
                                <xsl:with-param name="closestParentEventWithParams" ><xsl:value-of select="$closestParentEventWithParams" /></xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param>
                                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                            </xsl:call-template>
                        </xsl:variable>

                        //paramsMappedFromSiblings=<xsl:value-of select="$paramsMappedFromSiblings" />
                        //paramsMappedFromParents=<xsl:value-of select="$paramsMappedFromParents" />

                        
                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objects" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //List - //Object - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> 
                                    <xsl:variable name="offset" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') and contains($offsetRequestForOtherParam, name)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/> = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;
                                    if(<xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/>.size() == 0) { return false; }

                                    <xsl:if test="$clickedSource=name">
                                    final int pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/> = this.globals.instructions.clickedIndex(<xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/>);
                                    if (pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/> == -1) { return false; }
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (GDGameLayer) <xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/>.get(<xsl:choose><xsl:when test="$clickedSource=name">pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/></xsl:when><xsl:when test="$repeatedPick=name">this.globals.instructions.randomIndex()</xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
<!--                                    //params=<xsl:value-of select="$params" /> name_dot=<xsl:value-of select="$name_dot" /> name_sep=<xsl:value-of select="$name_sep" /> <xsl:value-of select="contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot))" /> <xsl:value-of select="contains($params, $name_sep)" />-->
                                    //List - //ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" /> 
                                    <xsl:variable name="offset" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') and contains($offsetRequestForOtherParam, name)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                                    final int sizeG<xsl:value-of select="$id"/>_<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.size();
                                    for(int indexG<xsl:value-of select="$id"/>_<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = 0; indexG<xsl:value-of select="$id"/>_<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> sizeG<xsl:value-of select="$id"/>_<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>; indexG<xsl:value-of select="$id"/>_<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>++) {
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.get(indexG<xsl:value-of select="$id"/>_<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>);
                                    if(<xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.size() == 0) { return false; } //this.logUtil.putF("<xsl:value-of select="name" /> List was 0 so returning", this, this.commonStrings.PROCESS); 
                                    
                                    <xsl:if test="$clickedSource=name">
                                    final int pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/> = this.globals.instructions.clickedIndex(<xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/>);
                                    if (pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/> == -1) { continue; }
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (GDGameLayer) <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.get(<xsl:choose><xsl:when test="$clickedSource=name">pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>
                            
                            <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objects" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Globals - //List - //Object - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" />
                                    <xsl:variable name="offset" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') and contains($offsetRequestForOtherParam, name)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/> = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;
                                    if(<xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/>.size() == 0) { return false; }
                                    
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (GDGameLayer) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.get(0);
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                    <xsl:variable name="name" select="name" />
                                    <xsl:variable name="id" ><xsl:for-each select="../objectsGroups" ><xsl:if test="name = $name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:variable>
                                    //Globals - //List - //ObjectGroup - found - //id=<xsl:value-of select="$id" /> for <xsl:value-of select="$name" />
                                    <xsl:variable name="offset" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') and contains($offsetRequestForOtherParam, name)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                                    final int sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.size();
                                    for(int indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = 0; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> sizeG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>; indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>++) {
                                    final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (BasicArrayList) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerListOfList.get(indexG<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>);
                                    if(<xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.size() == 0) { return false; } //this.logUtil.putF("<xsl:value-of select="name" /> List was 0 so returning", this, this.commonStrings.PROCESS); 

                                    <xsl:if test="$clickedSource=name">
                                    final int pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/> = this.globals.instructions.clickedIndex(<xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$offset"/>);
                                    if (pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/> == -1) { continue; }
                                    </xsl:if>
                                    final GDGameLayer <xsl:value-of select="name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (GDGameLayer) <xsl:value-of select="name" />GDGameLayerList<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.get(<xsl:choose><xsl:when test="$clickedSource=name">pickedButton<xsl:value-of select="name" /><xsl:value-of select="$offset"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$name" />GDGameLayer<xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if>.gdObject;
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>
                
                <xsl:text>&#10;</xsl:text>
    </xsl:template>

    <xsl:template name="listEndings" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="params" />
        <xsl:param name="nodeId" />
        <xsl:param name="offset" />
        <xsl:param name="offsetRequestForOtherParam" />
        <xsl:param name="includeList" />

        <xsl:variable name="closestParentEventWithParams" >
            <xsl:call-template name="closestParentEventWithParams" >
                <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
        </xsl:variable>
        
                    <xsl:variable name="hasSiblingCreateOrCreateByName" ><xsl:call-template name="hasCreateProcessGD" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                    <xsl:variable name="siblingCreateOrCreateByNameObjectOrObjectGroup" ><xsl:call-template name="createNodeId" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                    <xsl:variable name="isNeededParamSiblingCreateOrCreateByName" ><xsl:call-template name="createWithParam" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param></xsl:call-template></xsl:variable>
                    //hasSiblingCreateOrCreateByName=<xsl:value-of select="$hasSiblingCreateOrCreateByName" />
                    //siblingCreateOrCreateByNameObjectOrObjectGroup=<xsl:value-of select="$siblingCreateOrCreateByNameObjectOrObjectGroup" />
                    //isNeededParamSiblingCreateOrCreateByName=<xsl:value-of select="$isNeededParamSiblingCreateOrCreateByName" />

                        <xsl:if test="contains($isNeededParamSiblingCreateOrCreateByName, 'found')" >

                            //Sibling
                            <xsl:call-template name="endingSiblings" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="params" >
<!--                                    <xsl:value-of select="$params" />-->
                                    <xsl:value-of select="$siblingCreateOrCreateByNameObjectOrObjectGroup" />
                                </xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                        
                        </xsl:if>
                    
                        <xsl:variable name="paramsMappedFromSiblings" >
                        <xsl:if test="contains($isNeededParamSiblingCreateOrCreateByName, 'found')" >

                            <xsl:call-template name="mappedParamsSiblings" >
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="params" >
<!--                                    <xsl:value-of select="$params" />-->
                                    <xsl:value-of select="$siblingCreateOrCreateByNameObjectOrObjectGroup" />
                                </xsl:with-param>
                            </xsl:call-template>
                        
                        </xsl:if>
                        </xsl:variable>

                        <xsl:choose>
                        <xsl:when test="contains($closestParentEventWithParams, 'BuiltinCommonInstructions::ForEach')" >
                            <xsl:variable name="forEachGDParamOne" ><xsl:call-template name="forEachGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>

                            <xsl:if test="not(contains($paramsMappedFromSiblings, $forEachGDParamOne))" >
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$forEachGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from BuiltinCommonInstructions::ForEach
                            </xsl:if>
                            </xsl:if>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'Collision')" >
                            <xsl:variable name="collisionProcessGDParamOne" ><xsl:call-template name="collisionProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            <xsl:variable name="collisionProcessGDParamOne_sep" >//<xsl:value-of select="$collisionProcessGDParamOne" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $collisionProcessGDParamOne_sep))" >
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$collisionProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from Collision Parent 1
                            </xsl:if>
                            </xsl:if>
                            
                            <xsl:variable name="collisionProcessGDParamTwo" ><xsl:call-template name="collisionProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:variable name="offset2" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') or $collisionProcessGDParamOne = $collisionProcessGDParamTwo" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                            <xsl:variable name="collisionProcessGDParamTwo_sep" >//<xsl:value-of select="$collisionProcessGDParamTwo" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $collisionProcessGDParamTwo_sep))" >                                
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$collisionProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="$offset2 > 0" ><xsl:value-of select="$offset2" /></xsl:if><xsl:if test="string-length($offset) = 0 and string-length($offset2) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" ><xsl:if test="not($offset > 0 or $offset2 > 0)" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if><xsl:if test="$offset > 0 or $offset2 > 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from Collision Parent 2
                            </xsl:if>
                            </xsl:if>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'Distance')" >
                            <xsl:variable name="distanceProcessGDParamOne" ><xsl:call-template name="distanceProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:variable name="distanceProcessGDParamOne_sep" >//<xsl:value-of select="$distanceProcessGDParamOne" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $distanceProcessGDParamOne_sep))" >
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$distanceProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from Distance Parent 1
                            </xsl:if>
                            </xsl:if>
                            
                            <xsl:variable name="distanceProcessGDParamTwo" ><xsl:call-template name="distanceProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>

                            <xsl:variable name="offset2" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') or $distanceProcessGDParamOne = $distanceProcessGDParamTwo" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                            <xsl:variable name="distanceProcessGDParamTwo_sep" >//<xsl:value-of select="$distanceProcessGDParamTwo" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $distanceProcessGDParamTwo_sep))" >
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$distanceProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from Distance Parent 2
                            </xsl:if>
                            </xsl:if>

                        </xsl:when>
                        <xsl:when test="contains($closestParentEventWithParams, 'LinkedObjects::PickObjectsLinkedTo')" >

                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" ><xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamOne_sep" >//<xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamOne" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $linkedObjectsPickObjectsLinkedToProcessGDParamOne_sep))" >
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamOne" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="string-length($offset) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from LinkedObjects::PickObjectsLinkedTo Parent 1
                            </xsl:if>
                            </xsl:if>
                            
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                            
                            <xsl:variable name="offset2" ><xsl:if test="contains($offsetRequestForOtherParam, 'found') or $linkedObjectsPickObjectsLinkedToProcessGDParamOne = $linkedObjectsPickObjectsLinkedToProcessGDParamTwo" ><xsl:value-of select="count(//objectsGroups) + count(//objects)" /></xsl:if></xsl:variable>
                            <xsl:variable name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo_sep" >//<xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamTwo" />,</xsl:variable>
                            <xsl:if test="not(contains($paramsMappedFromSiblings, $linkedObjectsPickObjectsLinkedToProcessGDParamTwo_sep))" >
                            <xsl:variable name="declarationOfGDGameLayerList" >
                            <xsl:call-template name="declarationOfGDGameLayerList" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$linkedObjectsPickObjectsLinkedToProcessGDParamTwo" />
                                </xsl:with-param>
                                <xsl:with-param name="params" >
                                    <xsl:value-of select="$params" />
                                </xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="offset" ><xsl:if test="$offset > 0" ><xsl:value-of select="$offset" /></xsl:if><xsl:if test="$offset2 > 0" ><xsl:value-of select="$offset2" /></xsl:if><xsl:if test="string-length($offset) = 0 and string-length($offset2) = 0" >0</xsl:if></xsl:with-param>
                                <xsl:with-param name="readOffset" >0</xsl:with-param>
                                <xsl:with-param name="includeList" ><xsl:value-of select="$includeList" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:variable>
                            <xsl:if test="contains($declarationOfGDGameLayerList, 'found')" >
                            } //ObjectGroup - END - from LinkedObjects::PickObjectsLinkedTo Parent 2
                            </xsl:if>
                            </xsl:if>

                        </xsl:when>
                        <xsl:otherwise>
                        </xsl:otherwise>

                        </xsl:choose>
                
                        <xsl:variable name="paramsMappedFromParents" >
                            <xsl:call-template name="paramsMappedFromParents" >
                                <xsl:with-param name="closestParentEventWithParams" ><xsl:value-of select="$closestParentEventWithParams" /></xsl:with-param>
                                <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                <xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param>
                                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                            </xsl:call-template>
                        </xsl:variable>
                        
                        //paramsMappedFromSiblings=<xsl:value-of select="$paramsMappedFromSiblings" />
                        //paramsMappedFromParents=<xsl:value-of select="$paramsMappedFromParents" />
                        
                            <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                     } //ObjectGroup - END - from Layout Group List - //<xsl:value-of select="name" />
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                            </xsl:for-each>
                            
                            <xsl:for-each select="/game" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="name_layer_dot" ><xsl:value-of select="name" />GDGameLayer.</xsl:variable>
                                <xsl:variable name="name_sep" >//<xsl:value-of select="name" />,</xsl:variable>

                                <xsl:if test="(contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_dot)) or contains(translate(concat(' ', $params), '+-*/=,()!&lt;&gt;:;[]{}%&amp;|', '                    '), concat(' ', $name_layer_dot)) or contains($params, $name_sep)) and not((contains($paramsMappedFromSiblings, $name_sep)) or (contains($paramsMappedFromParents, $name_sep)))" >
                                     } //ObjectGroup - END - from Global Group List - //<xsl:value-of select="name" />
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="closestParentEventWithParams" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >BuiltinCommonInstructions::ForEach</xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >Collision</xsl:if>
            </xsl:if>

            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >Distance</xsl:if>
            </xsl:if>

            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >LinkedObjects::PickObjectsLinkedTo</xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasForEachEvent" >
                <xsl:for-each select="events" >
                    <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                        <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                        <xsl:variable name="hasChildNode" >
                            <xsl:if test="$parentNodeId != $nodeId" >
                            <xsl:call-template name="hasChildNode" >
                                <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                            </xsl:call-template>
                            </xsl:if>
                        </xsl:variable>
                        <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
                    </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="hasCollisionNPCondition" >
                <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="hasDistanceCondition" >
                <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:variable name="hasLinkedObjectsPickObjectsLinkedToCondition" >
                <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
                </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasForEachEvent, 'found') or contains($hasCollisionNPCondition, 'found') or contains($hasDistanceCondition, 'found') or contains($hasLinkedObjectsPickObjectsLinkedToCondition, 'found'))" >
            <xsl:call-template name="closestParentEventWithParams" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
               
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="forEachGDParamOne" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="object" /></xsl:if>
            </xsl:if>
            </xsl:for-each>

<!--            //If this needs to be an array/list of GameLayers then remove this - this limits to the first parent-->
            <xsl:variable name="hasForEachAlready" >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasForEachAlready, 'found'))" >
            <xsl:call-template name="forEachGDParamOne" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="forEachGDParamTwo" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        <xsl:param name="secondGameLayer" />
        <xsl:param name="secondGameLayer2" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
            <xsl:variable name="secondParam" ><xsl:if test="object != $secondGameLayer" ><xsl:value-of select="$secondGameLayer" /></xsl:if><xsl:if test="object = $secondGameLayer and object != $secondGameLayer2" ><xsl:value-of select="$secondGameLayer2" /></xsl:if></xsl:variable>
            <xsl:variable name="hasChildActionThatSetsSecondParam" ><xsl:call-template name="hasChildActionThatSetsSecondParam" ><xsl:with-param name="secondParam" ><xsl:value-of select="$secondParam" /></xsl:with-param></xsl:call-template></xsl:variable>
                <xsl:if test="contains($hasChildActionThatSetsSecondParam, 'found')" ><xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="$secondParam" /></xsl:if></xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
            <xsl:variable name="secondParam" ><xsl:if test="object != $secondGameLayer" ><xsl:value-of select="$secondGameLayer" /></xsl:if><xsl:if test="object = $secondGameLayer and object != $secondGameLayer2" ><xsl:value-of select="$secondGameLayer2" /></xsl:if></xsl:variable>
            <xsl:variable name="hasChildActionThatSetsSecondParam" ><xsl:call-template name="hasChildActionThatSetsSecondParam" ><xsl:with-param name="secondParam" ><xsl:value-of select="$secondParam" /></xsl:with-param></xsl:call-template></xsl:variable>
                <xsl:if test="contains($hasChildActionThatSetsSecondParam, 'found')" ><xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if></xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="forEachGDParamTwo" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                <xsl:with-param name="secondGameLayer" ><xsl:value-of select="$secondGameLayer" /></xsl:with-param>
                <xsl:with-param name="secondGameLayer2" ><xsl:value-of select="$secondGameLayer2" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="distanceProcessGDParamOne" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="parameters[1]" /></xsl:if>
            </xsl:if>            
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>            
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="distanceProcessGDParamOne" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>

        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="distanceProcessGDParamTwo" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="parameters[2]" /></xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>
                        
            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="distanceProcessGDParamTwo" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="parameters[2]" /></xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamOne" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>

        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="parameters[3]" /></xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="linkedObjectsPickObjectsLinkedToProcessGDParamTwo" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="collisionProcessGDParamOne" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:value-of select="parameters[1]" /></xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="collisionProcessGDParamOne" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="collisionProcessGDParamTwo" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found') and not(type/inverted='true')" ><xsl:value-of select="parameters[2]" /></xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:variable name="hasParam" >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            </xsl:variable>

            <xsl:if test="not(contains($hasParam, 'found'))" >
            <xsl:call-template name="collisionProcessGDParamTwo" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            </xsl:if>

        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasBuiltinCommonInstructionsForEachToProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            
            <xsl:call-template name="hasBuiltinCommonInstructionsForEachToProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="objectBuiltinCommonInstructionsForEachToProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >
                <xsl:value-of select="object" />
                </xsl:if>
            </xsl:if>
            </xsl:for-each>
            
            <xsl:call-template name="objectBuiltinCommonInstructionsForEachToProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasParentSelectionNodeProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            
            <xsl:for-each select="events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision' or type/value = 'Distance' or type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            
            <xsl:call-template name="hasParentSelectionNodeProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasDistanceProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >

            <xsl:for-each select="conditions" >
                <xsl:if test="type/value = 'BuiltinCommonInstructions::And'" >
                    <xsl:for-each select="subInstructions" >
                        <xsl:if test="type/value = 'Distance'" >
                            
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                            
                            <xsl:if test="contains($hasChildNode, 'found')" >foundInSubInstructions</xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
                <xsl:if test="type/value = 'BuiltinCommonInstructions::Or'" >
                    <xsl:for-each select="subInstructions" >
                        <xsl:if test="type/value = 'Distance'" >
                            
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                            
                            <xsl:if test="contains($hasChildNode, 'found')" >foundInSubInstructions</xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
            <xsl:if test="type/value = 'Distance'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>

            <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:call-template name="hasDistanceProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasBuiltinCommonInstructionsRepeatProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:if test="events[type = 'BuiltinCommonInstructions::Repeat']" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            
            <xsl:call-template name="hasBuiltinCommonInstructionsRepeatProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>

        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasCreateProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
<!--            <xsl:if test="events[type = 'BuiltinCommonInstructions::Standard']" >-->
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:for-each select="actions" >
                    <xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
                    </xsl:if>
                </xsl:for-each>
<!--            </xsl:if>-->
            
            <xsl:call-template name="hasCreateProcessGD" >
                <xsl:with-param name="totalRecursions" ><xsl:value-of select="$totalRecursions + 1" /></xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>

        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="createNodeId" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
<!--            <xsl:if test="events[type = 'BuiltinCommonInstructions::Standard']" >-->
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                </xsl:if>
            </xsl:variable>
                <xsl:for-each select="actions" >
                    <xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >
                <xsl:if test="contains($hasChildNode, 'found')" ><xsl:if test="$nodeId > number(substring(generate-id(), 2) - 65536)" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" >//<xsl:value-of select="text()" />,</xsl:if></xsl:for-each></xsl:if></xsl:if>
                    </xsl:if>
                </xsl:for-each>
<!--            </xsl:if>-->
            
            <xsl:call-template name="createNodeId" >
                <xsl:with-param name="totalRecursions" ><xsl:value-of select="$totalRecursions + 1" /></xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>

        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="createWithParam">
        <xsl:param name="totalRecursions"/>
        <xsl:param name="nodeId"/>
        <xsl:param name="params"/>
        <!-- Only parents with a matching creation can contribute. Avoid scanning
             every descendant of the scene and project for every instruction. -->
        <xsl:for-each select="ancestor::*[actions[type/value = 'Create' or type/value = 'CreateByName']/parameters[2][contains($params, text())]]">
            <xsl:call-template name="hasChildNode">
                <xsl:with-param name="childNodeId" select="$nodeId"/>
            </xsl:call-template>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="hasLinkedObjectsPickObjectsLinkedToProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'LinkedObjects::PickObjectsLinkedTo'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
            <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
            </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>
            
            <xsl:call-template name="hasLinkedObjectsPickObjectsLinkedToProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="hasCollisionProcessGD" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="nodeId" />
        
        <xsl:for-each select=".." >
            <xsl:for-each select="conditions" >
            <xsl:if test="type/value = 'CollisionNP' or type/value = 'Collision'" >
                <xsl:variable name="parentNodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                <xsl:variable name="hasChildNode" >
                <xsl:if test="$parentNodeId != $nodeId" >
                    <xsl:for-each select=".." >
                <xsl:call-template name="hasChildNode" >
                    <xsl:with-param name="childNodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                </xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
                </xsl:variable>
                <xsl:if test="contains($hasChildNode, 'found')" >found</xsl:if>
            </xsl:if>
            </xsl:for-each>

            <xsl:call-template name="hasCollisionProcessGD" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="$totalRecursions + 1" />
                </xsl:with-param>
                <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
            </xsl:call-template>
            
        </xsl:for-each>
                
    </xsl:template>

    <xsl:template name="findMousePositionNeeded" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="layoutIndex" />

            <xsl:variable name="foundMousePositionNeeded" >found</xsl:variable>
            <xsl:if test="contains($foundMousePositionNeeded, 'found')" >
                //MouseX MouseY
                class MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener {

                        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();

                        @Override
                        public void onMotionGestureEvent(final MotionGestureEvent motionGestureEvent) {

                            try {

                            if(!this.initialized) {
                                return;
                            }
                        
                            this.gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint();

                            this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add(motionGestureEvent);

                            //this.globals.lastPointGDNode.processMotion(motionGestureEvent, lastMotionGestureInput);
                
        <xsl:for-each select="events" >

            <xsl:for-each select="conditions" >
                
                <xsl:if test="type/value = 'MouseButtonReleased'" >
                    ////MouseButtonReleased - eventListener
                    //this.globals.mouseButtonReleasedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processMotion(motionGestureEvent, lastMotionGestureInput);
                </xsl:if>
                <xsl:if test="type/value = 'MouseButtonFromTextReleased'" >
                    ////MouseButtonFromTextReleased - //MouseButtonReleased - eventListener
                    //this.globals.mouseButtonFromTextReleasedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processMotion(motionGestureEvent, lastMotionGestureInput);
                </xsl:if>
                <xsl:if test="type/value = 'MouseButtonPressed'" >
                    ////MouseButtonPressed - eventListener
                    //this.globals.mouseButtonPressedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processMotion(motionGestureEvent, lastMotionGestureInput);
                </xsl:if>
                <xsl:if test="type/value = 'MouseButtonFromTextPressed'" >
                    ////MouseButtonFromTextPressed - //MouseButtonPressed - eventListener
                    //this.globals.mouseButtonFromTextPressedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processMotion(motionGestureEvent, lastMotionGestureInput);
                </xsl:if>
                <xsl:if test="type/value = 'SourisBouton'" >
                    ////MouseButton - //SourisBouton - eventListener
                    //this.globals.mouseButtonGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processMotion(motionGestureEvent, lastMotionGestureInput);
                </xsl:if>
                
            </xsl:for-each>

        </xsl:for-each>

                            } catch(Exception e) {
                                final LogUtil logUtil = LogUtil.getInstance();
                                final CommonStrings commonStrings = CommonStrings.getInstance();
                                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
                            }
                        }

                        @Override
                        public void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent) {
                            //logUtil.putF(new StringMaker().append("motionGestureEvent: ").append(motionGestureEvent.getMotionGesture().getName()).toString(), this, "onScrolledMotionGestureEvent");
                            this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent);
                        }

                    };
                
                this.globals.eventListenerInterfaceLastPoint = new MouseBaseMotionGestureEventListener();

                this.globals.lastPointGDNode = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
                    private final GDUtil gdUtil = GDUtil.getInstance();
                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                
                <xsl:call-template name="actionIdsMovedMotionGestureEvent" >
                    <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                </xsl:call-template>
                
                        return true;
                    }
                };
            </xsl:if>

    </xsl:template>

    <xsl:template name="eventsLogicConstructionMotionGestureEvent" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="layoutIndex" />

        <xsl:variable name="quote" >"</xsl:variable>
    
        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />

            <xsl:call-template name="eventsLogicConstructionMotionGestureEvent" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
            </xsl:call-template>

            <xsl:variable name="hasMouseButtonReleasedCondition" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >found</xsl:if></xsl:for-each></xsl:variable>

            <xsl:if test="contains($hasMouseButtonReleasedCondition, 'found')" >
            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> <xsl:if test="repeatExpression" >repeatExpression <xsl:value-of select="repeatExpression" /></xsl:if>
            </xsl:if>

            <xsl:for-each select="conditions" >
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>

                //eventsLogicConstructionMotionGestureEvent - Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" />
                <xsl:if test="type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased' or type/value = 'SourisBouton' or type/value = 'MouseButtonPressed' or type/value = 'MouseButtonFromTextPressed' or type/value = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'" >
                    //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                                        
                    <!-- //MouseButtonReleased - create Listener -->
                    <!-- //SourisBouton - create Listener -->
<!--                    //<xsl:value-of select="type/value" /> - create Listener-->
                    
                <xsl:if test="type/value = 'MouseButtonReleased'" >
                    //GDNode - //MouseButtonReleased - eventListener
                    this.globals.mouseButtonReleasedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>
                <xsl:if test="type/value = 'MouseButtonFromTextReleased'" >
                    //GDNode - //MouseButtonFromTextReleased - //MouseButtonReleased - eventListener
                    this.globals.mouseButtonFromTextReleasedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>
                <xsl:if test="type/value = 'MouseButtonPressed'" >
                    //GDNode - //MouseButtonPressed - eventListener
                    this.globals.mouseButtonPressedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>
                <xsl:if test="type/value = 'MouseButtonFromTextPressed'" >
                    //GDNode - //MouseButtonFromTextPressed - //MouseButtonPressed - eventListener
                    this.globals.mouseButtonFromTextPressedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>
                <xsl:if test="type/value = 'SourisBouton'" >
                    //GDNode - //MouseButton - //SourisBouton - eventListener
                    this.globals.mouseButtonGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>
                <xsl:if test="type/value = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'" >
                    //SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed - eventListener
                    this.globals.spriteMultitouchJoystickGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>

                    private final GDUtil gdUtil = GDUtil.getInstance();
                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {

                        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);

                    }
                        
                    public boolean processReleased() throws Exception {
                        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                    }

                };

                </xsl:if>

                <xsl:if test="type/value = 'IsMouseWheelScrollingUp' or type/value = 'IsMouseWheelScrollingDown'" >
                    //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                                        
                <xsl:if test="type/value = 'IsMouseWheelScrollingUp'" >
                    //GDNode - //IsMouseWheelScrollingUp - eventListener
                    this.globals.mouseWheelScrollingUpGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>
                <xsl:if test="type/value = 'IsMouseWheelScrollingDown'" >
                    //GDNode - //IsMouseWheelScrollingDown - eventListener
                    this.globals.mouseWheelScrollingDownGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                </xsl:if>

                    private final GDUtil gdUtil = GDUtil.getInstance();
                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    public boolean processScrolling(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {

                        //The node of the condition runs its event only for the wheel, as its other calls are false
                        if(motionGestureEvent.getMotionGesture() != TouchMotionGestureFactory.getInstance().SCROLL_<xsl:if test="type/value = 'IsMouseWheelScrollingUp'" >UP</xsl:if><xsl:if test="type/value = 'IsMouseWheelScrollingDown'" >DOWN</xsl:if>) { return false; }
                        return this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processScrolling(motionGestureEvent, lastMotionGestureInput);

                    }
                };

                </xsl:if>

            </xsl:for-each>

        </xsl:for-each>

    </xsl:template>

    <xsl:template name="eventsLogicConstructionCollisionNP" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="layoutIndex" />

        <xsl:variable name="quote" >"</xsl:variable>
    
        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />

            <xsl:call-template name="eventsLogicConstructionCollisionNP" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="layoutIndex" >
                    <xsl:value-of select="$layoutIndex" />
                </xsl:with-param>
            </xsl:call-template>

            <xsl:variable name="hasCollisionCondition" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'MouseButtonReleased' or type/value = 'MouseButtonFromTextReleased'" >found</xsl:if></xsl:for-each></xsl:variable>
            <xsl:if test="contains($hasCollisionCondition, 'found')" >
            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> <xsl:if test="repeatExpression" >repeatExpression <xsl:value-of select="repeatExpression" /></xsl:if>
            </xsl:if>

            <xsl:if test="whileConditions" >
            //whileConditions

                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
            <xsl:for-each select="whileConditions" >
                    //whileConditions - //<xsl:value-of select="type/value" /> - call
                    //while(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process()) {
                <xsl:for-each select="../conditions" >
                    <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                    <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                    //whileConditions - //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                    //this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                </xsl:for-each>
                    //}
                    //for now add a parent condition to a whileConditions that hits this logic
                    //eventsLogicConstructionCollisionNP - //whileConditions - NOT_IMPLEMENTED
            </xsl:for-each>
            
            </xsl:if>


            <xsl:for-each select="conditions[type/value = 'CollisionNP' or type/value = 'Collision']" >
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>

                    //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                    //Condition - //CollisionNP
                    //<xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each>
                    //<xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each>
                    <xsl:variable name="name1" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="name1Comma" ><xsl:value-of select="$name1" />,</xsl:variable>
                    <xsl:variable name="nameComma" ><xsl:value-of select="$name" />,</xsl:variable>

                    <xsl:variable name="nodeList" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                        //Child VarScene conditions with actions
                        final BasicArrayList nodeList<xsl:value-of select="$nodeList" /> = new BasicArrayListD();
                        <xsl:for-each select="../events" >
                            <xsl:if test="actions" >
                        //1
                        nodeList<xsl:value-of select="$nodeList" />.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]); 
                            </xsl:if>
                        </xsl:for-each>

                        <xsl:variable name="objectGroupNames" ><xsl:for-each select="/game/layouts/objectsGroups" ><xsl:value-of select="name" />,</xsl:for-each></xsl:variable>

                        <xsl:text>&#10;</xsl:text>

                        <xsl:if test="not(contains($objectGroupNames, $name1Comma))" >
                        //Group name is not a layer so use <xsl:value-of select="$name1" /> from <xsl:value-of select="$objectGroupNames" />

                        <xsl:text>&#10;</xsl:text>
                        
                        //CollisionNP - add Groups/Teams
                        <xsl:call-template name="addCollisionNP" >
                            <xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param>
                            <xsl:with-param name="name1" ><xsl:value-of select="$name1" /></xsl:with-param>
                            <xsl:with-param name="nodeList" ><xsl:value-of select="$nodeList" /></xsl:with-param>
                        </xsl:call-template>

                        </xsl:if>

                        <xsl:if test="contains($objectGroupNames, $name1Comma)" >
                        //Group object needs inclusion for other names <xsl:value-of select="$name1" /> from <xsl:value-of select="$objectGroupNames" />
                        <xsl:variable name="gameLayersInGroup" ><xsl:for-each select="/game/layouts/objectsGroups" ><xsl:if test="$name1 = name" ><xsl:for-each select="objects" ><xsl:value-of select="name/text()" />,</xsl:for-each></xsl:if></xsl:for-each></xsl:variable>
                        //gameLayersInGroup=<xsl:value-of select="$gameLayersInGroup" />
                        <xsl:text>&#10;</xsl:text>

                    <xsl:call-template name="splitCollisionNP" >
                        <xsl:with-param name="names" >
                            <xsl:value-of select="$gameLayersInGroup" />
                        </xsl:with-param>
                        <xsl:with-param name="name" >
                            <xsl:value-of select="$name" />
                        </xsl:with-param>
                        <xsl:with-param name="nodeList" >
                            <xsl:value-of select="$nodeList" />
                        </xsl:with-param>
                        <xsl:with-param name="iteration" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                    </xsl:call-template>
                        
                        </xsl:if>
                        

            <xsl:for-each select="subInstructions" >
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                //subInstructions - //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                //eventsLogicConstructionCollisionNP - //subInstructions - NOT_IMPLEMENTED
            </xsl:for-each>

            </xsl:for-each>

        </xsl:for-each>

    </xsl:template>

    <xsl:template name="addCollisionNP" >
        <xsl:param name="name" />
        <xsl:param name="name1" />
        <xsl:param name="nodeList" />

        //<xsl:variable name="nameGDConditionWithGroupActions" ><xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDConditionWithGroupActions</xsl:variable>
        //<xsl:variable name="nameGDConditionWithGroupActions1" ><xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name1" />GDConditionWithGroupActions</xsl:variable>
        
//<xsl:text>                        </xsl:text><xsl:value-of select="$nameGDConditionWithGroupActions"/>.groupWithActionsList.add(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name1" />GroupInterface);                        
//                        <xsl:value-of select="$nameGDConditionWithGroupActions"/>.actionForGroupsList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$nodeList" />]);        

//<xsl:text>                        </xsl:text><xsl:value-of select="$nameGDConditionWithGroupActions1"/>.groupWithActionsList.add(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GroupInterface);
//                        <xsl:value-of select="$nameGDConditionWithGroupActions1"/>.actionForGroupsList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$nodeList" />]);        
    </xsl:template>

    <xsl:template name="splitCollisionNP">
        <xsl:param name="names" select="."/>
        <xsl:param name="name" />
        <xsl:param name="nodeList" />
        <xsl:param name="iteration" />

        <xsl:if test="string-length($names) > 0">
            <xsl:variable name="nextName" select="substring-before(concat($names, ','), ',')" />

                        //CollisionNP - add Groups/Teams - //2
                        <xsl:call-template name="addCollisionNP" >
                            <xsl:with-param name="name" ><xsl:value-of select="$nextName" /></xsl:with-param>
                            <xsl:with-param name="name1" ><xsl:value-of select="$name" /></xsl:with-param>
                            <xsl:with-param name="nodeList" ><xsl:value-of select="$nodeList" /></xsl:with-param>
                        </xsl:call-template>

            <xsl:call-template name="splitCollisionNP">
                <xsl:with-param name="names" select="substring-after($names, ',')"/>
                <xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param>
                <xsl:with-param name="nodeList" ><xsl:value-of select="$nodeList" /></xsl:with-param>
                <xsl:with-param name="iteration" select="number($iteration) + 1" />
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

</xsl:stylesheet>
