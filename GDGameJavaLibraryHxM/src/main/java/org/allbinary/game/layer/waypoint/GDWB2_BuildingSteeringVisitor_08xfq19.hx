// Generated Code Do Not Modify
package org.allbinary.game.layer.waypoint;

import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.SteeringVisitor;
import org.allbinary.game.layer.WaypointPathRunnable;
import org.allbinary.game.layer.WaypointPathRunnableBase;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.game.layer.unit.UnitWaypointStrings;
import org.allbinary.game.tracking.TrackingEventHandler;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.math.LayerDistanceUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.thread.ThreadPool;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;

@:allow(org.allbinary.game.layer.waypoint) class GDWB2_BuildingSteeringVisitor_08xfq19 extends SteeringVisitor {
    public var jouter : GDWaypointBehavior2;
    private final positionList : BasicArrayList;
    public override function visit_Any(anyType : Any) : Any {
        try {
            if (this.getList().size() > 0) {
                final allbinaryLayer : AllBinaryLayer = (cast this.getList().get(0) : AllBinaryLayer);
                final cellPosition : GeographicMapCellPosition = (cast this.getPositionList().get(0) : GeographicMapCellPosition);
                final clear : Bool = this.jouter.buildingChase(allbinaryLayer, cellPosition);
                if (clear) {
                    this.getList().clear();
                    this.positionList.clear();
                    return NullUtil.getInstance().NULL_OBJECT;
                }
                return false;
            }
            return NullUtil.getInstance().NULL_OBJECT;
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            final logUtil : LogUtil = LogUtil.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
            return NullUtil.getInstance().NULL_OBJECT;
        }
    }

    public function getPositionList() : BasicArrayList {
        return this.positionList;
    }

    public function new(jouter : GDWaypointBehavior2) {
        super();
        this.positionList = new BasicArrayListD();
        this.jouter = jouter;
    }

}

