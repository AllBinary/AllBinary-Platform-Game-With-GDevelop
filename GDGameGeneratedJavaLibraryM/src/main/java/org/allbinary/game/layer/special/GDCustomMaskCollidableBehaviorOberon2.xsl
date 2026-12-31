<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass GDCustomMaskCollidableBehavior extends CollidableBaseBehavior*)
TYPE
  GDCustomMaskCollidableBehavior* = POINTER TO GDCustomMaskCollidableBehaviorDesc;
  GDCustomMaskCollidableBehaviorDesc* = RECORD (CollidableBaseBehaviorDesc)
    f90stringUtil*: Object;
    f90rectangleCollisionUtil*: Object;
    f90conditionWIthGroupActions*: Object;
    f90COLLISION90MASK90COLOR*: Object;
    f90basicColorUtil*: Object;
  END;
VAR
  GDCustomMaskCollidableBehavior9090sinit: BOOLEAN;
PROCEDURE GDCustomMaskCollidableBehavior9090clinit*();
BEGIN
    IF GDCustomMaskCollidableBehavior9090sinit THEN RETURN END;
    GDCustomMaskCollidableBehavior9090sinit := TRUE;
    CollidableBaseBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomMaskCollidableBehavior9090clinit;
PROCEDURE GDCustomMaskCollidableBehavior9090initFields*(this: GDCustomMaskCollidableBehavior);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90COLLISION90MASK90COLOR := jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorSetUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomMaskCollidableBehavior9090initFields;
PROCEDURE GDCustomMaskCollidableBehavior9090init9029090pOZ*(this: GDCustomMaskCollidableBehavior; l90collidableBehavior: Object; l90collidable: BOOLEAN);
BEGIN
        CollidableBaseBehavior9090init9019090hZ(this, l90collidable);
        IF jr90exc # NIL THEN RETURN END;
        GDCustomMaskCollidableBehavior9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90conditionWIthGroupActions := l90collidableBehavior;
END GDCustomMaskCollidableBehavior9090init9029090pOZ;
PROCEDURE GDCustomMaskCollidableBehavior9090new9029090pOZ*(l90collidableBehavior: Object; l90collidable: BOOLEAN): Object;
  VAR this: GDCustomMaskCollidableBehavior;
