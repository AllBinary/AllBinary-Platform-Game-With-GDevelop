# Generated Code Do Not Modify

package org::allbinary::game::layer::waypoint::GDWaypointBehavior2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::GDWaypointBehavior';

our $TARGET_DISTANCE = "Target Distance";
our $TARGET_LAYER = "Target Layer";
tie our $runningWaypointPathList, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{unitWaypointStrings_pGDWaypointBehavior2} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitWaypointStrings'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitWaypointStrings'))->getInstance();
    $self->{layerDistanceUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::LayerDistanceUtil'} // java::lang::Object::jload('org::allbinary::math::LayerDistanceUtil'))->getInstance();
    $self->{pathFindingThreadPool} = ($java::lang::Object::jloaded{'org::allbinary::thread::PathFindingThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PathFindingThreadPool'))->getInstance();
    $self->{targetWithoutSensors} = 1;
    $self->{sensorRange} = 0;
    $self->{closeRange} = 0;
    $self->{progressTimeDelayHelper} = undef unless exists $self->{progressTimeDelayHelper};
    $self->{nextUnvisitedPathGeographicMapCellPositionP} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{afterNextUnvisitedPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{wanderPathsList} = undef unless exists $self->{wanderPathsList};
    $self->{waypointPathRunnable} = undef unless exists $self->{waypointPathRunnable};
    $self->{waitingOnTargetPath} = 0 unless exists $self->{waitingOnTargetPath};
    $self->{waitingOnWaypointPath} = 0 unless exists $self->{waitingOnWaypointPath};
    $self->{targetWithoutCachedPathLayerInterface} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
    $self->{buildingSteeringVisitor} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::waypoint::BuildingSteeringVisitor'->new() };
}


sub new {
    my ($class, $ownerAdvancedRTSGameLayer, $fakeWaypoint) = @_;
    @{$java::lang::Object::jpre{$class}}{'targetWithoutSensors', 'sensorRange', 'closeRange', 'waitingOnTargetPath', 'waitingOnWaypointPath'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new($ownerAdvancedRTSGameLayer, $fakeWaypoint);
    _init_fields($self);
        # super(...) made $self above
        $self->{progressTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(5000);
        $self->{wanderPathsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{waypointPathRunnable} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::WaypointPathRunnable'} // java::lang::Object::jload('org::allbinary::game::layer::WaypointPathRunnable'))->new();
    return $self;
}


sub initRange {
    my ($self, $weaponRange) = @_;
    return $self->SUPER::initRange(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initRange');
        $self->SUPER::initRange($weaponRange);
        $self->{closeRange} = $weaponRange;
        $self->{sensorRange} = (((($weaponRange * 4) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->initRange($self->{associatedAdvancedRTSGameLayer}, $self->{closeRange}, $self->{sensorRange});
}


sub isRunning {
    my ($self) = @_;
    return $self->SUPER::isRunning(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunning');
        if ($self->{waypointPathRunnable}->isRunning()) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        if (java::lang::Object::jsame($self->{waypointPathsListP}, ($org::allbinary::game::layer::waypoint::GDWaypointBehavior::DEFAULT // java::lang::Object::jstatic('org::allbinary::game::layer::waypoint::GDWaypointBehavior', 'DEFAULT')))
            ) {
            return;
        }
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && $self->getCurrentGeographicMapCellHistory()->getTotalVisited() > $self->getCurrentGeographicMapCellHistory()->getTotalNotVisited()) {
            $self->updatePathOnTargetMove($self->{unitWaypointStrings_pGDWaypointBehavior2}->{VISITED_MOST_OF_THE_PATH});
        }
        if ($self->{waypointPathRunnable}->isRunning()) {
            if (!java::lang::Object::jsame($self->{waypointPathsListP}, $org::allbinary::game::layer::waypoint::GDWaypointBehavior2::runningWaypointPathList)
            ) {
                $self->{waypointPathRunnable}->setRunning(0);
                if ($self->{waitingOnTargetPath}) {
                    $self->setTargetPath();
                } elsif ($self->{waitingOnWaypointPath}) {
                    $self->setWaypointPath($self->{waypointPathRunnable}->getTargetLayer());
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Should not happen");
                }
            } else {
                $self->updatePathOnTargetMove($self->{unitWaypointStrings_pGDWaypointBehavior2}->{RETURNING_AS_WAYPOINT_PATH_LIST});
                return;
            }
        }
        $self->processTargetList();
        if (!($self->{waypointPathRunnable}->isRunning())) {
            $self->processWaypoint();
        } else {
            return;
        }
        if (!($self->{waypointPathRunnable}->isRunning())) {
            $self->processTargeting();
        } else {
            return;
        }
        if (!($self->{waypointPathRunnable}->isRunning())) {
            $self->teleportIfNoProgress();
        } else {
            return;
        }
}


# throws Exception
sub onEnemyMovement {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::onEnemyMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::onEnemyMovement');
        my $anotherTargetDistance = $self->{layerDistanceUtil}->getDistance($self->{associatedAdvancedRTSGameLayer}, $layerInterface);
        if (java::lang::Object::jsame($layerInterface, $self->{currentTargetLayerInterfaceP})
            ) {
            $self->setCurrentTargetDistance($anotherTargetDistance);
        } else {
            $self->processPossibleTarget($layerInterface, $anotherTargetDistance);
        }
}


# throws Exception
sub processPossibleTarget {
    my ($self, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::processPossibleTarget(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processPossibleTarget');
        my $isShorterThanCurrentTargetDistance = $self->getCurrentTargetDistance() > $anotherTargetDistance;
        my $isCurrentTargetDestroyed = !java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && $self->{currentTargetLayerInterfaceP}->isDestroyed();
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processPossibleTarget($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance, $isShorterThanCurrentTargetDistance, $isCurrentTargetDestroyed);
        if ($self->isWaypointListEmptyOrOnlyTargets() && $self->isInSensorRange($layerInterface, $anotherTargetDistance) && ($isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed)) {
            $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processSetTarget($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance);
            $self->setTargetWithDistance($layerInterface, $anotherTargetDistance);
        } elsif ($self->isCloseRange($layerInterface, $anotherTargetDistance) && ($isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed)) {
            $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processPossibleTargetCloser($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance);
            $self->setTargetWithDistance($layerInterface, $anotherTargetDistance);
        }
}


# throws Exception
sub teleportIfNoProgress {
    my ($self) = @_;
    return $self->SUPER::teleportIfNoProgress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::teleportIfNoProgress');
        if ($self->isTrackingWaypoint()) {
            if ($self->{progressTimeDelayHelper}->isTimeTNT() && !java::lang::Object::jsame($self->{nextUnvisitedPathGeographicMapCellPositionP}, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
                $self->{associatedAdvancedRTSGameLayer}->teleportTo($self->{nextUnvisitedPathGeographicMapCellPositionP});
            }
            if ($self->getCompleteTimeDelayHelper()->isTimeTNT()) {
                my $geographicMapCellPosition = $self->{currentGeographicMapCellHistoryP}->getTracked()->get((((($self->{currentGeographicMapCellHistoryP}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
                $self->{associatedAdvancedRTSGameLayer}->teleportTo($geographicMapCellPosition);
            }
        }
}


# throws Exception
sub updatePathOnTargetMove {
    my ($self, $reason) = @_;
    return $self->SUPER::updatePathOnTargetMove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updatePathOnTargetMove');
        my $currentTargetLayerInterface = $self->{currentTargetLayerInterfaceP};
        if (!java::lang::Object::jsame($currentTargetLayerInterface, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            my $geographicMapCellPosition = ($currentTargetLayerInterface)->getCurrentGeographicMapCellPosition();
            if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
                return;
            }
            if (!java::lang::Object::jsame($self->{currentTargetGeographicMapCellPosition}, $geographicMapCellPosition)
            ) {
                $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->targetMovedSoRetarget($self->{associatedAdvancedRTSGameLayer});
                $self->setWaypointPathsList(($org::allbinary::game::layer::waypoint::GDWaypointBehavior::DEFAULT // java::lang::Object::jstatic('org::allbinary::game::layer::waypoint::GDWaypointBehavior', 'DEFAULT')));
                $self->setTarget($currentTargetLayerInterface);
            } else {
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
}


# throws Exception
sub setTarget {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::setTarget(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setTarget');
        my $anotherTargetDistance = $self->{layerDistanceUtil}->getDistance($self->{associatedAdvancedRTSGameLayer}, $layerInterface);
        $self->setTargetWithDistance($layerInterface, $anotherTargetDistance);
}


# throws Exception
sub setTargetWithDistance {
    my ($self, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::setTargetWithDistance(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setTargetWithDistance');
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->setTarget($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance);
        $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{TARGET}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN});
        $self->{associatedAdvancedRTSGameLayer}->setLoad(0);
        $self->setCurrentTargetDistance($anotherTargetDistance);
        $self->setCurrentTargetLayerInterface($layerInterface);
        $self->setTrackingWaypoint(0);
        $self->{targetListP}->clear();
        if (!($self->isCloseRange($layerInterface, $anotherTargetDistance)) && $self->canInsertWaypoint(0, $self->{currentTargetLayerInterfaceP})) {
            my $geographicMapCellPosition = $self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition();
            if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
                return;
            }
            my $pathFindingLayerInterface = ($self->{currentTargetLayerInterfaceP});
            my $waypoint = $pathFindingLayerInterface->getWaypointBehavior()->getWaypoint();
            my $list = $waypoint->getPathsListFromCacheOnly($geographicMapCellPosition);
            $self->setWaypointPathsList($list);
            if (java::lang::Object::jsame(do { my $jc = $self->{waypointPathsListP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance())
            ) {
                $self->{targetWithoutCachedPathLayerInterface} = $self->{currentTargetLayerInterfaceP};
            } elsif ($self->{waypointPathsListP}->size() != 0) {
                $self->setTargetPath();
            }
        }
}


# throws Exception
sub setTargetPath {
    my ($self) = @_;
    return $self->SUPER::setTargetPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setTargetPath');
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            if ($self->{currentTargetLayerInterfaceP}->isDestroyed()) {
                $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->setTargetPath($self->{associatedAdvancedRTSGameLayer});
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{KILL}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{ORANGE});
                $self->clearTarget();
                return;
            }
            if (java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, $self->{waypointPathRunnable}->getTargetLayer())
            ) {
                $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->setTargetPathIgnoreNewPath($self->{associatedAdvancedRTSGameLayer}, $self);
                $self->insertWaypoint(0, $self->{currentTargetLayerInterfaceP});
                $self->setRandomGeographicMapCellHistory($self->{waypointPathsListP});
            }
        }
}


# throws Exception
sub setGeographicMapCellHistoryPath {
    my ($self, $geographicMapCellPositionBasicArrayList) = @_;
    return $self->SUPER::setGeographicMapCellHistoryPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setGeographicMapCellHistoryPath');
        $self->setCurrentPathGeographicMapCellPosition(($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')));
        $self->setNextUnvisitedPathGeographicMapCellPosition(($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')));
        $self->SUPER::setGeographicMapCellHistoryPath($geographicMapCellPositionBasicArrayList);
}


# throws Exception
sub processWaypoint {
    my ($self) = @_;
    return $self->SUPER::processWaypoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processWaypoint');
        my $size = $self->{targetListP}->size();
        if ($size > 0) {
            my $targetLayer = $self->{targetListP}->get(0);
            $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processWaypoint($self->{associatedAdvancedRTSGameLayer}, $self, $targetLayer, $size);
            if ($targetLayer->isDestroyed()) {
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{WAYPOINT_DESTROYED_SHORT}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW});
                $self->removeWaypoint($targetLayer, $self->{unitWaypointStrings_pGDWaypointBehavior2}->{WAYPOINT_DESTROYED});
            } else {
                my $geographicMapCellPosition = $self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition();
                if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
                    return;
                }
                if ($self->isTrackingWaypoint()) {
                    $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processWaypointTracked($self->{associatedAdvancedRTSGameLayer}, $self);
                    if ($self->visitIfAtMidPoint($geographicMapCellPosition)) {
                        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processWaypointTrackedVisit($self->{associatedAdvancedRTSGameLayer}, $geographicMapCellPosition);
                    }
                    if ($self->{currentGeographicMapCellHistoryP}->isAllVisited2() && !java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
                        my $oldWaypointLayer = $self->{currentTargetLayerInterfaceP};
                        $oldWaypointLayer->getWaypointBehavior()->getWaypoint()->visit($self->{associatedAdvancedRTSGameLayer});
                        $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{ALL_VISITED_SHORT}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN});
                        $self->updatePathOnTargetMove($self->{unitWaypointStrings_pGDWaypointBehavior2}->{_ALL_VISITED_SHORT});
                    }
                } elsif (java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             || $self->{waypointOverridesAttacking}) {
                    my $list = $targetLayer->getWaypointBehavior()->getWaypoint()->getPathsListFromCacheOnly($geographicMapCellPosition);
                    $self->setWaypointPathsList($list);
                    if (java::lang::Object::jsame(do { my $jc = $self->{waypointPathsListP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance())
            ) {
                        $self->{waitingOnWaypointPath} = 1;
                        $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{THINKING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN});
                        $self->runWaypointPathTask($targetLayer);
                        return;
                    }
                    $self->setWaypointPath($targetLayer);
                }
            }
        }
}


# throws Exception
sub wander {
    my ($self) = @_;
    return $self->SUPER::wander(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::wander');
        if ($self->{currentGeographicMapCellHistoryP}->isAllVisited2()) {
            $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->wander($self->{associatedAdvancedRTSGameLayer});
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{WANDERING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED});
            $self->{wanderPathsList}->clear();
            $self->{wanderPathsList}->add($self->{associatedAdvancedRTSGameLayer}->getSurroundingGeographicMapCellPositionList());
            $self->setRandomGeographicMapCellHistory($self->{wanderPathsList});
        }
        $self->visitIfAtMidPoint($self->getCurrentPathGeographicMapCellPosition());
        $self->updateCurrentPathGeographicMapCellPosition();
        $self->{associatedAdvancedRTSGameLayer}->trackTo($self->{unitWaypointStrings_pGDWaypointBehavior2}->{NEXT_PATH_NODE});
}


sub visitIfAtMidPoint {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::visitIfAtMidPoint(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::visitIfAtMidPoint');
        my $unitLayer = $self->{associatedAdvancedRTSGameLayer};
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && java::lang::Object::jsame($self->{nextUnvisitedPathGeographicMapCellPositionP}, $geographicMapCellPosition)
            ) {
            my $point = $geographicMapCellPosition->getMidPoint();
            my $afterNextPoint = $self->{afterNextUnvisitedPathGeographicMapCellPosition}->getMidPoint();
            my $beyondMidPoint = 1;
            if ($geographicMapCellPosition->getColumn() == $self->{afterNextUnvisitedPathGeographicMapCellPosition}->getColumn()) {
            } elsif ($point->getX() < $afterNextPoint->getX()) {
                if ((((($unitLayer->getXP() + $unitLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648) < $point->getX()) {
                    $beyondMidPoint = 0;
                }
            } else {
                if ((((($unitLayer->getXP() + $unitLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648) > $point->getX()) {
                    $beyondMidPoint = 0;
                }
            }
            if ($geographicMapCellPosition->getRow() == $self->{afterNextUnvisitedPathGeographicMapCellPosition}->getRow()) {
            } elsif ($point->getY() < $afterNextPoint->getY()) {
                if ((((($unitLayer->getYP() + $unitLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648) < $point->getY()) {
                    $beyondMidPoint = 0;
                }
            } else {
                if ((((($unitLayer->getYP() + $unitLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648) > $point->getY()) {
                    $beyondMidPoint = 0;
                }
            }
            if ($beyondMidPoint) {
                return $self->{currentGeographicMapCellHistoryP}->visit($geographicMapCellPosition);
            }
        }
        return 0;
}


# throws Exception
sub processTargetList {
    my ($self) = @_;
    return $self->SUPER::processTargetList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTargetList');
        for (my $index = (((($self->getPossibleTargetList()->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $layerInterface = $self->getPossibleTargetList()->get($index);
            if ($layerInterface->isDestroyed()) {
                $self->getPossibleTargetList()->remove($layerInterface);
            } else {
                $self->onEnemyMovement($layerInterface);
            }
        }
        if (!java::lang::Object::jsame(do { my $jc = $self->{targetWithoutCachedPathLayerInterface}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $self->{waitingOnTargetPath} = 1;
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{THINKING_ABOUT_TARGET}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN});
            $self->runWaypointPathTask($self->{currentTargetLayerInterfaceP});
            $self->{targetWithoutCachedPathLayerInterface} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
        }
        $self->getPossibleTargetList()->clear();
}


# throws Exception
sub processTargeting {
    my ($self) = @_;
    return $self->SUPER::processTargeting(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTargeting');
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && ($self->isInSensorRange($self->{currentTargetLayerInterfaceP}, $self->getCurrentTargetDistance()) || $self->isTrackingWaypoint() || $self->{targetWithoutSensors})) {
            if ($self->{currentTargetLayerInterfaceP}->isDestroyed()) {
                $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->targetDestroyed($self->{associatedAdvancedRTSGameLayer});
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{KILL}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{ORANGE});
                $self->clearTarget();
                return;
            }
            my $dx = 0;
            my $dy = 0;
            my $associatedAdvancedRTSGameLayer2 = $self->{associatedAdvancedRTSGameLayer};
            if ($self->isTrackingWaypoint()) {
                $self->updateCurrentPathGeographicMapCellPosition();
                my $point = $self->{nextUnvisitedPathGeographicMapCellPositionP}->getMidPoint();
                my $geographicMapCompositeInterface = $associatedAdvancedRTSGameLayer2->{allBinaryGameLayerManagerP};
                my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
                my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
                $dx = (((($associatedAdvancedRTSGameLayer2->getXP() + $associatedAdvancedRTSGameLayer2->getHalfWidth() - $point->getX() + $tiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648);
                $dy = (((($associatedAdvancedRTSGameLayer2->getYP() + $associatedAdvancedRTSGameLayer2->getHalfHeight() - $point->getY() + $tiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processTargeting($self->{associatedAdvancedRTSGameLayer}, $dx, $dy);
            } else {
                $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->processTargetingNonWayPoint($self->{associatedAdvancedRTSGameLayer}, $dx, $dy);
                $dx = ((((($associatedAdvancedRTSGameLayer2->getXP() + $associatedAdvancedRTSGameLayer2->getHalfWidth()) - ($self->{currentTargetLayerInterfaceP}->getXP() + $self->{currentTargetLayerInterfaceP}->getHalfWidth())) & 4294967295) ^ 2147483648) - 2147483648);
                $dy = ((((($associatedAdvancedRTSGameLayer2->getYP() + $associatedAdvancedRTSGameLayer2->getHalfHeight()) - ($self->{currentTargetLayerInterfaceP}->getYP() + $self->{currentTargetLayerInterfaceP}->getHalfHeight())) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $self->{associatedAdvancedRTSGameLayer}->trackToDXY($dx, $dy);
        } else {
            if ($self->{associatedAdvancedRTSGameLayer}->isShowMoreCaptionStates()) {
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{STOP}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW});
            }
            $self->{associatedAdvancedRTSGameLayer}->allStop();
        }
}


# throws Exception
sub updateCurrentPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::updateCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateCurrentPathGeographicMapCellPosition');
        $self->setLastPathGeographicMapCellPosition($self->getCurrentPathGeographicMapCellPosition());
        $self->setCurrentPathGeographicMapCellPosition($self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition());
        $self->setNextUnvisitedPathGeographicMapCellPosition($self->{currentGeographicMapCellHistoryP}->getFirstUnvisited());
        $self->{afterNextUnvisitedPathGeographicMapCellPosition} = $self->{currentGeographicMapCellHistoryP}->getAfterIfNotLast($self->{nextUnvisitedPathGeographicMapCellPositionP});
        if (!java::lang::Object::jsame($self->getCurrentPathGeographicMapCellPosition(), $self->{nextUnvisitedPathGeographicMapCellPositionP})
            ) {
            $self->{progressTimeDelayHelper}->setStartTimeTNT();
        }
}


# throws Exception
sub setWaypointPath {
    my ($self, $waypointLayer) = @_;
    return $self->SUPER::setWaypointPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setWaypointPath');
        if ($self->{waypointPathsListP}->size() != 0) {
            $self->setCurrentTargetLayerInterface($waypointLayer);
            $self->setCurrentTargetDistance(2147483647);
            $self->setRandomGeographicMapCellHistory($self->{waypointPathsListP});
        } else {
            $waypointLayer->getWaypointBehavior()->getWaypoint()->visit($self->{associatedAdvancedRTSGameLayer});
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings_pGDWaypointBehavior2}->{ALREADY_THERE_SHORT}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW});
            $self->updatePathOnTargetMove($self->{unitWaypointStrings_pGDWaypointBehavior2}->{_ALREADY_THERE_SHORT});
        }
}


# throws Exception
sub runWaypointPathTask {
    my ($self, $waypointLayer) = @_;
    return $self->SUPER::runWaypointPathTask(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::runWaypointPathTask');
        $self->setWaypointPathsList($org::allbinary::game::layer::waypoint::GDWaypointBehavior2::runningWaypointPathList);
        if ($self->{waypointPathRunnable}->isRunning()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Should never be running here");
        }
        $self->{waypointPathRunnable}->setRunning(1);
        $self->{waypointPathRunnable}->setUnitLayer($self->{associatedAdvancedRTSGameLayer});
        $self->{waypointPathRunnable}->setTargetLayer($waypointLayer);
        $self->{pathFindingThreadPool}->runTaskWithPriority($self->{waypointPathRunnable});
}


# throws Exception
sub removeWaypoint {
    my ($self, $waypointLayer, $reason) = @_;
    return $self->SUPER::removeWaypoint(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::removeWaypoint');
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->removeWaypoint($self->{associatedAdvancedRTSGameLayer}, $self, $waypointLayer, $reason);
        $self->{targetListP}->remove($waypointLayer);
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->removeWaypointList($self->{associatedAdvancedRTSGameLayer}, $self, $self->{targetListP});
        if (java::lang::Object::jsame($self->{currentTargetLayerInterfaceP}, $waypointLayer)
            ) {
            $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->removeWaypointClear($self->{associatedAdvancedRTSGameLayer});
            $self->clearTarget();
        }
}


# throws Exception
sub clearTarget {
    my ($self) = @_;
    return $self->SUPER::clearTarget(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clearTarget');
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->clearTarget($self->{associatedAdvancedRTSGameLayer});
        $self->setCurrentTargetLayerInterface(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance());
        $self->setTrackingWaypoint(0);
        $self->setCurrentTargetDistance(2147483647);
        ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->fireEvent($self->{associatedAdvancedRTSGameLayer}->getTrackingEvent());
}


sub isWaypointListEmptyOrOnlyTargets {
    my ($self) = @_;
    return $self->SUPER::isWaypointListEmptyOrOnlyTargets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isWaypointListEmptyOrOnlyTargets');
        my $list = $self->{targetListP};
        if ($list->size() == 0) {
            return 1;
        }
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $layerInterface = $list->get($index);
            if ($layerInterface->isWaypointListEmptyOrOnlyTargets()) {
                return 0;
            }
        }
        return 1;
}


sub isCloseRange {
    my ($self, $layerInterface, $targetDistance) = @_;
    return $self->SUPER::isCloseRange(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::isCloseRange');
        return $targetDistance < (((((0 + $self->{closeRange}) + $layerInterface->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub isInSensorRange {
    my ($self, $layerInterface, $targetDistance) = @_;
    return $self->SUPER::isInSensorRange(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::isInSensorRange');
        return $targetDistance < (((((0 + $self->{sensorRange}) + $layerInterface->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getCurrentTargetingStateString {
    my ($self) = @_;
    return $self->SUPER::getCurrentTargetingStateString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentTargetingStateString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $stringBuffer->append($org::allbinary::game::layer::waypoint::GDWaypointBehavior2::TARGET_LAYER);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
            $stringBuffer->append($self->{currentTargetLayerInterfaceP}->getName());
            $stringBuffer->append(" with");
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
            $stringBuffer->append($org::allbinary::game::layer::waypoint::GDWaypointBehavior2::TARGET_DISTANCE);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
            $stringBuffer->appendint($self->getCurrentTargetDistance());
        }
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub addWaypointFromUser {
    my ($self, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromUser(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::addWaypointFromUser');
        if ($advancedRTSGameLayer->isDestroyed()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Trying to add a dead: " . ($advancedRTSGameLayer // 'null'));
        }
        $self->{associatedAdvancedRTSGameLayer}->getWaypoint2LogHelper()->addWaypointFromUser($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer);
        $self->{targetListP}->clear();
        $self->{targetListP}->add($advancedRTSGameLayer);
        $self->clearTarget();
}


# throws Exception
sub addBuildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::addBuildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::addBuildingChase');
        if (!($self->{buildingSteeringVisitor}->getList()->contains($allbinaryLayer))) {
            $self->{buildingSteeringVisitor}->getList()->add($allbinaryLayer);
            $self->{buildingSteeringVisitor}->getPositionList()->add($cellPosition);
        }
        if (!($self->getSteeringVisitorList()->contains($self->{buildingSteeringVisitor}))) {
            $self->getSteeringVisitorList()->add($self->{buildingSteeringVisitor});
        }
}


# throws Exception
sub buildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::buildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::buildingChase');
        return $self->{associatedAdvancedRTSGameLayer}->buildingChase($allbinaryLayer, $cellPosition);
}


sub getNextUnvisitedPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getNextUnvisitedPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNextUnvisitedPathGeographicMapCellPosition');
        return $self->{nextUnvisitedPathGeographicMapCellPositionP};
}


sub setNextUnvisitedPathGeographicMapCellPosition {
    my ($self, $nextUnvisitedPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setNextUnvisitedPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setNextUnvisitedPathGeographicMapCellPosition');
        $self->{associatedAdvancedRTSGameLayer}->getWaypointLogHelper()->setNextUnvisitedPathGeographicMapCellPosition($self->{associatedAdvancedRTSGameLayer}, $self->{nextUnvisitedPathGeographicMapCellPositionP}, $nextUnvisitedPathGeographicMapCellPosition);
        $self->{nextUnvisitedPathGeographicMapCellPositionP} = $nextUnvisitedPathGeographicMapCellPosition;
}
{
    package org::allbinary::game::layer::waypoint::BuildingSteeringVisitor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layer::SteeringVisitor';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{positionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    }

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
        return $self;
    }
    

    sub visit {
        my ($self, $anyType) = @_;
        return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::visit');
            try {
                if ($self->getList()->size() > 0) {
                    my $allbinaryLayer = $self->getList()->get(0);
                    my $cellPosition = $self->getPositionList()->get(0);
                    my $clear = $self->{jouter}->buildingChase($allbinaryLayer, $cellPosition);
                    if ($clear) {
                        $self->getList()->clear();
                        $self->{positionList}->clear();
                        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
                    }
                    return 0;
                }
                return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, $self, "visit", $e);
                return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
                } else { die $jexception; }}
    }
    

    sub getPositionList {
        my ($self) = @_;
        return $self->SUPER::getPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPositionList');
            return $self->{positionList};
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
use org::allbinary::game::layer::SteeringVisitor ();
# lazy: use org::allbinary::game::layer::WaypointPathRunnable ();
# lazy: use org::allbinary::game::layer::WaypointPathRunnableBase ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointStrings ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::LayerDistanceUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::thread::PathFindingThreadPool ();
# lazy: use org::allbinary::thread::ThreadPool ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::waypoint::GDWaypointBehavior ();

1;

