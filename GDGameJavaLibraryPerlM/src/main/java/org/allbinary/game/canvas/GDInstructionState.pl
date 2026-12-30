# Generated Code Do Not Modify

# Mutable state shared by the instruction nodes of one scene. 
package org::allbinary::game::canvas::GDInstructionState;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Time::HiRes ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

our $RETURN_TWEEN = "__CancellableDraggable";
tie our $orientationSource, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::OrientationSource'->new() };
tie our $NO_PHYSICS_POINTER, 'java::lang::LazyStatic', sub { (-2147483648) };

sub _init_fields {
    my ($self) = @_;
    $self->{dialogue} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDDialogueTree'} // java::lang::Object::jload('org::allbinary::game::canvas::GDDialogueTree'))->new();
    $self->{layerManager} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance();
    $self->{variables} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionVariables'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionVariables'))->new();
    $self->{quests} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDQuestUI'} // java::lang::Object::jload('org::allbinary::game::canvas::GDQuestUI'))->new();
    $self->{layerTimeScale} = 'java::util::HashMap'->new();
    $self->{cameraZooms} = 'java::util::HashMap'->new();
    $self->{dungeonLayers} = 'java::util::HashSet'->new();
    $self->{cameraAngles} = 'java::util::HashMap'->new();
    $self->{cameraX} = 'java::util::HashMap'->new();
    $self->{cameraY} = 'java::util::HashMap'->new();
    $self->{originalColors} = 'java::util::WeakHashMap'->new();
    $self->{effects} = 'java::util::WeakHashMap'->new();
    $self->{storage} = 'java::util::HashMap'->new();
    $self->{down} = 'java::util::HashSet'->new();
    $self->{pressed} = 'java::util::HashSet'->new();
    $self->{released} = 'java::util::HashSet'->new();
    $self->{releasedControllers} = 'java::util::HashSet'->new();
    $self->{voiceRecognition} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDVoiceRecognition'} // java::lang::Object::jload('org::allbinary::game::canvas::GDVoiceRecognition'))->new();
    $self->{controllerPresses} = 'java::util::HashMap'->new();
    $self->{controllerReleases} = 'java::util::HashMap'->new();
    $self->{heldButtons} = 'java::util::HashMap'->new();
    $self->{controllerDown} = 'java::util::HashMap'->new();
    $self->{sceneStarted} = 0 unless exists $self->{sceneStarted};
    $self->{fades} = 'java::util::ArrayList'->new();
    $self->{responses} = 'java::util::concurrent::ConcurrentLinkedQueue'->new();
    $self->{heldEvents} = 'java::util::HashSet'->new();
    $self->{opened} = 0 unless exists $self->{opened};
    $self->{resumed} = 0 unless exists $self->{resumed};
    $self->{touchStarted} = 0 unless exists $self->{touchStarted};
    $self->{attracted} = 'java::util::WeakHashMap'->new();
    $self->{curves} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDCurvePath'} // java::lang::Object::jload('org::allbinary::game::canvas::GDCurvePath'))->new();
    $self->{swipe} = 'org::allbinary::game::canvas::Swipe'->new();
    $self->{objectSwipe} = 'org::allbinary::game::canvas::Swipe'->new();
    $self->{touchStarts} = 'java::util::ArrayList'->new();
    $self->{touchEnds} = 'java::util::HashSet'->new();
    $self->{layerListMap} = 'java::util::HashMap'->new();
    $self->{touchPoints} = 'java::util::HashMap'->new();
    $self->{structureStrings} = 'java::util::HashMap'->new();
    $self->{clickedObject} = "";
    $self->{pressedPoints} = 'java::util::HashMap'->new();
    $self->{clickStarts} = 'java::util::ArrayList'->new();
    $self->{clickEnds} = 'java::util::ArrayList'->new();
    $self->{layersVisible} = 'java::util::HashMap'->new();
    $self->{disabledBehaviors} = 'java::util::WeakHashMap'->new();
    $self->{bombCandidates} = 'java::util::ArrayList'->new();
    $self->{stacks} = 'java::util::WeakHashMap'->new();
    $self->{flipNames} = 'java::util::WeakHashMap'->new();
    $self->{spritePoints} = 'java::util::HashMap'->new();
    $self->{reflections} = 'java::util::WeakHashMap'->new();
    $self->{pressedButton} = 1;
    $self->{pressNumber} = 0 unless exists $self->{pressNumber};
    $self->{randomIndex} = 0 unless exists $self->{randomIndex};
    $self->{selectorStart} = -1;
    $self->{switches} = 'java::util::WeakHashMap'->new();
    $self->{previousSwitches} = 'java::util::WeakHashMap'->new();
    $self->{selectedTool} = "None";
    $self->{shadows} = 'java::util::HashMap'->new();
    $self->{panelControls} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPanelControls'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPanelControls'))->new();
    $self->{eventForces} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDEventForces'} // java::lang::Object::jload('org::allbinary::game::canvas::GDEventForces'))->new();
    $self->{joystickPads} = 'java::util::HashMap'->new();
    $self->{stickAngles} = 'java::util::HashMap'->new();
    $self->{touchSticks} = 'java::util::HashMap'->new();
    $self->{idlePoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::GPoint'} // java::lang::Object::jload('org::allbinary::graphics::GPoint'))->new(0, 0, 0);
    $self->{dialogs} = do { java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Values'} // java::lang::Object::jload('org::allbinary::game::canvas::Values'))->new() };
    $self->{titleClicks} = 'java::util::HashMap'->new();
    $self->{orbits} = 'java::util::WeakHashMap'->new();
    $self->{sceneFractions} = 'java::util::HashMap'->new();
    $self->{eventNumbers} = 'java::util::HashMap'->new();
    $self->{groupCamera} = 0 unless exists $self->{groupCamera};
    $self->{drags} = 'java::util::HashMap'->new();
    $self->{dropped} = 'java::util::HashSet'->new();
    $self->{dragOrigins} = 'java::util::WeakHashMap'->new();
    $self->{dragReturns} = 'java::util::HashMap'->new();
    $self->{cancelledDrags} = 'java::util::HashSet'->new();
    $self->{spawners} = 'java::util::WeakHashMap'->new();
    $self->{linkMotion} = 'java::util::WeakHashMap'->new();
    $self->{sliderValues} = 'java::util::WeakHashMap'->new();
    $self->{sliderMaximum} = 'java::util::WeakHashMap'->new();
    $self->{viewControls} = 'java::util::ArrayList'->new();
    $self->{controlPointers} = 'java::util::HashMap'->new();
    $self->{sampledX} = 0 unless exists $self->{sampledX};
    $self->{sampledY} = 0 unless exists $self->{sampledY};
    $self->{sampledColor} = 0 unless exists $self->{sampledColor};
    $self->{sampled} = 0 unless exists $self->{sampled};
    $self->{strokeLayers} = 'java::util::ArrayList'->new();
    $self->{strokeBackground} = 0 unless exists $self->{strokeBackground};
    $self->{displayImageUnavailable} = 0 unless exists $self->{displayImageUnavailable};
    $self->{noise} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDNoise2D'} // java::lang::Object::jload('org::allbinary::game::canvas::GDNoise2D'))->new();
    $self->{fieldPaths} = 'java::util::WeakHashMap'->new();
    $self->{noiseFrequencies} = 'java::util::HashMap'->new();
    $self->{noiseOctaves} = 'java::util::HashMap'->new();
    $self->{noisePersistence} = 'java::util::HashMap'->new();
    $self->{noiseLacunarity} = 'java::util::HashMap'->new();
    $self->{rayX} = 0.0 unless exists $self->{rayX};
    $self->{rayY} = 0.0 unless exists $self->{rayY};
    $self->{rayZ} = 0.0 unless exists $self->{rayZ};
    $self->{rayDX} = 0.0 unless exists $self->{rayDX};
    $self->{rayDY} = 0.0 unless exists $self->{rayDY};
    $self->{rayDZ} = 0.0 unless exists $self->{rayDZ};
    $self->{intersectionX} = 0.0 unless exists $self->{intersectionX};
    $self->{intersectionY} = 0.0 unless exists $self->{intersectionY};
    $self->{hasViewRay} = 0 unless exists $self->{hasViewRay};
    $self->{cameraPitch} = 0.0 unless exists $self->{cameraPitch};
    $self->{cameraYaw} = 0.0 unless exists $self->{cameraYaw};
    $self->{relativePointer} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDRelativePointer'} // java::lang::Object::jload('org::allbinary::game::canvas::GDRelativePointer'))->new();
    $self->{timeScale} = 1.0;
    $self->{dialogueDelta} = 0.0 unless exists $self->{dialogueDelta};
    $self->{orientationListening} = 0 unless exists $self->{orientationListening};
    $self->{orientationAvailable} = 0 unless exists $self->{orientationAvailable};
    $self->{orientationFromDevice} = 0 unless exists $self->{orientationFromDevice};
    $self->{alpha} = 0.0 unless exists $self->{alpha};
    $self->{beta} = 0.0 unless exists $self->{beta};
    $self->{gamma} = 0.0 unless exists $self->{gamma};
    $self->{saves} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSceneSave'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSceneSave'))->new();
    $self->{flock} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDFlock'} // java::lang::Object::jload('org::allbinary::game::canvas::GDFlock'))->new();
    $self->{vibration} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDDeviceVibration'} // java::lang::Object::jload('org::allbinary::game::canvas::GDDeviceVibration'))->new();
    $self->{sceneMillis} = 0 unless exists $self->{sceneMillis};
    $self->{objectTimers} = 'java::util::WeakHashMap'->new();
    $self->{tweens} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPositionTweens'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPositionTweens'))->new();
    $self->{cursorSampleFrame} = -1;
    $self->{lastCursorMotion} = 0 unless exists $self->{lastCursorMotion};
    $self->{cursorX} = 0 unless exists $self->{cursorX};
    $self->{cursorY} = 0 unless exists $self->{cursorY};
    $self->{movedCursor} = 0 unless exists $self->{movedCursor};
    $self->{deferred} = 'java::util::ArrayList'->new();
    $self->{timerStarts} = 'java::util::HashMap'->new();
    $self->{pausedTimers} = 'java::util::HashMap'->new();
    $self->{sceneRemainder} = 0.0 unless exists $self->{sceneRemainder};
    $self->{layerRemainders} = 'java::util::HashMap'->new();
    $self->{layerDeltas} = 'java::util::HashMap'->new();
    $self->{frameTimes} = 'java::util::ArrayDeque'->new();
    $self->{framesPerSecond} = 0.0 unless exists $self->{framesPerSecond};
    $self->{frameIndex} = 0 unless exists $self->{frameIndex};
    $self->{generation} = 0 unless exists $self->{generation};
    $self->{lights} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDLightMap'} // java::lang::Object::jload('org::allbinary::game::layer::GDLightMap'))->new();
    $self->{topDown} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDTopDownMotion'} // java::lang::Object::jload('org::allbinary::game::canvas::GDTopDownMotion'))->new();
    $self->{roomCamera} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDRoomCamera'} // java::lang::Object::jload('org::allbinary::game::canvas::GDRoomCamera'))->new();
    $self->{unitSelection} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDRtsSelection'} // java::lang::Object::jload('org::allbinary::game::canvas::GDRtsSelection'))->new();
    $self->{sliderNumbers} = 'java::util::HashMap'->new();
    $self->{paths} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPathMotion'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPathMotion'))->new();
    $self->{navigation} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPathMotion'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPathMotion'))->new();
    $self->{flashes} = 'java::util::WeakHashMap'->new();
    $self->{platforms} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformMotion'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformMotion'))->new();
    $self->{hedgehog} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDHedgehogMotion'} // java::lang::Object::jload('org::allbinary::game::canvas::GDHedgehogMotion'))->new();
    $self->{worlds} = 'java::util::ArrayList'->new(1);
    $self->{jointConnectors} = 'java::util::WeakHashMap'->new();
    $self->{externalX} = 0 unless exists $self->{externalX};
    $self->{externalY} = 0 unless exists $self->{externalY};
    $self->{worldImages} = 'java::util::HashMap'->new();
    $self->{followedViews} = 'java::util::HashMap'->new();
    $self->{followLimits} = 'java::util::HashMap'->new();
    $self->{lastPressedCode} = 0 unless exists $self->{lastPressedCode};
    $self->{keySeen} = 0 unless exists $self->{keySeen};
    $self->{polledLetters} = 0 unless exists $self->{polledLetters};
    $self->{controllerNames} = 'java::util::HashMap'->new();
    $self->{controllerButtons} = 'java::util::HashMap'->new();
    $self->{lastButtonIds} = 'java::util::HashMap'->new();
    $self->{stickPositions} = 'java::util::HashMap'->new();
    $self->{pollsSpace} = 0 unless exists $self->{pollsSpace};
    $self->{pollsControl} = 0 unless exists $self->{pollsControl};
    $self->{releasedGroups} = 'java::util::HashMap'->new();
    $self->{linkedPresses} = 'java::util::ArrayDeque'->new();
    $self->{nearestByNode} = 'java::util::HashMap'->new();
    $self->{instanceRandom} = 'java::util::Random'->new();
    $self->{instancePicks} = 'java::util::HashMap'->new();
    $self->{oscillations} = 'java::util::WeakHashMap'->new();
    $self->{attachments} = 'java::util::WeakHashMap'->new();
    $self->{depthOffsets} = 'java::util::HashMap'->new();
    $self->{creationDepths} = 'java::util::HashMap'->new();
    $self->{initialDepthPending} = 0 unless exists $self->{initialDepthPending};
    $self->{initialDepthChecked} = 0 unless exists $self->{initialDepthChecked};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub cameraZoom {
    my ($self, $layer) = @_;
        return $self->{cameraZooms}->getOrDefault($layer, 1.0);
}


sub setCameraZoom {
    my ($self, $layer, $zoom) = @_;
        if ($zoom > 0.0 && 'Double'->isFinite($zoom)) {
            $self->{cameraZooms}->put($layer, $zoom);
            if ($self->{dungeonLayers}->contains($layer)) {
                $self->projectView($layer, $self->cameraLeft($layer), $self->cameraTop($layer));
            }
        }
}


sub copyCameraAngle {
    my ($self, $source, $destination) = @_;
        $self->{cameraAngles}->put($destination, $self->{cameraAngles}->getOrDefault($source, 0.0));
}