BEGIN
    GDCustomMaskCollidableBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCustomMaskCollidableBehavior9090init9029090pOZ(this, l90collidableBehavior, l90collidable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCustomMaskCollidableBehavior9090new9029090pOZ;
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90update9009090p90rV*();
BEGIN
        jr90throw(RuntimeException9090new9019090hT(jgetf90NOT90IMPLEMENTED9090cCommonStrings(this.f90commonStrings)));
        IF jr90exc # NIL THEN RETURN END;
END m90update9009090p90rV;
(*jparams GDCustomMaskCollidableBehavior__m_isCollision_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90isCollision9029090pOO90rZ*(l90ownerLayer: Object; l90collisionLayer: Object): BOOLEAN;
  VAR
    l90gameGlobals: Object;
    l90customGameLayer: Object;
    l90collisionMaskCustomGameLayer2: Object;
    l90frame: INTEGER;
    l90ownerMaskRectangle: Object;
    l90ownerMaskPoint: Object;
    l90ownerViewPosition: Object;
    l90ownerViewX: INTEGER;
    l90ownerViewY: INTEGER;
    l90viewPosition: Object;
    l90viewX: INTEGER;
    l90viewY: INTEGER;
    l90frame2: INTEGER;
    l90maskRectangle: Object;
    l90maskPoint: Object;
BEGIN
        IF (l90ownerLayer = l90collisionLayer) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90customGameLayer := (jcast90GDCustomGameLayer(l90collisionLayer));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90collisionMaskCustomGameLayer2 := jcast90GDCustomGameLayer(l90ownerLayer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90collisionMaskCustomGameLayer2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ownerMaskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90collisionMaskCustomGameLayer2), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90collisionMaskCustomGameLayer2)))), l90frame);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ownerMaskPoint := jm90getPoint9009090h9090cRectangle(l90ownerMaskRectangle);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ownerViewPosition := jm90getViewPosition9009090h9090cCollidableCompositeLayer(l90ownerLayer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ownerViewX := jm90getX9009090h9090cViewPositionBase(l90ownerViewPosition);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ownerViewY := jm90getY9009090h9090cViewPositionBase(l90ownerViewPosition);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90viewPosition := jm90getViewPosition9009090h9090cGDCustomGameLayer(l90customGameLayer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90viewX := jm90getX9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90viewY := jm90getY9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90hasCollisionMask9009090h9090cGDCustomGameLayer(l90customGameLayer) THEN
            l90frame2 := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90customGameLayer));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90maskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90customGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90customGameLayer)))), l90frame2);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90maskPoint := jm90getPoint9009090h9090cRectangle(l90maskRectangle);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jm90isCollision9089090hIIIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, (l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)), (l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)), ((l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getWidth9009090h9090cRectangle(l90ownerMaskRectangle)), ((l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getHeight9009090h9090cRectangle(l90ownerMaskRectangle)), (l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)), (l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)), ((l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)) + jm90getWidth9009090h9090cRectangle(l90maskRectangle)), ((l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)) + jm90getHeight9009090h9090cRectangle(l90maskRectangle)));
        ELSE
            RETURN jm90isCollision9089090hIIIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, (l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)), (l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)), ((l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getWidth9009090h9090cRectangle(l90ownerMaskRectangle)), ((l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getHeight9009090h9090cRectangle(l90ownerMaskRectangle)), l90viewX, l90viewY, (l90viewX + jm90getWidth9009090h9090cGDCustomGameLayer(l90customGameLayer)), (l90viewY + jm90getHeight9009090h9090cGDCustomGameLayer(l90customGameLayer)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isCollision9029090pOO90rZ;
(*jparams GDCustomMaskCollidableBehavior__m_isCollision2_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90isCollision29029090pOO90rZ*(l90ownerLayer: Object; l90collisionLayer: Object): BOOLEAN;
  VAR
    l90customGameLayer: Object;
    l90collisionMackCustomGameLayer: Object;
    l90frame: INTEGER;
    l90ownerMaskRectangle: Object;
    l90ownerMaskPoint: Object;
    l90ownerViewPosition: Object;
    l90ownerViewX: INTEGER;
    l90ownerViewY: INTEGER;
    l90viewPosition: Object;
    l90viewX: INTEGER;
    l90viewY: INTEGER;
    l90frame2: INTEGER;
    l90maskRectangle: Object;
    l90maskPoint: Object;
BEGIN
        IF (l90ownerLayer = l90collisionLayer) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90customGameLayer := (jcast90GDCustomGameLayer(l90collisionLayer));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90size9009090h9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(jgetf90conditionWIthGroupActions9090cGDCustomCollidableBehavior((jcast90GDCustomCollidableBehavior(jm90getCollidableInferface9009090h9090cGDCustomGameLayer(l90customGameLayer)))))) &gt; 0) THEN
            IF (jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer), 0) # jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer), 0)) THEN
                l90collisionMackCustomGameLayer := jcast90GDCustomGameLayer(l90ownerLayer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90collisionMackCustomGameLayer));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90ownerMaskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90collisionMackCustomGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90collisionMackCustomGameLayer)))), l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90ownerMaskPoint := jm90getPoint9009090h9090cRectangle(l90ownerMaskRectangle);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90ownerViewPosition := jm90getViewPosition9009090h9090cCollidableCompositeLayer(l90ownerLayer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90ownerViewX := jm90getX9009090h9090cViewPositionBase(l90ownerViewPosition);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90ownerViewY := jm90getY9009090h9090cViewPositionBase(l90ownerViewPosition);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90viewPosition := jm90getViewPosition9009090h9090cGDCustomGameLayer(l90customGameLayer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90viewX := jm90getX9009090h9090cViewPositionBase(l90viewPosition);
                IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                l90viewY := jm90getY9009090h9090cViewPositionBase(l90viewPosition);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90hasCollisionMask9009090h9090cGDCustomGameLayer(l90customGameLayer) THEN
                    l90frame2 := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90customGameLayer));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90maskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90customGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90customGameLayer)))), l90frame2);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90maskPoint := jm90getPoint9009090h9090cRectangle(l90maskRectangle);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN jm90isCollision9089090hIIIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, (l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)), (l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)), ((l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getWidth9009090h9090cRectangle(l90ownerMaskRectangle)), ((l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getHeight9009090h9090cRectangle(l90ownerMaskRectangle)), (l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)), (l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)), ((l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)) + jm90getWidth9009090h9090cRectangle(l90maskRectangle)), ((l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)) + jm90getHeight9009090h9090cRectangle(l90maskRectangle)));
                ELSE
                    RETURN jm90isCollision9089090hIIIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, (l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)), (l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)), ((l90ownerViewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getWidth9009090h9090cRectangle(l90ownerMaskRectangle)), ((l90ownerViewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)) + jm90getHeight9009090h9090cRectangle(l90ownerMaskRectangle)), l90viewX, l90viewY, (l90viewX + jm90getWidth9009090h9090cGDCustomGameLayer(l90customGameLayer)), (l90viewY + jm90getHeight9009090h9090cGDCustomGameLayer(l90customGameLayer)));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isCollision29029090pOO90rZ;
