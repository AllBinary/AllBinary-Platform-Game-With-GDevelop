/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.behavior.topview;

import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.physics.acceleration.GravityUtil;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.view.ViewPositionBase;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GeographicMapTopViewMaskGameLayerBehavior extends GeographicMapTopViewLayerBehavior {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final GravityUtil gravityUtil = GravityUtil.getInstance();

    private final MultiGeographicMapBehavior geographicMapBehavior = new MultiGeographicMapBehavior();

    public final BasicArrayList unsafeGeographicMapCellPositionList = new BasicArrayListD();

    public final BasicArrayList unsafePossibleGeographicMapCellPositionList = new BasicArrayListD();

    private final boolean autoStepBlocks;

    //    }
    public GeographicMapTopViewMaskGameLayerBehavior(final int maxGravityActionIndex, final boolean autoStepBlocks, final int offsetY) {
        super(maxGravityActionIndex);
        this.@autoStepBlocks = autoStepBlocks;
    }

    @Override
    public void gravity(final VelocityProperties velocityProperties, final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final GeographicMapCellPosition geographicMapCellPosition) throws Exception {
        if (geographicMapCellPosition !== SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            final boolean hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                //logUtil.put(new StringMaker().append("Not on Block: ").append(geographicMapCellPosition).append(" cellType: ").append(cellType).toString(), this, "gravity");
                this.gravityUtil.process(velocityProperties, this.gravityUtil.@GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }

    private BasicArrayList get(final BasicGeographicMap[] geographicMapInterfaceArray, final BasicArrayList geographicMapCellPositionList, final AllBinaryLayer layer, final int x, final int y) throws Exception {
        final GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) layer);
        final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        final Rectangle maskRectangle = customGameLayer.@rectangleArrayOfArrays[customGameLayer.@gdObject.@animation][frame];
        final GPoint maskPoint = maskRectangle.getPoint();
        final ViewPositionBase viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        //                .toString(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
        final int xCellPosition = viewX + maskPoint.getX() + -x;
        final int yCellPosition = viewY + maskPoint.getY() + -y;
        final int x2CellPosition = viewX + maskPoint.getX() + -x + maskRectangle.getWidth();
        final int y2CellPosition = viewY + maskPoint.getY() + -y + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }

    private GeographicMapCellPosition getLeftPosition(final BasicGeographicMap[] geographicMapInterfaceArray, final AllBinaryLayer layer) throws Exception {
        final GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) layer);
        final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        final Rectangle maskRectangle = customGameLayer.@rectangleArrayOfArrays[customGameLayer.@gdObject.@animation][frame];
        final GPoint maskPoint = maskRectangle.getPoint();
        final ViewPositionBase viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        final int xCellPosition = viewX + maskPoint.getX();
        final int yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }

    private GeographicMapCellPosition getRightPosition(final BasicGeographicMap[] geographicMapInterfaceArray, final AllBinaryLayer layer) throws Exception {
        final GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) layer);
        final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        final Rectangle maskRectangle = customGameLayer.@rectangleArrayOfArrays[customGameLayer.@gdObject.@animation][frame];
        final GPoint maskPoint = maskRectangle.getPoint();
        final ViewPositionBase viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        final int xCellPosition = viewX + maskPoint.getX() + maskRectangle.getWidth();
        final int yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }

    @Override
    public GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final VelocityProperties velocityProperties, final AllBinaryLayer layer, final int x, int y) throws Exception {
        final BasicArrayList geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        //logUtil.put("Blocks Touching Total: " + geographicMapCellPositionList.size(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
        final GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (geographicMapCellPosition === SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            //            }
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }

    @Override
    public GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final BasicArrayList geographicMapCellPositionList, final VelocityProperties velocityProperties, final AllBinaryLayer layer) throws Exception {
        //GeographicMapCellPosition previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;        
        this.unsafePossibleGeographicMapCellPositionList.clear();
        //this.previousGeographicMapCellPosition != geographicMapCellPosition && 
        if (geographicMapCellPositionList.size() > 0) {
            final int size = geographicMapCellPositionList.size();
            for (int index = 0; index < size; index++) {
                final GeographicMapCellPosition possibleStepGeographicMapCellPosition = ((GeographicMapCellPosition) geographicMapCellPositionList.get(index));
                //logUtil.put(possibleStepGeographicMapCellPosition.toString(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
                final AllBinaryTiledLayer tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
                //logUtil.put(new StringMaker().append("tileLayer: ").append(tiledLayer.getColumns()).append(CommonSeps.getInstance().COLON).append(tiledLayer.getRows()).toString(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
                if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                    this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                    final boolean hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    final boolean hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    //|| basicPlatormGeographicMapCellTypeFactory.JUMP_THRU_CELL_TYPE.isType(cellType)
                    if (hasSolidBlock || hasOffMap) {
                        //previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        //previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                        this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition);
                    }
                }
            }
            if (this.unsafePossibleGeographicMapCellPositionList.size() > 0) {
                //logUtil.put("Tile with movement allowed total: " + unsafePossibleGeographicMapCellPositionList.size(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
                return ((GeographicMapCellPosition) this.unsafePossibleGeographicMapCellPositionList.get(0));
            }
        } else {
        }
        //previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }

    @Override
    public void moveAndLand(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final GeographicMapCellPosition geographicMapCellPosition, final VelocityProperties velocityProperties, final AllBinaryLayer layer, final int x, final int y) throws Exception {
        //logUtil.put(new StringMaker().append("x: ").append(x).append(" y: ").append(y).append(CommonSeps.getInstance().SPACE).append(layer.getViewPosition().getX()).toString(), this, "moveAndLand");
        if (geographicMapCellPosition !== SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final TopViewCharacterInterface topViewCharacterInterface = (((TopViewCharacterInterface) layer));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }

    @Override
    public boolean move(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final VelocityProperties velocityProperties, final AllBinaryLayer layer, final int x, final int y) throws Exception {
        final GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        //this.gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellPosition);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition === SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
    }

    @Override
    public void left(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final VelocityProperties velocityProperties, final AllBinaryLayer layer) throws Exception {
        final GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !== SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final boolean hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            final TopViewCharacterInterface topViewCharacterInterface = (((TopViewCharacterInterface) layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.leftp();
            }
        }
    }

    @Override
    public void right(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final VelocityProperties velocityProperties, final AllBinaryLayer layer) throws Exception {
        final GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !== SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final boolean hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            final TopViewCharacterInterface topViewCharacterInterface = (((TopViewCharacterInterface) layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.rightp();
            }
        }
    }

}