sub cameraLeft {
    my ($self, $layer) = @_;
        return (((($self->{cameraX}->getOrDefault($layer, 0)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub cameraTop {
    my ($self, $layer) = @_;
        return (((($self->{cameraY}->getOrDefault($layer, 0)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub installVoiceRecognition {
    my ($self, $service) = @_;
        $self->{voiceRecognition} = $service;
}


sub firstMatch {
    my ($self, $event, $active) = @_;
        if ($active) {
            return $self->{heldEvents}->add($event);
        }
        $self->{heldEvents}->remove($event);
        return 0;
}


sub booleanArgument {
    my ($self, $values, $numbers, $index) = @_;
        if (defined($values) && $index < scalar(@{$values}) && defined($values->[$index])) {
            my $value = java::lang::Object::jstring($values->[$index]);
            return (lc($value) eq 'true' ? 1 : 0) || ("1" eq ($value // "\x{110000}")) || (lc("yes") eq lc($value));
        }
        return defined($numbers) && $index < scalar(@{$numbers}) && $numbers->[$index] != 0;
}


sub swipePoint {
    my ($self, $expression) = @_;
        return java::lang::Object::jd2i($self->{objectSwipe}->measure($expression));
}


sub layerVisible {
    my ($self, $name) = @_;
        return $self->{layersVisible}->getOrDefault($name, 1);
}


sub setLayerVisible {
    my ($self, $name, $visible) = @_;
        $self->{layersVisible}->put($name, $visible);
}


sub initiallyHidden {
    my ($self, $name) = @_;
        $self->{layersVisible}->putIfAbsent($name, 0);
}


sub inside_j2 {
    my ($self, $layer, $point) = @_;
        return $self->inside($layer, $self->groupCoordinate($layer, $point->getX(), 1), $self->groupCoordinate($layer, $point->getY(), 0));
}


sub inside_j3 {
    my ($self, $layer, $x, $y) = @_;
        if (!($self->layerVisible($layer->{gdObject}->{gdLayerName}))) {
            return 0;
        }
        if ($layer->hasPathOrigin()) {
            return $layer->pathContains($x, $y);
        }
        return ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance()->isInside($layer->getXP(), $layer->hitTop(), $layer->getX2(), $layer->hitBottom(), $layer->sliderCoordinate($x, $y, 1), $layer->sliderCoordinate($x, $y, 0));
}

sub inside {
    my ($invocant, @arguments) = @_;
    return inside_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return inside_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method inside takes " . scalar(@arguments) . " arguments";
}


sub enableBehavior {
    my ($self, $layer, $behavior, $enabled) = @_;
        if ($enabled) {
            if ($self->{disabledBehaviors}->containsKey($layer)) {
                $self->{disabledBehaviors}->get($layer)->remove($behavior);
            }
        } else {
            if (!($self->{disabledBehaviors}->containsKey($layer))) {
                $self->{disabledBehaviors}->put($layer, 'java::util::HashSet'->new());
            }
            $self->{disabledBehaviors}->get($layer)->add($behavior);
        }
}


# throws Exception
sub initializeBombPlayer {
    my ($self, $layer, $behavior, $id, $capacity, $range, $bombKey) = @_;
        my $prefix = "__behavior." . ($behavior // 'null') . ".";
        $self->{variables}->set($layer->{gdObject}, ($prefix // 'null') . "Id", $id);
        $self->{variables}->set($layer->{gdObject}, ($prefix // 'null') . "InitialBombCapacity", $capacity);
        $self->{variables}->set($layer->{gdObject}, ($prefix // 'null') . "InitialBombRange", $range);
        $self->{variables}->set($layer->{gdObject}, ($prefix // 'null') . "BombCapacity", $capacity);
        $self->{variables}->set($layer->{gdObject}, ($prefix // 'null') . "BombRange", $range);
        $self->{variables}->set($layer->{gdObject}, ($prefix // 'null') . "IsDead", 0);
        if (!((length($bombKey) == 0))) {
            $self->{variables}->set($layer->{gdObject}, "Keys.Bomb", $bombKey);
        }
}


sub enabled {
    my ($self, $layer, $behavior) = @_;
        return !($self->{disabledBehaviors}->containsKey($layer)) || !($self->{disabledBehaviors}->get($layer)->contains($behavior));
}


# throws Exception
sub stack {
    my ($self, $owner) = @_;
        if (!($self->{stacks}->containsKey($owner))) {
            $self->{stacks}->put($owner, 'java::util::ArrayList'->new());
        }
        my $stack = $self->{stacks}->get($owner);
        for (my $i = (((($stack->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            if ($stack->get($i)->isDestroyed()) {
                $stack->remove($i);
            }
        }
        return $stack;
}


sub configureFlip {
    my ($self, $layer, $front, $back) = @_;
        if (!($self->{flipNames}->containsKey($layer))) {
            $self->{flipNames}->put($layer, [$front, $back]);
        }
}


sub flipped {
    my ($self, $layer) = @_;
        return $self->{flipNames}->containsKey($layer) && java::lang::Object::jequals($self->{flipNames}->get($layer)->[1], $layer->{gdObject}->getAnimationFromIndex($layer->{gdObject}->{animation}));
}


# throws Exception
sub flip {
    my ($self, $layer, $back) = @_;
        if ($self->{flipNames}->containsKey($layer)) {
            my $name = $self->{flipNames}->get($layer)->[($back ? 1 : 0)];
            if ($layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimation($name))) {
                $layer->resetAnimation();
            }
        }
}


sub needsSpritePoints {
    my ($self) = @_;
        return $self->{spritePoints}->isEmpty();
}


sub registerPoint_j5 {
    my ($self, $name, $animation, $point, $x, $y) = @_;
        $self->registerPoint($name, $animation, $point, $x, $y, 0, 0);
}


sub registerPoint_j7 {
    my ($self, $name, $animation, $point, $x, $y, $originX, $originY) = @_;
        $self->{spritePoints}->put(($name // 'null') . "/" . $animation . "/" . ($point // 'null'), [$x, $y, $originX, $originY]);
}

sub registerPoint {
    my ($invocant, @arguments) = @_;
    return registerPoint_j5($invocant, @arguments) if scalar(@arguments) == 5;
    return registerPoint_j7($invocant, @arguments) if scalar(@arguments) == 7;
    die "No method registerPoint takes " . scalar(@arguments) . " arguments";
}


sub hasOffsetOrigin {
    my ($self, $anyType, $point) = @_;
        my $xy = $self->{spritePoints}->get(($anyType->{name} // 'null') . "/" . $anyType->{animation} . "/" . ($point // 'null'));
        return defined($xy) && ($xy->[2] != 0 || $xy->[3] != 0);
}


sub spriteWorldPoint {
    my ($self, $anyType, $point, $horizontal) = @_;
        my $xy = $self->{spritePoints}->get(($anyType->{name} // 'null') . "/" . $anyType->{animation} . "/" . ($point // 'null'));
        my $base = ($horizontal ? $anyType->X() : $anyType->Y());
        if (!defined($xy)) {
            return $base;
        }
        my $x = ((((($xy->[0] - $xy->[2]) & 4294967295) ^ 2147483648) - 2147483648)) * $anyType->{scaleX};
        my $y = ((((($xy->[1] - $xy->[3]) & 4294967295) ^ 2147483648) - 2147483648)) * $anyType->{scaleY};
        my $angle = (($anyType->Angle()) * 3.14159265358979 / 180);
        my $offset = ($horizontal ? $x * cos($angle) - $y * sin($angle) : $x * sin($angle) + $y * cos($angle));
        return (((($base + int(java::lang::Object::jround_long($offset))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub pointOffset {
    my ($self, $layer, $point, $axis, $fallback) = @_;
        if ($self->{spritePoints}->isEmpty()) {
            return $fallback;
        }
        my $key = ($layer->{gdObject}->{name} // 'null') . "/" . $layer->{gdObject}->{animation} . "/" . ($point // 'null');
        return ((((($self->{spritePoints}->containsKey($key) ? $self->{spritePoints}->get($key)->[$axis] : $fallback)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub pointerDown_j1 {
    my ($self, $name) = @_;
        my $code = ((lc("Right") eq lc($name)) ? 3 : ((lc("Middle") eq lc($name)) ? 2 : 1));
        return $self->pointerDown() && $self->{pressedButton} == $code;
}


sub pressNumber {
    my ($self) = @_;
        return $self->{pressNumber};
}


sub touchBeganOnSide {
    my ($self, $left, $width) = @_;
        for my $id (@{java::lang::Object::jforeach($self->{touchStarts})}) {
            if ($self->{pressedPoints}->containsKey($id) && ($self->{pressedPoints}->get($id)->getX() < int($width / 2)) == $left) {
                return 1;
            }
        }
        return 0;
}


sub pointerDown_j0 {
    my ($self) = @_;
        return !($self->{pressedPoints}->isEmpty());
}

sub pointerDown {
    my ($invocant, @arguments) = @_;
    return pointerDown_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return pointerDown_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method pointerDown takes " . scalar(@arguments) . " arguments";
}


sub randomIndex {
    my ($self) = @_;
        return $self->{randomIndex};
}


# throws Exception
sub chooseRandom {
    my ($self, $layers, $visibility) = @_;
        my $count = 0;
        $self->{randomIndex} = 0;
        for (my $index = 0; $index < $layers->size(); $index++) {
            my $layer = $layers->get($index);
            if ($layer->isDestroyed() || ($visibility != 0 && ($visibility > 0) != $layer->isVisible())) {
                next;
            }
            (++$count > 2147483647 && ($count = -2147483648));
            if (rand() * $count < 1.0) {
                $self->{randomIndex} = $index;
            }
        }
        return $count > 0;
}


sub pressedCenter {
    my ($self, $objects, $horizontal, $fallback) = @_;
        for (my $index = 0; $index < $objects->size(); $index++) {
            my $layer = $objects->get($index);
            if ($self->pressing($layer)) {
                return ($horizontal ? $layer->{gdObject}->CenterX() : $layer->{gdObject}->CenterY());
            }
        }
        return $fallback;
}


sub startingSelectors {
    my ($self) = @_;
        return $self->{selectorStart} >= 0 && $self->{selectorStart} == $self->{frameIndex};
}


sub updateSelector {
    my ($self, $layer) = @_;
        if ($self->{selectorStart} < 0) {
            $self->{selectorStart} = $self->{frameIndex};
        }
        $layer->{selector}->{chosen} = 0;
        for (my $index = 0; $index < $self->{clickEnds}->size(); $index++) {
            my $point = $self->{clickEnds}->get($index);
            if ($self->inside($layer, $self->{clickStarts}->get($index)) && $self->inside($layer, $point)) {
                $layer->{selector}->click((((($point->getX() - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
}


sub pressingAny {
    my ($self, $objects) = @_;
        for (my $i = 0; $i < $objects->size(); $i++) {
            if ($self->pressing($objects->get($i))) {
                return 1;
            }
        }
        return 0;
}


sub hasPointerInput {
    my ($self) = @_;
        return !($self->{pressedPoints}->isEmpty()) || !($self->{clickEnds}->isEmpty());
}


# throws Exception
sub updateSwitch {
    my ($self, $layer, $initial) = @_;
        my $value = $self->{switches}->getOrDefault($layer, $initial);
        $self->{previousSwitches}->put($layer, $value);
        if (!($self->{switches}->containsKey($layer))) {
            $self->setSwitch($layer, $value);
        }
        if ($self->clicked($layer)) {
            $self->setSwitch($layer, !($value));
        }
}


# throws Exception
sub setSwitch {
    my ($self, $layer, $checked) = @_;
        $self->{switches}->put($layer, $checked);
        if ($layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimationFromIndex(($checked ? 1 : 0)))) {
            $layer->resetAnimation();
        }
}


sub checked {
    my ($self, $layer) = @_;
        return $self->{switches}->getOrDefault($layer, 0);
}


sub justSwitched {
    my ($self, $layer, $value) = @_;
        return $self->checked($layer) == $value && $self->{previousSwitches}->getOrDefault($layer, 0) != $value;
}


sub registerTouchStick {
    my ($self, $player, $identifier, $layers) = @_;
        $self->{touchSticks}->put($player . ":" . ($identifier // 'null'), $layers);
}


sub touchStick {
    my ($self, $player, $identifier, $angle) = @_;
        my $layers = $self->{touchSticks}->get($player . ":" . ($identifier // 'null'));
        if (!defined($layers) || $layers->size() == 0) {
            return 0.0;
        }
        for (my $index = 0; $index < $layers->size(); $index++) {
            my $layer = $layers->get($index);
            if (!java::lang::Object::jsame($self->stickPosition($layer), $self->{idlePoint})
            ) {
                return $self->joystick($layer, $angle);
            }
        }
        return ($angle ? $self->joystick($layers->get(0), 1) : 0);
}


sub stickPosition {
    my ($self, $layer) = @_;
        for my $id (@{java::lang::Object::jforeach($self->{pressedPoints}->keySet())}) {
            if ($self->inside($layer, $self->{pressedPoints}->get($id)) && $self->{touchPoints}->containsKey($id)) {
                return $self->{touchPoints}->get($id);
            }
        }
        return $self->{idlePoint};
}


sub joystick {
    my ($self, $layer, $angle) = @_;
        my $point = $self->stickPosition($layer);
        if (java::lang::Object::jsame($point, $self->{idlePoint})
            ) {
            return ($angle ? $self->{stickAngles}->getOrDefault($layer, 0.0) : 0);
        }
        my $x = (((($point->getX() - $layer->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($point->getY() - $layer->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
        my $radius = java::lang::Object::jfmax(1, List::Util::min($layer->{gdObject}->{width}, $layer->{gdObject}->{height}) * 0.5);
        if ($x != 0.0 || $y != 0.0) {
            $self->{stickAngles}->put($layer, ((atan2($y, $x)) * 180 / 3.14159265358979));
        }
        return ($angle ? $self->{stickAngles}->getOrDefault($layer, 0.0) : java::lang::Object::jfmin(1, do { my $jl = 'Math'->hypot($x, $y); my $jr = $radius; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
}


# throws Exception
sub activateJoystick {
    my ($self, $layer, $pad) = @_;
        if (!($self->{joystickPads}->containsKey($layer))) {
            $self->{joystickPads}->put($layer, $pad->create($self, $layer->getXP(), $layer->getYP(), $layer->{gdObject}->{gdLayerName}));
        }
        my $handle = $self->{joystickPads}->get($layer);
        my $radians = (($self->joystick($layer, 1)) * 3.14159265358979 / 180);
        my $distance = $self->joystick($layer, 0) * List::Util::min($layer->{gdObject}->{width}, $layer->{gdObject}->{height}) * 0.5;
        my $x = (((($layer->{gdObject}->CenterX() - int($handle->{gdObject}->{width} / 2) + int(java::lang::Object::jround_long($distance * cos($radians)))) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($layer->{gdObject}->CenterY() - int($handle->{gdObject}->{height} / 2) + int(java::lang::Object::jround_long($distance * sin($radians)))) & 4294967295) ^ 2147483648) - 2147483648);
        $handle->setPosition($x, $y, (((($layer->getZP() + 1) & 4294967295) ^ 2147483648) - 2147483648));
        $handle->updateGDObject(0);
}


sub pressingX {
    my ($self, $layer) = @_;
        for my $id (@{java::lang::Object::jforeach($self->{pressedPoints}->keySet())}) {
            if ($self->inside($layer, $self->{pressedPoints}->get($id)) && $self->{touchPoints}->containsKey($id)) {
                my $point = $self->{touchPoints}->get($id);
                return $layer->sliderCoordinate($point->getX(), $point->getY(), 1);
            }
        }
        return $layer->getXP();
}


sub pressedOutside {
    my ($self, $layer) = @_;
        for my $id (@{java::lang::Object::jforeach($self->{pressedPoints}->keySet())}) {
            if ($self->inside($layer, $self->{pressedPoints}->get($id)) && $self->{touchPoints}->containsKey($id) && !($self->inside($layer, $self->{touchPoints}->get($id)))) {
                return 1;
            }
        }
        return 0;
}


sub pressing {
    my ($self, $layer) = @_;
        for my $id (@{java::lang::Object::jforeach($self->{pressedPoints}->keySet())}) {
            if ($self->inside($layer, $self->{pressedPoints}->get($id)) && $self->inside($layer, $self->{touchPoints}->get($id))) {
                return 1;
            }
        }
        return 0;
}


sub overPointer {
    my ($self, $layer, $x, $y) = @_;
        for my $point (@{java::lang::Object::jforeach($self->{clickEnds})}) {
            if ($self->inside($layer, $point)) {
                return 1;
            }
        }
        if (!($self->{clickEnds}->isEmpty())) {
            return 0;
        }
        return $self->hovered($layer, $x, $y);
}


sub hovered {
    my ($self, $layer, $x, $y) = @_;
        if (!($self->layerVisible($layer->{gdObject}->{gdLayerName}))) {
            return 0;
        }
        for my $point (@{java::lang::Object::jforeach($self->{touchPoints}->values())}) {
            if ($self->inside($layer, $point)) {
                return 1;
            }
        }
        if ($layer->hasPathOrigin()) {
            return $layer->pathContains($x, $y);
        }
        return ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance()->isInside($layer->getXP(), $layer->hitTop(), $layer->getX2(), $layer->hitBottom(), $x, $y);
}


# throws Exception
sub clickedIndex {
    my ($self, $layers) = @_;
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if (!($layer->isDestroyed()) && $self->clicked($layer)) {
                return $i;
            }
        }
        return -1;
}


sub updateInputFocus {
    my ($self, $layer) = @_;
        if (!($self->{clickEnds}->isEmpty())) {
            my $last = (((($self->{clickEnds}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
            my $focused = $layer->isVisible() && $layer->{sceneLayerVisible} && $self->inside($layer, $self->{clickStarts}->get($last)) && $self->inside($layer, $self->{clickEnds}->get($last));
            $layer->getDimensionalBehavior()->getAnimationBehavior()->setFocus($focused);
        }
}


sub insideChoice {
    my ($class, $layer, $point, $bounds, $start) = @_;
        my $x = ((((((((($point->getX() - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648)) * $bounds->[0]) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = ((((((((($point->getY() - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648)) * $bounds->[1]) & 4294967295) ^ 2147483648) - 2147483648);
        my $width = $layer->{gdObject}->{width};
        my $height = $layer->{gdObject}->{height};
        return $x >= (((($bounds->[$start] * $width) & 4294967295) ^ 2147483648) - 2147483648) && $x < ((((((((($bounds->[$start] + $bounds->[$start + 2]) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648) && $y >= (((($bounds->[$start + 1] * $height) & 4294967295) ^ 2147483648) - 2147483648) && $y < ((((((((($bounds->[$start + 1] + $bounds->[$start + 3]) & 4294967295) ^ 2147483648) - 2147483648)) * $height) & 4294967295) ^ 2147483648) - 2147483648);
}


sub dialogCoordinate {
    my ($self, $layer, $horizontal) = @_;
        if ($self->{clickEnds}->isEmpty()) {
            return -1;
        }
        my $index = (((($self->{clickEnds}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $start = $self->{clickStarts}->get($index);
        if ($start->getX() < $layer->getXP() || $start->getX() >= $layer->getX2() || $start->getY() < $layer->getYP() || $start->getY() >= $layer->getY2()) {
            return -1;
        }
        my $end = $self->{clickEnds}->get($index);
        return ($horizontal ? (((($end->getX() - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648) : (((($end->getY() - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub titleHit {
    my ($self, $layer, $bounds) = @_;
        if (!($self->layerVisible($layer->{gdObject}->{gdLayerName}))) {
            return -1;
        }
        for (my $i = 0; $i < $self->{clickEnds}->size(); $i++) {
            for (my $start = 2; (((($start + 3) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$bounds}); $start = (((($start + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                if ('org::allbinary::game::canvas::GDInstructionState'->insideChoice($layer, $self->{clickStarts}->get($i), $bounds, $start) && 'org::allbinary::game::canvas::GDInstructionState'->insideChoice($layer, $self->{clickEnds}->get($i), $bounds, $start)) {
                    return int(((((($start - 2) & 4294967295) ^ 2147483648) - 2147483648)) / 4);
                }
            }
        }
        return -1;
}


sub choiceClicked {
    my ($self, $layer, $bounds) = @_;
        if (!($self->layerVisible($layer->{gdObject}->{gdLayerName}))) {
            return 0;
        }
        for (my $i = 0; $i < $self->{clickEnds}->size(); $i++) {
            for (my $start = 2; (((($start + 3) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$bounds}); $start = (((($start + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                if ('org::allbinary::game::canvas::GDInstructionState'->insideChoice($layer, $self->{clickStarts}->get($i), $bounds, $start) && 'org::allbinary::game::canvas::GDInstructionState'->insideChoice($layer, $self->{clickEnds}->get($i), $bounds, $start)) {
                    return 1;
                }
            }
        }
        return 0;
}


sub hasDialogueClick {
    my ($self) = @_;
        return !($self->{clickEnds}->isEmpty());
}


sub clicked {
    my ($self, $layer) = @_;
        for (my $i = 0; $i < $self->{clickEnds}->size(); $i++) {
            if ($self->inside($layer, $self->{clickStarts}->get($i)) && $self->inside($layer, $self->{clickEnds}->get($i))) {
                $self->{clickedObject} = $layer->{gdObject}->{name};
                return 1;
            }
        }
        return 0;
}


sub groupCoordinate {
    my ($self, $layer, $pixel, $horizontal) = @_;
        my $name = $layer->{gdObject}->{gdLayerName};
        if (!($self->{groupCamera}) || !($self->{followedViews}->containsKey($name))) {
            return $pixel;
        }
        my $util = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
        my $center = int((($horizontal ? $util->SceneWindowWidth() : $util->SceneWindowHeight())) / 2);
        return (((($self->projectedOrigin($name, $horizontal) + $center + int(java::lang::Object::jround_long(do { my $jl = ((((($pixel - $center) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $self->cameraZoom($name); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub overNamedObjects {
    my ($self, $scene, $game, $name, $point) = @_;
        my $members = 'java::util::ArrayList'->new();
        $self->{variables}->collect($scene, $name, $members);
        if ($members->isEmpty()) {
            $self->{variables}->collect($game, $name, $members);
        }
        for my $item (@{java::lang::Object::jforeach($members)}) {
            if ($item->isDestroyed() || !($item->isVisible()) || !($self->layerVisible($item->{gdObject}->{gdLayerName}))) {
                next;
            }
            my $x = $self->groupCoordinate($item, $point->getX(), 1);
            my $y = $self->groupCoordinate($item, $point->getY(), 0);
            if (!java::lang::Object::jsame($item->{viewControl}, ($org::allbinary::game::layer::GDViewControl::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDViewControl', 'EMPTY')))
            ) {
                if ($item->{viewControl}->contains((((($x - $item->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $item->getYP()) & 4294967295) ^ 2147483648) - 2147483648))) {
                    return 1;
                }
            } elsif ($x >= $item->getXP() && $x < $item->getX2() && $y >= $item->getYP() && $y < $item->getY2()) {
                return 1;
            }
        }
        return 0;
}


sub usesGroupCamera {
    my ($self, $layer) = @_;
        return $self->{groupCamera} && $self->{followedViews}->containsKey($layer);
}


sub dragCancelled {
    my ($self, $layer) = @_;
        return $self->{cancelledDrags}->contains($layer);
}


# throws Exception
sub cancelDrag {
    my ($self, $layer, $duration, $easing) = @_;
        my $origin = $self->{dragOrigins}->get($layer);
        if (!defined($origin) || !java::lang::Object::jsame($origin->{anyType}, $layer->{gdObject})
             || $layer->isDestroyed() || $self->dragging($layer, $origin->{behavior}) || $self->{dragReturns}->containsKey($layer)) {
            return;
        }
        $self->{tweens}->startPosition($layer, $org::allbinary::game::canvas::GDInstructionState::RETURN_TWEEN, (0 + $origin->{x}), (0 + $origin->{y}), $easing, $self->sceneTime(), List::Util::max(0, $duration), 0);
        $self->enableBehavior($layer, $origin->{behavior}, 0);
        $self->{dragReturns}->put($layer, $origin);
        $self->{dragOrigins}->remove($layer);
}


# throws Exception
sub finishDragReturns {
    my ($self) = @_;
        if ($self->{dragReturns}->isEmpty()) {
            return;
        }
        my $layers = $self->{dragReturns}->keySet()->iterator();
        while ($layers->hasNext()) {
            my $layer = $layers->next();
            my $origin = $self->{dragReturns}->get($layer);
            if ($layer->isDestroyed() || !java::lang::Object::jsame($layer->{gdObject}, $origin->{anyType})
            ) {
                $layers->remove();
            } elsif ($self->{tweens}->finished($layer, $org::allbinary::game::canvas::GDInstructionState::RETURN_TWEEN)) {
                $self->enableBehavior($layer, $origin->{behavior}, 1);
                $self->{cancelledDrags}->add($layer);
                $layers->remove();
            }
        }
}


sub dragging {
    my ($self, $layer, $behavior) = @_;
        for my $drag (@{java::lang::Object::jforeach($self->{drags}->values())}) {
            if (java::lang::Object::jsame($drag->{layer}, $layer)
             && ($behavior eq ($drag->{behavior} // "\x{110000}"))) {
                return 1;
            }
        }
        return 0;
}


sub dropped {
    my ($self, $layer) = @_;
        return $self->{dropped}->contains($layer);
}


# throws Exception
sub beginDrag {
    my ($self, $id, $candidates, $behavior, $originX, $originY) = @_;
        if (!($self->{pressedPoints}->containsKey($id))) {
            return;
        }
        my $point = $self->{pressedPoints}->get($id);
        my $selected = $self->pickAt($candidates, (((($point->getX() + int(java::lang::Object::jround_long($originX))) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() + int(java::lang::Object::jround_long($originY))) & 4294967295) ^ 2147483648) - 2147483648));
        if ($selected < 0) {
            return;
        }
        my $layer = $candidates->get($selected);
        if (!($self->enabled($layer, $behavior)) || !($layer->isVisible())) {
            return;
        }
        if ($self->{drags}->containsKey($id) && $self->{drags}->get($id)->{layer}->getZP() > $layer->getZP()) {
            return;
        }
        for my $active (@{java::lang::Object::jforeach($self->{drags}->values())}) {
            if (java::lang::Object::jsame($active->{layer}, $layer)
            ) {
                return;
            }
        }
        $self->{dragOrigins}->put($layer, 'org::allbinary::game::canvas::DragOrigin'->new($layer, $behavior));
        $self->{drags}->put($id, 'org::allbinary::game::canvas::Drag'->new($layer, $behavior, $self->groupCoordinate($layer, $point->getX(), 1), $self->groupCoordinate($layer, $point->getY(), 0)));
}


# throws Exception
sub startTouch {
    my ($self, $id, $point) = @_;
        $self->{relativePointer}->pressed($id, $point);
        $self->{drags}->remove($id);
        $self->{pressedButton} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDPointer'} // java::lang::Object::jload('org::allbinary::game::layout::GDPointer'))->getInstance()->latestButton();
        if ($self->{pressedButton} == 1) {
            $self->controlInput($id, $point, 1, 0);
        }
        $self->{pressNumber} = do { use integer; $self->{pressNumber} + 1 };
        $self->{touchStarted} = 1;
        if ($self->{pressedButton} == 1) {
            $self->{swipe}->begin($id, $point, $self->{sceneMillis});
            $self->{objectSwipe}->begin($id, $point, $self->{sceneMillis});
        }
        $self->{touchStarts}->add($id);
        $self->{pressedPoints}->put($id, $point);
        $self->{touchPoints}->put($id, $point);
}


# throws Exception
sub moveTouch {
    my ($self, $id, $point, $ended) = @_;
        $self->controlInput($id, $point, 0, $ended);
        $self->{swipe}->move($id, $point, $ended, $self->{sceneMillis}, $self->{frameIndex});
        $self->{objectSwipe}->move($id, $point, $ended, $self->{sceneMillis}, $self->{frameIndex});
        if ($self->{drags}->containsKey($id)) {
            my $drag = $self->{drags}->get($id);
            if (!($drag->{layer}->isDestroyed()) && $self->enabled($drag->{layer}, $drag->{behavior})) {
                my $previous = $self->{touchPoints}->getOrDefault($id, $point);
                if (!($ended) || $previous->getX() != $point->getX() || $previous->getY() != $point->getY()) {
                    $drag->{layer}->setPosition((((($self->groupCoordinate($drag->{layer}, $point->getX(), 1) - $drag->{offsetX}) & 4294967295) ^ 2147483648) - 2147483648), (((($self->groupCoordinate($drag->{layer}, $point->getY(), 0) - $drag->{offsetY}) & 4294967295) ^ 2147483648) - 2147483648), $drag->{layer}->getZP());
                    $drag->{layer}->updateGDObject(0);
                }
                if ($ended) {
                    $self->{dropped}->add($drag->{layer});
                }
            } else {
                $self->{drags}->remove($id);
            }
            if ($ended) {
                $self->{drags}->remove($id);
            }
        }
        $self->{relativePointer}->moved($id, $point, $ended);
        if ($ended) {
            $self->{touchEnds}->add($id);
            if ($self->{pressedPoints}->containsKey($id)) {
                $self->{clickStarts}->add($self->{pressedPoints}->remove($id));
                $self->{clickEnds}->add($point);
            }
            $self->{touchPoints}->remove($id);
        } elsif ($self->{touchPoints}->containsKey($id)) {
            $self->{touchPoints}->put($id, $point);
        }
}


# throws Exception
sub updateButton {
    my ($self, $layer, $type, $asset, $idle, $focused, $pressed, $easeIn, $easeOut, $fadeIn, $fadeOut, $thickness, $outline, $x, $y) = @_;
        if (!($layer->{sceneLayerVisible}) || $layer->isDestroyed()) {
            return;
        }
        if (!java::lang::Object::jsame($layer->{bitmapText}, ($org::allbinary::game::layer::GDBitmapText::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDBitmapText', 'EMPTY')))
             && $layer->{bitmapText}->width() > 0 && $layer->{bitmapText}->height() > 0 && ((0 + $layer->{gdObject}->{width}) != $layer->{bitmapText}->width() || (0 + $layer->{gdObject}->{height}) != $layer->{bitmapText}->height() || $layer->getWidth() != $layer->{bitmapText}->width() || $layer->getHeight() != $layer->{bitmapText}->height())) {
            $layer->setTextGeometry($layer->{bitmapText}->width(), $layer->{bitmapText}->height());
        }
        my $down = $self->pressing($layer);
        my $over = !($self->pressedOutside($layer)) && $self->hovered($layer, $x, $y);
        my $active = $down || $over;
        if (!java::lang::Object::jsame($layer->{bitmapText}, ($org::allbinary::game::layer::GDBitmapText::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDBitmapText', 'EMPTY')))
            ) {
            my $effect = ($down ? $pressed : ($over ? $focused : $idle));
            if ((substr($type, -length("ButtonObjectEffects")) eq "ButtonObjectEffects")) {
                $layer->{bitmapText}->buttonOutline(((length($effect) == 0) ? 0 : $thickness), $outline);
            } elsif ((substr($type, -length("ButtonColorTintTween")) eq "ButtonColorTintTween") && !((length($effect) == 0))) {
                $layer->{bitmapText}->setTint(($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($effect));
            }
            return;
        }
        if (java::lang::Object::jsame($layer->{buttonEffect}, ($org::allbinary::game::layer::GDButtonEffect::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDButtonEffect', 'EMPTY')))
            ) {
            $layer->{buttonEffect} = 'org::allbinary::game::layer::GDButtonEffect'->new($type, $asset, $thickness, $outline);
        }
        $layer->{buttonEffect}->update($layer, ($down ? "Pressed" : ($over ? "Focused" : "Idle")), ($down ? $pressed : ($over ? $focused : $idle)), $self->sceneTime(), ($active ? $easeIn : $easeOut), ($active ? $fadeIn : $fadeOut));
}


sub spawner {
    my ($self, $layer) = @_;
        if (!($self->{spawners}->containsKey($layer))) {
            $self->{spawners}->put($layer, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDObjectSpawner'} // java::lang::Object::jload('org::allbinary::game::canvas::GDObjectSpawner'))->new());
        }
        return $self->{spawners}->get($layer);
}


# throws Exception
sub stepLinkedPaths {
    my ($self, $layers, $behavior, $elapsed, $acceleration, $maximum, $rotate, $rotationSpeed, $offset) = @_;
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $actor = $layers->get($i);
            if ($actor->isDestroyed()) {
                $self->{linkMotion}->remove($actor);
            } elsif ($self->{linkMotion}->containsKey($actor) && $self->enabled($actor, $behavior)) {
                $self->{linkMotion}->get($actor)->step($actor, $self->layerDelta($actor->{gdObject}->{gdLayerName}, $elapsed), $acceleration, $maximum, $rotate, $rotationSpeed, $offset);
            }
        }
}


# throws Exception
sub stepTurrets {
    my ($self, $layers, $name, $elapsed) = @_;
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if (!($layer->isDestroyed()) && $self->enabled($layer, $name)) {
                $layer->{gdObject}->turret($name)->step($layer, $self->layerDelta($layer->{gdObject}->{gdLayerName}, $elapsed));
            }
        }
}


# throws Exception
sub updateAbilities {
    my ($self, $layer) = @_;
        $layer->{abilities}->begin($self->sceneTime());
        if ($layer->isDestroyed() || !($layer->{sceneLayerVisible}) || !($layer->isVisible())) {
            return;
        }
        if ($layer->{abilities}->keys()) {
            for (my $index = 0; $index < $layer->{abilities}->count(); $index++) {
                my $key = $layer->{abilities}->key($index);
                if (!((length($key) == 0))) {
                    $layer->{abilities}->input($index, $self->held($key), $self->justPressed($key));
                }
            }
        }
        for (my $index = 0; $index < $self->{clickStarts}->size(); $index++) {
            my $down = $self->{clickStarts}->get($index);
            my $up = $self->{clickEnds}->get($index);
            $layer->{abilities}->click((((($down->getX() - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($down->getY() - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648), (((($up->getX() - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($up->getY() - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


# throws Exception
sub updateScroll {
    my ($self, $layer) = @_;
        if (!($layer->{sceneLayerVisible}) || $layer->isDestroyed()) {
            $layer->{scrollView}->end();
            return;
        }
        my $x = $layer->getXP();
        my $y = $layer->getYP();
        for my $id (@{java::lang::Object::jforeach($self->{pressedPoints}->keySet())}) {
            my $start = $self->{pressedPoints}->get($id);
            if ($self->{touchPoints}->containsKey($id)) {
                $layer->{scrollView}->drag($id, (((($start->getX() - $x) & 4294967295) ^ 2147483648) - 2147483648), (((($start->getY() - $y) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{touchPoints}->get($id)->getY() - $y) & 4294967295) ^ 2147483648) - 2147483648), 0);
            }
        }
        for (my $i = 0; $i < $self->{clickStarts}->size(); $i++) {
            my $start = $self->{clickStarts}->get($i);
            $layer->{scrollView}->drag(0, (((($start->getX() - $x) & 4294967295) ^ 2147483648) - 2147483648), (((($start->getY() - $y) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{clickEnds}->get($i)->getY() - $y) & 4294967295) ^ 2147483648) - 2147483648), 1);
        }
        if ($self->{pressedPoints}->isEmpty()) {
            $layer->{scrollView}->end();
        }
}


sub pinching {
    my ($self) = @_;
        return $self->{touchPoints}->size() == 2;
}


sub pinchCenter {
    my ($self, $horizontal, $layer) = @_;
        if (!($self->pinching())) {
            return 0.0;
        }
        my $sum = 0.0;
        for my $point (@{java::lang::Object::jforeach($self->{touchPoints}->values())}) {
            $sum += ($horizontal ? $point->getX() : $point->getY());
        }
        return $sum / 2.0 + (($horizontal ? $self->cameraLeft($layer) : $self->cameraTop($layer)));
}


sub startedTouches {
    my ($self) = @_;
        return $self->{touchStarts}->size();
}


sub hasPointer {
    my ($self, $id) = @_;
        return $self->{touchPoints}->containsKey($id);
}


sub startedId {
    my ($self, $index) = @_;
        if ($index < 0 || $index >= $self->{touchStarts}->size()) {
            return -1;
        }
        return $self->{touchStarts}->get($index);
}


sub hasTouchEnded {
    my ($self) = @_;
        return !($self->{touchEnds}->isEmpty());
}


sub ended {
    my ($self, $id) = @_;
        return $self->{touchEnds}->contains($id);
}


sub touchCoordinate {
    my ($self, $id, $horizontal) = @_;
        if (!($self->{touchPoints}->containsKey($id))) {
            return 0;
        }
        my $point = $self->{touchPoints}->get($id);
        return ($horizontal ? $point->getX() : $point->getY());
}


sub draggingControl {
    my ($self, $layer) = @_;
        return $self->{controlPointers}->containsValue($layer);
}


sub hasViewControl {
    my ($self, $layer) = @_;
        return $self->{viewControls}->contains($layer);
}


sub addViewControl {
    my ($self, $layer) = @_;
        if (!($self->{viewControls}->contains($layer))) {
            $self->{viewControls}->add($layer);
        }
}


# throws Exception
sub controlInput {
    my ($self, $id, $point, $press, $ended) = @_;
        if ($press) {
            $self->{controlPointers}->remove($id);
            for my $control (@{java::lang::Object::jforeach($self->{viewControls})}) {
                if ($control->isVisible() && !($control->isDestroyed()) && $self->layerVisible($control->{gdObject}->{gdLayerName}) && $control->{viewControl}->contains((((($point->getX() - $control->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() - $control->getYP()) & 4294967295) ^ 2147483648) - 2147483648))) {
                    $self->{controlPointers}->put($id, $control);
                    last;
                }
            }
        }
        if ($self->{controlPointers}->containsKey($id)) {
            my $control = $self->{controlPointers}->get($id);
            $control->{viewControl}->input((((($point->getX() - $control->getXP()) & 4294967295) ^ 2147483648) - 2147483648), $press);
            $self->{sliderValues}->put($control, $control->{viewControl}->value());
            if ($ended) {
                $self->{controlPointers}->remove($id);
            }
        }
}


sub addStrokeSurface {
    my ($self, $layer, $width, $height, $background, $color) = @_;
        if ($width <= 0 || $height <= 0) {
            return;
        }
        $layer->{strokeSurface} = 'org::allbinary::game::layer::GDStrokeSurface'->new($width, $height);
        $layer->{strokeSurface}->setColor($color);
        $self->{strokeBackground} = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $background) & 4294967295) ^ 2147483648) - 2147483648);
        if (!($self->{strokeLayers}->contains($layer))) {
            $self->{strokeLayers}->add($layer);
        }
}


# throws Exception
sub renderStroke {
    my ($self, $source, $target) = @_;
        if ($source->{strokeSurface}->width() == 0 || java::lang::Object::jsame($source, $target)
            ) {
            return 0;
        }
        my $copy = $source->{strokeSurface}->snapshot();
        $target->{strokeSurface} = $copy;
        $target->{gdObject}->setX_jsig_INT((((($source->getXP() + $source->{strokeSurface}->left()) & 4294967295) ^ 2147483648) - 2147483648));
        $target->{gdObject}->setY_jsig_INT((((($source->getYP() + $source->{strokeSurface}->top()) & 4294967295) ^ 2147483648) - 2147483648));
        $target->{gdObject}->updateSize($copy->width(), $copy->height());
        $target->updateSize();
        $target->updatePosition();
        $self->{strokeLayers}->remove($target);
        $self->{strokeLayers}->add($target);
        return 1;
}


sub forgetStroke {
    my ($self, $layer) = @_;
        if (!java::lang::Object::jsame($layer->{strokeSurface}, ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY')))
            ) {
            $self->{strokeLayers}->remove($layer);
        }
}


# throws Exception
sub strokePixel {
    my ($self, $x, $y) = @_;
        my $color = $self->{strokeBackground};
        my $depth = (-2147483648);
        for (my $i = (((($self->{strokeLayers}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            my $layer = $self->{strokeLayers}->get($i);
            if ($layer->isDestroyed() || java::lang::Object::jsame($layer->{strokeSurface}, ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY')))
            ) {
                $self->{strokeLayers}->remove($i);
                next;
            }
            if (!($layer->isVisible()) || !($self->layerVisible($layer->{gdObject}->{gdLayerName})) || $layer->getZP() <= $depth) {
                next;
            }
            my $sample = $layer->{strokeSurface}->pixel((((($x - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
            if ((((($sample) & 4294967295) >> 24)) != 0) {
                $color = $sample;
                $depth = $layer->getZP();
            }
        }
        return $color;
}


# throws Exception
sub channel_j3 {
    my ($self, $function, $x, $y) = @_;
        if (!($self->{strokeLayers}->isEmpty())) {
            my $component = ((substr($function, -length("Alpha")) eq "Alpha") ? 24 : ((substr($function, -length("Red")) eq "Red") ? 16 : ((substr($function, -length("Green")) eq "Green") ? 8 : 0)));
            return ((((((($self->strokePixel($x, $y)) & 4294967295) >> (($component) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) & 255;
        }
        if ($self->{displayImageUnavailable}) {
            return 0;
        }
        if (!($self->{sampled}) || $self->{sampledX} != $x || $self->{sampledY} != $y) {
            my $frame = undef;
            try {
                my $device = do { my $jclass = ("org.microemu.device.DeviceFactory") =~ s/\./::/gr; eval "require $jclass; 1" or die "ClassNotFoundException: $jclass\n"; $jclass }->getMethod("getDevice")->invoke(undef);
                my $display = ref($device)->getMethod("getDeviceDisplay")->invoke($device);
                $frame = ref($display)->getMethod("getDisplayImage")->invoke($display);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::ClassNotFoundException')) { my $unavailable = $jexception;
                $self->{displayImageUnavailable} = 1;
                return 0;
                }
                elsif ($jexception->isa('java::lang::NoSuchMethodException')) { my $unavailable = $jexception;
                $self->{displayImageUnavailable} = 1;
                return 0;
                } else { die $jexception; }
        }
            my $image = ref($frame)->getField("image")->get($frame);
            my $data = ref($image)->getMethod("getImageData")->invoke($image);
            my $type = ref($data);
            if ($x < 0 || $y < 0 || $x >= $type->getField("width")->getInt($data) || $y >= $type->getField("height")->getInt($data)) {
                return 0;
            }
            my $pixel = $type->getMethod("getPixel", ($Integer::TYPE // java::lang::Object::jstatic('Integer', 'TYPE')), ($Integer::TYPE // java::lang::Object::jstatic('Integer', 'TYPE')))->invoke($data, $x, $y);
            my $palette = $type->getField("palette")->get($data);
            my $rgb = ref($palette)->getMethod("getRGB", ($Integer::TYPE // java::lang::Object::jstatic('Integer', 'TYPE')))->invoke($palette, $pixel);
            my $alpha = $type->getMethod("getAlpha", ($Integer::TYPE // java::lang::Object::jstatic('Integer', 'TYPE')), ($Integer::TYPE // java::lang::Object::jstatic('Integer', 'TYPE')))->invoke($data, $x, $y);
            $self->{sampledColor} = ((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648)) | (ref($rgb)->getField("red")->getInt($rgb) << 16) | (ref($rgb)->getField("green")->getInt($rgb) << 8) | ref($rgb)->getField("blue")->getInt($rgb);
            $self->{sampledX} = $x;
            $self->{sampledY} = $y;
            $self->{sampled} = 1;
        }
        my $shift = ((substr($function, -length("Alpha")) eq "Alpha") ? 24 : ((substr($function, -length("Red")) eq "Red") ? 16 : ((substr($function, -length("Green")) eq "Green") ? 8 : 0)));
        return ((((((($self->{sampledColor}) & 4294967295) >> (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) & 255;
}


sub addFieldPath {
    my ($self, $layer, $width, $height, $minimumLength) = @_;
        $self->{fieldPaths}->put($layer, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDFieldPath'} // java::lang::Object::jload('org::allbinary::game::canvas::GDFieldPath'))->new($width, $height, $minimumLength));
}


sub noise2d {
    my ($self, $generator, $x, $y) = @_;
        my $frequency = $self->{noiseFrequencies}->getOrDefault($generator, 1.0);
        my $persistence = $self->{noisePersistence}->getOrDefault($generator, 0.5);
        my $lacunarity = $self->{noiseLacunarity}->getOrDefault($generator, 2.0);
        my $octaves = $self->{noiseOctaves}->getOrDefault($generator, 1);
        my $amplitude = 1.0;
        my $weights = 0.0;
        my $total = 0.0;
        for (my $i = 0; $i < $octaves; $i++) {
            $total += $amplitude * $self->{noise}->value($x * $frequency, $y * $frequency);
            $weights += abs($amplitude);
            $amplitude *= $persistence;
            $frequency *= $lacunarity;
        }
        return ($weights == 0.0 ? 0 : do { my $jl = $total; my $jr = $weights; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
}


sub setViewRay {
    my ($self, $x, $y, $z, $dx, $dy, $dz) = @_;
        my $length = sqrt($dx * $dx + $dy * $dy + $dz * $dz);
        if (!(($length > 0.0)) || !('Double'->isFinite($length))) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Invalid view direction");
        }
        $self->{rayX} = $x;
        $self->{rayY} = $y;
        $self->{rayZ} = $z;
        $self->{rayDX} = do { my $jl = $dx; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $self->{rayDY} = do { my $jl = $dy; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $self->{rayDZ} = do { my $jl = $dz; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $self->{hasViewRay} = 1;
}


sub listenForOrientation {
    my ($self, $enabled) = @_;
        $self->{orientationListening} = $enabled;
        if (!($enabled)) {
            $self->{orientationAvailable} = 0;
            $self->{orientationFromDevice} = 0;
            $self->{alpha} = 0.0;
            $self->{beta} = 0.0;
            $self->{gamma} = 0.0;
        }
}


sub orientationActive {
    my ($self) = @_;
        return $self->{orientationListening} && $self->{orientationAvailable};
}


sub orientationSample {
    my ($self, $heading, $pitch, $roll) = @_;
        if (!($self->{orientationListening}) || !('Double'->isFinite($heading)) || !('Double'->isFinite($pitch)) || !('Double'->isFinite($roll))) {
            return;
        }
        $self->{orientationFromDevice} = 1;
        $self->{alpha} = java::lang::Object::jdrem(((java::lang::Object::jdrem($heading, 360.0)) + 360.0), 360.0);
        $self->{beta} = $pitch;
        $self->{gamma} = $roll;
        $self->{orientationAvailable} = 1;
}


sub keyboardOrientation {
    my ($self, $elapsed) = @_;
        if (!($self->{orientationListening}) || $self->{orientationFromDevice}) {
            return;
        }
        my $spin = (((((($self->held("E") ? 1 : 0)) - (($self->held("Q") ? 1 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        my $roll = (((((($self->held("Right") ? 1 : 0)) - (($self->held("Left") ? 1 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        my $pitch = (((((($self->held("Down") ? 1 : 0)) - (($self->held("Up") ? 1 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        if ($spin != 0 || $roll != 0 || $pitch != 0) {
            $self->{orientationAvailable} = 1;
        }
        $self->{alpha} = java::lang::Object::jdrem(($self->{alpha} + 360.0 + do { use integer; $spin * List::Util::min(100, $elapsed) } * 0.12), 360.0);
        $self->{beta} = ((((20 * $pitch) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{gamma} = ((((20 * $roll) & 4294967295) ^ 2147483648) - 2147483648);
}


sub orientationAlpha {
    my ($self) = @_;
        return $self->{alpha};
}


sub orientationBeta {
    my ($self) = @_;
        return $self->{beta};
}


sub orientationGamma {
    my ($self) = @_;
        return $self->{gamma};
}


sub objectTimer {
    my ($self, $layer, $name) = @_;
        if (!($self->{objectTimers}->containsKey($layer->{gdObject}))) {
            $self->{objectTimers}->put(do { my $jc = $layer->{gdObject}; $jc }, 'java::util::HashMap'->new());
        }
        my $clocks = $self->{objectTimers}->get($layer->{gdObject});
        if (!($clocks->containsKey($name))) {
            $clocks->put($name, 'org::allbinary::game::canvas::ObjectTimer'->new($self->{sceneMillis}));
        }
        return $clocks->get($name);
}


sub resetObjectTimer {
    my ($self, $layer, $name) = @_;
        my $clock = $self->objectTimer($layer, $name);
        $clock->{start} = $self->{sceneMillis};
        if ($clock->{pausedAt} >= 0) {
            $clock->{pausedAt} = $clock->{start};
        }
}


sub pauseObjectTimer {
    my ($self, $layer, $name, $paused) = @_;
        my $clock = $self->objectTimer($layer, $name);
        if ($paused && $clock->{pausedAt} < 0) {
            $clock->{pausedAt} = $self->{sceneMillis};
        } elsif (!($paused) && $clock->{pausedAt} >= 0) {
            $clock->{start} = do { use integer; $clock->{start} + (do { use integer; $self->{sceneMillis} - $clock->{pausedAt} }) };
            $clock->{pausedAt} = -1;
        }
}


sub hasObjectTimer {
    my ($self, $layer, $name) = @_;
        return $self->{objectTimers}->containsKey($layer->{gdObject}) && $self->{objectTimers}->get($layer->{gdObject})->containsKey($name);
}


sub objectTimerPaused {
    my ($self, $layer, $name) = @_;
        return $self->hasObjectTimer($layer, $name) && $self->{objectTimers}->get($layer->{gdObject})->get($name)->{pausedAt} >= 0;
}


sub objectTimerReached {
    my ($self, $layer, $name, $seconds) = @_;
        if (!($self->hasObjectTimer($layer, $name))) {
            $self->resetObjectTimer($layer, $name);
            return 0;
        }
        return $self->objectSeconds($layer, $name) >= $seconds;
}


sub readObjectTimer {
    my ($self, $layer, $name) = @_;
        return ($self->hasObjectTimer($layer, $name) ? $self->objectSeconds($layer, $name) : 0);
}


sub removeObjectTimer {
    my ($self, $layer, $name) = @_;
        if ($self->{objectTimers}->containsKey($layer->{gdObject})) {
            $self->{objectTimers}->get($layer->{gdObject})->remove($name);
        }
}


sub objectSeconds {
    my ($self, $layer, $name) = @_;
        return $self->objectTimer($layer, $name)->elapsed($self->{sceneMillis}) * 0.001;
}


sub sceneTime {
    my ($self) = @_;
        return $self->{sceneMillis};
}


sub cursorMoving {
    my ($self, $x, $y) = @_;
        if ($self->{cursorSampleFrame} != $self->{frameIndex}) {
            $self->{cursorSampleFrame} = $self->{frameIndex};
            $self->{movedCursor} = $self->{cursorX} != $x || $self->{cursorY} != $y;
            $self->{cursorX} = $x;
            $self->{cursorY} = $y;
            if ($self->{movedCursor}) {
                $self->{lastCursorMotion} = $self->{sceneMillis};
            }
        }
        return $self->{movedCursor};
}


sub cursorStill {
    my ($self, $x, $y, $seconds) = @_;
        return !($self->cursorMoving($x, $y)) && do { use integer; $self->{sceneMillis} - $self->{lastCursorMotion} } >= $seconds * 1000.0;
}


sub afterSeconds_j2_1 {
    my ($self, $seconds, $action) = @_;
        $self->{deferred}->add('org::allbinary::game::canvas::DeferredCall'->new($self->{sceneMillis} + List::Util::max(0, java::lang::Object::jround_long($seconds * 1000.0)), $action));
}
BEGIN { *afterSeconds_jsig_DOUBLE_Runnable = \&afterSeconds_j2_1; }


sub afterSeconds_j2_2 {
    my ($self, $seconds, $action) = @_;
        $self->afterSeconds_jsig_DOUBLE_Runnable($seconds, do {
            package org::allbinary::game::canvas::GDInstructionState::AnonymousN120133 { our @ISA = ('java::lang::Object');
            

            sub run {
                my ($self) = @_;
                try {
                    $self->{jcaptures}->{action}->process();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $failure = $jexception;
                    die java::lang::Throwable::jnew('java::lang::IllegalStateException', $failure);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GDInstructionState::AnonymousN120133'->can('new') ? 'org::allbinary::game::canvas::GDInstructionState::AnonymousN120133'->new() : bless({}, 'org::allbinary::game::canvas::GDInstructionState::AnonymousN120133'); $anonymous->{jcaptures}->{action} = $action; $anonymous
        });
}
BEGIN { *afterSeconds_jsig_DOUBLE_GDNode = \&afterSeconds_j2_2; }

sub afterSeconds {
    my ($invocant, @arguments) = @_;
    return afterSeconds_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method afterSeconds takes " . scalar(@arguments) . " arguments";
}

sub afterSeconds_j2 {
    my ($invocant, @arguments) = @_;
    return afterSeconds_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return afterSeconds_j2_2($invocant, @arguments);
}


sub resumeDueCalls {
    my ($self) = @_;
        my $ready = undef;
        {; # synchronized ($self)
            if ($self->{deferred}->isEmpty()) {
                return;
            }
            $ready = 'java::util::ArrayList'->new();
            for (my $i = 0; $i < $self->{deferred}->size(); ) {
                if ($self->{deferred}->get($i)->{due} <= $self->{sceneMillis}) {
                    $ready->add($self->{deferred}->remove($i));
                } else {
                    (++$i > 2147483647 && ($i = -2147483648));
                }
            }
        }
        for my $call (@{java::lang::Object::jforeach($ready)}) {
            $call->{action}->run();
        }
}


sub removeTimer {
    my ($self, $timer) = @_;
        $self->{timerStarts}->remove($timer);
        $self->{pausedTimers}->remove($timer);
}


sub timerPaused {
    my ($self, $timer) = @_;
        return $self->{pausedTimers}->containsKey($timer);
}


sub pauseTimer {
    my ($self, $timer, $paused) = @_;
        if ($paused) {
            $self->{pausedTimers}->putIfAbsent($timer, $self->{sceneMillis});
        } elsif ($self->{pausedTimers}->containsKey($timer)) {
            my $duration = do { use integer; (0 + $self->{sceneMillis}) - $self->{pausedTimers}->remove($timer) };
            $self->{timerStarts}->put($timer, $self->{timerStarts}->getOrDefault($timer, 0) + $duration);
        }
}


sub resetTimer {
    my ($self, $timer) = @_;
        $self->{pausedTimers}->remove($timer);
        $self->{timerStarts}->put($timer, $self->{sceneMillis});
}


sub repeatEvery {
    my ($self, $timer, $interval) = @_;
        $self->{timerStarts}->putIfAbsent($timer, $self->{sceneMillis});
        if ($self->timerSeconds($timer) < $interval) {
            return 0;
        }
        $self->resetTimer($timer);
        return 1;
}


sub timerSeconds {
    my ($self, $timer) = @_;
        return ($self->{pausedTimers}->getOrDefault($timer, $self->{sceneMillis}) - $self->{timerStarts}->getOrDefault($timer, 0)) * 0.001;
}


sub recordFrame {
    my ($self, $now) = @_;
        if (!($self->{frameTimes}->isEmpty()) && $now < $self->{frameTimes}->getLast()) {
            $self->{frameTimes}->clear();
        }
        my $duration = ($self->{frameTimes}->isEmpty() ? 0 : do { use integer; $now - $self->{frameTimes}->getFirst() });
        if ($duration > 0) {
            $self->{framesPerSecond} = do { my $jl = $self->{frameTimes}->size() * 1000.0; my $jr = $duration; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        }
        while (!($self->{frameTimes}->isEmpty()) && $self->{frameTimes}->getFirst() < do { use integer; $now - 1000 }) {
            $self->{frameTimes}->removeFirst();
        }
        $self->{frameTimes}->addLast($now);
}


sub frameRate {
    my ($self) = @_;
        return $self->{framesPerSecond};
}


# throws Exception
sub showFrameRate {
    my ($self, $labels, $prefix, $decimals) = @_;
        my $factor = ((10) ** (List::Util::max(0, $decimals)));
        my $rounded = java::lang::Object::jround_long($self->{framesPerSecond} * $factor) / $factor;
        my $value = ($decimals <= 0 ? ("" . (java::lang::Object::jd2l($rounded))) : ("" . (java::lang::Object::jdouble_text($rounded))));
        if ($decimals > 0 && index($value, ".") >= 0) {
            while (length($value) - index($value, ".") - 1 < $decimals) {
                ($value //= 'null') .= "0";
            }
        }
        my $text = ($prefix // 'null') . ($value // 'null');
        for (my $i = 0; $i < $labels->size(); $i++) {
            my $label = $labels->get($i);
            if (!(($text eq ($label->Text() // "\x{110000}")))) {
                $label->setText_jsig_String($text);
            }
        }
}


sub frameIndex {
    my ($self) = @_;
        return $self->{frameIndex};
}


sub beginFrame_j1 {
    my ($self, $elapsed) = @_;
        return $self->beginFrame($elapsed, 0);
}


sub beginFrame_j2 {
    my ($self, $elapsed, $minimumFPS) = @_;
        $self->{frameIndex} = do { use integer; $self->{frameIndex} + 1 };
        $self->{dialogueDelta} = List::Util::max(0, List::Util::min($elapsed, 100)) / 1000.0;
        for my $control (@{java::lang::Object::jforeach($self->{viewControls})}) {
            $control->{viewControl}->beginFrame();
        }
        $self->{sampled} = 0;
        $self->{layerDeltas}->clear();
        my $bounded = ($minimumFPS > 0 ? java::lang::Object::jfmin($elapsed, do { my $jl = 1000.0; my $jr = $minimumFPS; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) : $elapsed);
        my $scaled = $bounded * $self->{timeScale} + $self->{sceneRemainder};
        my $delta = java::lang::Object::jd2l($scaled);
        $self->{sceneRemainder} = $scaled - $delta;
        $self->{sceneMillis} = do { use integer; $self->{sceneMillis} + ($delta) };
        $self->{vibration}->advance($elapsed);
        $org::allbinary::game::canvas::GDInstructionState::orientationSource->update($self, $self->{orientationListening});
        $self->keyboardOrientation($elapsed);
        return $delta;
}

sub beginFrame {
    my ($invocant, @arguments) = @_;
    return beginFrame_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return beginFrame_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method beginFrame takes " . scalar(@arguments) . " arguments";
}


sub layerDelta {
    my ($self, $layer, $elapsed) = @_;
        if (!($self->{layerTimeScale}->containsKey($layer))) {
            return $elapsed;
        }
        if (!($self->{layerDeltas}->containsKey($layer))) {
            my $scaled = $elapsed * $self->{layerTimeScale}->get($layer) + $self->{layerRemainders}->getOrDefault($layer, 0.0);
            my $delta = java::lang::Object::jd2l($scaled);
            $self->{layerRemainders}->put($layer, $scaled - $delta);
            $self->{layerDeltas}->put($layer, $delta);
        }
        return $self->{layerDeltas}->get($layer);
}


sub open {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDPointer'} // java::lang::Object::jload('org::allbinary::game::layout::GDPointer'))->getInstance()->watchButtons();
        $self->{sceneStarted} = !($self->{opened});
        $self->{resumed} = $self->{opened};
        $self->{opened} = 1;
}


sub flash {
    my ($self, $layer, $behavior, $kind, $period) = @_;
        if (!($self->{flashes}->containsKey($layer))) {
            $self->{flashes}->put($layer, 'java::util::HashMap'->new());
        }
        my $group = $self->{flashes}->get($layer);
        if (!($group->containsKey($behavior))) {
            $group->put($behavior, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDFlash'} // java::lang::Object::jload('org::allbinary::game::canvas::GDFlash'))->new($kind, $period));
        }
        return $group->get($behavior);
}


# throws Exception
sub updateFlash {
    my ($self, $layer, $behavior, $kind, $period, $delta) = @_;
        $self->flash($layer, $behavior, $kind, $period)->step($layer, $self, $delta);
}


# throws Exception
sub childKeys {
    my ($self, $scene, $path) = @_;
        return $self->{variables}->childKeys($scene, $path);
}


# throws Exception
sub bindNestedChild {
    my ($self, $scene, $path, $key, $keyVariable, $valueVariable) = @_;
        return $self->bindChild($scene, $self->{variables}->get($scene, $path), $key, $keyVariable, $valueVariable);
}


# throws Exception
sub structureKeys {
    my ($self, $structure, $declared) = @_;
        return $self->{variables}->structureKeys($structure, $declared);
}


# throws Exception
sub childCount {
    my ($self, $scene, $name) = @_;
        return $self->{variables}->count($scene, $name);
}


# throws Exception
sub bindArrayChild {
    my ($self, $scene, $name, $index, $keyVariable, $valueVariable) = @_;
        my $children = $self->{variables}->get($scene, $name);
        my $key = ("" . ($index));
        if (!($self->{variables}->has($children, $key))) {
            return 0;
        }
        if (!((length($keyVariable) == 0))) {
            $self->{variables}->set($scene, $keyVariable, $index);
        }
        if (!((length($valueVariable) == 0))) {
            $self->{variables}->set($scene, $valueVariable, $self->{variables}->get($children, $key));
        }
        return 1;
}


# throws Exception
sub bindChild {
    my ($self, $scene, $structure, $key, $keyVariable, $valueVariable) = @_;
        if (!($self->{variables}->has($structure, $key))) {
            return 0;
        }
        $self->{variables}->set($scene, $keyVariable, $key);
        $self->{variables}->set($scene, $valueVariable, $self->{variables}->get($structure, $key));
        return 1;
}


sub hasPhysics {
    my ($self) = @_;
        return !($self->{worlds}->isEmpty());
}


sub jointConnector {
    my ($self, $marker) = @_;
        if (!($self->{jointConnectors}->containsKey($marker))) {
            $self->{jointConnectors}->put($marker, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDJointConnector'} // java::lang::Object::jload('org::allbinary::game::canvas::GDJointConnector'))->new());
        }
        return $self->{jointConnectors}->get($marker);
}


# throws Exception
sub placeExternalLayout {
    my ($self, $scene, $game, $layout, $x, $y) = @_;
        my $priorX = $self->{externalX};
        my $priorY = $self->{externalY};
        try {
            $self->{externalX} = int(java::lang::Object::jround_long($self->readDecimal($scene, $game, $x)));
            $self->{externalY} = int(java::lang::Object::jround_long($self->readDecimal($scene, $game, $y)));
            $layout->process();
        } catch ($exception) { die $exception; } finally {
            $self->{externalX} = $priorX;
            $self->{externalY} = $priorY;
        }
}


sub offsetExternalObject {
    my ($self, $anyType) = @_;
        $anyType->setX_jsig_INT((((($anyType->X() + $self->{externalX}) & 4294967295) ^ 2147483648) - 2147483648));
        $anyType->setY_jsig_INT((((($anyType->Y() + $self->{externalY}) & 4294967295) ^ 2147483648) - 2147483648));
}


sub physics {
    my ($self) = @_;
        if ($self->{worlds}->isEmpty()) {
            $self->{worlds}->add(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsWorld'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsWorld'))->new());
        }
        return $self->{worlds}->get(0);
}


sub physicsCoordinate {
    my ($self, $layer, $point, $horizontal) = @_;
        my $pixel = ($horizontal ? $point->getX() : $point->getY());
        my $origin = ($horizontal ? $layer->{viewOriginX} : $layer->{viewOriginY});
        if ($layer->{viewZoom} == 1.0) {
            return (((($origin + $pixel) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $util = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
        my $center = (($horizontal ? $util->SceneWindowWidth() : $util->SceneWindowHeight())) * 0.5;
        return $origin + $center + do { my $jl = ($pixel - $center); my $jr = $layer->{viewZoom}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub physicsPress {
    my ($self, $layer) = @_;
        for my $id (@{java::lang::Object::jforeach($self->{touchStarts})}) {
            if (!($self->{touchPoints}->containsKey($id))) {
                next;
            }
            my $start = $self->{pressedPoints}->get($id);
            my $x = int(java::lang::Object::jround_long($self->physicsCoordinate($layer, $start, 1)));
            my $y = int(java::lang::Object::jround_long($self->physicsCoordinate($layer, $start, 0)));
            if ($self->inside($layer, $x, $y)) {
                return $id;
            }
        }
        return (((($org::allbinary::game::canvas::GDInstructionState::NO_PHYSICS_POINTER) & 4294967295) ^ 2147483648) - 2147483648);
}


sub physicsHeld {
    my ($self, $id) = @_;
        return $self->{touchPoints}->containsKey($id);
}


sub physicsPointer {
    my ($self, $layer, $id, $start, $horizontal) = @_;
        return $self->physicsCoordinate($layer, ($start ? $self->{pressedPoints}->get($id) : $self->{touchPoints}->get($id)), $horizontal);
}


sub pointerReleased {
    my ($self, $button) = @_;
        my $code = ((lc("Right") eq lc($button)) ? 3 : ((lc("Middle") eq lc($button)) ? 2 : 1));
        return $self->hasTouchEnded() && $self->{pressedButton} == $code;
}


sub followAxis {
    my ($class, $current, $desired, $rate, $elapsed) = @_;
        my $speed = java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, $rate));
        return $desired + ($current - $desired) * ((1.0 - $speed) ** ($elapsed * 0.001));
}


# throws Exception
sub worldImage {
    my ($self, $resource) = @_;
        if (!($self->{worldImages}->containsKey($resource))) {
            $self->{worldImages}->put($resource, [($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->_new1_1($resource)]);
        }
        return $self->{worldImages}->get($resource);
}


# throws Exception
sub spriteEffect {
    my ($self, $layer, $resource, $name, $type, $size, $color) = @_;
        my $base = $self->worldImage($resource);
        if (!((lc($self->effects($layer)->getOrDefault($name, "false")) eq 'true' ? 1 : 0))) {
            $layer->{worldImage} = $base;
            return;
        }
        my $key = ($resource // 'null') . "/" . ($type // 'null') . "/" . java::lang::Object::jdouble_text($size) . "/" . ($color // 'null');
        if (!($self->{worldImages}->containsKey($key))) {
            $self->{worldImages}->put($key, [$base->[0]->filter($type, int(java::lang::Object::jround_long($size)), ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->tintColor($color))]);
        }
        $layer->{worldImage} = $self->{worldImages}->get($key);
}


sub limitFollow {
    my ($self, $layer, $left, $top, $right, $bottom, $width, $height) = @_;
        if (!($self->{followLimits}->containsKey($layer))) {
            $self->{followLimits}->put($layer, [(0) x (7)]);
        }
        my $limits = $self->{followLimits}->get($layer);
        $limits->[0] = $left;
        $limits->[1] = $top;
        $limits->[2] = $right;
        $limits->[3] = $bottom;
        $limits->[4] = $width;
        $limits->[5] = $height;
        $limits->[6] = (((($self->{frameIndex}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub projectedOrigin {
    my ($self, $layer, $horizontal) = @_;
        if (!($self->{followedViews}->containsKey($layer))) {
            return 0;
        }
        return ($horizontal ? $self->cameraLeft($layer) : $self->cameraTop($layer));
}


# throws Exception
sub follow {
    my ($self, $layers, $halfWidth, $halfHeight, $elapsed, $horizontal, $vertical, $offsetX, $offsetY, $left, $right, $up, $down) = @_;
        if ($layers->size() == 0) {
            return;
        }
        my $target = $layers->get(0);
        my $name = $target->{gdObject}->{gdLayerName};
        my $x = ($horizontal ? $target->{gdObject}->CenterX() + $offsetX - $halfWidth : 0);
        my $y = ($vertical ? $target->{gdObject}->CenterY() + $offsetY - $halfHeight : 0);
        if (!($self->{followedViews}->containsKey($name))) {
            $self->{followedViews}->put($name, [$x, $y]);
        }
        my $view = $self->{followedViews}->get($name);
        $view->[0] = 'org::allbinary::game::canvas::GDInstructionState'->followAxis($view->[0], $x, ($view->[0] > $x ? $left : $right), $elapsed);
        $view->[1] = 'org::allbinary::game::canvas::GDInstructionState'->followAxis($view->[1], $y, ($view->[1] > $y ? $up : $down), $elapsed);
        if ($self->{followLimits}->containsKey($name) && $self->{followLimits}->get($name)->[6] == (((($self->{frameIndex}) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $limits = $self->{followLimits}->get($name);
            $view->[0] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->clamp(int(java::lang::Object::jround_long($view->[0])), $limits->[0], $limits->[2], $limits->[4]);
            $view->[1] = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->clamp(int(java::lang::Object::jround_long($view->[1])), $limits->[1], $limits->[3], $limits->[5]);
        }
        $self->projectView($name, int(java::lang::Object::jround_long($view->[0])), int(java::lang::Object::jround_long($view->[1])));
}


sub easeView {
    my ($self, $name, $left, $top, $targetZoom, $ratio) = @_;
        $self->{groupCamera} = 1;
        if (!($self->{followedViews}->containsKey($name))) {
            $self->{followedViews}->put($name, [$self->cameraLeft($name), $self->cameraTop($name)]);
        }
        my $view = $self->{followedViews}->get($name);
        $view->[0] += ($left - $view->[0]) * $ratio;
        $view->[1] += ($top - $view->[1]) * $ratio;
        $self->projectView($name, int(java::lang::Object::jround_long($view->[0])), int(java::lang::Object::jround_long($view->[1])));
        my $zoom = $self->cameraZoom($name);
        $self->setCameraZoom($name, $zoom + ($targetZoom - $zoom) * $ratio);
}


sub centerWorldView {
    my ($self, $name, $x, $y) = @_;
        if (!($self->{followedViews}->containsKey($name))) {
            $self->{followedViews}->put($name, [(0.0) x (2)]);
        }
        my $view = $self->{followedViews}->get($name);
        $view->[0] = $x;
        $view->[1] = $y;
        $self->projectView($name, $x, $y);
}


sub projectView {
    my ($self, $name, $originX, $originY) = @_;
        $self->{cameraX}->put($name, $originX);
        $self->{cameraY}->put($name, $originY);
        for (my $index = 0; $index < $self->{layerManager}->getSize(); $index++) {
            if ((Scalar::Util::blessed($self->{layerManager}->getLayerAt($index)) && $self->{layerManager}->getLayerAt($index)->isa('org::allbinary::game::layer::GDGameLayer'))) {
                my $item = $self->{layerManager}->getLayerAt($index);
                if (($name eq ($item->{gdObject}->{gdLayerName} // "\x{110000}"))) {
                    $item->{viewOriginX} = $originX;
                    $item->{viewOriginY} = $originY;
                    if ($self->{dungeonLayers}->contains($name)) {
                        $item->{viewZoom} = $self->cameraZoom($name);
                    }
                }
            }
        }
}


sub reset {
    my ($self) = @_;
        $self->{frameIndex} = do { use integer; $self->{frameIndex} + 1 };
        $self->{touchSticks}->clear();
        $self->{initialDepthChecked} = 0;
        $self->{initialDepthPending} = 0;
        $self->{selectorStart} = -1;
        $self->{quests}->reset();
        $self->{orbits}->clear();
        $self->{sceneFractions}->clear();
        $self->{attachments}->clear();
        $self->{oscillations}->clear();
        $self->{objectSwipe}->{enabled} = 0;
        $self->{objectSwipe}->{active} = 0;
        $self->{objectSwipe}->{endFrame} = -1;
        $self->{attracted}->clear();
        $self->{swipe}->{enabled} = 0;
        $self->{swipe}->{active} = 0;
        $self->{swipe}->{endFrame} = -1;
        $self->{swipe}->{start} = 0;
        $self->{swipe}->{end} = 0;
        do { my $jo = $self->{swipe}; $jo->{x} = ($self->{swipe}->{lastX} = 0) };
        do { my $jo = $self->{swipe}; $jo->{y} = ($self->{swipe}->{lastY} = 0) };
        $self->{swipe}->{layer} = "";
        $self->{groupCamera} = 0;
        $self->{followedViews}->clear();
        $self->{followLimits}->clear();
        $self->{worldImages}->clear();
        $self->{noise}->setSeed(0);
        $self->{noiseFrequencies}->clear();
        $self->{noiseOctaves}->clear();
        $self->{fieldPaths}->clear();
        $self->{strokeLayers}->clear();
        $self->{noisePersistence}->clear();
        $self->{noiseLacunarity}->clear();
        $self->{cameraPitch} = 0.0;
        $self->{cameraYaw} = 0.0;
        $self->{hasViewRay} = 0;
        $self->{switches}->clear();
        $self->{previousSwitches}->clear();
        $self->{selectedTool} = "None";
        $self->{shadows}->clear();
        $self->{panelControls}->reset();
        $self->{joystickPads}->clear();
        $self->{stickAngles}->clear();
        $self->{eventForces}->reset();
        $self->{sliderValues}->clear();
        $self->{sliderMaximum}->clear();
        $self->{controlPointers}->clear();
        $self->{viewControls}->clear();
        $self->{sampled} = 0;
        $self->{disabledBehaviors}->clear();
        $self->{lights}->reset();
        $self->{topDown}->reset();
        $self->{roomCamera}->reset();
        $self->{unitSelection}->reset();
        $self->{sliderNumbers}->clear();
        $self->{paths}->clear();
        $self->{navigation}->clear();
        $self->{spritePoints}->clear();
        $self->{reflections}->clear();
        $self->{releasedGroups}->clear();
        $self->{stacks}->clear();
        $self->{dialogs}->clear();
        $self->{bombCandidates}->clear();
        $self->{flipNames}->clear();
        $self->{flashes}->clear();
        $self->{platforms}->reset();
        $self->{hedgehog}->reset();
        $self->{worlds}->clear();
        (++$self->{generation} > 2147483647 && ($self->{generation} = -2147483648));
        $self->{opened} = 0;
        $self->{resumed} = 0;
        $self->{touchStarted} = 0;
        $self->{touchStarts}->clear();
        $self->{touchEnds}->clear();
        $self->{dropped}->clear();
        $self->{eventNumbers}->clear();
        $self->{clickStarts}->clear();
        $self->{clickEnds}->clear();
        $self->{clickedObject} = "";
        $self->{timeScale} = 1.0;
        $self->{drags}->clear();
        $self->{dragOrigins}->clear();
        $self->{dragReturns}->clear();
        $self->{cancelledDrags}->clear();
        $self->{touchPoints}->clear();
        $self->{relativePointer}->reset();
        $self->{down}->clear();
        $self->{heldEvents}->clear();
        $self->{pressed}->clear();
        $self->{released}->clear();
        $self->{releasedControllers}->clear();
        $self->{controllerPresses}->clear();
        $self->{controllerReleases}->clear();
        $self->{heldButtons}->clear();
        $self->{controllerDown}->clear();
        $self->{sceneStarted} = 0;
        for my $layer (@{java::lang::Object::jforeach($self->{originalColors}->keySet())}) {
            do { my $jo = $layer->{gdObject}; $jo->{basicColor} = $self->{originalColors}->get($layer) };
            $layer->setBasicColor($layer->{gdObject}->{basicColor});
        }
        $self->{originalColors}->clear();
        $self->{effects}->clear();
        $self->{cameraZooms}->clear();
        $self->{dungeonLayers}->clear();
        $self->{layersVisible}->clear();
        $self->{spawners}->clear();
        $self->{linkMotion}->clear();
        $self->{cameraAngles}->clear();
        $self->{cameraX}->clear();
        $self->{cameraY}->clear();
        $self->{tweens}->clear();
        $self->{layerTimeScale}->clear();
        $self->{layerDeltas}->clear();
        $self->{layerRemainders}->clear();
        $self->{sceneRemainder} = 0.0;
        $self->listenForOrientation(0);
        $self->{saves}->clear();
        $self->{flock}->clear();
        $self->{titleClicks}->clear();
        $self->{vibration}->stop();
        $self->{sceneMillis} = 0;
        $self->{jointConnectors}->clear();
        $self->{cursorSampleFrame} = -1;
        $self->{lastCursorMotion} = 0;
        $self->{cursorX} = 0;
        $self->{cursorY} = 0;
        $self->{frameTimes}->clear();
        $self->{framesPerSecond} = 0.0;
        {; # synchronized ($self)
            $self->{deferred}->clear();
        }
        $self->{timerStarts}->clear();
        $self->{pausedTimers}->clear();
        $self->{pressedPoints}->clear();
        $self->{objectTimers}->clear();
        $self->{storage}->clear();
        $self->{fades}->clear();
        $self->{responses}->clear();
        $self->{variables}->reset();
}


sub polledLetterMask {
    my ($self) = @_;
        return $self->{polledLetters};
}


sub lastPressedKey {
    my ($self) = @_;
        $self->{polledLetters} = (((((((((1 << 26) & 4294967295) ^ 2147483648) - 2147483648)) - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if (!($self->{keySeen})) {
            return "";
        }
        if ($self->{lastPressedCode} == ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))) {
            return "Up";
        }
        if ($self->{lastPressedCode} == ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))) {
            return "Down";
        }
        if ($self->{lastPressedCode} == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))) {
            return "Left";
        }
        if ($self->{lastPressedCode} == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))) {
            return "Right";
        }
        if ($self->{lastPressedCode} == 32) {
            return "Space";
        }
        if (defined(($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance()->{abCanvas})) {
            try {
                return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance()->{abCanvas}->getKeyName($self->{lastPressedCode});
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $unmapped = $jexception;
                } else { die $jexception; }
        }
        }
        return ("" . (chr(($self->{lastPressedCode}) & 65535)));
}


sub gamepadButtonState {
    my ($self, $player, $controller, $layout, $button, $id, $held) = @_;
        if ($held) {
            $self->gamepadButton($player, $controller, $layout, $button, $id);
        } elsif ($self->{controllerDown}->containsKey($player) && $self->{controllerDown}->get($player)->remove($id)) {
            $self->{releasedControllers}->add($player);
            $self->{heldButtons}->get($player)->remove($button);
            if (!($self->{controllerReleases}->containsKey($player))) {
                $self->{controllerReleases}->put($player, 'java::util::HashSet'->new());
            }
            $self->{controllerReleases}->get($player)->add($button);
        }
}


sub gamepadCount {
    my ($self) = @_;
        return $self->{controllerNames}->size();
}


sub buttonHeld {
    my ($self, $player, $button) = @_;
        return $self->{heldButtons}->containsKey($player) && (((length($button) == 0) ? !($self->{heldButtons}->get($player)->isEmpty()) : $self->{heldButtons}->get($player)->contains($button)));
}


sub buttonReleased {
    my ($self, $player, $button) = @_;
        return $self->{controllerReleases}->containsKey($player) && $self->{controllerReleases}->get($player)->contains($button);
}


sub stick_j3 {
    my ($self, $player, $name, $angle) = @_;
        my $x = $self->axisValue($player, $name, "Horizontal");
        my $y = $self->axisValue($player, $name, "Vertical");
        return ($angle ? ((atan2($y, $x)) * 180 / 3.14159265358979) : java::lang::Object::jfmin(1, sqrt($x * $x + $y * $y)));
}


sub anyGamepadButtonReleased {
    my ($self, $player) = @_;
        return $self->{releasedControllers}->contains($player);
}


sub gamepadJustPressed {
    my ($self, $player, $button) = @_;
        return $self->{controllerPresses}->containsKey($player) && $self->{controllerPresses}->get($player)->contains($button);
}


sub gamepadButton_j5 {
    my ($self, $player, $controller, $layout, $button, $id) = @_;
        $self->gamepadButton($player, $controller, $layout, $button);
        $self->{lastButtonIds}->put($player, $id);
        if (!($self->{controllerDown}->containsKey($player))) {
            $self->{controllerDown}->put($player, 'java::util::HashSet'->new());
        }
        if ($self->{controllerDown}->get($player)->add($id)) {
            if (!($self->{heldButtons}->containsKey($player))) {
                $self->{heldButtons}->put($player, 'java::util::HashSet'->new());
            }
            $self->{heldButtons}->get($player)->add($button);
            if (!($self->{controllerPresses}->containsKey($player))) {
                $self->{controllerPresses}->put($player, 'java::util::HashSet'->new());
            }
            $self->{controllerPresses}->get($player)->add($button);
        }
}


sub lastButtonId {
    my ($self, $player) = @_;
        return (((($self->{lastButtonIds}->getOrDefault($player, -1)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub gamepadStick {
    my ($self, $player, $controller, $right, $x, $y) = @_;
        $self->{controllerNames}->put($player, $controller);
        if (!($self->{stickPositions}->containsKey($player))) {
            $self->{stickPositions}->put($player, [(0.0) x (4)]);
        }
        my $axes = $self->{stickPositions}->get($player);
        my $index = ($right ? 2 : 0);
        $axes->[$index] = java::lang::Object::jfmax(-1, java::lang::Object::jfmin(1, $x));
        $axes->[$index + 1] = java::lang::Object::jfmax(-1, java::lang::Object::jfmin(1, $y));
}


sub axisValue {
    my ($self, $player, $stick, $direction) = @_;
        if (!($self->{stickPositions}->containsKey($player))) {
            return 0.0;
        }
        my $axes = $self->{stickPositions}->get($player);
        my $index = ((lc("right") eq lc($stick)) ? 2 : 0);
        if ((lc("horizontal") eq lc($direction))) {
            return $axes->[$index];
        }
        if ((lc("vertical") eq lc($direction))) {
            return $axes->[$index + 1];
        }
        if ((lc("left") eq lc($direction))) {
            return java::lang::Object::jfmax(0, -$axes->[$index]);
        }
        if ((lc("right") eq lc($direction))) {
            return java::lang::Object::jfmax(0, $axes->[$index]);
        }
        if ((lc("up") eq lc($direction))) {
            return java::lang::Object::jfmax(0, -$axes->[$index + 1]);
        }
        if ((lc("down") eq lc($direction))) {
            return java::lang::Object::jfmax(0, $axes->[$index + 1]);
        }
        return 0.0;
}


sub gamepadButton_j4 {
    my ($self, $player, $controller, $layout, $button) = @_;
        $self->{controllerNames}->put($player, $controller);
        if (!($self->{controllerButtons}->containsKey($player))) {
            $self->{controllerButtons}->put($player, 'java::util::HashMap'->new());
        }
        $self->{controllerButtons}->get($player)->put($layout, $button);
}

sub gamepadButton {
    my ($invocant, @arguments) = @_;
    return gamepadButton_j5($invocant, @arguments) if scalar(@arguments) == 5;
    return gamepadButton_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method gamepadButton takes " . scalar(@arguments) . " arguments";
}


sub disconnectGamepad {
    my ($self, $player) = @_;
        $self->{lastButtonIds}->remove($player);
        $self->{controllerDown}->remove($player);
        $self->{controllerPresses}->remove($player);
        $self->{controllerReleases}->remove($player);
        $self->{heldButtons}->remove($player);
        $self->{releasedControllers}->remove($player);
        $self->{stickPositions}->remove($player);
        $self->{controllerNames}->remove($player);
        $self->{controllerButtons}->remove($player);
}


sub gamepadType {
    my ($self, $player) = @_;
        return $self->{controllerNames}->getOrDefault($player, "");
}


sub lastGamepadButton {
    my ($self, $player, $layout) = @_;
        if (!($self->{controllerButtons}->containsKey($player))) {
            return "";
        }
        return $self->{controllerButtons}->get($player)->getOrDefault($layout, "");
}


sub updateTextEntries {
    my ($self, $entries) = @_;
        for (my $index = 0; $index < $entries->size(); $index++) {
            my $entry = $entries->get($index);
            if (!($entry->{textEntryActive})) {
                $entry->{textEntryActive} = 1;
                $entry->{textEntryValue} = "";
                next;
            }
            for my $code (@{java::lang::Object::jforeach($self->{pressed})}) {
                if ($code == 8 && !((length($entry->{textEntryValue}) == 0))) {
                    $entry->{textEntryValue} = ((length($entry->{textEntryValue}) - 1) <= length($entry->{textEntryValue}) && (length($entry->{textEntryValue}) - 1) >= 0 ? substr($entry->{textEntryValue}, 0, (length($entry->{textEntryValue}) - 1)) : java::lang::Object::jsubstring($entry->{textEntryValue}, 0, (length($entry->{textEntryValue}) - 1)));
                } elsif ($code >= 32 && $code <= 126) {
                    ($entry->{textEntryValue} //= 'null') .= chr(($code) & 65535);
                }
            }
        }
}


sub key {
    my ($self, $code, $held) = @_;
        if ($held) {
            if ($self->{down}->add($code)) {
                $self->{pressed}->add($code);
                $self->{lastPressedCode} = $code;
                $self->{keySeen} = 1;
            }
        } else {
            if ($self->{down}->remove($code)) {
                $self->{released}->add($code);
            }
        }
}


sub justPressed {
    my ($self, $name) = @_;
        return $self->hasKey($self->{pressed}, $name);
}


sub held {
    my ($self, $name) = @_;
        return $self->hasKey($self->{down}, $name);
}


sub anyKeyPressed {
    my ($self) = @_;
        return !($self->{down}->isEmpty());
}


sub anyKeyReleased {
    my ($self) = @_;
        return !($self->{released}->isEmpty());
}


sub justReleased {
    my ($self, $name) = @_;
        return $self->hasKey($self->{released}, $name);
}


sub pollsPhysicalKey {
    my ($self, $code) = @_;
        return ($code == 32 && $self->{pollsSpace}) || ($code == 17 && $self->{pollsControl});
}


sub hasKey {
    my ($self, $keys, $name) = @_;
        if (length($name) == 1) {
            my $letter = uc((0 < length($name) ? substr($name, 0, 1) : java::lang::Object::jsioobe(0, $name)));
            if ($letter ge "A" && $letter le "Z") {
                $self->{polledLetters} = (((($self->{polledLetters} | (((((1 << (((((((ord($letter) - ord("A")) & 4294967295) ^ 2147483648) - 2147483648))) & 31)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        if ((lc("Add") eq lc($name))) {
            return $keys->contains(107) || $keys->contains(43);
        }
        if ((lc("Subtract") eq lc($name))) {
            return $keys->contains(109) || $keys->contains(45);
        }
        if ((lc("LShift") eq lc($name)) || (lc("RShift") eq lc($name))) {
            return $keys->contains(16);
        }
        if ((lc("LControl") eq lc($name))) {
            $self->{pollsControl} = 1;
            return $keys->contains(17);
        }
        if ((lc("Back") eq lc($name)) || (lc("Backspace") eq lc($name))) {
            return $keys->contains(8);
        }
        if (length($name) == 4 && (index($name, "Num") == 0) && ((3 < length($name) ? substr($name, 3, 1) : java::lang::Object::jsioobe(3, $name)) =~ /^\d$/)) {
            return $keys->contains(ord((3 < length($name) ? substr($name, 3, 1) : java::lang::Object::jsioobe(3, $name))));
        }
        if (length($name) == 7 && (index($name, "Numpad") == 0) && ((6 < length($name) ? substr($name, 6, 1) : java::lang::Object::jsioobe(6, $name)) =~ /^\d$/)) {
            return $keys->contains(ord((6 < length($name) ? substr($name, 6, 1) : java::lang::Object::jsioobe(6, $name))));
        }
        if ((lc("Escape") eq lc($name))) {
            return $keys->contains(27);
        }
        if ((lc("Delete") eq lc($name))) {
            return $keys->contains(127);
        }
        if ((lc("Space") eq lc($name))) {
            $self->{pollsSpace} = 1;
            return $keys->contains(32);
        }
        if ((lc("Up") eq lc($name))) {
            return $keys->contains(($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')));
        }
        if ((lc("Down") eq lc($name))) {
            return $keys->contains(($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')));
        }
        if ((lc("Left") eq lc($name))) {
            return $keys->contains(($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')));
        }
        if ((lc("Right") eq lc($name))) {
            return $keys->contains(($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')));
        }
        if ((lc("Return") eq lc($name)) || (lc("NumpadReturn") eq lc($name)) || (lc("Fire") eq lc($name))) {
            return $keys->contains(($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')));
        }
        for my $code (@{java::lang::Object::jforeach($keys)}) {
            if (length($name) == 1 && (lc(chr((int($code // java::lang::Object::jnpe())) & 65535)) // "\x{110000}") eq (lc((0 < length($name) ? substr($name, 0, 1) : java::lang::Object::jsioobe(0, $name))) // "\x{110000}")) {
                return 1;
            }
            if (length($name) == 1 && $code >= 32 && $code <= 126) {
                next;
            }
            try {
                if (defined(($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance()->{abCanvas}) && (lc($name) eq lc(($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance()->{abCanvas}->getKeyName($code)))) {
                    return 1;
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $unmapped = $jexception;
                } else { die $jexception; }
        }
        }
        return 0;
}


# throws Exception
sub beginLinkedPress {
    my ($self, $scene, $sourceName, $targetName, $pointerId, $slots, $sourceSlot, $targetSlot) = @_;
        if (!($self->{pressedPoints}->containsKey($pointerId)) || !($self->{touchPoints}->containsKey($pointerId))) {
            return 0;
        }
        my $sources = 'java::util::ArrayList'->new();
        $self->{variables}->collect($scene, $sourceName, $sources);
        my $targets = 'java::util::ArrayList'->new();
        $self->{variables}->collect($scene, $targetName, $targets);
        for (my $index = (((($sources->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $source = $sources->get($index);
            if ($source->isDestroyed() || !($source->isVisible()) || !($source->{sceneLayerVisible}) || !($self->inside($source, $self->{pressedPoints}->get($pointerId))) || !($self->inside($source, $self->{touchPoints}->get($pointerId)))) {
                next;
            }
            for my $target (@{java::lang::Object::jforeach($targets)}) {
                if ($target->isDestroyed() || !(($source->{linkedGDGameLayerList}->contains($target) || $target->{linkedGDGameLayerList}->contains($source)))) {
                    next;
                }
                $self->{linkedPresses}->push('org::allbinary::game::canvas::LinkedPress'->new($slots, $sourceSlot, $targetSlot, $self->{releasedGroups}));
                $self->{releasedGroups}->put($sourceName, $source);
                $self->{releasedGroups}->put($targetName, $target);
                $slots->[$sourceSlot] = $source;
                $slots->[$targetSlot] = $target;
                return 1;
            }
            return 0;
        }
        return 0;
}


sub endLinkedPress {
    my ($self) = @_;
        my $saved = $self->{linkedPresses}->pop();
        $saved->{slots}->[$saved->{sourceSlot}] = $saved->{previousSource};
        $saved->{slots}->[$saved->{targetSlot}] = $saved->{previousTarget};
        $self->{releasedGroups}->clear();
        $self->{releasedGroups}->putAll($saved->{previousPicks});
}


# throws Exception
sub pickPressedGroup {
    my ($self, $scene, $game, $group, $button) = @_;
        if (!($self->pointerDown($button))) {
            return 0;
        }
        for my $start (@{java::lang::Object::jforeach($self->{pressedPoints}->values())}) {
            if ($self->pickGroupAt($scene, $game, $group, $start->getX(), $start->getY())) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub pickGroupAt {
    my ($self, $scene, $game, $group, $x, $y) = @_;
        my $objects = 'java::util::ArrayList'->new();
        $self->{variables}->collect($scene, $group, $objects);
        if ($objects->isEmpty()) {
            $self->{variables}->collect($game, $group, $objects);
        }
        my $rectangles = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
        for (my $index = (((($objects->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $anyType = $objects->get($index);
            if (!($anyType->isDestroyed()) && $self->layerVisible($anyType->{gdObject}->{gdLayerName}) && $rectangles->isInside($anyType->getXP(), $anyType->getYP(), $anyType->getX2(), $anyType->getY2(), $self->groupCoordinate($anyType, $x, 1), $self->groupCoordinate($anyType, $y, 0)) && (!($self->{releasedGroups}->containsKey($group)) || $self->{releasedGroups}->get($group)->getZP() < $anyType->getZP())) {
                $self->{releasedGroups}->put($group, $anyType);
            }
        }
        return $self->{releasedGroups}->containsKey($group);
}


sub groupPick {
    my ($self, $group) = @_;
        return $self->{releasedGroups}->get($group);
}


sub endGroupPick {
    my ($self, $group) = @_;
        $self->{releasedGroups}->remove($group);
}


# throws Exception
sub deleteGroupPick {
    my ($self, $group) = @_;
        if (!($self->{releasedGroups}->containsKey($group))) {
            return 0;
        }
        my $picked = $self->{releasedGroups}->get($group);
        if (!($picked->isDestroyed())) {
            $picked->setDestroyed(1);
        }
        return 1;
}


# throws Exception
sub pickAt {
    my ($self, $layers, $x, $y) = @_;
        my $rectangles = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
        my $selected = -1;
        my $top = (-2147483648);
        for (my $i = (((($layers->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            my $layer = $layers->get($i);
            if ($self->layerVisible($layer->{gdObject}->{gdLayerName}) && ($selected < 0 || $layer->getZP() > $top) && !($layer->isDestroyed()) && $rectangles->isInside($layer->getXP(), $layer->hitTop(), $layer->getX2(), $layer->hitBottom(), $self->groupCoordinate($layer, $x, 1), $self->groupCoordinate($layer, $y, 0))) {
                $selected = $i;
                $top = $layer->getZP();
            }
        }
        return $selected;
}


# throws Exception
sub selectedLayers {
    my ($self, $scene, $name, $node) = @_;
        my $layers = 'java::util::ArrayList'->new();
        $self->{variables}->collect($scene, $name, $layers);
        $self->picks($node)->restrict($layers);
        return $layers->toArray([(undef) x (0)]);
}


sub picks {
    my ($self, $node) = @_;
        if (!($self->{instancePicks}->containsKey($node))) {
            $self->{instancePicks}->put($node, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstanceSelection'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstanceSelection'))->new());
        }
        return $self->{instancePicks}->get($node);
}


sub isPicked {
    my ($self, $node, $layer) = @_;
        return $self->picks($node)->includes($layer);
}


# throws Exception
sub pickedLayer {
    my ($self, $scene, $name, $node) = @_;
        my $candidates = 'java::util::ArrayList'->new();
        $self->{variables}->collect($scene, $name, $candidates);
        for my $layer (@{java::lang::Object::jforeach($candidates)}) {
            if ($self->isPicked($node, $layer)) {
                return $layer;
            }
        }
        die java::lang::Throwable::jnew('java::lang::IllegalStateException', "No selected instance of " . ($name // 'null'));
}


sub finishFrame {
    my ($self) = @_;
        $self->{cancelledDrags}->clear();
        $self->{relativePointer}->finishFrame();
        $self->{nearestByNode}->clear();
        for my $selection (@{java::lang::Object::jforeach($self->{instancePicks}->values())}) {
            $selection->reset();
        }
        $self->{touchStarted} = 0;
        $self->{touchStarts}->clear();
        $self->{touchEnds}->clear();
        $self->{dropped}->clear();
        $self->{eventNumbers}->clear();
        $self->{clickStarts}->clear();
        $self->{clickEnds}->clear();
        $self->{clickedObject} = "";
        $self->{resumed} = 0;
        $self->{pressed}->clear();
        $self->{released}->clear();
        $self->{releasedControllers}->clear();
        $self->{controllerPresses}->clear();
        $self->{controllerReleases}->clear();
        $self->{sceneStarted} = 0;
}


sub setLoopIndex {
    my ($self, $key, $index) = @_;
        $self->{eventNumbers}->put($key, $index);
}


sub eventNumber {
    my ($self, $key) = @_;
        return int($self->{eventNumbers}->getOrDefault($key, 0.0) // java::lang::Object::jnpe());
}


sub structureNumber {
    my ($self, $array, $index, $key) = @_;
        my $path = ($array // 'null') . "[" . $self->eventNumber($index) . "]." . ($key // 'null');
        return int(($self->{structureStrings}->getOrDefault($path, "0") + 0));
}


# throws Exception
sub readText {
    my ($self, $scene, $game, $expression) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->new($scene, $game)->text($expression);
}


# throws Exception
sub readColor {
    my ($self, $scene, $game, $expression) = @_;
        return ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->readText($scene, $game, $expression))) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub readNumber {
    my ($self, $scene, $game, $expression) = @_;
        return java::lang::Object::jd2i($self->readDecimal($scene, $game, $expression));
}


# throws Exception
sub readDecimal {
    my ($self, $scene, $game, $expression) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->new($scene, $game)->number($expression);
}


# throws Exception
sub repeatExtensionCount {
    my ($self, $scene, $game, $expression, $argument) = @_;
        my $operands = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->new($scene, $game);
        my $args = ((length($argument) == 0) ? [(undef) x (1)] : ["", $operands->number($argument)]);
        $expression->processExtensionParams($args, [(0) x (scalar(@{$args}))], [(0) x (scalar(@{$args}))], [(0.0) x (scalar(@{$args}))]);
        return int(($expression->getReturnValue()) // java::lang::Object::jnpe());
}


# throws Exception
sub repeatCount {
    my ($self, $scene, $game, $expression) = @_;
        return java::lang::Object::jd2i(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->new($scene, $game)->number($expression));
}


# throws Exception
sub sineMotion {
    my ($self, $layers, $behavior, $x, $y, $horizontal, $vertical, $speedX, $speedY, $phaseX, $phaseY, $elapsed) = @_;
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if ($layer->isDestroyed() || !($self->enabled($layer, $behavior))) {
                next;
            }
            if (!($self->{oscillations}->containsKey($layer))) {
                my $initial = $x == 0.0 && $y == 0.0;
                $self->{oscillations}->put($layer, [($initial ? $layer->{gdObject}->X() : $x), ($initial ? $layer->{gdObject}->Y() : $y), $phaseX, $phaseY]);
            }
            my $location = $self->{oscillations}->get($layer);
            my $left = ($horizontal == 0.0 ? $layer->{gdObject}->X() : int(java::lang::Object::jround_long($location->[0] + cos((($location->[2]) * 3.14159265358979 / 180)) * $horizontal)));
            my $top = ($vertical == 0.0 ? $layer->{gdObject}->Y() : int(java::lang::Object::jround_long($location->[1] + sin((($location->[3]) * 3.14159265358979 / 180)) * $vertical)));
            $layer->setPosition($left, $top, $layer->getZP());
            $layer->updateGDObject(0);
            $location->[2] = java::lang::Object::jdrem(($location->[2] + $speedX * $elapsed * 0.001), 360.0);
            $location->[3] = java::lang::Object::jdrem(($location->[3] + $speedY * $elapsed * 0.001), 360.0);
        }
}


# throws Exception
sub attached {
    my ($self, $child, $base) = @_;
        return $self->{attachments}->containsKey($child) && java::lang::Object::jsame($self->{attachments}->get($child)->{base}, $base)
             && !($base->isDestroyed());
}


sub stick_j2 {
    my ($self, $child, $base) = @_;
        if (!java::lang::Object::jsame($child, $base)
            ) {
            $self->{attachments}->put($child, 'org::allbinary::game::canvas::Attachment'->new($child, $base));
        }
}

sub stick {
    my ($invocant, @arguments) = @_;
    return stick_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return stick_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method stick takes " . scalar(@arguments) . " arguments";
}


sub unstick {
    my ($self, $child) = @_;
        $self->{attachments}->remove($child);
}


# throws Exception
sub updateAttachments {
    my ($self) = @_;
        if (!($self->{attachments}->isEmpty())) {
            for my $child (@{java::lang::Object::jforeach($self->{attachments}->keySet())}) {
                my $attachment = $self->{attachments}->get($child);
                if (!($child->isDestroyed()) && !($attachment->{base}->isDestroyed())) {
                    $attachment->apply($child);
                }
            }
        }
}


sub registerPlacementDepth {
    my ($self, $anyType, $logicalDepth, $zeroDefault) = @_;
        my $layer = $anyType->{gdLayerName};
        my $offset = (((($anyType->{zOrder} - $logicalDepth) & 4294967295) ^ 2147483648) - 2147483648);
        $anyType->{placementDepthBase} = $offset;
        $self->{depthOffsets}->put($layer, $offset);
        my $next = ($zeroDefault ? $offset : ($anyType->{zOrder} == 2147483647 ? 2147483647 : (((($anyType->{zOrder} + 1) & 4294967295) ^ 2147483648) - 2147483648)));
        if (!($self->{creationDepths}->containsKey($layer)) || $next > $self->{creationDepths}->get($layer)) {
            $self->{creationDepths}->put($layer, $next);
        }
}


sub layerDepthOffset {
    my ($self, $layer) = @_;
        return (((($self->{depthOffsets}->getOrDefault($layer, ((length($layer) == 0) ? 200 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub creationDepth {
    my ($self, $layer) = @_;
        return (((($self->{creationDepths}->getOrDefault($layer, $self->layerDepthOffset($layer))) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub sortByY {
    my ($self, $layer) = @_;
        my $depth = (((((0 + $layer->{gdObject}->{placementDepthBase}) + $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
        if ($depth != $layer->getZP()) {
            $layer->{gdObject}->{zOrder} = $depth;
            $layer->setPosition($layer->getXP(), $layer->getYP(), $depth);
            $self->updateDepth($layer);
        }
}


# throws Exception
sub updateDepth {
    my ($self, $layer) = @_;
        if (!($self->{initialDepthChecked})) {
            $self->{initialDepthPending} = 1;
        }
        $self->{layerManager}->update($layer);
}


# throws Exception
sub initializeDepthOrder {
    my ($self) = @_;
        my $count = $self->{layerManager}->getSize();
        if ($count == 0) {
            return;
        }
        my $previous = 2147483647;
        for (my $i = 0; $i < $count; $i++) {
            if ((Scalar::Util::blessed($self->{layerManager}->getLayerAt($i)) && $self->{layerManager}->getLayerAt($i)->isa('org::allbinary::layer::AllBinaryLayer'))) {
                my $item = $self->{layerManager}->getLayerAt($i);
                if ($item->getZP() > $previous) {
                    $self->{layerManager}->update($item);
                } else {
                    $previous = $item->getZP();
                }
            }
        }
        $self->{initialDepthChecked} = 1;
        $self->{initialDepthPending} = 0;
}


# throws Exception
sub update {
    my ($self, $scene) = @_;
        if (!($self->{shadows}->isEmpty())) {
            my $trails = $self->{shadows}->values()->iterator();
            while ($trails->hasNext()) {
                if ($trails->next()->expired()) {
                    $trails->remove();
                }
            }
        }
        if ($self->{initialDepthPending}) {
            $self->initializeDepthOrder();
        }
        $self->resumeDueCalls();
        $self->{tweens}->update($self->{sceneMillis});
        $self->finishDragReturns();
        my $now = int(Time::HiRes::time() * 1000);
        for (my $i = (((($self->{fades}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            if ($self->{fades}->get($i)->step($now)) {
                $self->{fades}->remove($i);
            }
        }
        my $response = undef;
        while (defined((($response = $self->{responses}->poll())))) {
            if ($response->{generation} == $self->{generation}) {
                $self->{variables}->set($scene, $response->{destination}, $response->{body});
                for my $action (@{java::lang::Object::jforeach($response->{continuation})}) {
                    $action->process();
                }
            }
        }
}


# throws Exception
sub channel_j5 {
    my ($self, $game, $index, $action, $volume, $seconds) = @_;
        if (("FadeMusicVolume" eq ($action // "\x{110000}")) || ("FadeSoundVolume" eq ($action // "\x{110000}"))) {
            my $channels = (("FadeSoundVolume" eq ($action // "\x{110000}")) ? $game->{soundChannels} : $game->{musicChannels});
            if (!($channels->containsKey($index))) {
                return;
            }
            for (my $j = (((($self->{fades}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $j >= 0; $j--) {
                my $current = $self->{fades}->get($j);
                if (java::lang::Object::jsame($current->{channels}, $channels)
             && $current->{index} == $index) {
                    $self->{fades}->remove($j);
                }
            }
            my $fade = 'org::allbinary::game::canvas::Fade'->new($channels, $index, $volume, java::lang::Object::jd2l(($seconds * 1000.0)));
            if (!($fade->step(int(Time::HiRes::time() * 1000)))) {
                $self->{fades}->add($fade);
            }
            return;
        }
        my $music = ("PauseMusicChannel" eq ($action // "\x{110000}")) || ("ResumeMusicChannel" eq ($action // "\x{110000}"));
        my $sound = (($music ? $game->{musicChannels} : $game->{soundChannels}))->get($index);
        if (!defined($sound)) {
            return;
        }
        if (("PauseSoundCanal" eq ($action // "\x{110000}")) || ("PauseMusicChannel" eq ($action // "\x{110000}"))) {
            if (!($sound->{paused})) {
                $sound->{player}->stop();
                $sound->{paused} = 1;
            }
        } elsif ($sound->{paused}) {
            my $pausedAt = $sound->{player}->getMediaTime();
            if ($pausedAt > 0) {
                $sound->{player}->setMediaTime($pausedAt);
                $sound->{player}->getPlayerP()->start();
            } else {
                $sound->{player}->start();
            }
            $sound->{paused} = 0;
        }
}

sub channel {
    my ($invocant, @arguments) = @_;
    return channel_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return channel_j5($invocant, @arguments) if scalar(@arguments) == 5;
    die "No method channel takes " . scalar(@arguments) . " arguments";
}


sub effects {
    my ($self, $layer) = @_;
        if (!($self->{effects}->containsKey($layer))) {
            $self->{effects}->put($layer, 'java::util::HashMap'->new());
        }
        return $self->{effects}->get($layer);
}


# throws Exception
sub deleteStorage {
    my ($self, $name, $client) = @_;
        my $storageFile = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::JSONPersistance'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::JSONPersistance'))->new($name);
        $storageFile->loadAll($client);
        $storageFile->deleteAll($client);
        $self->unloadStorage($name);
}


sub unloadStorage {
    my ($self, $name) = @_;
        $self->{storage}->remove($name);
}


# throws Exception
sub storeValue {
    my ($self, $name, $record, $path, $value, $client) = @_;
        my $parent = $record;
        my $begin = 0;
        my $slash = index($path, "/");
        while ($slash >= 0) {
            my $key = (($begin) >= 0 && ($slash) <= length($path) && ($begin) <= ($slash) ? substr($path, ($begin), ($slash) - ($begin)) : java::lang::Object::jsubstring($path, ($begin), ($slash)));
            if (!($parent->has($key))) {
                $parent->put($key, ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new());
            }
            $parent = $parent->getJSONObject($key);
            $begin = (((($slash + 1) & 4294967295) ^ 2147483648) - 2147483648);
            $slash = index($path, "/", $begin);
        }
        my $key = (($begin) >= 0 && ($begin) <= length($path) ? substr($path, ($begin)) : java::lang::Object::jsubstring($path, ($begin)));
        if ($parent->has($key) && !(((Scalar::Util::blessed($parent->get($key)) && $parent->get($key)->isa('org::json::me::JSONObject'))))) {
            $parent->put($key, $value);
        } else {
            if (!($parent->has($key))) {
                $parent->put($key, ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new());
            }
            $parent->getJSONObject($key)->put("value", $value);
        }
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::JSONPersistance'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::JSONPersistance'))->new($name)->save($client, java::lang::Object::jstring($record));
        $self->refreshStorage($name, $record);
}


sub refreshStorage {
    my ($self, $name, $record) = @_;
        if ($self->{storage}->containsKey($name)) {
            $self->{storage}->put($name, $record);
        }
}


# throws Exception
sub load {
    my ($self, $name, $client, $cache) = @_;
        if (!($cache) && $self->{storage}->containsKey($name)) {
            return $self->{storage}->get($name);
        }
        my $persistence = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::JSONPersistance'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::JSONPersistance'))->new($name);
        $persistence->loadAll($client);
        my $json = $persistence->getJSONAsString();
        my $result = ((length($json) == 0) ? ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new() : ($java::lang::Object::jloaded{'org::json::me::JSONTokener'} // java::lang::Object::jload('org::json::me::JSONTokener'))->new($json)->nextValue());
        if ($cache) {
            $self->{storage}->put($name, $result);
        }
        return $result;
}


sub request {
    my ($self, $url, $body, $method, $contentType, $result, $error, $continuation) = @_;
        my $token = $self->{generation};
        my $worker = 'java::lang::Thread'->new(do {
            package org::allbinary::game::canvas::GDInstructionState::AnonymousN169357 { our @ISA = ('java::lang::Object');
            

            sub run {
                my ($self) = @_;
                try {
                    my $connection = 'java::net::URL'->new($self->{jcaptures}->{url})->openConnection();
                    try {
                        $connection->setConnectTimeout(10000);
                        $connection->setReadTimeout(15000);
                        $connection->setRequestMethod(((length($self->{jcaptures}->{method}) == 0) ? "GET" : $self->{jcaptures}->{method}));
                        $connection->setRequestProperty("Content-Type", ((length($self->{jcaptures}->{contentType}) == 0) ? "application/x-www-form-urlencoded" : $self->{jcaptures}->{contentType}));
                        if (!((length($self->{jcaptures}->{body}) == 0)) && !((lc("GET") eq lc($connection->getRequestMethod())))) {
                            $connection->setDoOutput(1);
                            try {
                            my $output = $connection->getOutputStream(); try {
                                $output->write([unpack("C*", $self->{jcaptures}->{body})]);
                            } catch ($jresource_error) { die $jresource_error; } finally { $output->close() if defined $output; }
                            } catch ($exception) { die $exception; }
                        }
                        try {
                        my $input = $connection->getInputStream(); try {
                            my $data = 'java::io::ByteArrayOutputStream'->new();
                            my $buffer = [(0) x (4096)];
                            my $length = 0;
                            while ((($length = $input->read($buffer))) != -1) {
                                $data->write($buffer, 0, $length);
                            }
                            $self->{jouter}->{responses}->add('org::allbinary::game::canvas::Response'->new($self->{jcaptures}->{token}, $self->{jcaptures}->{result}, $data->toString("UTF-8"), $self->{jcaptures}->{continuation}));
                        } catch ($jresource_error) { die $jresource_error; } finally { $input->close() if defined $input; }
                        } catch ($exception) { die $exception; }
                    } catch ($exception) { die $exception; } finally {
                        $connection->disconnect();
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $problem = $jexception;
                    $self->{jouter}->{responses}->add('org::allbinary::game::canvas::Response'->new($self->{jcaptures}->{token}, $self->{jcaptures}->{error}, java::lang::Object::jstring($problem), $self->{jcaptures}->{continuation}));
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::game::canvas::GDInstructionState::AnonymousN169357'->can('new') ? 'org::allbinary::game::canvas::GDInstructionState::AnonymousN169357'->new() : bless({}, 'org::allbinary::game::canvas::GDInstructionState::AnonymousN169357'); $anonymous->{jouter} = $self; $anonymous->{jcaptures}->{token} = $token; $anonymous->{jcaptures}->{url} = $url; $anonymous->{jcaptures}->{body} = $body; $anonymous->{jcaptures}->{method} = $method; $anonymous->{jcaptures}->{contentType} = $contentType; $anonymous->{jcaptures}->{result} = $result; $anonymous->{jcaptures}->{error} = $error; $anonymous->{jcaptures}->{continuation} = $continuation; $anonymous
        }, "GD request");
        $worker->setDaemon(1);
        $worker->start();
}
{
    # The SwipeGesture extension tracks a single left button or touch in scene time.
    package org::allbinary::game::canvas::Swipe;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{enabled} = 0 unless exists $self->{enabled};
        $self->{active} = 0 unless exists $self->{active};
        $self->{pointer} = 0 unless exists $self->{pointer};
        $self->{start} = 0 unless exists $self->{start};
        $self->{end} = 0 unless exists $self->{end};
        $self->{endFrame} = -1;
        $self->{x} = 0 unless exists $self->{x};
        $self->{y} = 0 unless exists $self->{y};
        $self->{lastX} = 0 unless exists $self->{lastX};
        $self->{lastY} = 0 unless exists $self->{lastY};
        $self->{layer} = "";
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub begin {
        my ($self, $pointer, $point, $now) = @_;
            if (!($self->{enabled}) || $self->{active}) {
                return;
            }
            $self->{active} = 1;
            $self->{pointer} = $pointer;
            $self->{start} = $now;
            $self->{x} = $point->getX();
            $self->{y} = $point->getY();
            $self->{lastX} = $self->{x};
            $self->{lastY} = $self->{y};
    }
    

    sub move {
        my ($self, $pointer, $point, $ended, $now, $frame) = @_;
            if (!($self->{active}) || $pointer != $self->{pointer}) {
                return;
            }
            $self->{lastX} = $point->getX();
            $self->{lastY} = $point->getY();
            if ($ended) {
                $self->{active} = 0;
                $self->{end} = $now;
                $self->{endFrame} = $frame;
            }
    }
    

    sub measure {
        my ($self, $expression) = @_;
            my $dx = $self->{lastX} - $self->{x};
            my $dy = $self->{lastY} - $self->{y};
            my $length = POSIX::ceil('Math'->hypot($dx, $dy));
            for my $switch_value (join("", split(quotemeta("()"), join("", split(quotemeta("this.gdUtil."), do { my $js = $expression; my $jsb = rindex($expression, ":") + 1; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, -1)), -1))) {
                my $switch_start = 10;
                    $switch_start = 0 if $switch_value eq "StartPointX";
                    $switch_start = 1 if $switch_value eq "StartPointY";
                    $switch_start = 2 if $switch_value eq "EndPointX";
                    $switch_start = 3 if $switch_value eq "EndPointY";
                    $switch_start = 4 if $switch_value eq "DirectionX";
                    $switch_start = 5 if $switch_value eq "DirectionY";
                    $switch_start = 6 if $switch_value eq "DirectionNormX";
                    $switch_start = 7 if $switch_value eq "DirectionNormY";
                    $switch_start = 8 if $switch_value eq "Length";
                    $switch_start = 9 if $switch_value eq "Angle";
                if ($switch_start <= 0) {
                    return $self->{x};
                }
                if ($switch_start <= 1) {
                    return $self->{y};
                }
                if ($switch_start <= 2) {
                    return $self->{lastX};
                }
                if ($switch_start <= 3) {
                    return $self->{lastY};
                }
                if ($switch_start <= 4) {
                    return $dx;
                }
                if ($switch_start <= 5) {
                    return $dy;
                }
                if ($switch_start <= 6) {
                    return ($length == 0.0 ? 0 : do { my $jl = $dx; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                }
                if ($switch_start <= 7) {
                    return ($length == 0.0 ? 0 : do { my $jl = $dy; my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                }
                if ($switch_start <= 8) {
                    return $length;
                }
                if ($switch_start <= 9) {
                    return ((atan2($dy, $dx)) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 10) {
                    die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $expression);
                }
            }
    }
    

    sub average {
        my ($self, $diagonal) = @_;
            my $index = 'Math'->floorMod(java::lang::Object::jd2i(POSIX::floor(do { my $jl = $self->measure("Angle"); my $jr = (($diagonal ? 45 : 90)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + 0.5)), ($diagonal ? 8 : 4));
            return ($diagonal ? ["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"]->[$index] : ["RIGHT", "DOWN", "LEFT", "UP"]->[$index]);
    }
    

    sub value {
        my ($self, $function, $now) = @_;
            my $dx = $self->{lastX} - $self->{x};
            my $dy = $self->{lastY} - $self->{y};
            for my $switch_value (join("", split(quotemeta("this.gdUtil."), do { my $js = $function; my $jsb = rindex($function, ":") + 1; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, -1))) {
                my $switch_start = 9;
                    $switch_start = 0 if $switch_value eq "StartX";
                    $switch_start = 1 if $switch_value eq "StartY";
                    $switch_start = 2 if $switch_value eq "EndX";
                    $switch_start = 3 if $switch_value eq "EndY";
                    $switch_start = 4 if $switch_value eq "DistanceX";
                    $switch_start = 5 if $switch_value eq "DistanceY";
                    $switch_start = 6 if $switch_value eq "Distance";
                    $switch_start = 7 if $switch_value eq "Angle";
                    $switch_start = 8 if $switch_value eq "Duration";
                if ($switch_start <= 0) {
                    return $self->{x};
                }
                if ($switch_start <= 1) {
                    return $self->{y};
                }
                if ($switch_start <= 2) {
                    return ($self->{active} ? 0 : $self->{lastX});
                }
                if ($switch_start <= 3) {
                    return ($self->{active} ? 0 : $self->{lastY});
                }
                if ($switch_start <= 4) {
                    return ((((abs($dx)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($switch_start <= 5) {
                    return ((((abs($dy)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($switch_start <= 6) {
                    return sqrt($dx * $dx + $dy * $dy);
                }
                if ($switch_start <= 7) {
                    return ((atan2($dy, $dx)) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 8) {
                    return ((($self->{active} ? $now : $self->{end})) - $self->{start}) * 0.001;
                }
                if ($switch_start <= 9) {
                    die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $function);
                }
            }
    }
    

    sub direction {
        my ($self, $expected) = @_;
            my $dx = $self->{lastX} - $self->{x};
            my $dy = $self->{lastY} - $self->{y};
            return ($expected eq ((((((abs($dx)) & 4294967295) ^ 2147483648) - 2147483648) > ((((abs($dy)) & 4294967295) ^ 2147483648) - 2147483648) ? (($dx < 0 ? "Left" : "Right")) : (($dy < 0 ? "Up" : "Down"))) // "\x{110000}"));
    }
    }

{
    package org::allbinary::game::canvas::Orbit;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{quantity} = 0.0 unless exists $self->{quantity};
        $self->{speed} = 0.0 unless exists $self->{speed};
        $self->{radiusX} = 0.0 unless exists $self->{radiusX};
        $self->{radiusY} = 0.0 unless exists $self->{radiusY};
        $self->{spin} = 0.0 unless exists $self->{spin};
        $self->{angle} = 0.0 unless exists $self->{angle};
        $self->{depth} = 0 unless exists $self->{depth};
        $self->{fillGap} = 0 unless exists $self->{fillGap};
        $self->{offsets} = 'java::util::WeakHashMap'->new();
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    # throws Exception
    sub animate {
        my ($self, $state, $center, $factory, $seconds) = @_;
            my $children = 'java::util::ArrayList'->new();
            for (my $index = 0; $index < $factory->{instances}->size(); $index++) {
                my $child = $factory->{instances}->get($index);
                if (!($child->isDestroyed()) && $center->{linkedGDGameLayerList}->contains($child)) {
                    $children->add($child);
                }
            }
            my $count = List::Util::max(0, java::lang::Object::jd2i($self->{quantity}));
            my $changed = $count != $children->size();
            while ($children->size() > $count) {
                my $removed = $children->remove((((($children->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
                $center->{linkedGDGameLayerList}->remove($removed);
                $removed->{linkedGDGameLayerList}->remove($center);
                $self->{offsets}->remove($removed);
                $removed->setDestroyed(1);
            }
            while ($children->size() < $count) {
                my $child = $factory->create($state, $center->getXP(), $center->getYP(), $center->{gdObject}->{gdLayerName});
                $center->{linkedGDGameLayerList}->add($child);
                $child->{linkedGDGameLayerList}->add($center);
                $children->add($child);
            }
            $self->{angle} = java::lang::Object::jdrem(($self->{angle} + $self->{speed} * $seconds), 360.0);
            for (my $index = 0; $index < $count; $index++) {
                my $child = $children->get($index);
                if (!($self->{offsets}->containsKey($child)) || ($changed && $self->{fillGap})) {
                    $self->{offsets}->put($child, do { my $jl = 360.0 * ((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $count; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                }
                my $radians = (((0 + $self->{angle}) + $self->{offsets}->get($child)) * 3.14159265358979 / 180);
                my $x = (((($center->getXP() + int(java::lang::Object::jround_long(((((($center->{gdObject}->{width} - $child->{gdObject}->{width}) & 4294967295) ^ 2147483648) - 2147483648)) * 0.5 + $self->{radiusX} * cos($radians)))) & 4294967295) ^ 2147483648) - 2147483648);
                my $y = (((($center->getYP() + int(java::lang::Object::jround_long(((((($center->{gdObject}->{height} - $child->{gdObject}->{height}) & 4294967295) ^ 2147483648) - 2147483648)) * 0.5 + $self->{radiusY} * sin($radians)))) & 4294967295) ^ 2147483648) - 2147483648);
                my $z = (((($center->getZP() + $self->{depth}) & 4294967295) ^ 2147483648) - 2147483648);
                my $reorder = $child->getZP() != $z;
                $child->setPosition($x, $y, $z);
                $child->{gdObject}->{zOrder} = $z;
                $child->updateGDObject(0);
                if ($reorder) {
                    $state->updateDepth($child);
                }
                if ($self->{spin} != 0.0) {
                    $state->{eventForces}->rotate($child, $self->{spin} * $seconds);
                }
            }
    }
    }

{
    package org::allbinary::game::canvas::Drag;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{layer} = undef unless exists $self->{layer};
        $self->{behavior} = undef unless exists $self->{behavior};
        $self->{offsetX} = 0 unless exists $self->{offsetX};
        $self->{offsetY} = 0 unless exists $self->{offsetY};
    }
    

    sub new {
        my ($class, $layer, $behavior, $x, $y) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{layer} = $layer;
            $self->{behavior} = $behavior;
            $self->{offsetX} = (((($x - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{offsetY} = (((($y - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::DragOrigin;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{anyType} = undef unless exists $self->{anyType};
        $self->{behavior} = undef unless exists $self->{behavior};
        $self->{x} = 0 unless exists $self->{x};
        $self->{y} = 0 unless exists $self->{y};
    }
    

    sub new {
        my ($class, $layer, $behavior) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{anyType} = $layer->{gdObject};
            $self->{behavior} = $behavior;
            $self->{x} = $layer->getXP();
            $self->{y} = $layer->getYP();
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::OrientationSource;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        return $self;
    }
    

    sub update {
        my ($self, $state, $listening) = @_;
    }
    }

{
    package org::allbinary::game::canvas::ObjectTimer;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{start} = 0 unless exists $self->{start};
        $self->{pausedAt} = -1;
    }
    

    sub new {
        my ($class, $now) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{start} = $now;
        return $self;
    }
    

    sub elapsed {
        my ($self, $now) = @_;
            return (($self->{pausedAt} < 0 ? $now : $self->{pausedAt})) - $self->{start};
    }
    }

{
    package org::allbinary::game::canvas::DeferredCall;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{due} = 0 unless exists $self->{due};
        $self->{action} = undef unless exists $self->{action};
    }
    

    sub new {
        my ($class, $due, $action) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{due} = $due;
            $self->{action} = $action;
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::LinkedPress;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{slots} = undef unless exists $self->{slots};
        $self->{sourceSlot} = 0 unless exists $self->{sourceSlot};
        $self->{targetSlot} = 0 unless exists $self->{targetSlot};
        $self->{previousSource} = undef unless exists $self->{previousSource};
        $self->{previousTarget} = undef unless exists $self->{previousTarget};
        $self->{previousPicks} = undef unless exists $self->{previousPicks};
    }
    

    sub new {
        my ($class, $slots, $sourceSlot, $targetSlot, $picks) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{slots} = $slots;
            $self->{sourceSlot} = $sourceSlot;
            $self->{targetSlot} = $targetSlot;
            $self->{previousSource} = $slots->[$sourceSlot];
            $self->{previousTarget} = $slots->[$targetSlot];
            $self->{previousPicks} = 'java::util::HashMap'->new($picks);
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Attachment;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{base} = undef unless exists $self->{base};
        $self->{dx} = 0 unless exists $self->{dx};
        $self->{dy} = 0 unless exists $self->{dy};
        $self->{start} = 0 unless exists $self->{start};
        $self->{offset} = 0 unless exists $self->{offset};
        $self->{baseX} = 0.0 unless exists $self->{baseX};
        $self->{baseY} = 0.0 unless exists $self->{baseY};
        $self->{lastX} = 0.0 unless exists $self->{lastX};
        $self->{lastY} = 0.0 unless exists $self->{lastY};
    }
    

    sub new {
        my ($class, $child, $base) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{base} = $base;
            $self->{start} = $base->{gdObject}->Angle();
            $self->{baseX} = java::lang::Object::jfmax(0.0001, abs($base->{gdObject}->{scaleX}));
            $self->{baseY} = java::lang::Object::jfmax(0.0001, abs($base->{gdObject}->{scaleY}));
            $self->{lastX} = $self->{baseX};
            $self->{lastY} = $self->{baseY};
            $self->{offset} = $child->{gdObject}->Angle() - $self->{start};
            $self->{dx} = (((($child->{gdObject}->CenterX() - $base->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{dy} = (((($child->{gdObject}->CenterY() - $base->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
        return $self;
    }
    

    # throws Exception
    sub apply {
        my ($self, $child) = @_;
            my $angle = $self->{base}->{gdObject}->Angle();
            my $radians = (($angle - $self->{start}) * 3.14159265358979 / 180);
            my $cos = cos($radians);
            my $sin = sin($radians);
            my $sx = java::lang::Object::jfmax(0.0001, abs($self->{base}->{gdObject}->{scaleX}));
            my $sy = java::lang::Object::jfmax(0.0001, abs($self->{base}->{gdObject}->{scaleY}));
            my $dx = do { my $jl = $self->{dx} * $sx; my $jr = $self->{baseX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $dy = do { my $jl = $self->{dy} * $sy; my $jr = $self->{baseY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if ($sx != $self->{lastX} || $sy != $self->{lastY}) {
                do { my $jo = $child->{gdObject}; $jo->{scaleX} *= $sx / $self->{lastX} };
                do { my $jo = $child->{gdObject}; $jo->{scaleY} *= $sy / $self->{lastY} };
                $child->updateSize();
                $self->{lastX} = $sx;
                $self->{lastY} = $sy;
            }
            $child->setPosition((((($self->{base}->{gdObject}->CenterX() + int(java::lang::Object::jround_long($dx * $cos - $dy * $sin)) - int($child->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{base}->{gdObject}->CenterY() + int(java::lang::Object::jround_long($dx * $sin + $dy * $cos)) - int($child->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648), $child->getZP());
            $child->{gdObject}->setAngle(((int(((((($angle + $self->{offset}) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $child);
            $child->updateGDObject(0);
    }
    }

{
    package org::allbinary::game::canvas::Fade;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{channels} = undef unless exists $self->{channels};
        $self->{index} = 0 unless exists $self->{index};
        $self->{channel} = undef unless exists $self->{channel};
        $self->{initial} = 0 unless exists $self->{initial};
        $self->{target} = 0 unless exists $self->{target};
        $self->{start} = int(Time::HiRes::time() * 1000);
        $self->{duration} = 0 unless exists $self->{duration};
    }
    

    sub new {
        my ($class, $channels, $index, $target, $duration) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{channels} = $channels;
            $self->{index} = $index;
            $self->{channel} = $channels->get($index);
            $self->{initial} = $self->{channel}->{volume};
            $self->{target} = List::Util::max(0, List::Util::min(100, $target));
            $self->{duration} = $duration;
        return $self;
    }
    

    sub step {
        my ($self, $now) = @_;
            if (!java::lang::Object::jsame($self->{channels}->get($self->{index}), $self->{channel})
            ) {
                return 1;
            }
            my $ratio = ($self->{duration} <= 0 ? 1 : List::Util::min(1, List::Util::max(0, $now - $self->{start}) / $self->{duration}));
            my $volume = int(java::lang::Object::jround_long($self->{initial} + ((((($self->{target} - $self->{initial}) & 4294967295) ^ 2147483648) - 2147483648)) * $ratio));
            $self->{channel}->setVolume($volume);
            $self->{channel}->{volumeFraction} = 0;
            return $ratio >= 1.0;
    }
    }

{
    package org::allbinary::game::canvas::Response;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{generation} = 0 unless exists $self->{generation};
        $self->{destination} = undef unless exists $self->{destination};
        $self->{body} = undef unless exists $self->{body};
        $self->{continuation} = undef unless exists $self->{continuation};
    }
    

    sub new {
        my ($class, $generation, $destination, $body, $continuation) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{continuation} = $continuation;
            $self->{generation} = $generation;
            $self->{destination} = $destination;
            $self->{body} = $body;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
use java::io::InputStream ();
# use java::io::OutputStream ();
# use java::net::HttpURLConnection ();
# use java::net::URL ();
use java::util::ArrayList ();
use java::util::ArrayDeque ();
use java::util::HashMap ();
use java::util::Iterator ();
use java::util::HashSet ();
use java::util::Random ();
use java::util::WeakHashMap ();
use java::util::concurrent::ConcurrentLinkedQueue ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
use org::allbinary::game::layer::GDStrokeSurface ();
# lazy: use org::allbinary::game::layer::GDLightMap ();
# lazy: use org::allbinary::game::layer::GDRichText ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::layer::GDViewControl ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
use org::allbinary::game::layer::GDButtonEffect ();
use org::allbinary::game::layer::GDBitmapText ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDPointer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::json::me::JSONTokener ();
# lazy: use org::allbinary::game::canvas::GDDialogueTree ();
# lazy: use org::allbinary::game::canvas::GDInstructionVariables ();
# lazy: use org::allbinary::game::canvas::GDQuestUI ();
# lazy: use org::allbinary::game::canvas::GDVoiceRecognition ();
# lazy: use org::allbinary::game::canvas::GDCurvePath ();
# lazy: use org::allbinary::game::canvas::GDPanelControls ();
# lazy: use org::allbinary::game::canvas::GDEventForces ();
# lazy: use org::allbinary::game::canvas::GDObjectSpawner ();
# lazy: use org::allbinary::game::canvas::GDNoise2D ();
# lazy: use org::allbinary::game::canvas::GDFieldPath ();
# lazy: use org::allbinary::game::canvas::GDRelativePointer ();
# lazy: use org::allbinary::game::canvas::GDSceneSave ();
# lazy: use org::allbinary::game::canvas::GDFlock ();
# lazy: use org::allbinary::game::canvas::GDDeviceVibration ();
# lazy: use org::allbinary::game::canvas::GDPositionTweens ();
# lazy: use org::allbinary::game::canvas::GDTopDownMotion ();
# lazy: use org::allbinary::game::canvas::GDRoomCamera ();
# lazy: use org::allbinary::game::canvas::GDRtsSelection ();
# lazy: use org::allbinary::game::canvas::GDPathMotion ();
# lazy: use org::allbinary::game::canvas::GDFlash ();
# lazy: use org::allbinary::game::canvas::GDPlatformMotion ();
# lazy: use org::allbinary::game::canvas::GDHedgehogMotion ();
# lazy: use org::allbinary::game::canvas::GDJointConnector ();
# lazy: use org::allbinary::game::canvas::GDPhysicsWorld ();
# lazy: use org::allbinary::game::canvas::GDInstruction ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();
# lazy: use org::allbinary::game::canvas::GDInstanceSelection ();
# lazy: use org::allbinary::game::canvas::GDInstructionOperands ();
use java::lang::System ();
use java::lang::Thread ();

1;