(*jparams GDCustomMaskCollidableBehavior__m_collide_2__pOO_rV CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90collide9029090pOO90rV*(l90ownerLayer: Object; l90collisionLayer: Object);
  VAR
    l90groupInterfaceArray: JObjArray;
    l90size: INTEGER;
    l90indexOfGroup: INTEGER;
    l90node: Object;
    l90tempGameLayerUtil: Object;
    l90index: INTEGER;
BEGIN
        IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer((jcast90CollidableDestroyableDamageableLayer(l90collisionLayer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer((jcast90CollidableDestroyableDamageableLayer(l90ownerLayer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90size9009090h9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions)) &gt; 0) THEN
            l90groupInterfaceArray := jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90size := jr90alen(l90groupInterfaceArray);
            IF jr90exc # NIL THEN RETURN END;
            
            
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90indexOfGroup := jm90indexOf9019090hO9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions), l90groupInterfaceArray.a[l90index]);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90indexOfGroup &gt;= 0) THEN
                    l90node := (jcast90GDNode(jm90get9019090hI9090cBasicArrayList(jgetf90actionForGroupsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions), l90indexOfGroup)));
                    IF jr90exc # NIL THEN RETURN END;
                    IF TRUE THEN
                        jr90throw(RuntimeException9090new9009090h());
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    l90tempGameLayerUtil := TempGameLayerUtil9090s90getInstance9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90clear9009090h9090cTempGameLayerUtil(l90tempGameLayerUtil);
                    IF jr90exc # NIL THEN RETURN END;
                    jr90asetObjArray(jgetf90gameLayerArray9090cTempGameLayerUtil(l90tempGameLayerUtil), 0, l90ownerLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    jr90asetObjArray(jgetf90gameLayerArray9090cTempGameLayerUtil(l90tempGameLayerUtil), 1, l90collisionLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90clear29009090h9090cTempGameLayerUtil(l90tempGameLayerUtil);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90collide9029090pOO90rV;
(*jparams GDCustomMaskCollidableBehavior__m_isCollisionInterface_2__pOO_rZ CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90isCollisionInterface9029090pOO90rZ*(l90ownerLayer: Object; l90collidableInterfaceCompositeInterface: Object): BOOLEAN;
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jr90str("No Longer Used"), this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isCollisionInterface9029090pOO90rZ;
(*jparams GDCustomMaskCollidableBehavior__m_collideInterface_2__pOO_rV CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90collideInterface9029090pOO90rV*(l90ownerLayer: Object; l90collidableInterfaceCompositeInterface: Object);
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jr90str("No Longer Used"), this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90collideInterface9029090pOO90rV;
(*jparams GDCustomMaskCollidableBehavior__m_paint_2__pOO_rV CollidableCompositeLayer,Graphics*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90paint9029090pOO90rV*(l90ownerLayer: Object; l90graphics: Object);
  VAR
    l90customGameLayer: Object;
    l90frame: INTEGER;
    l90ownerMaskRectangle: Object;
    l90ownerMaskPoint: Object;
    l90viewPosition: Object;
    l90viewX: INTEGER;
    l90viewY: INTEGER;
    l90e: Object;
    jres90N996655: Object;
    jexc90N996655: Object;
    jtbrk90N996655: BOOLEAN;
    jtcont90N996655: BOOLEAN;
  PROCEDURE jtry90N996655();
  BEGIN
            l90customGameLayer := jcast90GDCustomGameLayer(l90ownerLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90customGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            l90ownerMaskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90customGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90customGameLayer)))), l90frame);
            IF jr90exc # NIL THEN RETURN END;
            l90ownerMaskPoint := jm90getPoint9009090h9090cRectangle(l90ownerMaskRectangle);
            IF jr90exc # NIL THEN RETURN END;
            l90viewPosition := jm90getViewPosition9009090h9090cCollidableCompositeLayer(l90ownerLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90viewX := jm90getX9009090h9090cViewPositionBase(l90viewPosition);
            IF jr90exc # NIL THEN RETURN END;
            l90viewY := jm90getY9009090h9090cViewPositionBase(l90viewPosition);
            IF jr90exc # NIL THEN RETURN END;
            jm90setBasicColorP9029090hOO9090cBasicColorSetUtil(this.f90basicColorUtil, l90graphics, GDCustomMaskCollidableBehavior9090uget90COLLISION90MASK90COLOR(this.jself));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawRect9049090hIIII9090cGraphics(l90graphics, (l90viewX + jm90getX9009090h9090cGPoint(l90ownerMaskPoint)), (l90viewY + jm90getY9009090h9090cGPoint(l90ownerMaskPoint)), jm90getWidth9009090h9090cRectangle(l90ownerMaskRectangle), jm90getHeight9009090h9090cRectangle(l90ownerMaskRectangle));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N996655;
BEGIN
        jtbrk90N996655 := FALSE; jtcont90N996655 := FALSE; jres90N996655 := NIL;
        jtry90N996655(); jres90N996655 := jr90takeExc();
        IF jres90N996655 # NIL THEN
            jexc90N996655 := jr90excObj(jres90N996655);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N996655) THEN
                l90e := jexc90N996655;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), jm90getName9009090h9090cCollidableCompositeLayer(l90ownerLayer)), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N996655);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90paint9029090pOO90rV;
(*jparams GDCustomMaskCollidableBehavior__m_toString_3__pOOO_rT CollidableCompositeLayer,CollidableCompositeLayer,StringMaker*)
PROCEDURE (VAR this: GDCustomMaskCollidableBehaviorDesc) m90toString9039090pOOO90rT*(l90ownerLayer: Object; l90collisionLayer: Object; l90stringBuilder: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        l90size := jr90alen(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9019090hO9090cStringUtil(this.f90stringUtil, jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer), l90index)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuilder, jr90str(" != "));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := jr90alen(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9019090hO9090cStringUtil(this.f90stringUtil, jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer), l90index)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(l90stringBuilder);
    RETURN NIL;
END m90toString9039090pOOO90rT;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
