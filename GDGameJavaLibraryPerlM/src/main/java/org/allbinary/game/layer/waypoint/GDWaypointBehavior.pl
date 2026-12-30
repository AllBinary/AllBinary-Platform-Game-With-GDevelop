# Generated Code Do Not Modify

package org::allbinary::game::layer::waypoint::GDWaypointBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::WaypointBehaviorBase','org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface';

tie our $DEFAULT, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::ImmutableBasicArrayList'} // java::lang::Object::jload('org::allbinary::util::ImmutableBasicArrayList'))->new("DefaultAndImmutable", 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{unitWaypointStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitWaypointStrings'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitWaypointStrings'))->getInstance();
    $self->{longWeaponRange} = 0;
    $self->{sensorAction} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::SensorActionFactory'} // java::lang::Object::jload('org::allbinary::game::layer::SensorActionFactory'))->getInstance()->{ATTACK};
    $self->{completeTimeDelayHelper} = undef unless exists $self->{completeTimeDelayHelper};
    $self->{currentGeographicMapCellHistoryP} = undef unless exists $self->{currentGeographicMapCellHistoryP};
    $self->{lastPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{currentPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{FAKE_WAYPOINT_LAYER} = undef unless exists $self->{FAKE_WAYPOINT_LAYER};
    $self->{targetListP} = undef unless exists $self->{targetListP};
    $self->{moving} = 0;
    $self->{movingFromStopped} = 0;
    $self->{waypointPathsListP} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
    $self->{possibleTargetList} = undef unless exists $self->{possibleTargetList};
    $self->{currentTargetDistance} = 2147483647;
    $self->{currentTargetLayerInterfaceP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
    $self->{currentTargetGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{trackingWaypoint} = 0 unless exists $self->{trackingWaypoint};
    $self->{associatedAdvancedRTSGameLayer} = undef unless exists $self->{associatedAdvancedRTSGameLayer};
    $self->{repeatedToLong} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(22000);
}


sub new {
    my ($class, $associatedAdvancedRTSGameLayer, $fakeWaypoint) = @_;
    @{$java::lang::Object::jpre{$class}}{'longWeaponRange', 'moving', 'movingFromStopped', 'currentTargetDistance', 'trackingWaypoint'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{associatedAdvancedRTSGameLayer} = $associatedAdvancedRTSGameLayer;
        $self->{completeTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(30000);
        $self->{targetListP} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{possibleTargetList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->setWaypointPathsList($org::allbinary::game::layer::waypoint::GDWaypointBehavior::DEFAULT);
        $self->{currentGeographicMapCellHistoryP} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellHistory'))->new();
        $self->{FAKE_WAYPOINT_LAYER} = $fakeWaypoint;
    return $self;
}


sub initRange {
    my ($self, $weaponRange) = @_;
    return $self->SUPER::initRange(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initRange');
        $self->{longWeaponRange} = int($weaponRange / 2);
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onWaypointEvent {
    my ($self, $event) = @_;
    return $self->SUPER::onWaypointEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayerEvent'))) && __PACKAGE__->can('SUPER::onWaypointEvent');
        my $advancedRTSGameLayer = $event->getRtsLayer();
        $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->onWaypointEvent($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer);
        if ($self->{associatedAdvancedRTSGameLayer}->isSelected()) {
            $self->addWaypointFromUser($advancedRTSGameLayer);
        } elsif ($advancedRTSGameLayer->shouldAddWaypointFromBuilding()) {
            $self->addWaypointFromBuilding($advancedRTSGameLayer);
        }
}


# throws Exception
sub addWaypointFromUser {
    my ($self, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromUser(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::addWaypointFromUser');
}


# throws Exception
sub addWaypointFromBuilding {
    my ($self, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromBuilding(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::addWaypointFromBuilding');
        if (java::lang::Object::jsame($advancedRTSGameLayer, ($java::lang::Object::jloaded{'org::allbinary::game::input::form::PrimaryWaypointHelper'} // java::lang::Object::jload('org::allbinary::game::input::form::PrimaryWaypointHelper'))->getInstance()->getWaypointLayer())
             || java::lang::Object::jsame($advancedRTSGameLayer->getParentLayer(), $self->{associatedAdvancedRTSGameLayer}->getParentLayer())
            ) {
            if (!($self->{targetListP}->contains($advancedRTSGameLayer))) {
                $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->addWaypointFromBuilding($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer);
                if ($advancedRTSGameLayer->isDestroyed()) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Trying to add a dead: " . ($advancedRTSGameLayer // 'null'));
                }
                $self->{targetListP}->add($advancedRTSGameLayer);
                $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->addWaypointFromBuildingList($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer, $self->{targetListP});
            }
        }
}


sub isWaypointListEmptyOrOnlyTargets {
    my ($self) = @_;
    return $self->SUPER::isWaypointListEmptyOrOnlyTargets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isWaypointListEmptyOrOnlyTargets');
        return 0;
}


# throws Exception
sub insertWaypoint {
    my ($self, $index, $rtsLayer) = @_;
    return $self->SUPER::insertWaypoint(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::insertWaypoint');
        if ($self->canInsertWaypoint($index, $rtsLayer)) {
            $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->insertWaypoint($self->{associatedAdvancedRTSGameLayer}, $index, $rtsLayer, $self->getName());
            if ($rtsLayer->isDestroyed()) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Trying to add a dead: " . ($rtsLayer // 'null'));
            }
            $self->{targetListP}->addAt($index, $rtsLayer);
            $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->insertWaypointList($self->{associatedAdvancedRTSGameLayer}, $index, $rtsLayer, $self->getName(), $self->{targetListP});
            return 1;
        }
        return 0;
}


sub move {
    my ($self) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::move');
        if ($self->isMoving()) {
            $self->setMovingFromStopped(0);
        } else {
            $self->setMovingFromStopped(1);
        }
        $self->setMoving(0);
}


# throws Exception
sub setRandomGeographicMapCellHistory {
    my ($self, $pathsList) = @_;
    return $self->SUPER::setRandomGeographicMapCellHistory(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setRandomGeographicMapCellHistory');
        if (java::lang::Object::jsame($pathsList, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance())
            ) {
            $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->setRandomGeographicMapCellHistory($self->{associatedAdvancedRTSGameLayer});
            return;
        }
        my $size = $pathsList->size();
        $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->setRandomGeographicMapCellHistoryList($self->{associatedAdvancedRTSGameLayer}, $pathsList);
        if ($size > 0) {
            my $geographicMapCellPositionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getRandom($pathsList);
            $self->setGeographicMapCellHistoryPath($geographicMapCellPositionBasicArrayList);
        }
}


# throws Exception
sub setGeographicMapCellHistoryPath {
    my ($self, $geographicMapCellPositionBasicArrayList) = @_;
    return $self->SUPER::setGeographicMapCellHistoryPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setGeographicMapCellHistoryPath');
        $self->{lastPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        if ($self->{associatedAdvancedRTSGameLayer}->isShowMoreCaptionStates()) {
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{PATHING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN});
        }
        $self->{currentGeographicMapCellHistoryP}->init();
        $self->{associatedAdvancedRTSGameLayer}->init($self->{currentGeographicMapCellHistoryP}, $geographicMapCellPositionBasicArrayList);
        $self->setTrackingWaypoint(1);
        $self->getCompleteTimeDelayHelper()->setStartTimeTNT();
}


sub canInsertWaypoint {
    my ($self, $index, $rtsLayer) = @_;
    return $self->SUPER::canInsertWaypoint(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::canInsertWaypoint');
        if ($self->{targetListP}->size() > 4) {
        } elsif ($self->{targetListP}->contains($rtsLayer)) {
        } else {
            return 1;
        }
        return 0;
}


# throws Exception
sub addBuildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::addBuildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::addBuildingChase');
}


# throws Exception
sub moveAwayFromBuilding {
    my ($self, $buildingLayer) = @_;
    return $self->SUPER::moveAwayFromBuilding(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::moveAwayFromBuilding');
        my $geographicMapCellPosition = $self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition();
        if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            return;
        }
        my $list = $buildingLayer->getGeographicMapCellPositionArea()->getOccupyingGeographicMapCellPositionList();
        if ($list->contains($geographicMapCellPosition)) {
            if ($self->insertWaypoint(0, $self->{FAKE_WAYPOINT_LAYER})) {
                $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->moveAwayFromBuilding($self->{associatedAdvancedRTSGameLayer});
                $self->setCurrentTargetLayerInterface($self->{FAKE_WAYPOINT_LAYER});
                my $pathsList = $buildingLayer->getMoveOutOfBuildAreaPath($geographicMapCellPosition);
                $self->{associatedAdvancedRTSGameLayer}->setClosestGeographicMapCellHistory($pathsList);
            }
        }
}


sub needToMove {
    my ($self) = @_;
    return $self->SUPER::needToMove(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::needToMove');
        $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->needToMove($self->{associatedAdvancedRTSGameLayer}, $self);
        if ($self->isTrackingWaypoint() || java::lang::Object::jsame(do { my $jc = $self->{sensorAction}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::SensorActionFactory'} // java::lang::Object::jload('org::allbinary::game::layer::SensorActionFactory'))->getInstance()->{EVADE})
             || (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && $self->getCurrentTargetDistance() >= (((((0 + $self->{longWeaponRange}) + $self->{currentTargetLayerInterfaceP}->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648))) {
            $self->{repeatedToLong}->setStartTimeTNT();
            return 1;
        }
        if ($self->{repeatedToLong}->isTimeTNT()) {
            my $message = "Repeating too long: " . ($self->getMovementLogicAsString() // 'null');
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($message, $self->{associatedAdvancedRTSGameLayer});
        }
        return 0;
}


sub getMovementLogicAsString {
    my ($self) = @_;
    return $self->SUPER::getMovementLogicAsString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMovementLogicAsString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("isTrackingWaypoint: ");
        $stringBuffer->appendboolean($self->isTrackingWaypoint());
        $stringBuffer->append(" sensorAction: ");
        $stringBuffer->append($self->{sensorAction}->{name});
        $stringBuffer->append(" getCurrentTargetLayerInterface: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->{currentTargetLayerInterfaceP}));
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $stringBuffer->append(" Target Range: ");
            $stringBuffer->appendint($self->getCurrentTargetDistance());
            $stringBuffer->append(" >= ");
            $stringBuffer->appendint((((((0 + $self->{longWeaponRange}) + $self->{currentTargetLayerInterfaceP}->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub isMovingFromStopped {
    my ($self) = @_;
    return $self->SUPER::isMovingFromStopped(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMovingFromStopped');
        return $self->{movingFromStopped};
}


sub setMovingFromStopped {
    my ($self, $movingFromStopped) = @_;
    return $self->SUPER::setMovingFromStopped(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMovingFromStopped');
        $self->{movingFromStopped} = $movingFromStopped;
}


sub setWaypointPathsList {
    my ($self, $waypointPathsList) = @_;
    return $self->SUPER::setWaypointPathsList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setWaypointPathsList');
        $self->{waypointPathsListP} = $waypointPathsList;
}


sub getWaypointPathsList {
    my ($self) = @_;
    return $self->SUPER::getWaypointPathsList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypointPathsList');
        return $self->{waypointPathsListP};
}


sub isMoving {
    my ($self) = @_;
    return $self->SUPER::isMoving(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMoving');
        return $self->{moving};
}


sub setMoving {
    my ($self, $moving) = @_;
    return $self->SUPER::setMoving(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMoving');
        $self->{moving} = $moving;
}


sub isTrackingWaypoint {
    my ($self) = @_;
    return $self->SUPER::isTrackingWaypoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isTrackingWaypoint');
        return $self->{trackingWaypoint};
}


sub getPossibleTargetList {
    my ($self) = @_;
    return $self->SUPER::getPossibleTargetList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPossibleTargetList');
        return $self->{possibleTargetList};
}


sub setLastPathGeographicMapCellPosition {
    my ($self, $lastPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setLastPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setLastPathGeographicMapCellPosition');
        $self->{lastPathGeographicMapCellPosition} = $lastPathGeographicMapCellPosition;
}


sub getLastPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getLastPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastPathGeographicMapCellPosition');
        return $self->{lastPathGeographicMapCellPosition};
}


sub setCurrentPathGeographicMapCellPosition {
    my ($self, $currentPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setCurrentPathGeographicMapCellPosition');
        $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->setCurrentPathGeographicMapCellPosition($self->{associatedAdvancedRTSGameLayer}, $self->{currentPathGeographicMapCellPosition}, $currentPathGeographicMapCellPosition);
        $self->{currentPathGeographicMapCellPosition} = $currentPathGeographicMapCellPosition;
}


sub getCurrentPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentPathGeographicMapCellPosition');
        return $self->{currentPathGeographicMapCellPosition};
}


sub setSensorAction {
    my ($self, $sensorAction) = @_;
    return $self->SUPER::setSensorAction(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::SensorAction'))) && __PACKAGE__->can('SUPER::setSensorAction');
        $self->{sensorAction} = $sensorAction;
}


sub getSensorAction {
    my ($self) = @_;
    return $self->SUPER::getSensorAction(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSensorAction');
        return $self->{sensorAction};
}


sub getTargetList {
    my ($self) = @_;
    return $self->SUPER::getTargetList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTargetList');
        return $self->{targetListP};
}


# throws Exception
sub setCurrentTargetLayerInterface {
    my ($self, $currentTargetLayerInterface) = @_;
    return $self->SUPER::setCurrentTargetLayerInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::setCurrentTargetLayerInterface');
        $self->{currentTargetLayerInterfaceP} = $currentTargetLayerInterface;
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $self->{currentTargetGeographicMapCellPosition} = ($self->{currentTargetLayerInterfaceP})->getCurrentGeographicMapCellPosition();
        } else {
            $self->{currentTargetGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        }
}


sub getCurrentTargetLayerInterface {
    my ($self) = @_;
    return $self->SUPER::getCurrentTargetLayerInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentTargetLayerInterface');
        return $self->{currentTargetLayerInterfaceP};
}


sub setCurrentTargetDistance {
    my ($self, $currentTargetDistance) = @_;
    return $self->SUPER::setCurrentTargetDistance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCurrentTargetDistance');
        $self->{currentTargetDistance} = $currentTargetDistance;
}


sub getCurrentTargetDistance {
    my ($self) = @_;
    return $self->SUPER::getCurrentTargetDistance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentTargetDistance');
        return $self->{currentTargetDistance};
}


sub getCompleteTimeDelayHelper {
    my ($self) = @_;
    return $self->SUPER::getCompleteTimeDelayHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCompleteTimeDelayHelper');
        return $self->{completeTimeDelayHelper};
}


sub getCurrentGeographicMapCellHistory {
    my ($self) = @_;
    return $self->SUPER::getCurrentGeographicMapCellHistory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentGeographicMapCellHistory');
        return $self->{currentGeographicMapCellHistoryP};
}


sub setTrackingWaypoint {
    my ($self, $trackingWaypoint) = @_;
    return $self->SUPER::setTrackingWaypoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTrackingWaypoint');
        $self->{trackingWaypoint} = $trackingWaypoint;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::form::PrimaryWaypointHelper ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayerEvent ();
# lazy: use org::allbinary::game::layer::SensorAction ();
# lazy: use org::allbinary::game::layer::SensorActionFactory ();
use org::allbinary::game::layer::WaypointBehaviorBase ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointStrings ();
use org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::util::ImmutableBasicArrayList ();

1;

