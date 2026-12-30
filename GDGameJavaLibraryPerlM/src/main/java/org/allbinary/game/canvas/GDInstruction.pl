# Generated Code Do Not Modify

# One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
package org::allbinary::game::canvas::GDInstruction;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Time::HiRes ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::canvas::GDInstructionOperands';

our $NO_PICK = [(undef) x (0)];
tie our $NO_ORBIT, 'java::lang::LazyStatic', sub { do { java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionState'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Orbit'} // java::lang::Object::jload('org::allbinary::game::canvas::Orbit'))->new() } };
our $NO_RECOLOR_IMAGES = [map { [(undef) x (0)] } 1 .. (0)];
our $NO_RECOLOR_NAMES = [map { [(undef) x (0)] } 1 .. (0)];
tie our $NO_SAVE_BINDINGS, 'java::lang::LazyStatic', sub { do { java::lang::Object::jload('org::allbinary::game::canvas::GDSceneSave'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Definition'} // java::lang::Object::jload('org::allbinary::game::canvas::Definition'))->new() } };
our $NO_TESTER_CONTROLS = [map { [(undef) x (0)] } 1 .. (0)];
our $NO_DEFAULTS = [(undef) x (0)];
our $NO_HEALTH_DEFAULTS = [map { [(undef) x (0)] } 1 .. (0)];
our $NO_CONTACT = [(0.0) x (0)];
our $BOMB_CELL = 48;
our $BOMB_CLEARANCE = 59;
our $BOMB_DEPTH = 10;
our $NO_MASKS = [(undef) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{type} = undef unless exists $self->{type};
    $self->{parameters} = undef unless exists $self->{parameters};
    $self->{inverted} = 0 unless exists $self->{inverted};
    $self->{channels} = undef unless exists $self->{channels};
    $self->{creationBindings} = 'java::util::ArrayList'->new();
    $self->{orbitDefaults} = $org::allbinary::game::canvas::GDInstruction::NO_ORBIT;
    $self->{namedObjects} = 'java::util::HashMap'->new();
    $self->{dungeonImages} = 'java::util::HashMap'->new();
    $self->{sliceImages} = 'java::util::HashMap'->new();
    $self->{recolorImages} = $org::allbinary::game::canvas::GDInstruction::NO_RECOLOR_IMAGES;
    $self->{recolorNames} = $org::allbinary::game::canvas::GDInstruction::NO_RECOLOR_NAMES;
    $self->{targetCollision} = -1;
    $self->{maskAnchorX} = 0.0 unless exists $self->{maskAnchorX};
    $self->{maskAnchorY} = 0.0 unless exists $self->{maskAnchorY};
    $self->{collisionContext} = $org::allbinary::game::canvas::GDInstruction::NO_PICK;
    $self->{createSource} = $org::allbinary::game::canvas::GDInstruction::NO_PICK;
    $self->{collisionActionOffset} = -1;
    $self->{choiceBounds} = [(0) x (0)];
    $self->{choiceName} = "";
    $self->{selectionBoxes} = [(undef) x (0)];
    $self->{boxColor} = 0 unless exists $self->{boxColor};
    $self->{drawingStyle} = 0 unless exists $self->{drawingStyle};
    $self->{roomView} = 0 unless exists $self->{roomView};
    $self->{initialMotionSetting} = 0.0 unless exists $self->{initialMotionSetting};
    $self->{floodTiles} = [(undef) x (0)];
    $self->{bubble} = ($org::allbinary::game::layer::GDChatBubble::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDChatBubble', 'NONE'));
    $self->{bubbleText} = [(undef) x (0)];
    $self->{bubbleInitial} = [(undef) x (0)];
    $self->{resultNode} = -1;
    $self->{saveBindings} = $org::allbinary::game::canvas::GDInstruction::NO_SAVE_BINDINGS;
    $self->{sceneConditionArguments} = -1;
    $self->{noticeDistance} = 0.0 unless exists $self->{noticeDistance};
    $self->{noticeSeconds} = 0.0 unless exists $self->{noticeSeconds};
    $self->{directoryResult} = "";
    $self->{testerControls} = $org::allbinary::game::canvas::GDInstruction::NO_TESTER_CONTROLS;
    $self->{testerWidth} = 0 unless exists $self->{testerWidth};
    $self->{testerHeight} = 0 unless exists $self->{testerHeight};
    $self->{testerSceneWidth} = 0 unless exists $self->{testerSceneWidth};
    $self->{testerSceneHeight} = 0 unless exists $self->{testerSceneHeight};
    $self->{absorptionSource} = -1;
    $self->{absorptionTarget} = -1;
    $self->{numberFilters} = 'java::util::ArrayList'->new();
    $self->{stringFilters} = 'java::util::ArrayList'->new();
    $self->{captionFilters} = 'java::util::ArrayList'->new();
    $self->{behaviorExpressions} = 'java::util::HashMap'->new();
    $self->{behaviorAction} = 0 unless exists $self->{behaviorAction};
    $self->{behaviorDefaults} = $org::allbinary::game::canvas::GDInstruction::NO_DEFAULTS;
    $self->{accumulatedForce} = 0 unless exists $self->{accumulatedForce};
    $self->{healthDefaults} = $org::allbinary::game::canvas::GDInstruction::NO_HEALTH_DEFAULTS;
    $self->{swipeSeconds} = 0.0 unless exists $self->{swipeSeconds};
    $self->{swipeDistance} = 0.0 unless exists $self->{swipeDistance};
    $self->{pointerFilter} = 0 unless exists $self->{pointerFilter};
    $self->{buttonFilter} = "";
    $self->{buttonInverted} = 0 unless exists $self->{buttonInverted};
    $self->{originX} = 0.0 unless exists $self->{originX};
    $self->{originY} = 0.0 unless exists $self->{originY};
    $self->{objectSlot} = -1;
    $self->{createdOrbitTarget} = 0 unless exists $self->{createdOrbitTarget};
    $self->{fieldCellWidth} = 0 unless exists $self->{fieldCellWidth};
    $self->{fieldCellHeight} = 0 unless exists $self->{fieldCellHeight};
    $self->{newestStackMember} = 0 unless exists $self->{newestStackMember};
    $self->{platformCollisionSelection} = 0 unless exists $self->{platformCollisionSelection};
    $self->{collisionSlot} = -1;
    $self->{iteratedCollisionTarget} = 0 unless exists $self->{iteratedCollisionTarget};
    $self->{pairSelection} = 0 unless exists $self->{pairSelection};
    $self->{movingPair} = 0 unless exists $self->{movingPair};
    $self->{pairFrame} = -1;
    $self->{previousPairX} = 0 unless exists $self->{previousPairX};
    $self->{previousPairY} = 0 unless exists $self->{previousPairY};
    $self->{unlinkOnDelete} = 0 unless exists $self->{unlinkOnDelete};
    $self->{cameraPointer} = -1;
    $self->{previousPointerX} = 0 unless exists $self->{previousPointerX};
    $self->{previousPointerY} = 0 unless exists $self->{previousPointerY};
    $self->{distanceTargets} = 0 unless exists $self->{distanceTargets};
    $self->{spawnTarget} = [(undef) x (1)];
    $self->{rayMasks} = $org::allbinary::game::canvas::GDInstruction::NO_MASKS;
}


sub new {
    my ($class, $scene, $game, $channels, $type, $inverted, $parameters) = @_;
    @{$java::lang::Object::jpre{$class}}{'inverted', 'targetCollision', 'maskAnchorX', 'maskAnchorY', 'collisionActionOffset', 'boxColor', 'drawingStyle', 'roomView', 'initialMotionSetting', 'resultNode', 'sceneConditionArguments', 'noticeDistance', 'noticeSeconds', 'testerWidth', 'testerHeight', 'testerSceneWidth', 'testerSceneHeight', 'absorptionSource', 'absorptionTarget', 'behaviorAction', 'accumulatedForce', 'swipeSeconds', 'swipeDistance', 'pointerFilter', 'buttonInverted', 'originX', 'originY', 'objectSlot', 'createdOrbitTarget', 'fieldCellWidth', 'fieldCellHeight', 'newestStackMember', 'platformCollisionSelection', 'collisionSlot', 'iteratedCollisionTarget', 'pairSelection', 'movingPair', 'pairFrame', 'previousPairX', 'previousPairY', 'unlinkOnDelete', 'cameraPointer', 'previousPointerX', 'previousPointerY', 'distanceTargets'} = (0, 0, 0.0, 0.0, 0, 0, 0, 0, 0.0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0, 0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($scene, $game);
    _init_fields($self);
        # super(...) made $self above
        $self->{type} = $type;
        if (("DialogueTree::KeyPressed" eq ($type // "\x{110000}")) || ("DialogueTree::KeyReleased" eq ($type // "\x{110000}")) || ("KeyFromTextPressed" eq ($type // "\x{110000}")) || ("KeyFromTextReleased" eq ($type // "\x{110000}")) || ("AnyKeyPressed" eq ($type // "\x{110000}")) || ("AnyKeyReleased" eq ($type // "\x{110000}"))) {
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameInputProcessor'))->registerLetterInput($scene);
        }
        $self->{inverted} = $inverted;
        $self->{channels} = $channels;
        $self->{parameters} = $parameters;
    return $self;
}


sub withDungeonObject {
    my ($self, $name, $image, $binding) = @_;
    return $self->SUPER::withDungeonObject(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::withDungeonObject');
        $self->{dungeonImages}->put($name, $image);
        return $self->withNamedObject($name, $binding);
}


sub withRecolorFrames {
    my ($self, $names) = @_;
    return $self->SUPER::withRecolorFrames(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withRecolorFrames');
        $self->{recolorNames} = $names;
        return $self;
}


# throws Exception
sub recolor {
    my ($self, $layer) = @_;
    return $self->SUPER::recolor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::recolor');
        if (scalar(@{$self->{recolorImages}}) == 0) {
            if (scalar(@{$self->{recolorNames}}) == 0) {
                die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Missing Recolorizer frames " . ($layer->{gdObject}->{name} // 'null'));
            }
            my $images = [(undef) x (scalar(@{$self->{recolorNames}}))];
            for (my $i = 0; $i < scalar(@{$self->{recolorNames}}); $i++) {
                my $names = $self->{recolorNames}->[$i];
                if (scalar(@{$names}) == 0) {
                    die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Empty Recolorizer animation " . $i);
                }
                $images->[$i] = [(undef) x (scalar(@{$names}))];
                for (my $j = 0; $j < scalar(@{$names}); $j++) {
                    do { my $ja = $images->[$i]; my $ji = $j; $ja->[$ji] = $self->{state}->worldImage($names->[$j])->[0] };
                }
            }
            $self->{recolorImages} = $images;
        }
        my $from = 'org::allbinary::game::canvas::GDInstruction'->tintColor($self->s(2));
        my $to = ((index($self->p(3), "RandomColor::") >= 0) ? $self->{util}->Random(0xffffff) : 'org::allbinary::game::canvas::GDInstruction'->tintColor($self->s(3)));
        $layer->{recolorizer} = 'org::allbinary::game::canvas::GDRecolorizer'->new(do { my $jc = $layer->{recolorizer}; $jc }, do { my $jc = $self->{recolorImages}; $jc }, do { java::lang::Object::jload('org::allbinary::game::canvas::GDRecolorizer'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Rule'} // java::lang::Object::jload('org::allbinary::game::canvas::Rule'))->new($from, $to, $self->n(4), $self->n(5), $self->n(6)) });
}


sub withSliceSource {
    my ($self, $name, $resource) = @_;
    return $self->SUPER::withSliceSource(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withSliceSource');
        $self->{sliceImages}->put($name, $resource);
        return $self;
}


# throws Exception
sub sliceObjects {
    my ($self, $picked) = @_;
    return $self->SUPER::sliceObjects(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::sliceObjects');
        my $factory = $self->{namedObjects}->get($self->p(2));
        if (!defined($factory)) {
            return 0;
        }
        $self->collect($self->p(1), $self->{selection});
        if ($self->{selection}->isEmpty()) {
            return 0;
        }
        my $source = $self->sourceLayer($self->{selection});
        if (!defined($source) || !($source->isVisible())) {
            return 0;
        }
        my $path = $self->{sliceImages}->get($source->{gdObject}->{name});
        if (!defined($path) || (length($path) == 0)) {
            return 0;
        }
        my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($path);
        my $width = $source->{gdObject}->{width};
        my $height = $source->{gdObject}->{height};
        my $columns = List::Util::max(1, java::lang::Object::jd2i($self->n(3)));
        my $rows = List::Util::max(1, java::lang::Object::jd2i($self->n(((length($self->p(6)) == 0) ? 4 : 6))));
        my $dx = List::Util::max(1, java::lang::Object::jround_int(do { my $jl = $width; my $jr = $columns; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        my $dy = List::Util::max(1, java::lang::Object::jround_int(do { my $jl = $height; my $jr = $rows; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        my $pixels = [(0) x ((((($image->getWidth() * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($pixels, 0, $image->getWidth(), 0, 0, $image->getWidth(), $image->getHeight());
        my $surface = [($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->_new1_2(($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createRGBImage([((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648)], 1, 1, 1))];
        my $created = 0;
        for (my $y = 0; $y < $height; $y = (((($y + ($dy)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $h = List::Util::min((((($height - $y) & 4294967295) ^ 2147483648) - 2147483648), $dy);
            my $scan = ((((((((int(((((((((($y + int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648)) * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648) / $height)) & 4294967295) ^ 2147483648) - 2147483648) * $image->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $x = 0; $x < $width; $x = (((($x + ($dx)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $w = List::Util::min((((($width - $x) & 4294967295) ^ 2147483648) - 2147483648), $dx);
                my $pixel = $pixels->[$scan + ((((int(((((((((($x + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648)) * $image->getWidth()) & 4294967295) ^ 2147483648) - 2147483648) / $width)) & 4294967295) ^ 2147483648) - 2147483648)];
                if ((((($pixel) & 4294967295) >> 24)) == 0) {
                    next;
                }
                my $part = $factory->create(do { my $jc = $self->{state}; $jc }, (((($source->{gdObject}->X() + $x) & 4294967295) ^ 2147483648) - 2147483648), (((($source->{gdObject}->Y() + $y) & 4294967295) ^ 2147483648) - 2147483648), $source->{gdObject}->{gdLayerName});
                $part->{gdObject}->updateSize($w, $h);
                $part->updateSize();
                $part->{worldImage} = $surface;
                do { my $jo = $part->{gdObject}; $jo->{basicColor} = $self->{util}->createTint($pixel) };
                $part->setBasicColor($part->{gdObject}->{basicColor});
                $part->{linkedGDGameLayerList}->add($source);
                $source->{linkedGDGameLayerList}->add($part);
                $self->pick($picked, $part);
                $created = 1;
            }
        }
        return $created;
}


sub withNamedObject {
    my ($self, $name, $binding) = @_;
    return $self->SUPER::withNamedObject(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withNamedObject');
        $self->{namedObjects}->put($name, $binding);
        return $self;
}


sub withMaskAnchor {
    my ($self, $x, $y) = @_;
    return $self->SUPER::withMaskAnchor(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withMaskAnchor');
        $self->{maskAnchorX} = $x;
        $self->{maskAnchorY} = $y;
        return $self;
}


sub withCreateSource {
    my ($self, $context) = @_;
    return $self->SUPER::withCreateSource(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withCreateSource');
        $self->{createSource} = $context;
        return $self;
}


sub withCollisionActionContext {
    my ($self, $context, $secondOffset) = @_;
    return $self->SUPER::withCollisionActionContext(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withCollisionActionContext');
        $self->{collisionContext} = $context;
        $self->{collisionActionOffset} = $secondOffset;
        return $self;
}


sub withCollisionTargets {
    my ($self, $node, $context) = @_;
    return $self->SUPER::withCollisionTargets(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withCollisionTargets');
        $self->{targetCollision} = $node;
        $self->{collisionContext} = $context;
        return $self;
}


sub withChoices {
    my ($self, $name, $bounds) = @_;
    return $self->SUPER::withChoices(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withChoices');
        $self->{choiceName} = $name;
        $self->{choiceBounds} = $bounds;
        return $self;
}


sub withDrawingStyle {
    my ($self) = @_;
    return $self->SUPER::withDrawingStyle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withDrawingStyle');
        $self->{drawingStyle} = 1;
        return $self;
}


sub withSelectionBox {
    my ($self, $binding, $color) = @_;
    return $self->SUPER::withSelectionBox(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withSelectionBox');
        $self->{selectionBoxes} = [$binding];
        $self->{boxColor} = $color;
        return $self;
}


# throws Exception
sub gridCell {
    my ($self) = @_;
    return $self->SUPER::gridCell(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::gridCell');
        my $snap = ($self->{type} eq "TileMapTools::SnapOnTile");
        my $remove = ($self->{type} eq "TileMapTools::RemoveTileAtObject");
        my $cursorIndex = ($snap || $remove ? 1 : 3);
        $self->collect($self->p($cursorIndex), $self->{selection});
        my $maps = 'java::util::ArrayList'->new();
        $self->collect($self->p((((($cursorIndex + 1) & 4294967295) ^ 2147483648) - 2147483648)), $maps);
        if ($maps->isEmpty() || $self->{selection}->isEmpty()) {
            return 0;
        }
        my $map = $maps->get(0);
        my $cursor = $self->sourceLayer($self->{selection});
        my $cell = $map->{grid}->at($map, $cursor);
        if ($snap) {
            $map->{grid}->snap($map, $cursor, $cell);
        } elsif ($remove) {
            $map->{grid}->set($map, $cell, -1);
        } elsif (($self->{type} eq "TileMapTools::TileIdAtObject")) {
            return do { my $jc = $self->{inverted}; $jc } != ($cell >= 0 && $self->matches($map->{grid}->id($cell), 1));
        } else {
            $map->{grid}->set($map, $cell, java::lang::Object::jd2i($self->adjusted($map->{grid}->id($cell), 1)));
        }
        return 1;
}


sub withMotionSetting {
    my ($self, $initial) = @_;
    return $self->SUPER::withMotionSetting(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withMotionSetting');
        $self->{initialMotionSetting} = $initial;
        return $self;
}


sub withRoomView {
    my ($self) = @_;
    return $self->SUPER::withRoomView(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withRoomView');
        $self->{roomView} = 1;
        return $self;
}


sub withFloodTiles {
    my ($self, $tiles) = @_;
    return $self->SUPER::withFloodTiles(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withFloodTiles');
        $self->{floodTiles} = [$tiles];
        return $self;
}


sub withBubbleText {
    my ($self, $binding, $initial) = @_;
    return $self->SUPER::withBubbleText(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withBubbleText');
        my $count = scalar(@{$self->{bubbleText}});
        my $labels = [(undef) x ((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        my $initialValues = [(undef) x ((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        java::lang::System::arraycopy($self->{bubbleText}, 0, $labels, 0, $count);
        java::lang::System::arraycopy($self->{bubbleInitial}, 0, $initialValues, 0, $count);
        $labels->[$count] = $binding;
        $initialValues->[$count] = $initial;
        $self->{bubbleText} = $labels;
        $self->{bubbleInitial} = $initialValues;
        return $self;
}


sub withBubbleColor {
    my ($self, $background, $tag) = @_;
    return $self->SUPER::withBubbleColor(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withBubbleColor');
        $self->{bubble} = 'org::allbinary::game::layer::GDChatBubble'->new($background, $tag);
        return $self;
}


# throws Exception
sub bubbleString {
    my ($self, $index) = @_;
    return $self->SUPER::bubbleString(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::bubbleString');
        if ($index >= scalar(@{$self->{bubbleText}})) {
            return "";
        }
        my $label = $self->{bubbleText}->[$index];
        if ($label->{instances}->size() == 0) {
            my $layer = $label->create(do { my $jc = $self->{state}; $jc }, 0, 0, $self->s(5));
            $layer->setText($self->{bubbleInitial}->[$index]);
        }
        my $layer = $label->{instances}->get(0);
        if ($index == 0) {
            $layer->{chatBubble} = $self->{bubble};
        } else {
            $self->{bubble}->nameLayer($layer);
            $layer->{gdObject}->setX_jsig_INT(((((((((-($layer->{gdObject}->{width})) & 4294967295) ^ 2147483648) - 2147483648) - 32) & 4294967295) ^ 2147483648) - 2147483648));
            $layer->updatePosition();
        }
        return $layer->Text();
}


sub withSatellite {
    my ($self, $binding) = @_;
    return $self->SUPER::withSatellite(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withSatellite');
        $self->{creationBindings}->add($binding);
        return $self;
}


sub withOrbit {
    my ($self, $quantity, $speed, $radiusX, $radiusY, $spin, $offset, $depth, $fillGap) = @_;
    return $self->SUPER::withOrbit(@_[1..$#_]) if (@_ != 9) && __PACKAGE__->can('SUPER::withOrbit');
        my $defaults = do { java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionState'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Orbit'} // java::lang::Object::jload('org::allbinary::game::canvas::Orbit'))->new() };
        $defaults->{quantity} = $quantity;
        $defaults->{speed} = $speed;
        $defaults->{radiusX} = $radiusX;
        $defaults->{radiusY} = $radiusY;
        $defaults->{spin} = $spin;
        $defaults->{angle} = $offset;
        $defaults->{depth} = java::lang::Object::jd2i($depth);
        $defaults->{fillGap} = $fillGap;
        $self->{orbitDefaults} = $defaults;
        return $self;
}


# throws Exception
sub orbit {
    my ($self, $layer) = @_;
    return $self->SUPER::orbit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::orbit');
        if (!($self->{state}->{orbits}->containsKey($layer))) {
            $self->{state}->{orbits}->put($layer, 'java::util::HashMap'->new());
        }
        my $behaviors = $self->{state}->{orbits}->get($layer);
        my $name = $self->p(1);
        if (!($behaviors->containsKey($name))) {
            my $defaults = $self->{orbitDefaults};
            my $initial = do { java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionState'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Orbit'} // java::lang::Object::jload('org::allbinary::game::canvas::Orbit'))->new() };
            $initial->{quantity} = $defaults->{quantity};
            $initial->{speed} = $defaults->{speed};
            $initial->{radiusX} = $defaults->{radiusX};
            $initial->{radiusY} = $defaults->{radiusY};
            $initial->{spin} = $defaults->{spin};
            $initial->{angle} = $defaults->{angle};
            $initial->{depth} = $defaults->{depth};
            $initial->{fillGap} = $defaults->{fillGap};
            $behaviors->put($name, $initial);
        }
        my $orbit = $behaviors->get($name);
        for my $switch_value (do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }) {
            my $switch_start = 6;
                $switch_start = 0 if $switch_value eq "SetRadiusX";
                $switch_start = 1 if $switch_value eq "SetRadiusY";
                $switch_start = 2 if $switch_value eq "SetQuantity";
                $switch_start = 3 if $switch_value eq "SetOrbitAngularSpeed";
                $switch_start = 4 if $switch_value eq "SetSpiningSpeed";
                $switch_start = 5 if $switch_value eq "AnimateOrbitingObjects";
            if ($switch_start <= 0) {
                $orbit->{radiusX} = $self->adjusted($orbit->{radiusX}, 2);
                last;
            }
            if ($switch_start <= 1) {
                $orbit->{radiusY} = $self->adjusted($orbit->{radiusY}, 2);
                last;
            }
            if ($switch_start <= 2) {
                $orbit->{quantity} = $self->adjusted($orbit->{quantity}, 2);
                last;
            }
            if ($switch_start <= 3) {
                $orbit->{speed} = $self->adjusted($orbit->{speed}, 2);
                last;
            }
            if ($switch_start <= 4) {
                $orbit->{spin} = $self->adjusted($orbit->{spin}, 2);
                last;
            }
            if ($switch_start <= 5) {
                if (!($self->{creationBindings}->isEmpty())) {
                    $orbit->animate(do { my $jc = $self->{state}; $jc }, $layer, $self->{creationBindings}->get(0), $self->{util}->TimeDelta());
                }
                last;
            }
            if ($switch_start <= 6) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $self->{type});
            }
        }
}


sub withJoystick {
    my ($self, $binding) = @_;
    return $self->SUPER::withJoystick(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withJoystick');
        $self->{creationBindings}->add($binding);
        return $self;
}


sub withPoint {
    my ($self, $x, $y) = @_;
    return $self->SUPER::withPoint(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withPoint');
        $self->{pointOffsetX} = $x;
        $self->{pointOffsetY} = $y;
        return $self;
}


sub withInstanceFilters {
    my ($self, $outputNode, $inputs) = @_;
    return $self->SUPER::withInstanceFilters(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withInstanceFilters');
        if ($outputNode >= 0) {
            $self->{resultNode} = $outputNode;
        }
        if (scalar(@{$self->{instanceFilters}}) == 0) {
            $self->{instanceFilters} = $inputs;
        } elsif (scalar(@{$inputs}) > 0) {
            my $combined = [(0) x (((((scalar(@{$self->{instanceFilters}}) + scalar(@{$inputs})) & 4294967295) ^ 2147483648) - 2147483648))];
            java::lang::System::arraycopy($self->{instanceFilters}, 0, $combined, 0, scalar(@{$self->{instanceFilters}}));
            java::lang::System::arraycopy($inputs, 0, $combined, scalar(@{$self->{instanceFilters}}), scalar(@{$inputs}));
            $self->{instanceFilters} = $combined;
        }
        return $self;
}


sub withPositionFilter {
    my ($self, $target, $horizontal, $op, $threshold, $inverted) = @_;
    return $self->SUPER::withPositionFilter(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::withPositionFilter');
        $self->addPositionFilter($target, $horizontal, $op, $threshold, $inverted);
        return $self;
}


sub parameterCount {
    my ($self) = @_;
    return $self->SUPER::parameterCount(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::parameterCount');
        return scalar(@{$self->{parameters}});
}


sub p {
    my ($self, $index) = @_;
    return $self->SUPER::p(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::p');
        my $value = ($index < scalar(@{$self->{parameters}}) ? $self->{parameters}->[$index] : "");
        if ((length($value) == 0) && $index < scalar(@{$self->{behaviorDefaults}})) {
            return $self->{behaviorDefaults}->[$index];
        }
        return $value;
}


# throws Exception
sub n {
    my ($self, $index) = @_;
    return $self->SUPER::n(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::n');
        return $self->number($self->p($index));
}


# throws Exception
sub s {
    my ($self, $index) = @_;
    return $self->SUPER::s(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::s');
        my $expression = $self->p($index);
        if (((index($expression, "ObjectVarToJSON(") == 0) || (index($expression, "this.gdUtil.ObjectVarToJSON(") == 0)) && (substr($expression, -length(")")) eq ")")) {
            my $comma = index($expression, ",");
            if ($comma > 0) {
                my $source = $self->structurePath(do { my $js = $expression; my $jsb = index($expression, "(") + 1; my $jse = $comma; $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) });
                my $path = $self->structurePath((($comma + 1) >= 0 && (length($expression) - 1) <= length($expression) && ($comma + 1) <= (length($expression) - 1) ? substr($expression, ($comma + 1), (length($expression) - 1) - ($comma + 1)) : java::lang::Object::jsubstring($expression, ($comma + 1), (length($expression) - 1))));
                my $layers = 'java::util::ArrayList'->new();
                $self->collect($source, $layers);
                if ($layers->isEmpty()) {
                    return "";
                }
                my $anyType = $self->sourceLayer($layers)->{gdObject};
                if (!($self->{variables}->has($anyType, $path))) {
                    return "";
                }
                my $wrapper = ($java::lang::Object::jloaded{'org::json::me::JSONArray'} // java::lang::Object::jload('org::json::me::JSONArray'))->new();
                $wrapper->put($self->storageJson($self->{variables}->get($anyType, $path)));
                my $encoded = java::lang::Object::jstring($wrapper);
                return ((length($encoded) - 1) <= length($encoded) && 1 <= (length($encoded) - 1) ? substr($encoded, 1, (length($encoded) - 1) - 1) : java::lang::Object::jsubstring($encoded, 1, (length($encoded) - 1)));
            }
        }
        return $self->text($expression);
}


# throws Exception
sub executeAwaited {
    my ($self, $continuation) = @_;
    return $self->SUPER::executeAwaited(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::executeAwaited');
        $self->{state}->request($self->s(0), $self->s(1), $self->s(2), $self->s(3), $self->p(4), $self->p(5), $continuation);
        return 1;
}


# throws Exception
sub execute_j0 {
    my ($self) = @_;
        return $self->execute(-1, $org::allbinary::game::canvas::GDInstruction::NO_PICK);
}


# throws Exception
sub executeIndex {
    my ($self, $index) = @_;
    return $self->SUPER::executeIndex(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::executeIndex');
        return $self->execute($index, $org::allbinary::game::canvas::GDInstruction::NO_PICK);
}


# throws Exception
sub executePicked {
    my ($self, $picked) = @_;
    return $self->SUPER::executePicked(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::executePicked');
        return $self->execute(-1, $picked);
}


# throws Exception
sub executeLinkSource {
    my ($self, $picked, $slot) = @_;
    return $self->SUPER::executeLinkSource(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::executeLinkSource');
        if ($slot < 0 || $slot >= scalar(@{$picked}) || !defined($picked->[$slot]) || $picked->[$slot]->isDestroyed()) {
            return 0;
        }
        return $self->execute(-1, [$picked->[$slot]]);
}


# throws Exception
sub linkCreated {
    my ($self, $created, $source) = @_;
    return $self->SUPER::linkCreated(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::linkCreated');
        if (!defined($created) || !defined($source) || $created->isDestroyed() || $source->isDestroyed()) {
            return 0;
        }
        'org::allbinary::game::canvas::GDInstruction'->link($created, $source);
        return 1;
}


# throws Exception
sub scaleCreatedText {
    my ($self, $created) = @_;
    return $self->SUPER::scaleCreatedText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::scaleCreatedText');
        $self->{context} = $org::allbinary::game::canvas::GDInstruction::NO_PICK;
        $self->{selection}->clear();
        for my $layer (@{java::lang::Object::jforeach($created)}) {
            if (defined($layer) && !($layer->isDestroyed())) {
                $self->{selection}->add($layer);
            }
        }
        for ($self->{selected} = 0; (0 + $self->{selected}) < $self->{selection}->size(); (++$self->{selected} > 2147483647 && ($self->{selected} = -2147483648))) {
            $self->change($self->{selection}->get($self->{selected}));
        }
        return !($self->{selection}->isEmpty());
}


# throws Exception
sub executeExtension {
    my ($self, $names, $objects, $ints, $longs, $floats) = @_;
    return $self->SUPER::executeExtension(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::executeExtension');
        $self->{arguments}->clear();
        my $first = (scalar(@{$names}) > 0 && $names->[0]->isEmpty() ? 1 : 0);
        if (($self->{type} eq "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if ($first == 1 && defined($objects) && scalar(@{$objects}) > 0 && (Scalar::Util::blessed($objects->[0]) && $objects->[0]->isa('org::allbinary::game::canvas::Runnable'))) {
                ($objects->[0])->run();
            }
            return 1;
        }
        for (my $i = $first; $i < scalar(@{$names}); $i++) {
            if (defined($objects) && $i < scalar(@{$objects}) && defined($objects->[$i])) {
                my $argument = $objects->[$i];
                if (($self->{type} eq "CopyArgumentToVariable2") && ref($argument)->isArray()) {
                    my $length = 'java::lang::reflect::Array'->getLength($argument);
                    my $copy = 'java::lang::reflect::Array'->newInstance(ref($argument)->getComponentType(), $length);
                    java::lang::System::arraycopy($argument, 0, $copy, 0, $length);
                    $self->{arguments}->put($names->[$i], $copy);
                } else {
                    $self->{arguments}->put($names->[$i], $argument);
                }
            } elsif (defined($ints) && $i < scalar(@{$ints})) {
                $self->{arguments}->put($names->[$i], $ints->[$i]);
            } elsif (defined($floats) && $i < scalar(@{$floats})) {
                $self->{arguments}->put($names->[$i], $floats->[$i]);
            } elsif (defined($longs) && $i < scalar(@{$longs})) {
                $self->{arguments}->put($names->[$i], $longs->[$i]);
            }
        }
        return $self->execute();
}


# throws Exception
sub storagePicked {
    my ($self, $client, $layers) = @_;
    return $self->SUPER::storagePicked(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::storagePicked');
        $self->{context} = $layers;
        try {
            return $self->storage($client);
        } catch ($exception) { die $exception; } finally {
            $self->{context} = $org::allbinary::game::canvas::GDInstruction::NO_PICK;
        }
}


# throws Exception
sub storageExists {
    my ($self, $client) = @_;
    return $self->SUPER::storageExists(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::storageExists');
        return $self->storagePicked($client, $org::allbinary::game::canvas::GDInstruction::NO_PICK);
}


sub withSavedVariable {
    my ($self, $name, $global) = @_;
    return $self->SUPER::withSavedVariable(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withSavedVariable');
        if (java::lang::Object::jsame($self->{saveBindings}, $org::allbinary::game::canvas::GDInstruction::NO_SAVE_BINDINGS)
            ) {
            $self->{saveBindings} = do { java::lang::Object::jload('org::allbinary::game::canvas::GDSceneSave'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Definition'} // java::lang::Object::jload('org::allbinary::game::canvas::Definition'))->new() };
        }
        $self->{saveBindings}->variable($name, $global);
        return $self;
}


sub withSavedSprite {
    my ($self, $name, $factory, $standard, $profiles) = @_;
    return $self->SUPER::withSavedSprite(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::withSavedSprite');
        if (java::lang::Object::jsame($self->{saveBindings}, $org::allbinary::game::canvas::GDInstruction::NO_SAVE_BINDINGS)
            ) {
            $self->{saveBindings} = do { java::lang::Object::jload('org::allbinary::game::canvas::GDSceneSave'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Definition'} // java::lang::Object::jload('org::allbinary::game::canvas::Definition'))->new() };
        }
        $self->{saveBindings}->anyType($name, $factory, $standard, $profiles);
        return $self;
}


# throws Exception
sub storage {
    my ($self, $client) = @_;
    return $self->SUPER::storage(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::storage');
        if (("SaveState::CreateGameSaveStateInStorage" eq ($self->{type} // "\x{110000}")) || ("SaveState::RestoreGameSaveStateFromStorage" eq ($self->{type} // "\x{110000}"))) {
            $self->{state}->{saves}->run(do { my $jc = $self->{state}; $jc }, do { my $jc = $self->{scene}; $jc }, do { my $jc = $self->{game}; $jc }, do { my $jc = $self->{saveBindings}; $jc }, $self->s(1), $self->s(2), ("SaveState::CreateGameSaveStateInStorage" eq ($self->{type} // "\x{110000}")), $client);
            return 1;
        }
        if (("DeleteFichier" eq ($self->{type} // "\x{110000}"))) {
            $self->{state}->deleteStorage($self->s(0), $client);
            return 1;
        }
        my $cache = ($self->{type} eq "LoadFile");
        my $record = $self->{state}->load($self->s(0), $client, $cache);
        if (("GroupExists" eq ($self->{type} // "\x{110000}"))) {
            my $current = $record;
            my $key = $self->s(1);
            while (!($current->has($key))) {
                my $split = index($key, "/");
                if ($split < 0) {
                    return 0;
                }
                my $group = (($split) <= length($key) && ($split) >= 0 ? substr($key, 0, ($split)) : java::lang::Object::jsubstring($key, 0, ($split)));
                if (!($current->has($group)) || !(((Scalar::Util::blessed($current->get($group)) && $current->get($group)->isa('org::json::me::JSONObject'))))) {
                    return 0;
                }
                $current = $current->getJSONObject($group);
                $key = (($split + 1) >= 0 && ($split + 1) <= length($key) ? substr($key, ($split + 1)) : java::lang::Object::jsubstring($key, ($split + 1)));
            }
            return 1;
        }
        if (("EcrireFichierExp" eq ($self->{type} // "\x{110000}"))) {
            $self->{state}->storeValue($self->s(0), $record, $self->s(1), $self->n(2), $client);
            return 1;
        }
        if (("EcrireFichierTxt" eq ($self->{type} // "\x{110000}"))) {
            my $text = $self->p(2);
            my $serialized = undef;
            if (((index($text, "ToJSON(") == 0) || (index($text, "this.gdUtil.ToJSON(") == 0)) && (substr($text, -length(")")) eq ")")) {
                my $path = $self->structurePath(do { my $js = $text; my $jsb = index($text, "(") + 1; my $jse = length($text) - 1; $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) });
                $serialized = java::lang::Object::jstring($self->storageJson($self->{variables}->get($self->owner($path), $path)));
            } else {
                $serialized = $self->s(2);
            }
            $self->{state}->storeValue($self->s(0), $record, $self->s(1), $serialized, $client);
            return 1;
        }
        return $cache || $self->readNumber($record, $self->s(1));
}


# throws Exception
sub storageJson {
    my ($self, $value) = @_;
    return $self->SUPER::storageJson(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::storageJson');
        if (!defined($value)) {
            return 0;
        }
        if ((Scalar::Util::blessed($value) && $value->isa('java::util::Map'))) {
            my $fields = 'org::json::me::JSONObject'->new();
            for my $entry (@{java::lang::Object::jforeach(($value)->entrySet())}) {
                $fields->put(java::lang::Object::jstring($entry->getKey()), $self->storageJson($entry->getValue()));
            }
            return $fields;
        }
        if (ref($value)->isArray()) {
            my $items = ($java::lang::Object::jloaded{'org::json::me::JSONArray'} // java::lang::Object::jload('org::json::me::JSONArray'))->new();
            for (my $index = 0; $index < 'java::lang::reflect::Array'->getLength($value); $index++) {
                $items->put($self->storageJson('java::lang::reflect::Array'->get($value, $index)));
            }
            return $items;
        }
        if ((Scalar::Util::blessed($value) && $value->isa('org::allbinary::game::configuration::persistance::GDStructure'))) {
            my $fields = 'org::json::me::JSONObject'->new();
            for my $field (@{java::lang::Object::jforeach(ref($value)->getDeclaredFields())}) {
                my $key = $field->getName();
                if (!('java::lang::reflect::Modifier'->isPublic($field->getModifiers())) || 'java::lang::reflect::Modifier'->isStatic($field->getModifiers()) || $field->isSynthetic() || ((substr($key, -length("Index")) eq "Index") && $self->{variables}->has($value, ((length($key) - 5) <= length($key) && (length($key) - 5) >= 0 ? substr($key, 0, (length($key) - 5)) : java::lang::Object::jsubstring($key, 0, (length($key) - 5)))))) {
                    next;
                }
                if (!((substr($key, -length("JSONObject")) eq "JSONObject")) && !((substr($key, -length("JSONArray")) eq "JSONArray"))) {
                    $fields->put($key, $self->storageJson($field->get($value)));
                }
            }
            for my $member (@{java::lang::Object::jforeach($self->{variables}->structureKeys($value, [(undef) x (0)]))}) {
                if (!($fields->has($member))) {
                    $fields->put($member, $self->storageJson($self->{variables}->get($value, $member)));
                }
            }
            return $fields;
        }
        return $value;
}


# throws Exception
sub readNumber {
    my ($self, $record, $path) = @_;
    return $self->SUPER::readNumber(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::json::me::JSONObject'))) && __PACKAGE__->can('SUPER::readNumber');
        my $current = $record;
        my $key = $path;
        while (!($current->has($key))) {
            my $slash = index($key, "/");
            if ($slash < 0) {
                return 0;
            }
            my $segment = (($slash) <= length($key) && ($slash) >= 0 ? substr($key, 0, ($slash)) : java::lang::Object::jsubstring($key, 0, ($slash)));
            if (!($current->has($segment)) || !(((Scalar::Util::blessed($current->get($segment)) && $current->get($segment)->isa('org::json::me::JSONObject'))))) {
                return 0;
            }
            $current = $current->getJSONObject($segment);
            $key = (($slash + 1) >= 0 && ($slash + 1) <= length($key) ? substr($key, ($slash + 1)) : java::lang::Object::jsubstring($key, ($slash + 1)));
        }
        if ((Scalar::Util::blessed($current->get($key)) && $current->get($key)->isa('org::json::me::JSONObject'))) {
            $current = $current->getJSONObject($key);
            $key = "value";
            if (!($current->has($key))) {
                return 0;
            }
        }
        my $value = $current->get($key);
        if (("ReadStringFromStorage" eq ($self->{type} // "\x{110000}")) || ("LireFichierTxt" eq ($self->{type} // "\x{110000}"))) {
            $self->{variables}->set($self->owner($self->p(3)), $self->p(3), java::lang::Object::jstring($value));
            return 1;
        }
        if (!(((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)))) && !(((defined($value) && !ref($value))))) {
            return 0;
        }
        my $number = 0.0;
        try {
            $number = (java::lang::Object::jstring($value) + 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::NumberFormatException')) { my $invalid = $jexception;
            return 0;
            } else { die $jexception; }}
        if (($number != $number) || 'Double'->isInfinite($number)) {
            return 0;
        }
        $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->p(3), $number);
        return 1;
}


sub copyValue {
    my ($class, $source) = @_;
        if ((Scalar::Util::blessed($source) && $source->isa('java::util::Map'))) {
            my $result = 'java::util::HashMap'->new();
            my $values = $source;
            for my $key (@{java::lang::Object::jforeach($values->keySet())}) {
                $result->put(java::lang::Object::jstring($key), 'org::allbinary::game::canvas::GDInstruction'->copyValue($values->get($key)));
            }
            return $result;
        }
        if ((Scalar::Util::blessed($source) && $source->isa('java::util::ArrayList'))) {
            my $copy = 'java::util::ArrayList'->new();
            for my $child (@{java::lang::Object::jforeach($source)}) {
                $copy->add('org::allbinary::game::canvas::GDInstruction'->copyValue($child));
            }
            return $copy;
        }
        if (ref($source)->isArray()) {
            my $length = 'java::lang::reflect::Array'->getLength($source);
            my $component = ref($source)->getComponentType();
            my $copy = 'java::lang::reflect::Array'->newInstance($component, $length);
            if ($component->isPrimitive()) {
                java::lang::System::arraycopy($source, 0, $copy, 0, $length);
            } else {
                for (my $i = 0; $i < $length; $i++) {
                    my $child = 'java::lang::reflect::Array'->get($source, $i);
                    if (defined($child)) {
                        'java::lang::reflect::Array'->set($copy, $i, 'org::allbinary::game::canvas::GDInstruction'->copyValue($child));
                    }
                }
            }
            return $copy;
        }
        return $source;
}


# throws Exception
sub copyToArgument {
    my ($self, $argument, $source) = @_;
    return $self->SUPER::copyToArgument(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::copyToArgument');
        my $target = $self->{arguments}->get('org::allbinary::game::canvas::GDInstructionOperands'->unquote($argument));
        if (!defined($target)) {
            return 0;
        }
        my $owner = (($self->{type} eq "CopyVariableToArgument") ? $self->{scene} : $self->owner($source));
        if (!($self->{variables}->has($owner, $source))) {
            return 0;
        }
        my $copy = 'org::allbinary::game::canvas::GDInstruction'->copyValue($self->{variables}->get($owner, $source));
        if ((defined($target) && !ref($target))) {
            my $path = $target;
            $self->{variables}->set($self->owner($path), $path, $copy);
            return 1;
        }
        if ((Scalar::Util::blessed($target) && $target->isa('java::util::Map')) && (Scalar::Util::blessed($copy) && $copy->isa('java::util::Map'))) {
            my $destination = $target;
            $destination->clear();
            $destination->putAll($copy);
            return 1;
        }
        if ((Scalar::Util::blessed($target) && $target->isa('java::util::ArrayList')) && (Scalar::Util::blessed($copy) && $copy->isa('java::util::ArrayList'))) {
            my $destination = $target;
            $destination->clear();
            $destination->addAll($copy);
            return 1;
        }
        if (java::lang::Object::jsame(ref($target), ref($copy))
             && ref($target)->isArray() && java::lang::Object::jsame('java::lang::reflect::Array'->getLength($target), 'java::lang::reflect::Array'->getLength($copy))
            ) {
            java::lang::System::arraycopy($copy, 0, $target, 0, 'java::lang::reflect::Array'->getLength($copy));
            return 1;
        }
        return 0;
}


# throws Exception
sub adjusted_j1 {
    my ($self, $original) = @_;
        return $self->adjusted($original, 2);
}


# throws Exception
sub adjusted_j2 {
    my ($self, $original, $operator) = @_;
        my $delta = $self->n((((($operator + 1) & 4294967295) ^ 2147483648) - 2147483648));
        for my $switch_value ($self->p($operator)) {
            my $switch_start = 5;
                $switch_start = 0 if $switch_value eq "+";
                $switch_start = 1 if $switch_value eq "-";
                $switch_start = 2 if $switch_value eq "*";
                $switch_start = 3 if $switch_value eq "/";
                $switch_start = 4 if $switch_value eq "=";
            if ($switch_start <= 0) {
                return $original + $delta;
            }
            if ($switch_start <= 1) {
                return $original - $delta;
            }
            if ($switch_start <= 2) {
                return $original * $delta;
            }
            if ($switch_start <= 3) {
                return ($delta == 0.0 ? $original : do { my $jl = $original; my $jr = $delta; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            }
            if ($switch_start <= 4) {
                return $delta;
            }
            if ($switch_start <= 5) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Audio operator " . ($self->p($operator) // 'null'));
            }
        }
}

sub adjusted {
    my ($invocant, @arguments) = @_;
    return adjusted_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return adjusted_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::adjusted(@arguments) if __PACKAGE__->can('SUPER::adjusted');
    die "No method adjusted takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub adjustAudioChannel {
    my ($self) = @_;
    return $self->SUPER::adjustAudioChannel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::adjustAudioChannel');
        my $index = java::lang::Object::jd2i($self->n(1));
        my $channel = ((("ModPlayingOffsetSoundChannel" eq ($self->{type} // "\x{110000}")) || ("SetSoundChannelPitch" eq ($self->{type} // "\x{110000}")) || ("SetSoundChannelVolume" eq ($self->{type} // "\x{110000}")) ? $self->{game}->{soundChannels} : $self->{game}->{musicChannels}))->get($index);
        if (!defined($channel)) {
            return 0;
        }
        if (("ModPitchMusicChannel" eq ($self->{type} // "\x{110000}")) || ("SetSoundChannelPitch" eq ($self->{type} // "\x{110000}"))) {
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobals'))->applyPitch(do { my $jc = $channel->{player}; $jc }, $self->adjusted(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobals'))->pitch($channel)));
        } elsif ((index($self->{type}, "ModPlayingOffset") == 0)) {
            my $position = $self->adjusted($channel->{player}->getMediaTime() / 1000000.0);
            $channel->{player}->setMediaTime(java::lang::Object::jd2l((java::lang::Object::jfmax(0, $position) * 1000000.0)));
        } else {
            my $music = $channel;
            my $volume = java::lang::Object::jfmax(0, java::lang::Object::jfmin(100, $self->adjusted($music->{volume} + $music->{volumeFraction})));
            my $rounded = int(java::lang::Object::jround_long($volume));
            if ($rounded != $music->{volume}) {
                $music->setVolume($rounded);
            }
            $music->{volume} = $rounded;
            $music->{volumeFraction} = $volume - $rounded;
        }
        return 1;
}


# throws Exception
sub toggle {
    my ($self, $owner, $path) = @_;
    return $self->SUPER::toggle(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::toggle');
        $self->{variables}->set($owner, $path, !(java::lang::Object::jequals(1, $self->{variables}->get($owner, $path))));
}


# throws Exception
sub matches {
    my ($self, $left, $op) = @_;
    return $self->SUPER::matches(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::matches');
        return 'org::allbinary::game::canvas::GDInstructionOperands'->compare($left, $self->p($op), $self->n((((($op + 1) & 4294967295) ^ 2147483648) - 2147483648)));
}


# throws Exception
sub readStructure {
    my ($self, $destination, $source) = @_;
    return $self->SUPER::readStructure(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::json::me::JSONObject'))) && __PACKAGE__->can('SUPER::readStructure');
        for my $key (@{java::lang::Object::jforeach($source->keysAsArray())}) {
            my $child = java::lang::Object::jstring($key);
            my $value = $source->get($child);
            if ((Scalar::Util::blessed($value) && $value->isa('org::json::me::JSONObject')) && $self->{variables}->has($destination, $child)) {
                my $nested = $self->{variables}->get($destination, $child);
                if (!(((defined($nested) && !ref($nested)))) && !(((defined($nested) && !ref($nested) && Scalar::Util::looks_like_number($nested)))) && !(((Scalar::Util::blessed($nested) && $nested->isa('Boolean'))))) {
                    $self->readStructure($nested, $value);
                    next;
                }
            }
            $self->{variables}->set($destination, $child, $self->jsonValue($value));
        }
}


# throws Exception
sub jsonValue {
    my ($self, $item) = @_;
    return $self->SUPER::jsonValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::jsonValue');
        if (java::lang::Object::jsame($item, ($org::json::me::JSONObject::NULL // java::lang::Object::jstatic('org::json::me::JSONObject', 'NULL')))
            ) {
            return "";
        }
        if ((Scalar::Util::blessed($item) && $item->isa('org::json::me::JSONObject'))) {
            my $structure = 'java::util::HashMap'->new();
            $self->readStructure($structure, $item);
            return $structure;
        }
        if ((Scalar::Util::blessed($item) && $item->isa('org::json::me::JSONArray'))) {
            my $array = $item;
            my $values = [(undef) x (java::lang::Object::jstring_call($array, 'length'))];
            for (my $i = 0; $i < java::lang::Object::jstring_call($array, 'length'); $i++) {
                $values->[$i] = $self->jsonValue($array->get($i));
            }
            return $values;
        }
        return $item;
}


# throws Exception
sub followGroup {
    my ($self) = @_;
    return $self->SUPER::followGroup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::followGroup');
        $self->collect($self->p(1), $self->{selection});
        if ($self->{selection}->isEmpty()) {
            return 0;
        }
        my $layerName = $self->{selection}->get(0)->{gdObject}->{gdLayerName};
        my $left = (9**9**9);
        my $top = (9**9**9);
        my $right = (-9**9**9);
        my $bottom = (-9**9**9);
        for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($layer->isDestroyed()) {
                next;
            }
            my $anyType = $layer->{gdObject};
            $left = java::lang::Object::jfmin($left, 'org::allbinary::game::canvas::GDInstructionOperands'->property($anyType, "BoundingBoxLeft"));
            $top = java::lang::Object::jfmin($top, 'org::allbinary::game::canvas::GDInstructionOperands'->property($anyType, "BoundingBoxTop"));
            $right = java::lang::Object::jfmax($right, 'org::allbinary::game::canvas::GDInstructionOperands'->property($anyType, "BoundingBoxRight"));
            $bottom = java::lang::Object::jfmax($bottom, 'org::allbinary::game::canvas::GDInstructionOperands'->property($anyType, "BoundingBoxBottom"));
        }
        if (!('Double'->isFinite($left))) {
            return 0;
        }
        my $width = $right - $left + 2.0 * $self->n(2);
        my $height = $bottom - $top + 2.0 * $self->n(3);
        my $wrapper = ($self->{type} eq "FollowObjectsWithCamera::FollowObjectsWithCamera");
        my $maximum = $self->n(($wrapper ? 5 : 4));
        my $speed = $self->n(($wrapper ? 8 : 5));
        my $ratio = ($speed > 0.0 ? $speed : 0.05);
        my $screenWidth = $self->{util}->SceneWindowWidth();
        my $screenHeight = $self->{util}->SceneWindowHeight();
        my $targetZoom = java::lang::Object::jfmin(($maximum == 0.0 ? 1 : $maximum), java::lang::Object::jfmin(do { my $jl = $screenWidth; my $jr = java::lang::Object::jfmax(1, $width); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $screenHeight; my $jr = java::lang::Object::jfmax(1, $height); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        $self->{variables}->set($self->{scene}, "__FollowObjects.CameraWidth", $width);
        $self->{variables}->set($self->{scene}, "__FollowObjects.CameraHeight", $height);
        $self->{variables}->set($self->{scene}, "__FollowObjects.CameraZoom", $targetZoom);
        $self->{state}->easeView($layerName, ($left + $right - $screenWidth) / 2.0, ($top + $bottom - $screenHeight) / 2.0, $targetZoom, $ratio);
        return 1;
}


# throws Exception
sub copyView {
    my ($self) = @_;
    return $self->SUPER::copyView(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::copyView');
        my $source = $self->s(1);
        my $destination = $self->s(3);
        my $left = ($self->copySetting(5) ? $self->{state}->cameraLeft($source) : $self->{state}->cameraLeft($destination));
        my $top = ($self->copySetting(6) ? $self->{state}->cameraTop($source) : $self->{state}->cameraTop($destination));
        $self->{state}->centerWorldView($destination, $left, $top);
        if ($self->copySetting(7)) {
            $self->{state}->setCameraZoom($destination, $self->{state}->cameraZoom($source));
        }
        if ($self->copySetting(8)) {
            $self->{state}->{cameraAngles}->put($destination, $self->{state}->{cameraAngles}->getOrDefault($source, 0.0));
        }
        return 1;
}


sub copySetting {
    my ($self, $index) = @_;
    return $self->SUPER::copySetting(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::copySetting');
        my $flag = $self->p($index);
        return (length($flag) == 0) || (lc("yes") eq lc($flag)) || (lc("true") eq lc($flag)) || (lc("oui") eq lc($flag));
}


# throws Exception
sub travel {
    my ($self, $index, $picked) = @_;
    return $self->SUPER::travel(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::travel');
        $self->collect($self->p(1), $self->{selection});
        if ($self->{selection}->isEmpty()) {
            return 0;
        }
        for ($self->{selected} = 0; (0 + $self->{selected}) < $self->{selection}->size(); (++$self->{selected} > 2147483647 && ($self->{selected} = -2147483648))) {
            my $actor = $self->{selection}->get($self->{selected});
            if ($index >= 0 && $index != $self->{selected}) {
                next;
            }
            if (scalar(@{$picked}) > 0 && !java::lang::Object::jsame($actor, $self->sourceLayerForTravel($picked))
            ) {
                next;
            }
            if ($self->{state}->{paths}->speed($actor) > 0.0 || $self->{state}->{paths}->found($actor)) {
                next;
            }
            my $minimum = java::lang::Object::jd2i(abs($self->n(3)));
            my $maximum = java::lang::Object::jd2i(abs($self->n(4)));
            my $distance = $self->{util}->RandomInRange(($minimum == 0 ? 100 : $minimum), ($maximum == 0 ? 200 : $maximum));
            my $spread = java::lang::Object::jd2i((180.0 * (1.0 - $self->n(6))));
            my $direction = (($self->n(5) + $self->{util}->RandomInRange(((((-($spread)) & 4294967295) ^ 2147483648) - 2147483648), $spread)) * 3.14159265358979 / 180);
            $self->{state}->{paths}->destination($actor, (((($actor->getXP() + int(java::lang::Object::jround_long($distance * cos($direction)))) & 4294967295) ^ 2147483648) - 2147483648), (((($actor->getYP() + int(java::lang::Object::jround_long($distance * sin($direction)))) & 4294967295) ^ 2147483648) - 2147483648));
        }
        return 1;
}


sub sourceLayerForTravel {
    my ($self, $picked) = @_;
    return $self->SUPER::sourceLayerForTravel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::sourceLayerForTravel');
        for my $layer (@{java::lang::Object::jforeach($picked)}) {
            if (defined($layer) && $self->{selection}->contains($layer)) {
                return $layer;
            }
        }
        return $self->{selection}->get($self->{selected});
}


sub withSceneCondition {
    my ($self, $node, $count) = @_;
    return $self->SUPER::withSceneCondition(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDNode'))) && __PACKAGE__->can('SUPER::withSceneCondition');
        $self->{behaviorExpressions}->put($self->{type}, $node);
        $self->{sceneConditionArguments} = $count;
        return $self;
}


# throws Exception
sub evaluateSceneCondition {
    my ($self, $index, $picked) = @_;
    return $self->SUPER::evaluateSceneCondition(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::evaluateSceneCondition');
        my $node = $self->{behaviorExpressions}->get($self->{type});
        if ($self->{sceneConditionArguments} == 0) {
            $node->processExtensionParams([(undef) x (1)], [(0) x (1)], [(0) x (1)], [(0.0) x (1)]);
            return do { my $jc = $self->{inverted}; $jc } != java::lang::Object::jequals(1, $node->getReturnValue());
        }
        $self->collect($self->p(1), $self->{selection});
        for (my $i = 0; $i < $self->{selection}->size(); $i++) {
            my $layer = $self->{selection}->get($i);
            if ($index >= 0 && $index != $i) {
                next;
            }
            if (scalar(@{$picked}) > 0 && !java::lang::Object::jsame($self->sourceLayer($self->{selection}), $layer)
            ) {
                next;
            }
            $node->processExtensionParams(["", $layer], [(0) x (2)], [(0) x (2)], [(0.0) x (2)]);
            if (java::lang::Object::jequals(1, $node->getReturnValue())) {
                return !($self->{inverted});
            }
        }
        return $self->{inverted};
}


sub withSettingsClient {
    my ($self, $client) = @_;
    return $self->SUPER::withSettingsClient(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::withSettingsClient');
        $self->{state}->{dialogs}->bind($client);
        return $self;
}


sub withFloatingLabel {
    my ($self, $distance, $seconds) = @_;
    return $self->SUPER::withFloatingLabel(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withFloatingLabel');
        $self->{noticeDistance} = $distance;
        $self->{noticeSeconds} = $seconds;
        return $self;
}


sub afterDirectoryCreation {
    my ($self, $result) = @_;
    return $self->SUPER::afterDirectoryCreation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::afterDirectoryCreation');
        $self->{directoryResult} = $result;
        return $self;
}


# throws Exception
sub transition {
    my ($self, $start) = @_;
    return $self->SUPER::transition(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::transition');
        $self->collect($self->p(0), $self->{selection});
        my $matched = 0;
        for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($layer->isDestroyed()) {
                next;
            }
            if (!($start)) {
                $matched |= scalar(@{$layer->{transition}}) != 0 && $layer->{transition}->[0]->ended();
            } elsif (scalar(@{$layer->{transition}}) == 0 || $layer->{transition}->[0]->ended()) {
                my $color = $self->s(2);
                $layer->{transition} = [($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDFlashTransition'} // java::lang::Object::jload('org::allbinary::game::canvas::GDFlashTransition'))->new(do { my $jc = $self->{state}; $jc }, ((length($color) == 0) ? 0 : ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($color)), $self->n(3), $self->s(4), $self->s(5), ((length($self->p(6)) == 0) ? 255 : java::lang::Object::jd2i($self->n(6))))];
                $matched = 1;
            }
        }
        return $self->{inverted} != $matched;
}


# throws Exception
sub dialogueBox {
    my ($self) = @_;
    return $self->SUPER::dialogueBox(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dialogueBox');
        $self->collect($self->p(0), $self->{selection});
        my $operation = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        my $frame = $self->{state}->frameIndex();
        my $matches = 0;
        JL_N101725: for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            my $box = $layer->{dialogueBox};
            if (java::lang::Object::jsame($box, ($org::allbinary::game::canvas::GDDialogueBox::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDialogueBox', 'EMPTY')))
            ) {
                next;
            }
            $box->input($self->{state}, $layer);
            for my $switch_value ($operation) {
                my $switch_start = 18;
                    $switch_start = 0 if $switch_value eq "IsOpen";
                    $switch_start = 1 if $switch_value eq "IsTyping";
                    $switch_start = 2 if $switch_value eq "IsWaitingForChoice";
                    $switch_start = 3 if $switch_value eq "WasFinished";
                    $switch_start = 4 if $switch_value eq "HasJustAdvanced";
                    $switch_start = 5 if $switch_value eq "WasTypedCharacter";
                    $switch_start = 6 if $switch_value eq "WasChoicePicked";
                    $switch_start = 7 if $switch_value eq "IsChoicePicked";
                    $switch_start = 8 if $switch_value eq "Open";
                    $switch_start = 9 if $switch_value eq "Close";
                    $switch_start = 10 if $switch_value eq "Clear";
                    $switch_start = 11 if $switch_value eq "SkipTyping";
                    $switch_start = 12 if $switch_value eq "Advance";
                    $switch_start = 13 if $switch_value eq "AddLine";
                    $switch_start = 13 if $switch_value eq "ShowLine";
                    $switch_start = 14 if $switch_value eq "AddChoice";
                    $switch_start = 15 if $switch_value eq "SetTypingSpeed";
                    $switch_start = 16 if $switch_value eq "SetShouldPauseGame";
                    $switch_start = 17 if $switch_value eq "SetShouldShowPortrait";
                if ($switch_start <= 0) {
                    $matches |= $box->isOpen();
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 1) {
                    $matches |= $box->typing();
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 2) {
                    $matches |= $box->waiting();
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 3) {
                    $matches |= $box->finished($frame);
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 4) {
                    $matches |= $box->advanced($frame);
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 5) {
                    $matches |= $box->typed($frame);
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 6) {
                    $matches |= $box->chose($frame);
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 7) {
                    $matches |= $box->chose($frame) && ($box->picked($frame) eq ($self->s(1) // "\x{110000}"));
                    next JL_N101725;
                    # Java falls through to the next case
                }
                if ($switch_start <= 8) {
                    $box->open($self->{state});
                    last;
                }
                if ($switch_start <= 9) {
                    $box->close($self->{state});
                    last;
                }
                if ($switch_start <= 10) {
                    $box->clear();
                    last;
                }
                if ($switch_start <= 11) {
                    $box->skip();
                    last;
                }
                if ($switch_start <= 12) {
                    $box->advance($self->{state});
                    last;
                }
                if ($switch_start <= 13) {
                    $box->addLine(do { my $jc = $self->{state}; $jc }, $self->s(1), $self->s(2), $self->s(3), ($operation eq "ShowLine"));
                    last;
                }
                if ($switch_start <= 14) {
                    $box->addChoice($self->s(1), $self->s(2));
                    last;
                }
                if ($switch_start <= 15) {
                    $box->setSpeed($self->n(1));
                    last;
                }
                if ($switch_start <= 16) {
                    $box->setPause(do { my $jc = $self->{state}; $jc }, (lc("yes") eq lc($self->p(1))) || (lc($self->p(1)) eq 'true' ? 1 : 0));
                    last;
                }
                if ($switch_start <= 17) {
                    $box->setPortrait((lc("yes") eq lc($self->p(1))) || (lc($self->p(1)) eq 'true' ? 1 : 0));
                    last;
                }
                if ($switch_start <= 18) {
                    return 0;
                }
            }
            $matches = 1;
        }
        return $self->{inverted} != $matches;
}


sub withGamepadTester {
    my ($self, $controls, $width, $height, $sceneWidth, $sceneHeight) = @_;
    return $self->SUPER::withGamepadTester(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::withGamepadTester');
        $self->{testerControls} = $controls;
        $self->{testerWidth} = $width;
        $self->{testerHeight} = $height;
        $self->{testerSceneWidth} = $sceneWidth;
        $self->{testerSceneHeight} = $sceneHeight;
        return $self;
}


# throws Exception
sub weaponHud {
    my ($self) = @_;
    return $self->SUPER::weaponHud(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::weaponHud');
        $self->collect($self->p(0), $self->{selection});
        my $operation = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        my $matched = 0;
        JL_N104023: for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            my $hud = $layer->{weaponHud};
            if (java::lang::Object::jsame($hud, ($org::allbinary::game::canvas::GDWeaponHud::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDWeaponHud', 'EMPTY')))
            ) {
                next;
            }
            for my $switch_value ($operation) {
                my $switch_start = 6;
                    $switch_start = 0 if $switch_value eq "WasWeaponChanged";
                    $switch_start = 1 if $switch_value eq "SetSlot";
                    $switch_start = 2 if $switch_value eq "SelectSlot";
                    $switch_start = 3 if $switch_value eq "SetAmmo";
                    $switch_start = 4 if $switch_value eq "SetReloadTimeLeft";
                    $switch_start = 5 if $switch_value eq "TriggerFireFlash";
                    $switch_start = 5 if $switch_value eq "TriggerEmptyFlash";
                if ($switch_start <= 0) {
                    $matched |= $hud->changed($self->{state}, $layer);
                    next JL_N104023;
                    # Java falls through to the next case
                }
                if ($switch_start <= 1) {
                    $hud->setSlot(java::lang::Object::jd2i($self->n(1)), $self->s(3), java::lang::Object::jd2i($self->n(5)), java::lang::Object::jd2i($self->n(6)), java::lang::Object::jd2i($self->n(7)), ("yes" eq ($self->p(8) // "\x{110000}")) || (lc($self->p(8)) eq 'true' ? 1 : 0));
                    last;
                }
                if ($switch_start <= 2) {
                    $hud->select(java::lang::Object::jd2i($self->n(1)), $self->{state}->frameIndex());
                    last;
                }
                if ($switch_start <= 3) {
                    $hud->ammo(java::lang::Object::jd2i($self->n(1)), java::lang::Object::jd2i($self->n(2)), java::lang::Object::jd2i($self->n(3)));
                    last;
                }
                if ($switch_start <= 4) {
                    $hud->reload($self->n(1), $self->n(2));
                    last;
                }
                if ($switch_start <= 5) {
                    $hud->flash(int(Time::HiRes::time() * 1000), ($operation eq "TriggerEmptyFlash"));
                    last;
                }
                if ($switch_start <= 6) {
                    return 0;
                }
            }
            $matched = 1;
        }
        return $self->{inverted} != $matched;
}


# throws Exception
sub upgradePicker {
    my ($self) = @_;
    return $self->SUPER::upgradePicker(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::upgradePicker');
        $self->collect($self->p(0), $self->{selection});
        my $operation = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        my $frame = $self->{state}->frameIndex();
        my $matches = 0;
        JL_N105192: for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            my $picker = $layer->{upgradePicker};
            if (java::lang::Object::jsame($picker, ($org::allbinary::game::canvas::GDUpgradePicker::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDUpgradePicker', 'EMPTY')))
            ) {
                next;
            }
            $picker->input($self->{state}, $layer);
            for my $switch_value ($operation) {
                my $switch_start = 12;
                    $switch_start = 0 if $switch_value eq "IsOpen";
                    $switch_start = 1 if $switch_value eq "WasCardPicked";
                    $switch_start = 2 if $switch_value eq "IsCardPicked";
                    $switch_start = 3 if $switch_value eq "WasRerolled";
                    $switch_start = 4 if $switch_value eq "Clear";
                    $switch_start = 5 if $switch_value eq "AddCard";
                    $switch_start = 6 if $switch_value eq "SetTitle";
                    $switch_start = 7 if $switch_value eq "SetSubtitle";
                    $switch_start = 8 if $switch_value eq "SetRerollText";
                    $switch_start = 9 if $switch_value eq "SetRerollCount";
                    $switch_start = 10 if $switch_value eq "Open";
                    $switch_start = 11 if $switch_value eq "Close";
                if ($switch_start <= 0) {
                    $matches |= $picker->isOpen();
                    next JL_N105192;
                    # Java falls through to the next case
                }
                if ($switch_start <= 1) {
                    $matches |= $picker->wasPicked($frame);
                    next JL_N105192;
                    # Java falls through to the next case
                }
                if ($switch_start <= 2) {
                    $matches |= $picker->picked($frame, $self->s(1));
                    next JL_N105192;
                    # Java falls through to the next case
                }
                if ($switch_start <= 3) {
                    $matches |= $picker->rerolled($frame);
                    next JL_N105192;
                    # Java falls through to the next case
                }
                if ($switch_start <= 4) {
                    $picker->clear();
                    last;
                }
                if ($switch_start <= 5) {
                    $picker->add($self->s(1), $self->s(2), $self->s(3), $self->s(4), $self->s(5), $self->s(6), $self->s(7));
                    last;
                }
                if ($switch_start <= 6) {
                    $picker->{title} = $self->s(1);
                    last;
                }
                if ($switch_start <= 7) {
                    $picker->{subtitle} = $self->s(1);
                    last;
                }
                if ($switch_start <= 8) {
                    $picker->{rerollText} = $self->s(1);
                    last;
                }
                if ($switch_start <= 9) {
                    $picker->{rerolls} = List::Util::max(0, java::lang::Object::jd2i($self->n(1)));
                    last;
                }
                if ($switch_start <= 10) {
                    $picker->open($self->{state});
                    last;
                }
                if ($switch_start <= 11) {
                    $picker->close($self->{state});
                    last;
                }
                if ($switch_start <= 12) {
                    return 0;
                }
            }
            $matches = 1;
        }
        return $self->{inverted} != $matches;
}


# throws Exception
sub inventory {
    my ($self) = @_;
    return $self->SUPER::inventory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::inventory');
        $self->collect($self->p(0), $self->{selection});
        my $op = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        my $matched = 0;
        JL_N106513: for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            my $shop = $layer->{shop};
            if (java::lang::Object::jsame($shop, ($org::allbinary::game::canvas::GDShopDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDShopDialog', 'EMPTY')))
            ) {
                next;
            }
            $shop->input($self->{state}, $layer);
            my ($source, $values, $path, $id, $item); for my $switch_value ($op) {
                my $switch_start = 14;
                    $switch_start = 0 if $switch_value eq "IsOpen";
                    $switch_start = 1 if $switch_value eq "IsItemBought";
                    $switch_start = 2 if $switch_value eq "WasItemBought";
                    $switch_start = 3 if $switch_value eq "IsPurchaseFailed";
                    $switch_start = 4 if $switch_value eq "WasClosed";
                    $switch_start = 5 if $switch_value eq "IsItemLocked";
                    $switch_start = 6 if $switch_value eq "Open";
                    $switch_start = 7 if $switch_value eq "Amount";
                    $switch_start = 8 if $switch_value eq "SetAmount";
                    $switch_start = 9 if $switch_value eq "SetAmountInstantly";
                    $switch_start = 10 if $switch_value eq "SetMoney";
                    $switch_start = 11 if $switch_value eq "AddItem";
                    $switch_start = 12 if $switch_value eq "AddItemsFromVariable";
                    $switch_start = 13 if $switch_value eq "SaveToVariable";
                    $switch_start = 13 if $switch_value eq "LoadFromVariable";
                if ($switch_start <= 0) {
                    $matched |= $layer->isVisible();
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 1) {
                    $matched |= !((length($shop->bought()) == 0));
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 2) {
                    $matched |= ($shop->bought() eq ($self->s(1) // "\x{110000}"));
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 3) {
                    $matched |= !((length($shop->failure()) == 0));
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 4) {
                    $matched |= $shop->closed($self->{state}->frameIndex());
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 5) {
                    $matched |= $shop->known($self->s(1)) && $shop->item($self->s(1))->{locked};
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 6) {
                    $shop->open($layer, $self->{state}->frameIndex());
                    last;
                }
                if ($switch_start <= 7) {
                    $matched |= $self->matches($shop->amount(), 1);
                    next JL_N106513;
                    # Java falls through to the next case
                }
                if ($switch_start <= 8) {
                    $shop->amount(java::lang::Object::jd2i($self->adjusted($shop->amount(), 1)));
                    last;
                }
                if ($switch_start <= 9) {
                    $shop->amount(java::lang::Object::jd2i($self->n(1)));
                    last;
                }
                if ($switch_start <= 10) {
                    $shop->money($self->s(1), java::lang::Object::jd2i($self->n(2)));
                    last;
                }
                if ($switch_start <= 11) {
                    $shop->add($self->s(1), $self->s(2), $self->s(3), java::lang::Object::jd2i($self->n(4)), $self->s(5), $self->s(6));
                    last;
                }
                if ($switch_start <= 12) {
                    $source = $self->p(1);
                    $values = $self->{variables}->get($self->owner($source), $source);
                    for (my $i = 0; $self->{variables}->has($values, ("" . ($i))); (++$i > 2147483647 && ($i = -2147483648))) {
                        my $row = $self->{variables}->get($values, ("" . ($i)));
                        $shop->add(java::lang::Object::jstring($self->{variables}->get($row, "Id")), java::lang::Object::jstring($self->{variables}->get($row, "Title")), java::lang::Object::jstring($self->{variables}->get($row, "Description")), java::lang::Object::jd2i($self->numericVariable($row, "Price")), java::lang::Object::jstring($self->{variables}->get($row, "Icon")), java::lang::Object::jstring($self->{variables}->get($row, "Category")));
                    }
                    last;
                }
                if ($switch_start <= 13) {
                    $path = ($self->p(1) // 'null') . ".ShopInventory";
                    if (("SaveToVariable" eq $op)) {
                        $self->{variables}->set($self->owner($path), $path, $shop->save());
                    } elsif ($self->{variables}->has($self->owner($path), $path)) {
                        $shop->load(java::lang::Object::jstring($self->{variables}->get($self->owner($path), $path)));
                    }
                    last;
                }
                if ($switch_start <= 14) {
                    $id = $self->s(1);
                    if (!($shop->known($id))) {
                        next JL_N106513;
                    }
                    $item = $shop->item($id);
                    for my $switch_value ($op) {
                        my $switch_start = 7;
                            $switch_start = 0 if $switch_value eq "SetItemMaxLevel";
                            $switch_start = 1 if $switch_value eq "SetItemLevel";
                            $switch_start = 2 if $switch_value eq "SetItemPriceMultiplier";
                            $switch_start = 3 if $switch_value eq "SetItemCurrency";
                            $switch_start = 4 if $switch_value eq "SetItemCanBeEquipped";
                            $switch_start = 5 if $switch_value eq "EquipItem";
                            $switch_start = 6 if $switch_value eq "LockItem";
                        if ($switch_start <= 0) {
                            $item->{max} = List::Util::max(0, java::lang::Object::jd2i($self->n(2)));
                            last;
                        }
                        if ($switch_start <= 1) {
                            $item->{level} = List::Util::max(0, java::lang::Object::jd2i($self->n(2)));
                            last;
                        }
                        if ($switch_start <= 2) {
                            $item->{multiplier} = java::lang::Object::jfmax(0, $self->n(2));
                            last;
                        }
                        if ($switch_start <= 3) {
                            $item->{currency} = $self->s(2);
                            last;
                        }
                        if ($switch_start <= 4) {
                            $item->{equip} = ("yes" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0);
                            last;
                        }
                        if ($switch_start <= 5) {
                            $shop->equip($item);
                            last;
                        }
                        if ($switch_start <= 6) {
                            $item->{locked} = ("yes" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0);
                            $item->{lockReason} = $self->s(3);
                            last;
                        }
                        if ($switch_start <= 7) {
                            return 0;
                        }
                    }
                    last;
                }
            }
            $matched = 1;
        }
        return $self->{inverted} != $matched;
}


# throws Exception
sub dialog {
    my ($self) = @_;
    return $self->SUPER::dialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dialog');
        if (($self->{type} eq "SettingsDialog::IsToggleOn")) {
            return do { my $jc = $self->{inverted}; $jc } != ($self->{state}->{dialogs}->number($self->s(1)) >= 0.5);
        }
        if (($self->{type} eq "SettingsDialog::ChoiceValue")) {
            return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->{state}->{dialogs}->label($self->s(3))->compareTo($self->s(2)), $self->p(1), 0);
        }
        $self->collect($self->p(0), $self->{selection});
        my $operation = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        my $matched = 0;
        JL_N110099: for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            my $dialog = $layer->{dialog};
            if (java::lang::Object::jsame($dialog, ($org::allbinary::game::canvas::GDSettingsDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSettingsDialog', 'EMPTY')))
            ) {
                next;
            }
            $dialog->input($self->{state}, $layer);
            for my $switch_value ($operation) {
                my $switch_start = 10;
                    $switch_start = 0 if $switch_value eq "AddSlider";
                    $switch_start = 1 if $switch_value eq "AddChoice";
                    $switch_start = 2 if $switch_value eq "AddToggle";
                    $switch_start = 3 if $switch_value eq "SetDescription";
                    $switch_start = 4 if $switch_value eq "Open";
                    $switch_start = 5 if $switch_value eq "IsOpen";
                    $switch_start = 6 if $switch_value eq "WasClosed";
                    $switch_start = 7 if $switch_value eq "WasAnySettingChanged";
                    $switch_start = 8 if $switch_value eq "IsSelectionMoved";
                    $switch_start = 9 if $switch_value eq "IsButtonClicked";
                if ($switch_start <= 0) {
                    $dialog->slider(do { my $jc = $self->{state}; $jc }, $self->s(1), $self->s(2), $self->n(3), $self->n(4), $self->n(5), $self->n(6), $self->s(7), $self->s(8));
                    last;
                }
                if ($switch_start <= 1) {
                    $dialog->choice(do { my $jc = $self->{state}; $jc }, $self->s(1), $self->s(2), $self->s(3), java::lang::Object::jd2i($self->n(4)), $self->s(5));
                    last;
                }
                if ($switch_start <= 2) {
                    $dialog->toggle(do { my $jc = $self->{state}; $jc }, $self->s(1), $self->s(2), (lc("yes") eq lc($self->p(3))) || (lc($self->p(3)) eq 'true' ? 1 : 0), $self->s(4));
                    last;
                }
                if ($switch_start <= 3) {
                    $dialog->describe($self->s(1), $self->s(2));
                    last;
                }
                if ($switch_start <= 4) {
                    $dialog->open($self->{state}, $layer);
                    last;
                }
                if ($switch_start <= 5) {
                    $matched |= $layer->isVisible();
                    next JL_N110099;
                    # Java falls through to the next case
                }
                if ($switch_start <= 6) {
                    $matched |= $dialog->wasClosed($self->{state}->frameIndex());
                    next JL_N110099;
                    # Java falls through to the next case
                }
                if ($switch_start <= 7) {
                    $matched |= $dialog->changed($self->{state}->frameIndex());
                    next JL_N110099;
                    # Java falls through to the next case
                }
                if ($switch_start <= 8) {
                    $matched |= $dialog->moved($self->{state}->frameIndex());
                    next JL_N110099;
                    # Java falls through to the next case
                }
                if ($switch_start <= 9) {
                    $matched |= $dialog->clicked($self->s(1));
                    next JL_N110099;
                    # Java falls through to the next case
                }
                if ($switch_start <= 10) {
                    return 0;
                }
            }
            $matched = 1;
        }
        return $self->{inverted} != $matched;
}


sub withAbsorptionSlots {
    my ($self, $source, $target) = @_;
    return $self->SUPER::withAbsorptionSlots(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withAbsorptionSlots');
        $self->{absorptionSource} = $source;
        $self->{absorptionTarget} = $target;
        return $self;
}


# throws Exception
sub execute_j2 {
    my ($self, $index, $picked) = @_;
        $self->{context} = $picked;
        $self->{selection}->clear();
        $self->{selected} = 0;
        if (!((length($self->{directoryResult}) == 0)) && !((($org::allbinary::game::canvas::GDDirectories::OK // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDirectories', 'OK')) eq ($self->{variables}->get($self->{scene}, $self->{directoryResult}) // "\x{110000}")))) {
            return 0;
        }
        if (($self->{type} eq "Absorbus::PlaceImage") || ($self->{type} eq "Absorbus::RemoveWithImage") || ($self->{type} eq "Absorbus::Absorb") || ($self->{type} eq "Absorbus::AreGoingNearer")) {
            return do { my $jc = $self->{inverted}; $jc } != ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDAbsorbus'} // java::lang::Object::jload('org::allbinary::game::canvas::GDAbsorbus'))->execute($self, $self->{type}, $picked, $self->{absorptionSource}, $self->{absorptionTarget});
        }
        if ((index($self->{type}, "JointConnector::") == 0)) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDJointConnector'} // java::lang::Object::jload('org::allbinary::game::canvas::GDJointConnector'))->execute($self, $self->{type}, $picked, $index);
        }
        if (($self->{type} eq "DungeonGenerator::GenerateDungeonRooms") || ($self->{type} eq "DungeonGenerator::GenerateDungeonCave")) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDDungeonGenerator'} // java::lang::Object::jload('org::allbinary::game::canvas::GDDungeonGenerator'))->generate($self, (substr($self->{type}, -length("Cave")) eq "Cave"), $self->{namedObjects}, $self->{dungeonImages});
        }
        if (($self->{type} eq "DungeonGenerator::IsRoomEntrance")) {
            $self->collect($self->p(1), $self->{selection});
            return do { my $jc = $self->{inverted}; $jc } != (!($self->{selection}->isEmpty()) && $self->numericVariable($self->sourceLayer($self->{selection})->{gdObject}, "__DungeonGenerator.IsRoomEntrance") != 0.0);
        }
        if ((index($self->{type}, "DialogueTree::") == 0)) {
            return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{dialogue}->execute($self, ((length("DialogueTree::")) >= 0 && (length("DialogueTree::")) <= length($self->{type}) ? substr($self->{type}, (length("DialogueTree::"))) : java::lang::Object::jsubstring($self->{type}, (length("DialogueTree::")))), $self->{state}->frameIndex());
        }
        if ((index($self->{type}, "BoidsMovement::BoidsMovement::") == 0)) {
            my $operation = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
            if (("MoveToObject" eq ($operation // "\x{110000}"))) {
                $self->collect($self->p(2), $self->{selection});
                if ($self->{selection}->isEmpty()) {
                    return 0;
                }
                my $target = $self->{selection}->get(0);
                $self->collect($self->p(0), $self->{selection});
                my $weight = $self->n(3);
                for my $bird (@{java::lang::Object::jforeach($self->{selection})}) {
                    $self->{state}->{flock}->seek($bird, $target, $weight);
                }
            } elsif (("MoveToPosition" eq ($operation // "\x{110000}"))) {
                my $x = $self->n(2);
                my $y = $self->n(3);
                my $weight = $self->n(4);
                $self->collect($self->p(0), $self->{selection});
                for my $bird (@{java::lang::Object::jforeach($self->{selection})}) {
                    $self->{state}->{flock}->seek($bird, $x, $y, $weight);
                }
            } elsif (("AvoidObject" eq ($operation // "\x{110000}"))) {
                my $radius = $self->n(3);
                my $weight = $self->n(4);
                my $obstacles = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $obstacles);
                $self->collect($self->p(0), $self->{selection});
                for my $bird (@{java::lang::Object::jforeach($self->{selection})}) {
                    for my $obstacle (@{java::lang::Object::jforeach($obstacles)}) {
                        if (!java::lang::Object::jsame($bird, $obstacle)
            ) {
                            $self->{state}->{flock}->avoid($bird, $obstacle->{gdObject}->CenterX(), $obstacle->{gdObject}->CenterY(), $radius, $weight);
                        }
                    }
                }
            } elsif ((index($operation, "Set") == 0)) {
                $self->collect($self->p(0), $self->{selection});
                my $key = (3 <= length($operation) ? substr($operation, 3) : java::lang::Object::jsubstring($operation, 3));
                my $value = $self->n(2);
                for my $bird (@{java::lang::Object::jforeach($self->{selection})}) {
                    $self->{state}->{flock}->set($bird, $key, $value);
                }
            }
            return 1;
        }
        if (($self->{type} eq "GameOverDialog::GameOverDialog::SetScore") || ($self->{type} eq "GameOverDialog::GameOverDialog::IsRetryClicked")) {
            $self->collect($self->p(0), $self->{selection});
            my $accepted = 0;
            for my $dialogLayer (@{java::lang::Object::jforeach($self->{selection})}) {
                my $gameOver = $dialogLayer->{gameOverDialog};
                if (java::lang::Object::jsame($gameOver, ($org::allbinary::game::canvas::GDGameOverDialog::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDGameOverDialog', 'EMPTY')))
            ) {
                    next;
                }
                if ((substr($self->{type}, -length("::SetScore")) eq "::SetScore")) {
                    $gameOver->setScore(java::lang::Object::jd2i($self->n(1)));
                    $accepted = 1;
                } else {
                    $accepted |= $gameOver->retryClicked($self->{state}, $dialogLayer);
                }
            }
            return $self->{inverted} != $accepted;
        }
        if ($self->{state}->{quests}->{enabled} && ((index($self->{type}, "InventoryUI::") == 0) || (index($self->{type}, "Objectives::") == 0) || (index($self->{type}, "ObjectiveMarker::") == 0) || (index($self->{type}, "PauseMenu::PauseDialog::") == 0) || ($self->{type} eq "Inventories::SetItemCount") || ($self->{type} eq "Inventories::SetIsItemEquipped") || ($self->{type} eq "Inventories::RemoveItem"))) {
            return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{quests}->process($self, $self->{type});
        }
        if ((index($self->{type}, "CharacterSelector::CharacterSelector::") == 0)) {
            $self->collect($self->p(0), $self->{selection});
            my $operation = do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
            my $matched = 0;
            for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
                if (!java::lang::Object::jsame($layer->{characterSelector}, ($org::allbinary::game::canvas::GDCharacterSelector::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDCharacterSelector', 'EMPTY')))
            ) {
                    $matched |= $layer->{characterSelector}->process($self, $layer, $operation);
                }
            }
            return $self->{inverted} != $matched;
        }
        if ((index($self->{type}, "WeaponHUD::WeaponHUD::") == 0)) {
            return $self->weaponHud();
        }
        if ((index($self->{type}, "UpgradePicker::UpgradePicker::") == 0)) {
            return $self->upgradePicker();
        }
        if ((index($self->{type}, "DialogueBox::DialogueBox::") == 0)) {
            return $self->dialogueBox();
        }
        if (($self->{type} eq "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return $self->transition(1);
        }
        if (($self->{type} eq "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return $self->transition(0);
        }
        if ((index($self->{type}, "Shop::ShopDialog::") == 0) || (index($self->{type}, "Shop::CurrencyCounter::") == 0)) {
            return $self->inventory();
        }
        if (($self->{type} eq "FloatingText::FloatingText::SetText")) {
            $self->collect($self->p(0), $self->{selection});
            if ($self->{selection}->isEmpty()) {
                return 0;
            }
            my $label = $self->{selection}->get((((($self->{selection}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $label->{floatingLabel} = $self->s(2);
            $self->{state}->{tweens}->start($label, "Notice", 0, $label->getYP() - $self->{noticeDistance}, "easeOutQuad", $self->{state}->sceneTime(), java::lang::Object::jd2l((1000.0 * $self->{noticeSeconds})), 1);
            return 1;
        }
        if ((index($self->{type}, "SettingsDialog::") == 0) || (index($self->{type}, "PauseMenu::PauseDialog::") == 0)) {
            return $self->dialog();
        }
        if ((index($self->{type}, "TitleMenu::TitleMenu::") == 0)) {
            my $name = $self->p(0);
            $self->collect($name, $self->{selection});
            my $check = (substr($self->{type}, -length("::WasAnyButtonClicked")) eq "::WasAnyButtonClicked");
            my $clicked = 0;
            for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
                my $menu = $layer->{titleMenu};
                if (java::lang::Object::jsame($menu, ($org::allbinary::game::canvas::GDTitleMenu::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDTitleMenu', 'EMPTY')))
            ) {
                    next;
                }
                if ($check && $menu->input($self->{state}, $layer)) {
                    $self->{state}->{titleClicks}->put($name, $menu->clicked());
                    $clicked = 1;
                } elsif ((substr($self->{type}, -length("::SetButtonEnabled")) eq "::SetButtonEnabled")) {
                    $menu->enable($self->s(1), (lc("yes") eq lc($self->p(2))) || (lc("true") eq lc($self->p(2))));
                } elsif ((substr($self->{type}, -length("::ShowMenu")) eq "::ShowMenu") || (substr($self->{type}, -length("::HideMenu")) eq "::HideMenu")) {
                    $menu->show($layer, (substr($self->{type}, -length("::ShowMenu")) eq "::ShowMenu"));
                }
            }
            if ($check && !($clicked)) {
                $self->{state}->{titleClicks}->remove($name);
            }
            return !($check) || $self->{inverted} != $clicked;
        }
        if (scalar(@{$self->{choiceBounds}}) > 0) {
            $self->collect($self->{choiceName}, $self->{selection});
            for my $choice (@{java::lang::Object::jforeach($self->{selection})}) {
                if ($self->{state}->choiceClicked($choice, $self->{choiceBounds})) {
                    return !($self->{inverted});
                }
            }
            return $self->{inverted};
        }
        if (("RTSUnitSelection::IsSelected" eq ($self->{type} // "\x{110000}")) || ("RTSUnitSelection::IsPreSelected" eq ($self->{type} // "\x{110000}"))) {
            $self->collect($self->p(1), $self->{selection});
            my $pending = (substr($self->{type}, -length("::IsPreSelected")) eq "::IsPreSelected");
            for my $unit (@{java::lang::Object::jforeach($picked)}) {
                if (defined($unit) && $self->{selection}->contains($unit)) {
                    return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{unitSelection}->contains($unit, $pending);
                }
            }
            for (my $i = 0; $i < $self->{selection}->size(); $i++) {
                my $candidate = $self->{selection}->get($i);
                if ($index >= 0 && $i != $index) {
                    next;
                }
                if (do { my $jc = $self->{inverted}; $jc } != $self->{state}->{unitSelection}->contains($candidate, $pending)) {
                    return 1;
                }
            }
            return 0;
        }
        if (($self->{type} eq "TileMapTools::TileIdAtObject")) {
            return $self->gridCell();
        }
        if ($self->{sceneConditionArguments} >= 0) {
            return $self->evaluateSceneCondition($index, $picked);
        }
        my $name = $self->p(0);
        my ($masks, $painters, $sceneFlag, $flagValue, $actualFlag, $owner, $children, $key, $destination, $globalFlag, $activeFlag, $playback, $music, $angleLayer, $previousAngle, $angleValue, $channel, $soundIndex, $stringField, $stringOwner, $currentText, $serialized, $parsed, $destinationPath, $destinationOwner, $globalTextPath, $fieldDot, $rootField, $textPath, $textPrefix, $numericPath, $next, $accumulate, $stored, $prior, $result, $previous, $operand, $horizontal, $touchScreenFactory, $matchRequired, $visibleOnly, $joystickPressed, $item, $itemCount, $destinationsForDistance, $distanceLimit, $sources, $linked, $foundLink, $linkedPartners, $partners, $sign, $scale, $layerScale); for my $switch_value ($self->{type}) {
            my $switch_start = 224;
                $switch_start = 0 if $switch_value eq "ObjectSlicer::SliceObjectIntoPieces";
                $switch_start = 1 if $switch_value eq "CreateByName";
                $switch_start = 2 if $switch_value eq "TileMapTools::SnapOnTile";
                $switch_start = 2 if $switch_value eq "TileMapTools::SetTileIdAtObject";
                $switch_start = 2 if $switch_value eq "TileMapTools::RemoveTileAtObject";
                $switch_start = 3 if $switch_value eq "RTSUnitSelection::RTSUnitSelection";
                $switch_start = 4 if $switch_value eq "RoomBasedCameraMovement::ActiveRoomChanged";
                $switch_start = 5 if $switch_value eq "RoomBasedCameraMovement::IsCameraMoving";
                $switch_start = 6 if $switch_value eq "RoomBasedCameraMovement::IsCameraZooming";
                $switch_start = 7 if $switch_value eq "RoomBasedCameraMovement::MoveCameraToActiveRoom";
                $switch_start = 8 if $switch_value eq "Noise::Create";
                $switch_start = 9 if $switch_value eq "Noise::SetSeed";
                $switch_start = 10 if $switch_value eq "Noise::SetFrequency";
                $switch_start = 11 if $switch_value eq "Noise::SetOctaves";
                $switch_start = 12 if $switch_value eq "Noise::SetPersistence";
                $switch_start = 13 if $switch_value eq "Noise::SetLacunarity";
                $switch_start = 14 if $switch_value eq "Checkpoints::SaveCheckpoint";
                $switch_start = 14 if $switch_value eq "Checkpoints::CheckpointExist";
                $switch_start = 14 if $switch_value eq "Checkpoints::LoadCheckpoint";
                $switch_start = 15 if $switch_value eq "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject";
                $switch_start = 16 if $switch_value eq "RectangularFloodFill::RectangularFloodFill";
                $switch_start = 17 if $switch_value eq "ChatBubble::ChatBubble::DrawChatBubble";
                $switch_start = 17 if $switch_value eq "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag";
                $switch_start = 18 if $switch_value eq "SpriteMasking::Mask";
                $switch_start = 19 if $switch_value eq "SpriteMasking::MaskWithShapePainter";
                $switch_start = 20 if $switch_value eq "CurvedMovement::CreatePathFromSvg";
                $switch_start = 21 if $switch_value eq "CurvedMovement::ScalePath";
                $switch_start = 22 if $switch_value eq "SetSceneVariableAsBoolean";
                $switch_start = 23 if $switch_value eq "SceneVariableAsBoolean";
                $switch_start = 24 if $switch_value eq "ToggleSceneVariableAsBoolean";
                $switch_start = 25 if $switch_value eq "ToggleGlobalVariableAsBoolean";
                $switch_start = 26 if $switch_value eq "PushNumber";
                $switch_start = 26 if $switch_value eq "SceneVariablePushNumber";
                $switch_start = 27 if $switch_value eq "GlobalVariablePushString";
                $switch_start = 27 if $switch_value eq "PushString";
                $switch_start = 28 if $switch_value eq "ArrayTools::AppendAll";
                $switch_start = 29 if $switch_value eq "ArrayTools::ObjectShuffle";
                $switch_start = 30 if $switch_value eq "ArrayTools::Shuffle";
                $switch_start = 30 if $switch_value eq "ArrayTools::Sort";
                $switch_start = 31 if $switch_value eq "VariableClearChildren";
                $switch_start = 31 if $switch_value eq "ClearVariableChildren";
                $switch_start = 32 if $switch_value eq "SceneVariableRemoveAt";
                $switch_start = 32 if $switch_value eq "GlobalVariableRemoveAt";
                $switch_start = 33 if $switch_value eq "SceneVariableChildCount";
                $switch_start = 34 if $switch_value eq "RemoveVariableAt";
                $switch_start = 35 if $switch_value eq "VariableRemoveChild";
                $switch_start = 36 if $switch_value eq "VariableChildExists2";
                $switch_start = 37 if $switch_value eq "VariableChildCount";
                $switch_start = 38 if $switch_value eq "CompareArgumentAsNumber";
                $switch_start = 39 if $switch_value eq "CopyVariableToArgument";
                $switch_start = 39 if $switch_value eq "CopyVariableToArgument2";
                $switch_start = 40 if $switch_value eq "CopyArgumentToVariable2";
                $switch_start = 41 if $switch_value eq "SendAsyncRequest";
                $switch_start = 42 if $switch_value eq "UnloadFile";
                $switch_start = 43 if $switch_value eq "SpatialSound::SetSoundPosition";
                $switch_start = 44 if $switch_value eq "SpatialSound::SetListenerPosition";
                $switch_start = 45 if $switch_value eq "GlobalVariableAsBoolean";
                $switch_start = 46 if $switch_value eq "SetGlobalVariableAsBoolean";
                $switch_start = 47 if $switch_value eq "GlobalVolume";
                $switch_start = 48 if $switch_value eq "Toolbar::SelectedTool";
                $switch_start = 49 if $switch_value eq "Toolbar::SetTool";
                $switch_start = 50 if $switch_value eq "Toolbar::UpdateToolSelection";
                $switch_start = 51 if $switch_value eq "SetGlobalVolume";
                $switch_start = 51 if $switch_value eq "ModGlobalVolume";
                $switch_start = 52 if $switch_value eq "SetSoundChannelPitch";
                $switch_start = 52 if $switch_value eq "SetSoundChannelVolume";
                $switch_start = 52 if $switch_value eq "SetMusicChannelVolume";
                $switch_start = 52 if $switch_value eq "ModVolumeMusicCanal";
                $switch_start = 52 if $switch_value eq "ModPitchMusicChannel";
                $switch_start = 52 if $switch_value eq "ModPlayingOffsetMusicChannel";
                $switch_start = 52 if $switch_value eq "ModPlayingOffsetSoundChannel";
                $switch_start = 53 if $switch_value eq "SoundChannelPlayingOffset";
                $switch_start = 53 if $switch_value eq "MusicChannelPlayingOffset";
                $switch_start = 54 if $switch_value eq "SoundChannelPitch";
                $switch_start = 55 if $switch_value eq "StopSoundChannel";
                $switch_start = 56 if $switch_value eq "StopMusicChannel";
                $switch_start = 57 if $switch_value eq "UnloadAllAudio";
                $switch_start = 58 if $switch_value eq "MusicPlaying";
                $switch_start = 59 if $switch_value eq "MusicPaused";
                $switch_start = 60 if $switch_value eq "SoundChannelVolume";
                $switch_start = 61 if $switch_value eq "MusicChannelVolume";
                $switch_start = 61 if $switch_value eq "MusicCanalVolume";
                $switch_start = 62 if $switch_value eq "FileSystem::MakeDirectory";
                $switch_start = 62 if $switch_value eq "FileSystem.MakeDirectory";
                $switch_start = 63 if $switch_value eq "Screenshot::TakeScreenshot";
                $switch_start = 64 if $switch_value eq "ShowLayer";
                $switch_start = 64 if $switch_value eq "HideLayer";
                $switch_start = 65 if $switch_value eq "LayerVisible";
                $switch_start = 66 if $switch_value eq "SetWindowTitle";
                $switch_start = 67 if $switch_value eq "SetAdaptGameResolutionAtRuntime";
                $switch_start = 68 if $switch_value eq "SetGameResolutionResizeMode";
                $switch_start = 69 if $switch_value eq "HideCursor";
                $switch_start = 69 if $switch_value eq "CacheSouris";
                $switch_start = 70 if $switch_value eq "ShowCursor";
                $switch_start = 70 if $switch_value eq "MontreSouris";
                $switch_start = 71 if $switch_value eq "IsMouseInsideCanvas";
                $switch_start = 72 if $switch_value eq "CameraBorderLeft";
                $switch_start = 73 if $switch_value eq "CameraBorderTop";
                $switch_start = 74 if $switch_value eq "CameraBorderRight";
                $switch_start = 75 if $switch_value eq "CameraBorderBottom";
                $switch_start = 76 if $switch_value eq "CameraAngle";
                $switch_start = 77 if $switch_value eq "SetCameraAngle";
                $switch_start = 77 if $switch_value eq "RotateCamera";
                $switch_start = 78 if $switch_value eq "SetGameResolutionSize";
                $switch_start = 79 if $switch_value eq "FollowObjectsWithCamera::FollowObjectsWithCamera";
                $switch_start = 79 if $switch_value eq "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera";
                $switch_start = 80 if $switch_value eq "CopyCameraSettings::CopyCameraSettings";
                $switch_start = 81 if $switch_value eq "TravelToRandomPositions::TravelToRandomPositions";
                $switch_start = 82 if $switch_value eq "Tween::TweenSceneVariableNumber3";
                $switch_start = 83 if $switch_value eq "Tween::TweenCameraPosition";
                $switch_start = 84 if $switch_value eq "ZoomCamera";
                $switch_start = 85 if $switch_value eq "SetCameraCenterX";
                $switch_start = 86 if $switch_value eq "SetCameraCenterY";
                $switch_start = 87 if $switch_value eq "ClampCamera";
                $switch_start = 88 if $switch_value eq "DragCameraWithPointer::DragCameraWithPointer";
                $switch_start = 89 if $switch_value eq "PauseMusicChannel";
                $switch_start = 89 if $switch_value eq "ResumeMusicChannel";
                $switch_start = 89 if $switch_value eq "RePlaySoundCanal";
                $switch_start = 89 if $switch_value eq "PauseSoundCanal";
                $switch_start = 89 if $switch_value eq "FadeMusicVolume";
                $switch_start = 89 if $switch_value eq "FadeSoundVolume";
                $switch_start = 90 if $switch_value eq "MouseX";
                $switch_start = 90 if $switch_value eq "CursorX";
                $switch_start = 91 if $switch_value eq "MouseY";
                $switch_start = 91 if $switch_value eq "SourisY";
                $switch_start = 92 if $switch_value eq "SoundPaused";
                $switch_start = 93 if $switch_value eq "SoundStopped";
                $switch_start = 94 if $switch_value eq "SoundPlaying";
                $switch_start = 95 if $switch_value eq "VarScene";
                $switch_start = 96 if $switch_value eq "NumberVariable";
                $switch_start = 97 if $switch_value eq "StringVariable";
                $switch_start = 98 if $switch_value eq "SetStringVariable";
                $switch_start = 99 if $switch_value eq "JSONToVariableStructure2";
                $switch_start = 99 if $switch_value eq "JSONToGlobalVariableStructure";
                $switch_start = 100 if $switch_value eq "ModVarGlobalTxt";
                $switch_start = 101 if $switch_value eq "ModVarGlobal";
                $switch_start = 102 if $switch_value eq "ModVarSceneTxt";
                $switch_start = 103 if $switch_value eq "ModVarScene";
                $switch_start = 104 if $switch_value eq "SetNumberVariable";
                $switch_start = 105 if $switch_value eq "PinchGesture::IsPinching";
                $switch_start = 106 if $switch_value eq "TouchX";
                $switch_start = 106 if $switch_value eq "TouchY";
                $switch_start = 107 if $switch_value eq "HasTouchEnded";
                $switch_start = 108 if $switch_value eq "SystemInfo::HasTouchScreen";
                $switch_start = 109 if $switch_value eq "SystemInfo::IsPreview";
                $switch_start = 110 if $switch_value eq "AnyKeyReleased";
                $switch_start = 111 if $switch_value eq "VoiceRecognition::StartListening";
                $switch_start = 112 if $switch_value eq "VoiceRecognition::OnSuccess";
                $switch_start = 113 if $switch_value eq "VoiceRecognition::OnError";
                $switch_start = 114 if $switch_value eq "Gamepads::C_Any_Button_pressed";
                $switch_start = 115 if $switch_value eq "Gamepads::C_Button_released";
                $switch_start = 116 if $switch_value eq "SpriteMultitouchJoystick::StickForce";
                $switch_start = 116 if $switch_value eq "SpriteMultitouchJoystick::StickAngle";
                $switch_start = 117 if $switch_value eq "Gamepads::StickForce";
                $switch_start = 118 if $switch_value eq "Gamepads::IsButtonJustPressed";
                $switch_start = 119 if $switch_value eq "Gamepads::C_any_button_released";
                $switch_start = 120 if $switch_value eq "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide";
                $switch_start = 121 if $switch_value eq "Player::IsSteppingOnFloor";
                $switch_start = 122 if $switch_value eq "MousePointerLock::RequestPointerLock";
                $switch_start = 123 if $switch_value eq "MousePointerLock::ExitPointerLock";
                $switch_start = 124 if $switch_value eq "MousePointerLock::isPointerActuallyLocked";
                $switch_start = 125 if $switch_value eq "MousePointerLock::isPointerLockUnavailable";
                $switch_start = 126 if $switch_value eq "MousePointerLock::isPointerLocked";
                $switch_start = 126 if $switch_value eq "MousePointerLock::isEmulatingPointerLock";
                $switch_start = 127 if $switch_value eq "MousePointerLock::IsMoving";
                $switch_start = 128 if $switch_value eq "MousePointerLock::MovementX";
                $switch_start = 128 if $switch_value eq "MousePointerLock::MovementY";
                $switch_start = 129 if $switch_value eq "MousePointerLock::TouchSpeedFactor";
                $switch_start = 130 if $switch_value eq "MousePointerLock::SetMovementX";
                $switch_start = 131 if $switch_value eq "MousePointerLock::SetMovementY";
                $switch_start = 132 if $switch_value eq "MousePointerLock::SetTouchSpeedFactor";
                $switch_start = 133 if $switch_value eq "CursorMovement::CursorIsMoving";
                $switch_start = 134 if $switch_value eq "CursorMovement::CursorStayStill";
                $switch_start = 135 if $switch_value eq "Gamepads::C_Controller_X_is_connected";
                $switch_start = 136 if $switch_value eq "Gamepads::C_Controller_type";
                $switch_start = 137 if $switch_value eq "Gamepads::C_Axis_pushed";
                $switch_start = 137 if $switch_value eq "SpriteMultitouchJoystick::IsDirectionPushed4Way";
                $switch_start = 138 if $switch_value eq "Gamepads::C_Button_pressed";
                $switch_start = 139 if $switch_value eq "SpriteMultitouchJoystick::IsButtonPressed";
                $switch_start = 140 if $switch_value eq "BackButton::onBackButtonPressed";
                $switch_start = 141 if $switch_value eq "KeyFromTextPressed";
                $switch_start = 141 if $switch_value eq "KeyPressed";
                $switch_start = 142 if $switch_value eq "DeviceVibration::StartVibration";
                $switch_start = 143 if $switch_value eq "DeviceVibration::StartVibrationPattern";
                $switch_start = 144 if $switch_value eq "SaveState::SetVariableSaveConfiguration";
                $switch_start = 145 if $switch_value eq "SaveState::SaveJustSucceeded";
                $switch_start = 145 if $switch_value eq "SaveState::SaveJustFailed";
                $switch_start = 145 if $switch_value eq "SaveState::LoadJustSucceeded";
                $switch_start = 145 if $switch_value eq "SaveState::LoadJustFailed";
                $switch_start = 146 if $switch_value eq "SaveState::TimeSinceLastSave";
                $switch_start = 146 if $switch_value eq "SaveState::TimeSinceLastLoad";
                $switch_start = 147 if $switch_value eq "DeviceSensors::ActivateOrientationListener";
                $switch_start = 148 if $switch_value eq "DeviceSensors::DeactivateOrientationListener";
                $switch_start = 149 if $switch_value eq "DeviceSensors::OrientationSensorActive";
                $switch_start = 150 if $switch_value eq "DeviceVibration::StopVibration";
                $switch_start = 151 if $switch_value eq "ResetTimer";
                $switch_start = 152 if $switch_value eq "NoCollisionPoint";
                $switch_start = 152 if $switch_value eq "AnyCollisionPoint";
                $switch_start = 153 if $switch_value eq "NoCursorOnVisibleObject";
                $switch_start = 153 if $switch_value eq "NoCursorOnObject";
                $switch_start = 153 if $switch_value eq "CursorOnAny";
                $switch_start = 154 if $switch_value eq "NoJoystickPressed";
                $switch_start = 154 if $switch_value eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed";
                $switch_start = 155 if $switch_value eq "MouseButtonFromTextPressed";
                $switch_start = 155 if $switch_value eq "SourisBouton";
                $switch_start = 155 if $switch_value eq "MouseButtonPressed";
                $switch_start = 156 if $switch_value eq "SwipeGesture::EnableSwipeDetection";
                $switch_start = 157 if $switch_value eq "SwipeGesture::SetLayer";
                $switch_start = 158 if $switch_value eq "SwipeGesture::DrawSwipe";
                $switch_start = 159 if $switch_value eq "SwipeGesture::IsSwipeInProgress";
                $switch_start = 160 if $switch_value eq "SwipeGesture::HasSwipeJustEnded";
                $switch_start = 161 if $switch_value eq "SwipeGesture::SwipeDirection_4way";
                $switch_start = 162 if $switch_value eq "SwipeGesture::Distance";
                $switch_start = 162 if $switch_value eq "SwipeGesture::Duration";
                $switch_start = 163 if $switch_value eq "AnyKeyPressed";
                $switch_start = 164 if $switch_value eq "NbObjet";
                $switch_start = 165 if $switch_value eq "KeyReleased";
                $switch_start = 166 if $switch_value eq "MouseButtonReleased";
                $switch_start = 167 if $switch_value eq "Physics2::GravityY";
                $switch_start = 168 if $switch_value eq "Physics2::PrismaticJointLimitsEnabled";
                $switch_start = 168 if $switch_value eq "Physics2::PrismaticJointMotorEnabled";
                $switch_start = 168 if $switch_value eq "Physics2::RevoluteJointLimitsEnabled";
                $switch_start = 168 if $switch_value eq "Physics2::RevoluteJointMotorEnabled";
                $switch_start = 168 if $switch_value eq "Physics2::WheelJointMotorEnabled";
                $switch_start = 169 if $switch_value eq "Physics2::DistanceJointDampingRatio";
                $switch_start = 169 if $switch_value eq "Physics2::DistanceJointFrequency";
                $switch_start = 169 if $switch_value eq "Physics2::DistanceJointLength";
                $switch_start = 169 if $switch_value eq "Physics2::EnablePrismaticJointLimits";
                $switch_start = 169 if $switch_value eq "Physics2::EnablePrismaticJointMotor";
                $switch_start = 169 if $switch_value eq "Physics2::EnableRevoluteJointMotor";
                $switch_start = 169 if $switch_value eq "Physics2::EnableWheelJointMotor";
                $switch_start = 169 if $switch_value eq "Physics2::FrictionJointMaxForce";
                $switch_start = 169 if $switch_value eq "Physics2::FrictionJointMaxTorque";
                $switch_start = 169 if $switch_value eq "Physics2::GearJointRatio";
                $switch_start = 169 if $switch_value eq "Physics2::MotorJointAngularOffset";
                $switch_start = 169 if $switch_value eq "Physics2::MotorJointCorrectionFactor";
                $switch_start = 169 if $switch_value eq "Physics2::MotorJointMaxForce";
                $switch_start = 169 if $switch_value eq "Physics2::MotorJointMaxTorque";
                $switch_start = 169 if $switch_value eq "Physics2::MotorJointOffset";
                $switch_start = 169 if $switch_value eq "Physics2::MouseJointDampingRatio";
                $switch_start = 169 if $switch_value eq "Physics2::MouseJointFrequency";
                $switch_start = 169 if $switch_value eq "Physics2::MouseJointMaxForce";
                $switch_start = 169 if $switch_value eq "Physics2::PrismaticJointLimits";
                $switch_start = 169 if $switch_value eq "Physics2::PrismaticJointMaxMotorForce";
                $switch_start = 169 if $switch_value eq "Physics2::PrismaticJointMotorSpeed";
                $switch_start = 169 if $switch_value eq "Physics2::RevoluteJointLimits";
                $switch_start = 169 if $switch_value eq "Physics2::RevoluteJointMaxMotorTorque";
                $switch_start = 169 if $switch_value eq "Physics2::RopeJointMaxLength";
                $switch_start = 169 if $switch_value eq "Physics2::WeldJointDampingRatio";
                $switch_start = 169 if $switch_value eq "Physics2::WeldJointFrequency";
                $switch_start = 169 if $switch_value eq "Physics2::WheelJointDampingRatio";
                $switch_start = 169 if $switch_value eq "Physics2::WheelJointFrequency";
                $switch_start = 169 if $switch_value eq "Physics2::RevoluteJointMotorSpeed";
                $switch_start = 169 if $switch_value eq "Physics2::EnableRevoluteJointLimits";
                $switch_start = 169 if $switch_value eq "Physics2::WheelJointMaxMotorTorque";
                $switch_start = 169 if $switch_value eq "Physics2::WheelJointMotorSpeed";
                $switch_start = 170 if $switch_value eq "Physics2::Gravity";
                $switch_start = 171 if $switch_value eq "Physics2::TimeScale";
                $switch_start = 172 if $switch_value eq "Physics2::JointReactionForce";
                $switch_start = 173 if $switch_value eq "Physics2::MouseJointTarget";
                $switch_start = 174 if $switch_value eq "Physics2::Remove joint";
                $switch_start = 175 if $switch_value eq "HasAnyTouchOrMouseStarted";
                $switch_start = 175 if $switch_value eq "HasAnyTouchStarted";
                $switch_start = 176 if $switch_value eq "KeyFromTextJustPressed";
                $switch_start = 177 if $switch_value eq "SetBooleanVariable";
                $switch_start = 178 if $switch_value eq "BooleanVariable";
                $switch_start = 179 if $switch_value eq "VarGlobalTxt";
                $switch_start = 180 if $switch_value eq "BuiltinCommonInstructions::CompareStrings";
                $switch_start = 181 if $switch_value eq "TimerPaused";
                $switch_start = 182 if $switch_value eq "PauseTimer";
                $switch_start = 183 if $switch_value eq "UnPauseTimer";
                $switch_start = 184 if $switch_value eq "RepeatEveryXSeconds::Repeat";
                $switch_start = 185 if $switch_value eq "Timer";
                $switch_start = 186 if $switch_value eq "KeyFromTextReleased";
                $switch_start = 187 if $switch_value eq "CompareTimer";
                $switch_start = 188 if $switch_value eq "Inventories::HasItem";
                $switch_start = 189 if $switch_value eq "Inventories::AddItem";
                $switch_start = 189 if $switch_value eq "Inventories::RemoveItem";
                $switch_start = 190 if $switch_value eq "Sticker::IsStuck";
                $switch_start = 190 if $switch_value eq "Sticker::Sticker::IsStuck";
                $switch_start = 191 if $switch_value eq "Distance";
                $switch_start = 192 if $switch_value eq "LinkTools::LinkPathFinding::MoveTo";
                $switch_start = 192 if $switch_value eq "LinkTools::LinkPathFinding::ForgetPath";
                $switch_start = 192 if $switch_value eq "LinkTools::LinkPathFinding::HasReachedNode";
                $switch_start = 192 if $switch_value eq "LinkTools::LinkPathFinding::HasReachedDestination";
                $switch_start = 192 if $switch_value eq "LinkTools::LinkPathFinding::IsMoving";
                $switch_start = 193 if $switch_value eq "LinkTools::CanReach";
                $switch_start = 194 if $switch_value eq "LinkTools::CanReachWithMaxWeight";
                $switch_start = 194 if $switch_value eq "LinkTools::CanReachWithMaxLength";
                $switch_start = 195 if $switch_value eq "Isometry::SnapObjectToIsometricVirtualGrid";
                $switch_start = 196 if $switch_value eq "LinkTools::LinkIsometricRectangularNeighbors";
                $switch_start = 197 if $switch_value eq "MinesweeperFunctions::CalculateGridNeighbors";
                $switch_start = 198 if $switch_value eq "LinkTools::LinkHexagonalNeighbors";
                $switch_start = 199 if $switch_value eq "LinkedObjects::PickObjectsLinkedTo";
                $switch_start = 200 if $switch_value eq "LinkedObjects::RemoveLinkBetween";
                $switch_start = 201 if $switch_value eq "LinkedObjects::RemoveAllLinksOf";
                $switch_start = 202 if $switch_value eq "RectangleMovement::MoveToNearestCorner";
                $switch_start = 202 if $switch_value eq "RectangleMovement::MoveAlongBorderOfObject";
                $switch_start = 203 if $switch_value eq "LinkedObjects::LinkObjects";
                $switch_start = 204 if $switch_value eq "CharacterMovement::ChooseAnimationDirection";
                $switch_start = 205 if $switch_value eq "PickRandomInstance";
                $switch_start = 205 if $switch_value eq "AjoutHasard";
                $switch_start = 206 if $switch_value eq "ObjectStack::Contains";
                $switch_start = 206 if $switch_value eq "ObjectStack::ContainsAt";
                $switch_start = 206 if $switch_value eq "ObjectStack::HasOnTop";
                $switch_start = 206 if $switch_value eq "ObjectStack::ContainsBetween";
                $switch_start = 207 if $switch_value eq "SnapToGrid::SnapObjectToVirtualGrid";
                $switch_start = 208 if $switch_value eq "AjoutObjConcern";
                $switch_start = 208 if $switch_value eq "PickAllInstances";
                $switch_start = 209 if $switch_value eq "Raycaster3D::RaycastFromCameraCenter";
                $switch_start = 210 if $switch_value eq "SceneInstancesCount";
                $switch_start = 211 if $switch_value eq "BuiltinCommonInstructions::CompareNumbers";
                $switch_start = 211 if $switch_value eq "Egal";
                $switch_start = 212 if $switch_value eq "RenderToSprite::RenderObject";
                $switch_start = 213 if $switch_value eq "RenderToSprite::RenderScene";
                $switch_start = 214 if $switch_value eq "FixCamera";
                $switch_start = 215 if $switch_value eq "CentreCamera";
                $switch_start = 215 if $switch_value eq "CenterCameraOnObject";
                $switch_start = 216 if $switch_value eq "SceneJustResumed";
                $switch_start = 217 if $switch_value eq "WithThreeJS::Rotate3DCameraLikeHead";
                $switch_start = 218 if $switch_value eq "ChangeTimeScale";
                $switch_start = 219 if $switch_value eq "ChangeLayerTimeScale";
                $switch_start = 220 if $switch_value eq "TimeScale";
                $switch_start = 221 if $switch_value eq "CameraCenterX";
                $switch_start = 222 if $switch_value eq "CameraCenterY";
                $switch_start = 223 if $switch_value eq "LayerTimeScale";
            if ($switch_start <= 0) {
                return $self->sliceObjects($picked);
            }
            if ($switch_start <= 1) {
                {;
                    my $requested = $self->s(2);
                    if (!($self->{namedObjects}->containsKey($requested))) {
                        return 0;
                    }
                    my $created = $self->{namedObjects}->get($requested)->create(do { my $jc = $self->{state}; $jc }, java::lang::Object::jd2i($self->n(3)), java::lang::Object::jd2i($self->n(4)), $self->s(5));
                    $self->pick($picked, $created);
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 2) {
                return $self->gridCell();
            }
            if ($switch_start <= 3) {
                {;
                    if (scalar(@{$self->{selectionBoxes}}) == 0) {
                        return 0;
                    }
                    my $boxes = $self->{selectionBoxes}->[0];
                    if ($boxes->{instances}->size() == 0) {
                        $boxes->create(do { my $jc = $self->{state}; $jc }, 0, 0, $self->s(3));
                    }
                    my $painter = $boxes->{instances}->get(0);
                    do { my $jo = $painter->{gdObject}; $jo->{zOrder} = java::lang::Object::jd2i($self->n(4)) };
                    $painter->setPosition($painter->getXP(), $painter->getYP(), $painter->{gdObject}->{zOrder});
                    $self->{state}->updateDepth($painter);
                    $self->collect($self->p(1), $self->{selection});
                    $self->{state}->{unitSelection}->update(do { my $jc = $self->{state}; $jc }, do { my $jc = $self->{selection}; $jc }, $painter, $self->{util}->MouseX(), $self->{util}->MouseY(), $self->p(7), $self->p(5), $self->p(6), $self->{boxColor});
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 4) {
                return $self->{inverted} != $self->{state}->{roomCamera}->{changed};
            }
            if ($switch_start <= 5) {
                return $self->{inverted} != $self->{state}->{roomCamera}->{moving};
            }
            if ($switch_start <= 6) {
                return $self->{inverted} != $self->{state}->{roomCamera}->{zooming};
            }
            if ($switch_start <= 7) {
                {;
                    $self->collect($self->p(1), $self->{selection});
                    my $triggers = 'java::util::ArrayList'->new();
                    $self->collect($self->p(2), $triggers);
                    if ($triggers->isEmpty()) {
                        return 0;
                    }
                    $self->{state}->{roomCamera}->follow(do { my $jc = $self->{state}; $jc }, do { my $jc = $self->{selection}; $jc }, do { my $jc = $triggers->get(0)->{gdObject}; $jc }, $self->s(3), $self->n(4), $self->n(5), $self->n(6), $self->n(7), $self->{util}->SceneWindowWidth(), $self->{util}->SceneWindowHeight());
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 8) {
                $self->{state}->{noiseFrequencies}->putIfAbsent($self->s(1), 1.0);
                return 1;
            }
            if ($switch_start <= 9) {
                $self->{state}->{noise}->setSeed(java::lang::Object::jd2i($self->n(1)));
                return 1;
            }
            if ($switch_start <= 10) {
                $self->{state}->{noiseFrequencies}->put($self->s(2), $self->n(1));
                return 1;
            }
            if ($switch_start <= 11) {
                $self->{state}->{noiseOctaves}->put($self->s(2), List::Util::max(1, java::lang::Object::jd2i($self->n(1))));
                return 1;
            }
            if ($switch_start <= 12) {
                $self->{state}->{noisePersistence}->put($self->s(2), $self->n(1));
                return 1;
            }
            if ($switch_start <= 13) {
                $self->{state}->{noiseLacunarity}->put($self->s(2), $self->n(1));
                return 1;
            }
            if ($switch_start <= 14) {
                {;
                    $self->collect($self->p(1), $self->{selection});
                    my $save = (substr($self->{type}, -length("::SaveCheckpoint")) eq "::SaveCheckpoint");
                    my $exists = (substr($self->{type}, -length("::CheckpointExist")) eq "::CheckpointExist");
                    if ($self->{selection}->isEmpty()) {
                        return $exists && $self->{inverted};
                    }
                    my $key = $self->s(($save ? 4 : ($exists ? 2 : 3)));
                    my $horizontal = "__Checkpoints.Position.X" . ($key // 'null');
                    my $vertical = "__Checkpoints.Position.Y" . ($key // 'null');
                    if ($save) {
                        my $x = $self->n(2);
                        my $y = $self->n(3);
                        my $selectedOwner = 0;
                        for my $candidate (@{java::lang::Object::jforeach($self->{context})}) {
                            if ($self->{selection}->contains($candidate)) {
                                $selectedOwner = 1;
                                last;
                            }
                        }
                        for my $owner (@{java::lang::Object::jforeach($self->{selection})}) {
                            if ($selectedOwner && !java::lang::Object::jsame($owner, $self->sourceLayer($self->{selection}))
            ) {
                                next;
                            }
                            $self->{variables}->set($owner->{gdObject}, $horizontal, $x);
                            $self->{variables}->set($owner->{gdObject}, $vertical, $y);
                        }
                        return 1;
                    }
                    my $owner = $self->sourceLayer($self->{selection})->{gdObject};
                    my $present = $self->{variables}->has($owner, $horizontal) && $self->{variables}->has($owner, $vertical);
                    if ($exists) {
                        return $self->{inverted} != $present;
                    }
                    if (!($present) && ((lc("yes") eq lc($self->p(4))) || (lc("true") eq lc($self->p(4))))) {
                        return 1;
                    }
                    my $x = ($present ? java::lang::Object::jd2i($self->numericVariable($owner, $horizontal)) : 0);
                    my $y = ($present ? java::lang::Object::jd2i($self->numericVariable($owner, $vertical)) : 0);
                    my $targets = 'java::util::ArrayList'->new();
                    $self->collect($self->p(2), $targets);
                    for my $target (@{java::lang::Object::jforeach($targets)}) {
                        $target->setPosition($x, $y, $target->getZP());
                        $target->updateGDObject(0);
                    }
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 15) {
                {;
                    my $copies = $self->{namedObjects}->get($self->p(1));
                    if (!defined($copies)) {
                        return 0;
                    }
                    $copies->createGrid(do { my $jc = $self->{state}; $jc }, java::lang::Object::jd2i($self->n(2)), java::lang::Object::jd2i($self->n(3)), $self->n(4), $self->n(5), $self->n(6), $self->n(7), $self->s(8), $self->s(9), java::lang::Object::jd2i($self->n(10)));
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 16) {
                {;
                    if (scalar(@{$self->{floodTiles}}) == 0) {
                        return 0;
                    }
                    $self->collect($self->p(1), $self->{selection});
                    for my $rectangle (@{java::lang::Object::jforeach($self->{selection})}) {
                        $self->{floodTiles}->[0]->fill(do { my $jc = $self->{state}; $jc }, do { my $jc = $rectangle->{gdObject}; $jc }, $self->n(3), $self->n(4), $self->s(5), java::lang::Object::jd2i($self->n(6)));
                    }
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 17) {
                $self->collect($name, $self->{selection});
                if ($self->{selection}->isEmpty() || java::lang::Object::jsame($self->{bubble}, ($org::allbinary::game::layer::GDChatBubble::NONE // java::lang::Object::jstatic('org::allbinary::game::layer::GDChatBubble', 'NONE')))
            ) {
                    return 0;
                }
                $self->{bubble}->update(java::lang::Object::jd2i($self->n(2)), java::lang::Object::jd2i($self->n(3)), $self->bubbleString(0), $self->bubbleString(1));
                return 1;
            }
            if ($switch_start <= 18) {
                $masks = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $masks);
                if ($masks->isEmpty()) {
                    return 0;
                }
                $self->collect($self->p(1), $self->{selection});
                for my $masked (@{java::lang::Object::jforeach($self->{selection})}) {
                    $masked->clipToSprite($masks->get(0), $self->{maskAnchorX}, $self->{maskAnchorY});
                }
                return !($self->{selection}->isEmpty());
            }
            if ($switch_start <= 19) {
                $painters = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $painters);
                if ($painters->isEmpty()) {
                    return 0;
                }
                $self->collect($self->p(1), $self->{selection});
                for my $masked (@{java::lang::Object::jforeach($self->{selection})}) {
                    $masked->{fieldMask} = $painters->get(0)->{field};
                }
                return !($self->{selection}->isEmpty());
            }
            if ($switch_start <= 20) {
                $self->{state}->{curves}->create($self->s(1), $self->s(2));
                return 1;
            }
            if ($switch_start <= 21) {
                $self->{state}->{curves}->scale($self->s(1), $self->n(2), $self->n(3));
                return 1;
            }
            if ($switch_start <= 22) {
                $sceneFlag = (lc($self->p(1)) eq 'true' ? 1 : 0);
                if ($self->{variables}->has($self->{scene}, $name) && (Scalar::Util::blessed($self->{variables}->get($self->{scene}, $name)) && $self->{variables}->get($self->{scene}, $name)->isa('org::allbinary::game::canvas::Number'))) {
                    $self->{variables}->set($self->{scene}, $name, ($sceneFlag ? 1 : 0));
                } else {
                    $self->{variables}->set($self->{scene}, $name, $sceneFlag);
                }
                return 1;
            }
            if ($switch_start <= 23) {
                $flagValue = $self->{variables}->get($self->{scene}, $name);
                $actualFlag = ((defined($flagValue) && !ref($flagValue) && Scalar::Util::looks_like_number($flagValue)) ? (($flagValue) // java::lang::Object::jnpe()) != 0.0 : java::lang::Object::jequals(1, $flagValue));
                return do { my $jc = $self->{inverted}; $jc } != ($actualFlag == (lc($self->p(1)) eq 'true' ? 1 : 0));
            }
            if ($switch_start <= 24) {
                $self->toggle($self->{scene}, $name);
                return 1;
            }
            if ($switch_start <= 25) {
                $self->toggle($self->{game}, $name);
                return 1;
            }
            if ($switch_start <= 26) {
                $self->{variables}->resize((($self->{type} eq "PushNumber") ? $self->owner($name) : $self->{scene}), $name, 0, $self->n(1), 1);
                return 1;
            }
            if ($switch_start <= 27) {
                $self->{variables}->pushString((($self->{type} eq "GlobalVariablePushString") ? $self->{game} : $self->owner($name)), $name, $self->s(1));
                return 1;
            }
            if ($switch_start <= 28) {
                $self->{variables}->appendAll(do { my $jc = $self->{scene}; $jc }, $self->p(1), $self->p(2));
                return 1;
            }
            if ($switch_start <= 29) {
                $self->collect($self->p(1), $self->{selection});
                for my $targetLayer (@{java::lang::Object::jforeach($self->{selection})}) {
                    $self->{variables}->reorder(do { my $jc = $targetLayer->{gdObject}; $jc }, $self->p(2), 1);
                }
                return 1;
            }
            if ($switch_start <= 30) {
                $self->{variables}->reorder(do { my $jc = $self->{scene}; $jc }, $self->p(1), ($self->{type} eq "ArrayTools::Shuffle"));
                return 1;
            }
            if ($switch_start <= 31) {
                $owner = $self->owner($name);
                $children = $self->{variables}->get($owner, $name);
                if ((ref($children) eq 'ARRAY')) {
                    $self->{variables}->set($owner, $name, [map { [(undef) x (0)] } 1 .. (0)]);
                } elsif (defined($children) && ref($children)->isArray()) {
                    $self->{variables}->set($owner, $name, 'java::lang::reflect::Array'->newInstance(ref($children)->getComponentType(), 0));
                } elsif ((Scalar::Util::blessed($children) && $children->isa('java::util::HashMap'))) {
                    ($children)->clear();
                }
                return 1;
            }
            if ($switch_start <= 32) {
                $self->{variables}->removeAt((($self->{type} eq "GlobalVariableRemoveAt") ? $self->{game} : $self->{scene}), $name, java::lang::Object::jd2i($self->n(1)));
                return 1;
            }
            if ($switch_start <= 33) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{variables}->count($self->{scene}, $name), 1);
            }
            if ($switch_start <= 34) {
                $self->{variables}->resize($self->owner($name), $name, java::lang::Object::jd2i($self->n(1)), 0, 0);
                return 1;
            }
            if ($switch_start <= 35) {
                $self->{variables}->removeChild($self->owner($name), $name, $self->s(1));
                return 1;
            }
            if ($switch_start <= 36) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{variables}->has($self->owner($name), ($name // 'null') . "." . ($self->s(1) // 'null'));
            }
            if ($switch_start <= 37) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{variables}->count($self->owner($name), $name), 1);
            }
            if ($switch_start <= 38) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->number('org::allbinary::game::canvas::GDInstructionOperands'->unquote($name)), 1);
            }
            if ($switch_start <= 39) {
                return $self->copyToArgument($name, $self->structurePath($self->p(1)));
            }
            if ($switch_start <= 40) {
                $key = 'org::allbinary::game::canvas::GDInstructionOperands'->unquote($name);
                if (!($self->{arguments}->containsKey($key))) {
                    return 0;
                }
                $destination = $self->structurePath($self->p(1));
                $self->{variables}->set($self->owner($destination), $destination, 'org::allbinary::game::canvas::GDInstruction'->copyValue($self->{arguments}->get($key)));
                return 1;
            }
            if ($switch_start <= 41) {
                $self->{state}->request($self->s(0), $self->s(1), $self->s(2), $self->s(3), $self->p(4), $self->p(5), [(undef) x (0)]);
                return 1;
            }
            if ($switch_start <= 42) {
                $self->{state}->unloadStorage($self->s(0));
                return 1;
            }
            if ($switch_start <= 43) {
                $self->{game}->positionSound(java::lang::Object::jd2i($self->n(1)), $self->n(2), $self->n(3), $self->n(4));
                return 1;
            }
            if ($switch_start <= 44) {
                $self->{game}->moveListener($self->n(0), $self->n(1), $self->n(2));
                return 1;
            }
            if ($switch_start <= 45) {
                $globalFlag = $self->{variables}->get($self->{game}, $name);
                $activeFlag = ((defined($globalFlag) && !ref($globalFlag) && Scalar::Util::looks_like_number($globalFlag)) ? (($globalFlag) // java::lang::Object::jnpe()) != 0.0 : java::lang::Object::jequals(1, $globalFlag));
                return do { my $jc = $self->{inverted}; $jc } != ($activeFlag == (lc($self->p(1)) eq 'true' ? 1 : 0));
            }
            if ($switch_start <= 46) {
                $self->{variables}->set(do { my $jc = $self->{game}; $jc }, $name, (lc($self->p(1)) eq 'true' ? 1 : 0));
                return 1;
            }
            if ($switch_start <= 47) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{game}->masterVolume(), 1);
            }
            if ($switch_start <= 48) {
                return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($self->{state}->{selectedTool} cmp $self->s(2)), $self->p(1), 0);
            }
            if ($switch_start <= 49) {
                do { my $jo = $self->{state}; $jo->{selectedTool} = $self->s(2) };
                $self->collect($self->p(1), $self->{selection});
                for my $button (@{java::lang::Object::jforeach($self->{selection})}) {
                    $self->{state}->setSwitch($button, ($self->{state}->{selectedTool} eq ($self->{variables}->get($button->{gdObject}, "BuildingName") // "\x{110000}")));
                }
                return 1;
            }
            if ($switch_start <= 50) {
                $self->collect($self->p(1), $self->{selection});
                for my $button (@{java::lang::Object::jforeach($self->{selection})}) {
                    if ($self->{state}->justSwitched($button, 1)) {
                        for my $otherButton (@{java::lang::Object::jforeach($self->{selection})}) {
                            if (!java::lang::Object::jsame($otherButton, $button)
            ) {
                                $self->{state}->setSwitch($otherButton, 0);
                            }
                        }
                        last;
                    }
                }
                $self->{state}->{selectedTool} = "None";
                for my $button (@{java::lang::Object::jforeach($self->{selection})}) {
                    if ($self->{state}->checked($button)) {
                        do { my $jo = $self->{state}; $jo->{selectedTool} = ("" . (($self->{variables}->get($button->{gdObject}, "BuildingName") // 'null'))) };
                        last;
                    }
                }
                return 1;
            }
            if ($switch_start <= 51) {
                $self->{game}->setMasterVolume($self->adjusted($self->{game}->masterVolume(), 1));
                return 1;
            }
            if ($switch_start <= 52) {
                return $self->adjustAudioChannel();
            }
            if ($switch_start <= 53) {
                $playback = ((("SoundChannelPlayingOffset" eq ($self->{type} // "\x{110000}")) ? $self->{game}->{soundChannels} : $self->{game}->{musicChannels}))->get(java::lang::Object::jd2i($self->n(1)));
                return do { my $jc = $self->{inverted}; $jc } != $self->matches((!defined($playback) ? 0 : $playback->{player}->getMediaTime() / 1000000.0), 2);
            }
            if ($switch_start <= 54) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGlobals'))->pitch($self->{game}->{soundChannels}->get(java::lang::Object::jd2i($self->n(1)))), 2);
            }
            if ($switch_start <= 55) {
                $self->{game}->stopSoundChannel(java::lang::Object::jd2i($self->n(1)));
                return 1;
            }
            if ($switch_start <= 56) {
                $self->{game}->stopMusicChannel(java::lang::Object::jd2i($self->n(1)));
                return 1;
            }
            if ($switch_start <= 57) {
                $self->{game}->unloadAllAudio($self->{channels});
                return 1;
            }
            if ($switch_start <= 58) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{game}->musicPlaying(java::lang::Object::jd2i($self->n(1)));
            }
            if ($switch_start <= 59) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{game}->musicPaused(java::lang::Object::jd2i($self->n(1)));
            }
            if ($switch_start <= 60) {
                {;
                    my $channel = $self->{game}->{soundChannels}->get(java::lang::Object::jd2i($self->n(1)));
                    return do { my $jc = $self->{inverted}; $jc } != $self->matches((!defined($channel) ? 0 : $channel->{volume} + $channel->{volumeFraction}), 2);
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 61) {
                $music = $self->{game}->{musicChannels}->get(java::lang::Object::jd2i($self->n(1)));
                return do { my $jc = $self->{inverted}; $jc } != $self->matches((!defined($music) ? 0 : $music->{volume} + $music->{volumeFraction}), 2);
            }
            if ($switch_start <= 62) {
                {;
                    my $created = 'org::allbinary::game::canvas::GDDirectories'->getInstance()->makeDirectory($self->s(0));
                    if (!((length($self->p(1)) == 0))) {
                        $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->p(1), ($created ? ($org::allbinary::game::canvas::GDDirectories::OK // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDirectories', 'OK')) : ($org::allbinary::game::canvas::GDDirectories::ERROR // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDirectories', 'ERROR'))));
                    }
                    return $created;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 63) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDScreenshot'} // java::lang::Object::jload('org::allbinary::game::layout::GDScreenshot'))->getInstance()->save($self->s(1));
                return 1;
            }
            if ($switch_start <= 64) {
                $self->{state}->setLayerVisible($self->s(1), ($self->{type} eq "ShowLayer"));
                return 1;
            }
            if ($switch_start <= 65) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->layerVisible($self->s(1));
            }
            if ($switch_start <= 66) {
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance()->{abCanvas}->setTitle($self->s(1));
                return 1;
            }
            if ($switch_start <= 67) {
                $self->{util}->setAdaptResolution(("yes" eq ($self->p(1) // "\x{110000}")) || ("oui" eq ($self->p(1) // "\x{110000}")) || (lc($self->p(1)) eq 'true' ? 1 : 0), (scalar(@{$self->{parameters}}) >= 4 ? java::lang::Object::jd2i($self->n(2)) : 0), (scalar(@{$self->{parameters}}) >= 4 ? java::lang::Object::jd2i($self->n(3)) : 0));
                return 1;
            }
            if ($switch_start <= 68) {
                $self->{util}->setResizeMode($self->s(1));
                return 1;
            }
            if ($switch_start <= 69) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDPointer'} // java::lang::Object::jload('org::allbinary::game::layout::GDPointer'))->getInstance()->setVisible(0);
                return 1;
            }
            if ($switch_start <= 70) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDPointer'} // java::lang::Object::jload('org::allbinary::game::layout::GDPointer'))->getInstance()->setVisible(1);
                return 1;
            }
            if ($switch_start <= 71) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{util}->mouseInsideCanvas();
            }
            if ($switch_start <= 72) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->cameraLeft($self->s(1)), 3);
            }
            if ($switch_start <= 73) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->cameraTop($self->s(1)), 3);
            }
            if ($switch_start <= 74) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches((((($self->{state}->cameraLeft($self->s(1)) + $self->{util}->SceneWindowWidth()) & 4294967295) ^ 2147483648) - 2147483648), 3);
            }
            if ($switch_start <= 75) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches((((($self->{state}->cameraTop($self->s(1)) + $self->{util}->SceneWindowHeight()) & 4294967295) ^ 2147483648) - 2147483648), 3);
            }
            if ($switch_start <= 76) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->{cameraAngles}->getOrDefault($self->s(3), 0.0), 1);
            }
            if ($switch_start <= 77) {
                $angleLayer = $self->s(3);
                $previousAngle = $self->{state}->{cameraAngles}->getOrDefault($angleLayer, 0.0);
                $angleValue = $self->n(2);
                for my $switch_value ($self->p(1)) {
                    my $switch_start = 5;
                        $switch_start = 0 if $switch_value eq "+";
                        $switch_start = 1 if $switch_value eq "-";
                        $switch_start = 2 if $switch_value eq "*";
                        $switch_start = 3 if $switch_value eq "/";
                        $switch_start = 4 if $switch_value eq "=";
                        $switch_start = 4 if $switch_value eq "";
                    if ($switch_start <= 0) {
                        $angleValue = $previousAngle + $angleValue;
                        last;
                    }
                    if ($switch_start <= 1) {
                        $angleValue = $previousAngle - $angleValue;
                        last;
                    }
                    if ($switch_start <= 2) {
                        $angleValue = $previousAngle * $angleValue;
                        last;
                    }
                    if ($switch_start <= 3) {
                        if ($angleValue == 0.0) {
                            return 0;
                        }
                        $angleValue = do { my $jl = $previousAngle; my $jr = $angleValue; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                        last;
                    }
                    if ($switch_start <= 4) {
                        last;
                    }
                    if ($switch_start <= 5) {
                        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Camera rotation operator " . ($self->p(1) // 'null'));
                    }
                }
                $self->{state}->{cameraAngles}->put($angleLayer, $angleValue);
                return 1;
            }
            if ($switch_start <= 78) {
                $self->{util}->setResolution(java::lang::Object::jd2i($self->n(1)), java::lang::Object::jd2i($self->n(2)));
                return 1;
            }
            if ($switch_start <= 79) {
                return $self->followGroup();
            }
            if ($switch_start <= 80) {
                return $self->copyView();
            }
            if ($switch_start <= 81) {
                return $self->travel($index, $picked);
            }
            if ($switch_start <= 82) {
                $self->{state}->{tweens}->startSceneVariable(do { my $jc = $self->{scene}; $jc }, do { my $jc = $self->{variables}; $jc }, $self->s(1), $self->structurePath($self->p(2)), $self->n(3), $self->s(4), $self->{state}->sceneTime(), java::lang::Object::jround_long(1000.0 * $self->n(5)));
                return 1;
            }
            if ($switch_start <= 83) {
                $self->{state}->{tweens}->startCamera(do { my $jc = $self->{state}; $jc }, $self->s(1), $self->s(4), $self->n(2) - $self->{util}->SceneWindowWidth() / 2.0, $self->n(3) - $self->{util}->SceneWindowHeight() / 2.0, $self->s(6), java::lang::Object::jround_long($self->n(5)));
                return 1;
            }
            if ($switch_start <= 84) {
                $self->{state}->setCameraZoom($self->s(2), $self->n(1));
                return 1;
            }
            if ($switch_start <= 85) {
                return $self->moveCamera(1);
            }
            if ($switch_start <= 86) {
                return $self->moveCamera(0);
            }
            if ($switch_start <= 87) {
                $self->clampCamera();
                return 1;
            }
            if ($switch_start <= 88) {
                $self->dragCamera();
                return 1;
            }
            if ($switch_start <= 89) {
                $channel = java::lang::Object::jd2i($self->n(1));
                if ($channel >= 0) {
                    $self->{state}->channel(do { my $jc = $self->{game}; $jc }, $channel, do { my $jc = $self->{type}; $jc }, java::lang::Object::jd2i($self->n(2)), $self->n(3));
                }
                return 1;
            }
            if ($switch_start <= 90) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{util}->MouseX() + $self->{state}->{cameraX}->getOrDefault($self->s(3), 0), 1);
            }
            if ($switch_start <= 91) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{util}->MouseY() + $self->{state}->{cameraY}->getOrDefault($self->s(3), 0), 1);
            }
            if ($switch_start <= 92) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{game}->soundPaused(java::lang::Object::jd2i($self->n(1)));
            }
            if ($switch_start <= 93) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{game}->soundStopped(java::lang::Object::jd2i($self->n(1)));
            }
            if ($switch_start <= 94) {
                $soundIndex = java::lang::Object::jd2i($self->n(1));
                return do { my $jc = $self->{inverted}; $jc } != (!($self->{game}->soundPaused($soundIndex)) && !($self->{game}->soundStopped($soundIndex)));
            }
            if ($switch_start <= 95) {
                if ((index($name, "[") >= 0)) {
                    my $reference = $self->structurePath($name);
                    my $left = ($self->{variables}->has($self->{scene}, $reference) ? (($self->{variables}->get($self->{scene}, $reference)) // java::lang::Object::jnpe()) : 0);
                    return do { my $jc = $self->{inverted}; $jc } != $self->matches($left, 1);
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 96) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->number($name), 1);
            }
            if ($switch_start <= 97) {
                $stringField = ((index($name, "].") >= 0) ? $self->structurePath($name) : $name);
                $stringOwner = $self->owner($stringField);
                $currentText = ($self->{variables}->has($stringOwner, $stringField) ? java::lang::Object::jstring($self->{variables}->get($stringOwner, $stringField)) : "");
                return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($currentText cmp $self->s(2)), $self->p(1), 0);
            }
            if ($switch_start <= 98) {
                $self->{variables}->set($self->owner($name), ((index($name, "].") >= 0) ? $self->structurePath($name) : $name), $self->s(2));
                return 1;
            }
            if ($switch_start <= 99) {
                $serialized = $self->s(0);
                if ((length($serialized) == 0)) {
                    return 0;
                }
                $parsed = 'org::json::me::JSONObject'->new($serialized);
                $destinationPath = $self->p(1);
                $destinationOwner = (($self->{type} eq "JSONToVariableStructure2") ? $self->{scene} : $self->{game});
                if ($self->{variables}->has($destinationOwner, $destinationPath)) {
                    $self->readStructure($self->{variables}->get($destinationOwner, $destinationPath), $parsed);
                } else {
                    $self->{variables}->set($destinationOwner, $destinationPath, $self->jsonValue($parsed));
                }
                return 1;
            }
            if ($switch_start <= 100) {
                $globalTextPath = $self->structurePath($name);
                $fieldDot = index($globalTextPath, ".");
                $rootField = ($fieldDot > 0 ? (($fieldDot) <= length($globalTextPath) && ($fieldDot) >= 0 ? substr($globalTextPath, 0, ($fieldDot)) : java::lang::Object::jsubstring($globalTextPath, 0, ($fieldDot))) : $globalTextPath);
                if ($self->{game}->{implicitStructureStrings}->containsKey($globalTextPath) || !($self->{variables}->has($self->{game}, $rootField))) {
                    $self->{game}->{implicitStructureStrings}->put($globalTextPath, $self->s(2));
                    return 1;
                }
                $self->{variables}->set(do { my $jc = $self->{game}; $jc }, $globalTextPath, $self->s(2));
                return 1;
            }
            if ($switch_start <= 101) {
                $self->{variables}->set(do { my $jc = $self->{game}; $jc }, $name, $self->adjusted($self->numericVariable($self->{game}, $name), 1));
                return 1;
            }
            if ($switch_start <= 102) {
                $textPath = $self->structurePath($name);
                $textPrefix = (("+" eq ($self->p(1) // "\x{110000}")) && $self->{variables}->has($self->{scene}, $textPath) ? ("" . (($self->{variables}->get($self->{scene}, $textPath) // 'null'))) : "");
                $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $textPath, ($textPrefix // 'null') . ($self->s(2) // 'null'));
                return 1;
            }
            if ($switch_start <= 103) {
                $numericPath = $self->structurePath($name);
                $next = $self->n(2);
                $accumulate = (index($self->p(2), "TimeDelta(") >= 0) && (("+" eq ($self->p(1) // "\x{110000}")) || ("-" eq ($self->p(1) // "\x{110000}")));
                $stored = (("=" eq ($self->p(1) // "\x{110000}")) || !($self->{variables}->has($self->{scene}, $numericPath)) ? 0 : (($self->{variables}->get($self->{scene}, $numericPath)) // java::lang::Object::jnpe()));
                $prior = ($accumulate ? $stored + $self->{state}->{sceneFractions}->getOrDefault($numericPath, 0.0) : $stored);
                $result = 0.0;
                for my $switch_value ($self->p(1)) {
                    my $switch_start = 4;
                        $switch_start = 0 if $switch_value eq "+";
                        $switch_start = 1 if $switch_value eq "-";
                        $switch_start = 2 if $switch_value eq "*";
                        $switch_start = 3 if $switch_value eq "/";
                    if ($switch_start <= 0) {
                        $result = $prior + $next;
                        last;
                    }
                    if ($switch_start <= 1) {
                        $result = $prior - $next;
                        last;
                    }
                    if ($switch_start <= 2) {
                        $result = $prior * $next;
                        last;
                    }
                    if ($switch_start <= 3) {
                        $result = do { my $jl = $prior; my $jr = $next; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                        last;
                    }
                    if ($switch_start <= 4) {
                        $result = $next;
                        # Java falls through to the next case
                    }
                }
                $self->{variables}->set($self->{scene}, $numericPath, $result);
                if ((index($self->p(2), ".DraggableSliderControl::") >= 0) || (("=" eq ($self->p(1) // "\x{110000}")) && ((index($self->p(2), "/") >= 0) || (index($self->p(2), "ExtendedMath::") >= 0)) && $result != 'Math'->rint($result))) {
                    $self->{state}->{sliderNumbers}->put($numericPath, $result);
                } else {
                    $self->{state}->{sliderNumbers}->remove($numericPath);
                }
                if ($accumulate) {
                    my $written = (($self->{variables}->get($self->{scene}, $numericPath)) // java::lang::Object::jnpe());
                    $self->{state}->{sceneFractions}->put($numericPath, $result - $written);
                } else {
                    $self->{state}->{sceneFractions}->remove($numericPath);
                }
                return 1;
            }
            if ($switch_start <= 104) {
                if ((index($name, "].") >= 0) && index($name, "[") > 0) {
                    my $field = $self->structurePath($name);
                    my $root = $self->owner($field);
                    my $priorChildValue = (("=" eq ($self->p(1) // "\x{110000}")) ? 0 : $self->numericVariable($root, $field));
                    $self->{variables}->set($root, $field, $self->adjusted($priorChildValue, 1));
                    return 1;
                }
                if (((index($name, ".") >= 0) && !((index($name, "this.") == 0)) && $self->{variables}->has($self->owner($name), do { my $js = $name; my $jsb = 0; my $jse = index($name, "."); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) })) || (index($name, "[") > 0 && (substr($name, -length("]")) eq "]") && $self->{variables}->has($self->owner($name), do { my $js = $name; my $jsb = 0; my $jse = index($name, "["); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) }))) {
                    my $path = $self->structurePath($name);
                    my $variableOwner = $self->owner($path);
                    my $oldValue = (("=" eq ($self->p(1) // "\x{110000}")) ? 0 : $self->numericVariable($variableOwner, $path));
                    $self->{variables}->set($variableOwner, $path, $self->adjusted($oldValue, 1));
                    return 1;
                }
                if (("=" eq ($self->p(1) // "\x{110000}")) && $self->{variables}->has($self->owner($name), $name)) {
                    $self->{variables}->set($self->owner($name), $name, $self->n(2));
                    return 1;
                }
                $previous = $self->{state}->{eventNumbers}->getOrDefault($name, 0.0);
                $operand = $self->n(2);
                for my $switch_value ($self->p(1)) {
                    my $switch_start = 4;
                        $switch_start = 0 if $switch_value eq "+";
                        $switch_start = 1 if $switch_value eq "-";
                        $switch_start = 2 if $switch_value eq "*";
                        $switch_start = 3 if $switch_value eq "/";
                    if ($switch_start <= 0) {
                        $self->{state}->{eventNumbers}->put($name, $previous + $operand);
                        last;
                    }
                    if ($switch_start <= 1) {
                        $self->{state}->{eventNumbers}->put($name, $previous - $operand);
                        last;
                    }
                    if ($switch_start <= 2) {
                        $self->{state}->{eventNumbers}->put($name, $previous * $operand);
                        last;
                    }
                    if ($switch_start <= 3) {
                        $self->{state}->{eventNumbers}->put($name, do { my $jl = $previous; my $jr = $operand; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                        last;
                    }
                    if ($switch_start <= 4) {
                        $self->{state}->{eventNumbers}->put($name, $operand);
                        # Java falls through to the next case
                    }
                }
                return 1;
            }
            if ($switch_start <= 105) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->pinching();
            }
            if ($switch_start <= 106) {
                $horizontal = ($self->{type} eq "TouchX");
                return do { my $jc = $self->{inverted}; $jc } != $self->matches((((($self->{state}->touchCoordinate(java::lang::Object::jd2i($self->n(1)), $horizontal) + (($horizontal ? $self->{state}->cameraLeft($self->s(4)) : $self->{state}->cameraTop($self->s(4))))) & 4294967295) ^ 2147483648) - 2147483648), 2);
            }
            if ($switch_start <= 107) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->ended(java::lang::Object::jd2i($self->n(1)));
            }
            if ($switch_start <= 108) {
                $touchScreenFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))->getInstance();
                return do { my $jc = $self->{inverted}; $jc } != ($touchScreenFactory->isTouch() && (!(($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))->getInstance()->isFingerControls()) || !java::lang::Object::jsame($touchScreenFactory->getTouchScreenType(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenTypesFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenTypesFactory'))->getInstance()->{NOTOUCH})
            ));
            }
            if ($switch_start <= 109) {
                return $self->{inverted};
            }
            if ($switch_start <= 110) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->anyKeyReleased();
            }
            if ($switch_start <= 111) {
                $self->{state}->{voiceRecognition}->listen($self->s(1));
                return 1;
            }
            if ($switch_start <= 112) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{voiceRecognition}->success();
            }
            if ($switch_start <= 113) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{voiceRecognition}->failed();
            }
            if ($switch_start <= 114) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->buttonHeld(java::lang::Object::jd2i($self->n(1)), "");
            }
            if ($switch_start <= 115) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->buttonReleased(java::lang::Object::jd2i($self->n(1)), $self->s(2));
            }
            if ($switch_start <= 116) {
                return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->{state}->touchStick(java::lang::Object::jd2i($self->n(3)), $self->s(4), (substr($self->{type}, -length("StickAngle")) eq "StickAngle")), $self->p(1), $self->n(2));
            }
            if ($switch_start <= 117) {
                return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($self->{state}->stick(java::lang::Object::jd2i($self->n(3)), $self->s(4), 0), $self->p(1), $self->n(2));
            }
            if ($switch_start <= 118) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->gamepadJustPressed(java::lang::Object::jd2i($self->n(1)), $self->s(2));
            }
            if ($switch_start <= 119) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->anyGamepadButtonReleased(java::lang::Object::jd2i($self->n(1)));
            }
            if ($switch_start <= 120) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->touchBeganOnSide((lc("Left") eq lc($self->s(2))), $self->{util}->SceneWindowWidth());
            }
            if ($switch_start <= 121) {
                {;
                    my $end = ((((scalar(@{$self->{parameters}}) - 1) & 4294967295) ^ 2147483648) - 2147483648);
                    my $animationIndex = java::lang::Object::jparse_int($self->p($end));
                    $self->collect($self->p(1), $self->{selection});
                    for my $player (@{java::lang::Object::jforeach($self->{selection})}) {
                        if (!($self->{state}->{platforms}->grounded($player)) || !(($self->p($animationIndex) eq ($player->{gdObject}->getAnimationFromIndex($player->{gdObject}->{animation}) // "\x{110000}")))) {
                            next;
                        }
                        my $frame = $player->getIndexedAnimationInterface()->getFrame();
                        for (my $i = (((($animationIndex + 1) & 4294967295) ^ 2147483648) - 2147483648); $i < $end; $i++) {
                            if ($frame == java::lang::Object::jparse_int($self->p($i))) {
                                return !($self->{inverted});
                            }
                        }
                    }
                    return $self->{inverted};
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 122) {
                $self->{state}->{relativePointer}->request($self->{util}->MouseX(), $self->{util}->MouseY());
                return 1;
            }
            if ($switch_start <= 123) {
                $self->{state}->{relativePointer}->exit();
                return 1;
            }
            if ($switch_start <= 124) {
                return $self->{inverted};
            }
            if ($switch_start <= 125) {
                return !($self->{inverted});
            }
            if ($switch_start <= 126) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{relativePointer}->active();
            }
            if ($switch_start <= 127) {
                $self->{state}->{relativePointer}->hover($self->{util}->MouseX(), $self->{util}->MouseY());
                return $self->{inverted} != ($self->{state}->{relativePointer}->{dx} != 0.0 || $self->{state}->{relativePointer}->{dy} != 0.0);
            }
            if ($switch_start <= 128) {
                $self->{state}->{relativePointer}->hover($self->{util}->MouseX(), $self->{util}->MouseY());
                return do { my $jc = $self->{inverted}; $jc } != $self->matches(((substr($self->{type}, -length("MovementX")) eq "MovementX") ? $self->{state}->{relativePointer}->{dx} : $self->{state}->{relativePointer}->{dy}), 1);
            }
            if ($switch_start <= 129) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->{relativePointer}->{touchSpeed}, 1);
            }
            if ($switch_start <= 130) {
                do { my $jo = $self->{state}->{relativePointer}; $jo->{dx} = $self->adjusted($self->{state}->{relativePointer}->{dx}, 1) };
                return 1;
            }
            if ($switch_start <= 131) {
                do { my $jo = $self->{state}->{relativePointer}; $jo->{dy} = $self->adjusted($self->{state}->{relativePointer}->{dy}, 1) };
                return 1;
            }
            if ($switch_start <= 132) {
                do { my $jo = $self->{state}->{relativePointer}; $jo->{touchSpeed} = $self->adjusted($self->{state}->{relativePointer}->{touchSpeed}, 1) };
                return 1;
            }
            if ($switch_start <= 133) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->cursorMoving($self->{util}->MouseX(), $self->{util}->MouseY());
            }
            if ($switch_start <= 134) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->cursorStill($self->{util}->MouseX(), $self->{util}->MouseY(), $self->n(1));
            }
            if ($switch_start <= 135) {
                return do { my $jc = $self->{inverted}; $jc } != !((length($self->{state}->gamepadType(java::lang::Object::jd2i($self->n(1)))) == 0));
            }
            if ($switch_start <= 136) {
                {;
                    my $controllerPlayer = $self->n(1);
                    my $controllerType = $self->s(2);
                    if ($controllerPlayer < 1.0 || $controllerPlayer > 5.0 || $controllerPlayer != java::lang::Object::jd2i($controllerPlayer) || (length($controllerType) == 0)) {
                        return $self->{inverted};
                    }
                    my $controllerName = $self->{state}->gamepadType(java::lang::Object::jd2i($controllerPlayer));
                    my $length = length($controllerType);
                    for (my $offset = 0; $offset <= ((((length($controllerName) - $length) & 4294967295) ^ 2147483648) - 2147483648); $offset++) {
                        if ($controllerName->regionMatches(1, $offset, $controllerType, 0, $length)) {
                            return !($self->{inverted});
                        }
                    }
                    return $self->{inverted};
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 137) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->held($self->s(3));
            }
            if ($switch_start <= 138) {
                if ($self->{state}->gamepadCount() > 0) {
                    return do { my $jc = $self->{inverted}; $jc } != $self->{state}->buttonHeld(java::lang::Object::jd2i($self->n(1)), $self->s(2));
                }
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->held($self->s(2));
            }
            if ($switch_start <= 139) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->held($self->s(2));
            }
            if ($switch_start <= 140) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->justPressed("Escape");
            }
            if ($switch_start <= 141) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->held($self->s(1));
            }
            if ($switch_start <= 142) {
                $self->{state}->{vibration}->start(java::lang::Object::jd2i($self->n(0)));
                return 1;
            }
            if ($switch_start <= 143) {
                $self->{state}->{vibration}->startPattern($self->s(0));
                return 1;
            }
            if ($switch_start <= 144) {
                $self->{state}->{saves}->configure($self->p(1), (lc("yes") eq lc($self->p(2))) || (lc($self->p(2)) eq 'true' ? 1 : 0), $self->s(3));
                return 1;
            }
            if ($switch_start <= 145) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{saves}->completed((index($self->{type}, "SaveState::Save") == 0), (substr($self->{type}, -length("Succeeded")) eq "Succeeded"), $self->{state}->frameIndex());
            }
            if ($switch_start <= 146) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->{saves}->elapsed((substr($self->{type}, -length("Save")) eq "Save"), $self->{state}->sceneTime()), 1);
            }
            if ($switch_start <= 147) {
                $self->{state}->listenForOrientation(1);
                return 1;
            }
            if ($switch_start <= 148) {
                $self->{state}->listenForOrientation(0);
                return 1;
            }
            if ($switch_start <= 149) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->orientationActive();
            }
            if ($switch_start <= 150) {
                $self->{state}->{vibration}->stop();
                return 1;
            }
            if ($switch_start <= 151) {
                $self->{state}->resetTimer($self->s(1));
                return 1;
            }
            if ($switch_start <= 152) {
                {;
                    my $requireHit = ($self->{type} eq "AnyCollisionPoint");
                    my $pointX = $self->n(1);
                    my $pointY = $self->n(2);
                    $self->collect($name, $self->{selection});
                    for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
                        if (!($candidate->isDestroyed()) && $self->{state}->{platforms}->contains($candidate, int(java::lang::Object::jround_long($pointX + $self->{originX} * abs($candidate->{gdObject}->{scaleX}))), int(java::lang::Object::jround_long($pointY + $self->{originY} * abs($candidate->{gdObject}->{scaleY}))))) {
                            return $self->{inverted} != $requireHit;
                        }
                    }
                    return $self->{inverted} == $requireHit;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 153) {
                $matchRequired = ($self->{type} eq "CursorOnAny");
                $visibleOnly = ($self->{type} eq "NoCursorOnVisibleObject");
                $self->collect($name, $self->{selection});
                for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
                    if ($visibleOnly && !($candidate->isVisible())) {
                        next;
                    }
                    if (!($candidate->isDestroyed()) && $self->{state}->overPointer($candidate, $self->{util}->MouseX(), $self->{util}->MouseY())) {
                        return $self->{inverted} != $matchRequired;
                    }
                }
                return $self->{inverted} == $matchRequired;
            }
            if ($switch_start <= 154) {
                $self->collect($name, $self->{selection});
                $joystickPressed = 0;
                for my $joystick (@{java::lang::Object::jforeach($self->{selection})}) {
                    if ($self->{state}->pressing($joystick)) {
                        $joystickPressed = 1;
                        last;
                    }
                }
                return do { my $jc = $self->{inverted}; $jc } != ((("NoJoystickPressed" eq ($self->{type} // "\x{110000}")) ? !($joystickPressed) : $joystickPressed));
            }
            if ($switch_start <= 155) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->pointerDown($self->s(1));
            }
            if ($switch_start <= 156) {
                do { my $jo = $self->{state}->{swipe}; $jo->{enabled} = (lc($self->p(1)) eq 'true' ? 1 : 0) };
                if (!($self->{state}->{swipe}->{enabled})) {
                    $self->{state}->{swipe}->{active} = 0;
                }
                return 1;
            }
            if ($switch_start <= 157) {
                do { my $jo = $self->{state}->{swipe}; $jo->{layer} = $self->s(2) };
                return 1;
            }
            if ($switch_start <= 158) {
                $self->collect($self->p(1), $self->{selection});
                if ($self->{state}->{swipe}->{active}) {
                    for my $painter (@{java::lang::Object::jforeach($self->{selection})}) {
                        if ((Scalar::Util::blessed($painter->{primitiveDrawing}) && $painter->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                            my $swipe = $self->{state}->{swipe};
                            ($painter->{primitiveDrawing})->draw(0, (((((0 + $swipe->{x}) - $painter->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((((0 + $swipe->{y}) - $painter->getYP()) & 4294967295) ^ 2147483648) - 2147483648), (((((0 + $swipe->{lastX}) - $painter->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((((0 + $swipe->{lastY}) - $painter->getYP()) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i($self->n(2)));
                        }
                    }
                }
                return 1;
            }
            if ($switch_start <= 159) {
                return $self->{inverted} != $self->{state}->{swipe}->{active};
            }
            if ($switch_start <= 160) {
                return do { my $jc = $self->{inverted}; $jc } != ($self->{state}->frameIndex() == $self->{state}->{swipe}->{endFrame});
            }
            if ($switch_start <= 161) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->{swipe}->direction($self->s(1));
            }
            if ($switch_start <= 162) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->{swipe}->value(do { my $jc = $self->{type}; $jc }, $self->{state}->sceneTime()), 1);
            }
            if ($switch_start <= 163) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->anyKeyPressed();
            }
            if ($switch_start <= 164) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->countInstances($name, scalar(@{$self->{instanceFilters}}) > 0), 1);
            }
            if ($switch_start <= 165) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->justReleased($self->s(1));
            }
            if ($switch_start <= 166) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->pointerReleased($self->s(1));
            }
            if ($switch_start <= 167) {
                $self->{state}->physics()->changeGravityY($self);
                return 1;
            }
            if ($switch_start <= 168) {
                return do { my $jc = $self->{inverted}; $jc } != ($self->{state}->physics()->jointValue(((length("Physics2::")) >= 0 && (length("Physics2::")) <= length($self->{type}) ? substr($self->{type}, (length("Physics2::"))) : java::lang::Object::jsubstring($self->{type}, (length("Physics2::")))), java::lang::Object::jd2i($self->n(2))) != 0.0);
            }
            if ($switch_start <= 169) {
                $self->{state}->physics()->adjustJoint($self->{type}, $self);
                return 1;
            }
            if ($switch_start <= 170) {
                $self->{state}->physics()->gravity($self->n(2), $self->n(3));
                return 1;
            }
            if ($switch_start <= 171) {
                $self->{state}->physics()->timeScale($self->n(2));
                return 1;
            }
            if ($switch_start <= 172) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->physics()->reactionForce(java::lang::Object::jd2i($self->n(2))), 3);
            }
            if ($switch_start <= 173) {
                $self->{state}->physics()->target(java::lang::Object::jd2i($self->n(2)), $self->n(3), $self->n(4));
                return 1;
            }
            if ($switch_start <= 174) {
                $self->{state}->physics()->remove(java::lang::Object::jd2i($self->n(2)));
                return 1;
            }
            if ($switch_start <= 175) {
                return $self->{inverted} != $self->{state}->{touchStarted};
            }
            if ($switch_start <= 176) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->justPressed($self->s(1));
            }
            if ($switch_start <= 177) {
                if ((index($name, ".") >= 0)) {
                    my $booleanOwner = $self->owner($name);
                    my $current = $self->{variables}->has($booleanOwner, $name) && java::lang::Object::jequals(1, $self->{variables}->get($booleanOwner, $name));
                    $self->{variables}->set($booleanOwner, $name, (("Toggle" eq ($self->p(1) // "\x{110000}")) ? !($current) : (lc($self->p(1)) eq 'true' ? 1 : 0)));
                    return 1;
                }
                $self->{state}->{eventNumbers}->put($name, ((lc($self->p(1)) eq 'true' ? 1 : 0) ? 1.0 : 0.0));
                return 1;
            }
            if ($switch_start <= 178) {
                if ((index($name, ".") >= 0)) {
                    my $booleanOwner = $self->owner($name);
                    my $current = $self->{variables}->has($booleanOwner, $name) && java::lang::Object::jequals(1, $self->{variables}->get($booleanOwner, $name));
                    return do { my $jc = $self->{inverted}; $jc } != ($current == (lc($self->p(1)) eq 'true' ? 1 : 0));
                }
                return do { my $jc = $self->{inverted}; $jc } != (($self->{state}->{eventNumbers}->getOrDefault($name, 0.0) != 0) == (lc($self->p(1)) eq 'true' ? 1 : 0));
            }
            if ($switch_start <= 179) {
                {;
                    my $variable = $self->structurePath($name);
                    my $value = ($self->{variables}->has($self->{game}, $variable) ? ("" . (($self->{variables}->get($self->{game}, $variable) // 'null'))) : $self->{game}->{implicitStructureStrings}->getOrDefault($variable, ""));
                    return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare($value->compareTo($self->s(2)), $self->p(1), 0);
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 180) {
                if ((substr($name, -length(".ObjectName()")) eq ".ObjectName()") && $self->{state}->hasPointerInput()) {
                    $self->collect(((length($name) - length(".ObjectName()")) <= length($name) && (length($name) - length(".ObjectName()")) >= 0 ? substr($name, 0, (length($name) - length(".ObjectName()"))) : java::lang::Object::jsubstring($name, 0, (length($name) - length(".ObjectName()")))), $self->{selection});
                    for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
                        if (($self->{state}->pressing($candidate) || $self->{state}->clicked($candidate)) && 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($candidate->{gdObject}->{name} cmp $self->s(2)), $self->p(1), 0)) {
                            return !($self->{inverted});
                        }
                    }
                    return $self->{inverted};
                }
                return do { my $jc = $self->{inverted}; $jc } != 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($self->s(0) cmp $self->s(2)), $self->p(1), 0);
            }
            if ($switch_start <= 181) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->timerPaused($self->s(1));
            }
            if ($switch_start <= 182) {
                $self->{state}->pauseTimer($self->s(1), 1);
                return 1;
            }
            if ($switch_start <= 183) {
                $self->{state}->pauseTimer($self->s(1), 0);
                return 1;
            }
            if ($switch_start <= 184) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->repeatEvery($self->s(1), $self->n(2));
            }
            if ($switch_start <= 185) {
                return do { my $jc = $self->{inverted}; $jc } != ($self->{state}->timerSeconds($self->s(2)) >= $self->n(1));
            }
            if ($switch_start <= 186) {
                return do { my $jc = $self->{inverted}; $jc } != $self->{state}->justReleased($self->s(1));
            }
            if ($switch_start <= 187) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->timerSeconds($self->s(1)), 2);
            }
            if ($switch_start <= 188) {
                $item = $self->s(2);
                $itemCount = "Inventories." . ($self->s(1) // 'null') . "." . ($item // 'null') . ".Count";
                return do { my $jc = $self->{inverted}; $jc } != (!((length($item) == 0)) && $self->{variables}->has($self->{scene}, $itemCount) && (($self->{variables}->get($self->{scene}, $itemCount)) // java::lang::Object::jnpe()) > 0.0);
            }
            if ($switch_start <= 189) {
                return $self->{behaviorExpressions}->get($self->{type})->processExtensionParams(["", $self->s(1), $self->s(2)], [(0) x (3)], [(0) x (3)], [(0.0) x (3)]);
            }
            if ($switch_start <= 190) {
                {;
                    my $first = (($self->{type} eq "Sticker::IsStuck") ? 1 : 0);
                    $self->collect($self->p($first), $self->{selection});
                    my $parents = 'java::util::ArrayList'->new();
                    $self->collect($self->p((((($first + 2) & 4294967295) ^ 2147483648) - 2147483648)), $parents);
                    if ($self->{resultNode} >= 0) {
                        my $matches = $self->{state}->picks($self->{resultNode});
                        $matches->reset();
                        my $found = 0;
                        for my $child (@{java::lang::Object::jforeach($self->{selection})}) {
                            $matches->consider($child);
                            my $attached = 0;
                            for my $parent (@{java::lang::Object::jforeach($parents)}) {
                                if ($self->{state}->attached($child, $parent)) {
                                    $attached = 1;
                                    last;
                                }
                            }
                            if ($attached != $self->{inverted}) {
                                $matches->include($child);
                                $found = 1;
                            }
                        }
                        return $found;
                    }
                    for my $child (@{java::lang::Object::jforeach($self->{selection})}) {
                        for my $parent (@{java::lang::Object::jforeach($parents)}) {
                            if ($self->{state}->attached($child, $parent)) {
                                return !($self->{inverted});
                            }
                        }
                    }
                    return $self->{inverted};
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 191) {
                if ($self->{distanceTargets}) {
                    return $self->selectDistanceTargets();
                }
                if ($self->{resultNode} >= 0) {
                    return $self->objects($name, $index, $picked);
                }
                $self->collect($name, $self->{selection});
                $destinationsForDistance = 'java::util::ArrayList'->new();
                $self->collect($self->p(1), $destinationsForDistance);
                $distanceLimit = $self->n(2);
                for my $from (@{java::lang::Object::jforeach($self->{selection})}) {
                    if ($from->isDestroyed()) {
                        next;
                    }
                    for my $to (@{java::lang::Object::jforeach($destinationsForDistance)}) {
                        if (java::lang::Object::jsame($from, $to)
             || $to->isDestroyed()) {
                            next;
                        }
                        my $dx = (((($to->{gdObject}->CenterX() - $from->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
                        my $dy = (((($to->{gdObject}->CenterY() - $from->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
                        if ($self->{inverted} != (sqrt($dx * $dx + $dy * $dy) < $distanceLimit)) {
                            $self->pick($picked, $from);
                            return 1;
                        }
                    }
                }
                return 0;
            }
            if ($switch_start <= 192) {
                return do { my $jc = $self->{inverted}; $jc } != ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDLinkedGrid'} // java::lang::Object::jload('org::allbinary::game::canvas::GDLinkedGrid'))->pathAction($self, do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) });
            }
            if ($switch_start <= 193) {
                return $self->canReach($picked);
            }
            if ($switch_start <= 194) {
                return do { my $jc = $self->{inverted}; $jc } != ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDLinkedGrid'} // java::lang::Object::jload('org::allbinary::game::canvas::GDLinkedGrid'))->reach($self, (0 + $self->{resultNode}), ($self->{type} eq "LinkTools::CanReachWithMaxWeight"));
            }
            if ($switch_start <= 195) {
                return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDLinkedGrid'} // java::lang::Object::jload('org::allbinary::game::canvas::GDLinkedGrid'))->snap($self);
            }
            if ($switch_start <= 196) {
                return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDLinkedGrid'} // java::lang::Object::jload('org::allbinary::game::canvas::GDLinkedGrid'))->linkIsometric($self);
            }
            if ($switch_start <= 197) {
                return $self->calculateGridNeighbors();
            }
            if ($switch_start <= 198) {
                return $self->linkHexagonalNeighbors($picked);
            }
            if ($switch_start <= 199) {
                $self->collect($self->p(1), $self->{selection});
                $sources = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $sources);
                if (!($sources->isEmpty()) && scalar(@{$picked}) > 0) {
                    my $source = $self->sourceLayer($sources);
                    $sources->clear();
                    $sources->add($source);
                }
                $linked = $self->{state}->picks($self->{resultNode});
                $linked->reset();
                $foundLink = 0;
                for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
                    $linked->consider($candidate);
                    for my $source (@{java::lang::Object::jforeach($sources)}) {
                        if ($candidate->{linkedGDGameLayerList}->contains($source) || $source->{linkedGDGameLayerList}->contains($candidate)) {
                            $linked->include($candidate);
                            if (!($foundLink)) {
                                $self->pick($picked, $candidate);
                            }
                            $foundLink = 1;
                            last;
                        }
                    }
                }
                return $self->{inverted} != $foundLink;
            }
            if ($switch_start <= 200) {
                $self->collect($self->p(1), $self->{selection});
                $linkedPartners = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $linkedPartners);
                for my $source (@{java::lang::Object::jforeach($self->{selection})}) {
                    for my $partner (@{java::lang::Object::jforeach($linkedPartners)}) {
                        $source->{linkedGDGameLayerList}->remove($partner);
                        $partner->{linkedGDGameLayerList}->remove($source);
                    }
                }
                return 1;
            }
            if ($switch_start <= 201) {
                $self->collect($self->p(1), $self->{selection});
                for my $selectedOwner (@{java::lang::Object::jforeach($picked)}) {
                    if (defined($selectedOwner) && $self->{selection}->contains($selectedOwner)) {
                        $self->{selection}->clear();
                        $self->{selection}->add($selectedOwner);
                        last;
                    }
                }
                for my $linkedOwner (@{java::lang::Object::jforeach($self->{selection})}) {
                    'org::allbinary::game::canvas::GDInstruction'->unlinkAll($linkedOwner);
                }
                return 1;
            }
            if ($switch_start <= 202) {
                return $self->followRectangleBorder($picked);
            }
            if ($switch_start <= 203) {
                $self->collect($self->p(1), $self->{selection});
                if ($self->{createdOrbitTarget} && $self->{selection}->size() > 1) {
                    $self->{selection}->subList(0, (((($self->{selection}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648))->clear();
                }
                $partners = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $partners);
                if (scalar(@{$self->{instanceFilters}}) > 0 && scalar(@{$picked}) == 1) {
                    'org::allbinary::game::canvas::GDInstruction'->restrictLinkSource($self->{selection}, $picked->[0]);
                    'org::allbinary::game::canvas::GDInstruction'->restrictLinkSource($partners, $picked->[0]);
                }
                if ($self->{nearestNode} >= 0 && $self->{state}->{nearestByNode}->containsKey($self->{nearestNode})) {
                    my $nearest = $self->{state}->{nearestByNode}->get($self->{nearestNode});
                    if ($self->{selection}->contains($nearest)) {
                        $self->{selection}->clear();
                        $self->{selection}->add($nearest);
                    }
                    if ($partners->contains($nearest)) {
                        $partners->clear();
                        $partners->add($nearest);
                    }
                }
                for my $first (@{java::lang::Object::jforeach($self->{selection})}) {
                    for my $second (@{java::lang::Object::jforeach($partners)}) {
                        'org::allbinary::game::canvas::GDInstruction'->link($first, $second);
                    }
                }
                return 1;
            }
            if ($switch_start <= 204) {
                return $self->objects($self->p(1), $index, $picked);
            }
            if ($switch_start <= 205) {
                return $self->objects(((length($self->p(1)) == 0) ? $name : $self->p(1)), $index, $picked);
            }
            if ($switch_start <= 206) {
                return $self->objects($self->p(3), $index, $picked);
            }
            if ($switch_start <= 207) {
                return $self->objects($self->p(1), $index, $picked);
            }
            if ($switch_start <= 208) {
                $self->collect(((length($self->p(1)) == 0) ? $name : $self->p(1)), $self->{selection});
                return !($self->{inverted});
            }
            if ($switch_start <= 209) {
                return do { my $jc = $self->{inverted}; $jc } != $self->castViewRay($picked);
            }
            if ($switch_start <= 210) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->countInstances($self->p(1), 0), 2);
            }
            if ($switch_start <= 211) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->n(0), 1);
            }
            if ($switch_start <= 212) {
                {;
                    $self->collect($self->p(1), $self->{selection});
                    if ($self->{selection}->isEmpty()) {
                        return 0;
                    }
                    my $sprites = 'java::util::ArrayList'->new();
                    $self->collect($self->p(2), $sprites);
                    if ($sprites->isEmpty()) {
                        return 0;
                    }
                    my $target = ($self->{createdOrbitTarget} ? $sprites->get((((($sprites->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)) : $self->sourceLayer($sprites));
                    return $self->{state}->renderStroke($self->sourceLayer($self->{selection}), $target);
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 213) {
                {;
                    $self->collect($self->p(1), $self->{selection});
                    if ($self->{selection}->isEmpty()) {
                        return 1;
                    }
                    my $target = $self->pickedViewLayer();
                    if (java::lang::Object::jsame($target->{renderView}, ($org::allbinary::game::layer::GDRenderView::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDRenderView', 'EMPTY')))
            ) {
                        $target->{renderView} = 'org::allbinary::game::layer::GDRenderView'->new();
                    }
                    $target->{renderView}->capture(do { my $jc = $self->{state}->{layerManager}; $jc }, $self->{state}->cameraLeft(""), $self->{state}->cameraTop(""), $self->{util}->SceneWindowWidth(), $self->{util}->SceneWindowHeight(), $self->p(2));
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 214) {
                {;
                    $self->collect($self->p(1), $self->{selection});
                    if ($self->{selection}->isEmpty()) {
                        return 1;
                    }
                    my $focus = $self->pickedViewLayer()->{gdObject};
                    my $camera = $self->s(6);
                    my $width = $self->{util}->SceneWindowWidth();
                    my $height = $self->{util}->SceneWindowHeight();
                    my $left = List::Util::max(java::lang::Object::jd2i($self->n(2)), List::Util::min(((((java::lang::Object::jd2i($self->n(4)) - $width) & 4294967295) ^ 2147483648) - 2147483648), (((($focus->X() + int(((((($focus->{width} - $width) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648)));
                    my $top = List::Util::max(java::lang::Object::jd2i($self->n(3)), List::Util::min(((((java::lang::Object::jd2i($self->n(5)) - $height) & 4294967295) ^ 2147483648) - 2147483648), (((($focus->Y() + int(((((($focus->{height} - $height) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648)));
                    $self->{state}->centerWorldView($camera, $left, $top);
                    return 1;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 215) {
                $self->collect($self->p(1), $self->{selection});
                if (!($self->{selection}->isEmpty())) {
                    my $focus = $self->{selection}->get(0)->{gdObject};
                    my $camera = $self->s(3);
                    my $left = (((($focus->X() + int($focus->{width} / 2) - int($self->{util}->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $top = (((($focus->Y() + int($focus->{height} / 2) - int($self->{util}->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($self->{roomView}) {
                        $self->{state}->centerWorldView($camera, $left, $top);
                        return 1;
                    }
                    my $physicsTarget = $self->{state}->hasPhysics() && $self->{state}->physics()->hasAnchor($self->{selection}->get(0), "Center");
                    if ($physicsTarget && ((lc("yes") eq lc($self->p(2))) || (lc("true") eq lc($self->p(2))))) {
                        $self->{state}->physics()->followCamera($camera, $self->{selection}->get(0));
                    }
                    if ($self->{state}->usesGroupCamera($camera) || $self->{state}->{platforms}->hasBodies() || $self->{state}->{topDown}->usesGrid($self->{selection}->get(0)) || $self->{state}->hasPhysics()) {
                        $self->{state}->centerWorldView($camera, $left, $top);
                    } else {
                        $self->setCameraOrigin($camera, $self->{state}->cameraLeft($camera) + $left, (((($self->{state}->cameraTop($camera) + $top) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                }
                return 1;
            }
            if ($switch_start <= 216) {
                return $self->{inverted} != $self->{state}->{resumed};
            }
            if ($switch_start <= 217) {
                $sign = (("-" eq ($self->p(1) // "\x{110000}")) ? -1 : 1);
                if (("=" eq ($self->p(1) // "\x{110000}"))) {
                    $self->{state}->{cameraPitch} = 0.0;
                    $self->{state}->{cameraYaw} = 0.0;
                }
                if (!((length($self->p(2)) == 0))) {
                    do { my $jo = $self->{state}; $jo->{cameraPitch} += $sign * $self->n(2) };
                }
                if (!((length($self->p(3)) == 0))) {
                    do { my $jo = $self->{state}; $jo->{cameraYaw} += $sign * $self->n(3) };
                }
                return 1;
            }
            if ($switch_start <= 218) {
                $scale = $self->n(1);
                if ($scale >= 0.0 && 'Double'->isFinite($scale)) {
                    $self->{state}->{timeScale} = $scale;
                }
                return 1;
            }
            if ($switch_start <= 219) {
                $layerScale = $self->n(2);
                if ($layerScale >= 0.0 && 'Double'->isFinite($layerScale)) {
                    $self->{state}->{layerTimeScale}->put($self->s(1), $layerScale);
                }
                return 1;
            }
            if ($switch_start <= 220) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->{timeScale}, 1);
            }
            if ($switch_start <= 221) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->cameraLeft($self->s(3)) + $self->{util}->SceneWindowWidth() / 2.0, 1);
            }
            if ($switch_start <= 222) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->cameraTop($self->s(3)) + $self->{util}->SceneWindowHeight() / 2.0, 1);
            }
            if ($switch_start <= 223) {
                return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->{state}->{layerTimeScale}->getOrDefault($self->s(1), 1.0), 2);
            }
            if ($switch_start <= 224) {
                return $self->objects($name, $index, $picked);
            }
        }
}

sub execute {
    my ($invocant, @arguments) = @_;
    return execute_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return execute_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::execute(@arguments) if __PACKAGE__->can('SUPER::execute');
    die "No method execute takes " . scalar(@arguments) . " arguments";
}


sub withNumberFilter {
    my ($self, $name, $operator, $value, $inverted) = @_;
    return $self->SUPER::withNumberFilter(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::withNumberFilter');
        $self->{numberFilters}->add([$name, $operator, $value, ("" . (($inverted ? "true" : "false")))]);
        return $self;
}


# throws Exception
sub matchesNumbers {
    my ($self, $anyType) = @_;
    return $self->SUPER::matchesNumbers(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::matchesNumbers');
        for my $filter (@{java::lang::Object::jforeach($self->{numberFilters})}) {
            my $value = $self->numericVariable($anyType, $filter->[0]);
            if ((lc($filter->[3]) eq 'true' ? 1 : 0) == 'org::allbinary::game::canvas::GDInstructionOperands'->compare($value, do { my $jc = $filter->[1]; $jc }, $self->number($filter->[2]))) {
                return 0;
            }
        }
        return 1;
}


sub withStringFilter {
    my ($self, $name, $operator, $text, $inverted) = @_;
    return $self->SUPER::withStringFilter(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::withStringFilter');
        $self->{stringFilters}->add([$name, $operator, $text, ("" . (($inverted ? "true" : "false")))]);
        return $self;
}


sub withCaptionFilter {
    my ($self, $operator, $text, $inverted) = @_;
    return $self->SUPER::withCaptionFilter(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::withCaptionFilter');
        $self->{captionFilters}->add([$operator, $text, ("" . (($inverted ? "true" : "false")))]);
        return $self;
}


# throws Exception
sub matchesCaptions {
    my ($self, $layer) = @_;
    return $self->SUPER::matchesCaptions(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::matchesCaptions');
        for my $filter (@{java::lang::Object::jforeach($self->{captionFilters})}) {
            my $comparison = ($layer->Text() cmp $self->text($filter->[1]));
            if ((lc($filter->[2]) eq 'true' ? 1 : 0) == 'org::allbinary::game::canvas::GDInstructionOperands'->compare($comparison, $filter->[0], 0)) {
                return 0;
            }
        }
        return 1;
}


# throws Exception
sub matchesStrings {
    my ($self, $anyType) = @_;
    return $self->SUPER::matchesStrings(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::matchesStrings');
        for my $filter (@{java::lang::Object::jforeach($self->{stringFilters})}) {
            my $stored = ($self->{variables}->has($anyType, $filter->[0]) ? java::lang::Object::jstring($self->{variables}->get($anyType, $filter->[0])) : "");
            if ((lc($filter->[3]) eq 'true' ? 1 : 0) == 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($stored cmp $self->text($filter->[2])), $filter->[1], 0)) {
                return 0;
            }
        }
        return 1;
}


sub withAccumulatedForce {
    my ($self) = @_;
    return $self->SUPER::withAccumulatedForce(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withAccumulatedForce');
        $self->{accumulatedForce} = 1;
        return $self;
}


sub withBehaviorAction {
    my ($self, $node, @defaults) = @_; my $defaults = (scalar(@defaults) == 1 && ref($defaults[0]) eq 'ARRAY') ? $defaults[0] : [@defaults];
        $self->{behaviorAction} = 1;
        $self->{behaviorExpressions}->put($self->{type}, $node);
        $self->{behaviorDefaults} = $defaults;
        return $self;
}


sub withHealthDefaults {
    my ($self, $initial, $maximum) = @_;
    return $self->SUPER::withHealthDefaults(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withHealthDefaults');
        $self->{healthDefaults} = [["Health", "Number", $initial], ["CurrentHealth", "Number", $initial], ["MaxHealth", "Number", $maximum]];
        return $self;
}


sub withSwipe {
    my ($self, $seconds, $distance) = @_;
    return $self->SUPER::withSwipe(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withSwipe');
        $self->{swipeSeconds} = $seconds;
        $self->{swipeDistance} = $distance;
        return $self;
}


sub withBehaviorExpression {
    my ($self, $function, $node) = @_;
    return $self->SUPER::withBehaviorExpression(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layout::GDNode'))) && __PACKAGE__->can('SUPER::withBehaviorExpression');
        $self->{behaviorExpressions}->put($function, $node);
        return $self;
}


# throws Exception
sub behaviorValue {
    my ($self, $layer, $function, $argument) = @_;
    return $self->SUPER::behaviorValue(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::behaviorValue');
        my $name = join("::", split(quotemeta("::this.gdUtil."), $function, -1));
        if ((substr($name, -length("::JoystickAngle")) eq "::JoystickAngle")) {
            return $self->{state}->joystick($layer, 1);
        }
        if ((substr($name, -length("::JoystickForce")) eq "::JoystickForce")) {
            return $self->{state}->joystick($layer, 0);
        }
        if ((substr($name, -length(".ObjectStack::Height")) eq ".ObjectStack::Height")) {
            return $self->{state}->stack($layer)->size();
        }
        if ((substr($name, -length(".ObjectStack::HeightOf")) eq ".ObjectStack::HeightOf")) {
            my $elements = 'java::util::ArrayList'->new();
            $self->collect(($argument =~ s/^\s+|\s+$//gr), $elements);
            if ($elements->isEmpty()) {
                return -1;
            }
            my $stack = $self->{state}->stack($layer);
            if ((0 + $self->{selected}) < $self->{selection}->size() && $elements->contains($self->{selection}->get($self->{selected}))) {
                return $stack->indexOf($self->{selection}->get($self->{selected}));
            }
            return $stack->indexOf($self->sourceLayer($elements));
        }
        if ((substr($name, -length(".ObjectSpawner::SpawnerCapacity")) eq ".ObjectSpawner::SpawnerCapacity")) {
            return $self->{state}->spawner($layer)->{capacity};
        }
        if ((substr($name, -length(".ObjectSpawner::SpawnPeriod")) eq ".ObjectSpawner::SpawnPeriod")) {
            return $self->{state}->spawner($layer)->{period};
        }
        if ((substr($name, -length("::AimingAngle")) eq "::AimingAngle") || (index($name, ".PlayingCard::") >= 0)) {
            return $self->SUPER::behaviorValue($layer, $function, $argument);
        }
        my $expression = $self->{behaviorExpressions}->get($name);
        if (!defined($expression)) {
            return $self->SUPER::behaviorValue($layer, $function, $argument);
        }
        my $behavior = do { my $js = $name; my $jsb = index($name, ".") + 1; my $jse = index($name, "::"); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) };
        my $arguments = ((length($argument) == 0) ? ["", $layer, $behavior] : ["", $layer, $behavior, $self->number($argument)]);
        $expression->processExtensionParams($arguments, [(0) x (scalar(@{$arguments}))], [(0) x (scalar(@{$arguments}))], [(0.0) x (scalar(@{$arguments}))]);
        return (($expression->getReturnValue()) // java::lang::Object::jnpe());
}


sub withButtonFilter {
    my ($self, $type, $inverted) = @_;
    return $self->SUPER::withButtonFilter(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withButtonFilter');
        $self->{buttonFilter} = $type;
        $self->{buttonInverted} = $inverted;
        return $self;
}


# throws Exception
sub buttonMatches {
    my ($self, $layer, $type) = @_;
    return $self->SUPER::buttonMatches(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::buttonMatches');
        if (!($self->{state}->layerVisible($layer->{gdObject}->{gdLayerName}))) {
            return 0;
        }
        if ((substr($type, -length("::IsClicked")) eq "::IsClicked")) {
            return $self->{state}->clicked($layer);
        }
        if ((substr($type, -length("::IsPressed")) eq "::IsPressed")) {
            return $self->{state}->pressing($layer);
        }
        if ((substr($type, -length("::IsPressedOutside")) eq "::IsPressedOutside")) {
            return $self->{state}->pressedOutside($layer);
        }
        my $over = $self->{state}->hovered($layer, $self->{util}->MouseX(), $self->{util}->MouseY());
        if ((substr($type, -length("::IsHovered")) eq "::IsHovered")) {
            return $over && !($self->{state}->pressing($layer));
        }
        return !($over) && !($self->{state}->pressing($layer)) && !($self->{state}->pressedOutside($layer));
}


sub withPointerSelection {
    my ($self, $name) = @_;
    return $self->SUPER::withPointerSelection(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withPointerSelection');
        $self->{pointerSelection} = $name;
        return $self;
}


sub withCollisionOrigin {
    my ($self, $x, $y) = @_;
    return $self->SUPER::withCollisionOrigin(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withCollisionOrigin');
        $self->{originX} = $x;
        $self->{originY} = $y;
        return $self;
}


sub withPointerSource {
    my ($self) = @_;
    return $self->SUPER::withPointerSource(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withPointerSource');
        $self->{pointerSource} = 1;
        return $self;
}


sub withPointerFilter {
    my ($self) = @_;
    return $self->SUPER::withPointerFilter(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withPointerFilter');
        $self->{pointerFilter} = 1;
        return $self;
}


sub withCreatedMarchingField {
    my ($self, $width, $height) = @_;
    return $self->SUPER::withCreatedMarchingField(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withCreatedMarchingField');
        $self->{fieldCellWidth} = $width;
        $self->{fieldCellHeight} = $height;
        return $self->withNewestInstance();
}


sub withNewestStackMember {
    my ($self) = @_;
    return $self->SUPER::withNewestStackMember(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withNewestStackMember');
        $self->{newestStackMember} = 1;
        return $self;
}


sub withCreatedOrbitTarget {
    my ($self) = @_;
    return $self->SUPER::withCreatedOrbitTarget(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withCreatedOrbitTarget');
        return $self->withNewestInstance();
}


sub withNewestInstance {
    my ($self) = @_;
    return $self->SUPER::withNewestInstance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withNewestInstance');
        $self->{createdOrbitTarget} = 1;
        return $self;
}


sub withPlatformCollisionSelection {
    my ($self) = @_;
    return $self->SUPER::withPlatformCollisionSelection(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withPlatformCollisionSelection');
        $self->{platformCollisionSelection} = 1;
        return $self;
}


sub withIteratedCollisionTarget {
    my ($self) = @_;
    return $self->SUPER::withIteratedCollisionTarget(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withIteratedCollisionTarget');
        $self->{iteratedCollisionTarget} = 1;
        return $self;
}


sub withCollisionSlot {
    my ($self, $slot) = @_;
    return $self->SUPER::withCollisionSlot(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withCollisionSlot');
        $self->{collisionSlot} = $slot;
        return $self;
}


sub tileOverlap {
    my ($class, $map, $left, $top, $right, $bottom) = @_;
        my $surfaces = $map->{tileSurfaces};
        for (my $i = 0; $i < scalar(@{$surfaces}); $i = (((($i + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
            if ($right > (((($map->getXP() + $surfaces->[$i]) & 4294967295) ^ 2147483648) - 2147483648) && $bottom > (((($map->getYP() + $surfaces->[$i + 1]) & 4294967295) ^ 2147483648) - 2147483648) && $left < (((($map->getXP() + $surfaces->[$i + 2]) & 4294967295) ^ 2147483648) - 2147483648) && $top < (((($map->getYP() + $surfaces->[$i + 3]) & 4294967295) ^ 2147483648) - 2147483648)) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub intersectsTiles {
    my ($class, $map, $other) = @_;
        my $surfaces = $other->{tileSurfaces};
        if (java::lang::Object::jsame($surfaces, ($org::allbinary::game::layer::GDGameLayer::NO_TILE_SURFACES // java::lang::Object::jstatic('org::allbinary::game::layer::GDGameLayer', 'NO_TILE_SURFACES')))
            ) {
            return 'org::allbinary::game::canvas::GDInstruction'->tileOverlap($map, 'org::allbinary::game::canvas::GDInstructionOperands'->property($other->{gdObject}, "BoundingBoxLeft"), 'org::allbinary::game::canvas::GDInstructionOperands'->property($other->{gdObject}, "BoundingBoxTop"), 'org::allbinary::game::canvas::GDInstructionOperands'->property($other->{gdObject}, "BoundingBoxRight"), 'org::allbinary::game::canvas::GDInstructionOperands'->property($other->{gdObject}, "BoundingBoxBottom"));
        }
        for (my $i = 0; $i < scalar(@{$surfaces}); $i = (((($i + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
            if ('org::allbinary::game::canvas::GDInstruction'->tileOverlap($map, (((($other->getXP() + $surfaces->[$i]) & 4294967295) ^ 2147483648) - 2147483648), (((($other->getYP() + $surfaces->[$i + 1]) & 4294967295) ^ 2147483648) - 2147483648), (((($other->getXP() + $surfaces->[$i + 2]) & 4294967295) ^ 2147483648) - 2147483648), (((($other->getYP() + $surfaces->[$i + 3]) & 4294967295) ^ 2147483648) - 2147483648))) {
                return 1;
            }
        }
        return 0;
}


sub orbitContact {
    my ($class, $surface, $moving, $contact) = @_;
        my $angle = (($surface->Angle()) * 3.14159265358979 / 180);
        my $cos = cos($angle);
        my $sin = sin($angle);
        my $dx = (((($moving->CenterX() - $surface->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
        my $dy = (((($moving->CenterY() - $surface->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
        my $c = abs($cos);
        my $s = abs($sin);
        if (2.0 * abs($dx) > $moving->{width} + $c * $surface->{width} + $s * $surface->{height} || 2.0 * abs($dy) > $moving->{height} + $s * $surface->{width} + $c * $surface->{height}) {
            return 0;
        }
        my $u = $dx * $cos + $dy * $sin;
        my $v = $dy * $cos - $dx * $sin;
        my $along = ($surface->{width} + $c * $moving->{width} + $s * $moving->{height}) * 0.5 - abs($u);
        my $across = ($surface->{height} + $s * $moving->{width} + $c * $moving->{height}) * 0.5 - abs($v);
        if ($along < 0.0 || $across < 0.0) {
            return 0;
        }
        if (scalar(@{$contact}) == 3) {
            my $sign = 'Math'->copySign(1.0, ($along < $across ? $u : $v));
            $contact->[0] = $sign * (($along < $across ? $cos : -$sin));
            $contact->[1] = $sign * (($along < $across ? $sin : $cos));
            $contact->[2] = java::lang::Object::jfmin($along, $across) + 1.0;
        }
        return 1;
}


sub fieldContact {
    my ($class, $field, $body, $displacement) = @_;
        my $left = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($body, "BoundingBoxLeft");
        my $right = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($body, "BoundingBoxRight");
        my $top = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($body, "BoundingBoxTop");
        my $bottom = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($body, "BoundingBoxBottom");
        my $west = 0.0;
        my $east = 0.0;
        my $north = 0.0;
        my $south = 0.0;
        my $bounds = $field->hitboxes();
        for (my $i = 0; $i < scalar(@{$bounds}); $i = (((($i + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $x = $bounds->[$i];
            my $y = $bounds->[$i + 1];
            my $endX = (((($x + $bounds->[$i + 2]) & 4294967295) ^ 2147483648) - 2147483648);
            my $endY = (((($y + $bounds->[$i + 3]) & 4294967295) ^ 2147483648) - 2147483648);
            if ($right <= $x || $left >= $endX || $top >= $endY || $bottom <= $y) {
                next;
            }
            if (scalar(@{$displacement}) == 0) {
                return 1;
            }
            $west = java::lang::Object::jfmax($west, $right - $x);
            $east = java::lang::Object::jfmax($east, $endX - $left);
            $north = java::lang::Object::jfmax($north, $bottom - $y);
            $south = java::lang::Object::jfmax($south, $endY - $top);
        }
        if ($west == 0.0) {
            return 0;
        }
        my $dx = ($west < $east ? -POSIX::ceil($west) : POSIX::ceil($east));
        my $dy = ($north < $south ? -POSIX::ceil($north) : POSIX::ceil($south));
        $displacement->[0] = (abs($dx) < abs($dy) ? $dx : 0);
        $displacement->[1] = (abs($dx) < abs($dy) ? 0 : $dy);
        return 1;
}


# throws Exception
sub intersects {
    my ($class, $first, $second) = @_;
        if (java::lang::Object::jsame($first, $second)
             || $first->isDestroyed() || $second->isDestroyed()) {
            return 0;
        }
        if (!java::lang::Object::jsame($first->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ) {
            return 'org::allbinary::game::canvas::GDInstruction'->fieldContact($first->{field}, $second, $org::allbinary::game::canvas::GDInstruction::NO_CONTACT);
        }
        if (!java::lang::Object::jsame($second->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ) {
            return 'org::allbinary::game::canvas::GDInstruction'->fieldContact($second->{field}, $first, $org::allbinary::game::canvas::GDInstruction::NO_CONTACT);
        }
        if ($first->hasPathBox() && $second->hasPathBox()) {
            return $first->pathContact($second);
        }
        my $a = $first->{gdObject};
        my $b = $second->{gdObject};
        if ($b->{orbitSurface} && $a->Angle() == 0) {
            return 'org::allbinary::game::canvas::GDInstruction'->orbitContact($b, $a, $org::allbinary::game::canvas::GDInstruction::NO_CONTACT);
        }
        if ($a->{orbitSurface} && $b->Angle() == 0) {
            return 'org::allbinary::game::canvas::GDInstruction'->orbitContact($a, $b, $org::allbinary::game::canvas::GDInstruction::NO_CONTACT);
        }
        if ($a->Angle() == 0 && $b->Angle() == 0 && $a->{width} > 0 && $a->{height} > 0 && $b->{width} > 0 && $b->{height} > 0) {
            if (scalar(@{$a->collisionParts()}) > 0 && scalar(@{$b->collisionParts()}) == 0) {
                return $a->intersectsCenteredParts($b);
            }
            if (scalar(@{$b->collisionParts()}) > 0 && scalar(@{$a->collisionParts()}) == 0) {
                return $b->intersectsCenteredParts($a);
            }
        }
        if ($a->{width} > 0 && $b->{width} > 0 && $a->{height} > 0 && $b->{height} > 0 && ('org::allbinary::game::canvas::GDInstructionOperands'->property($a, "BoundingBoxRight") < 'org::allbinary::game::canvas::GDInstructionOperands'->property($b, "BoundingBoxLeft") || 'org::allbinary::game::canvas::GDInstructionOperands'->property($b, "BoundingBoxRight") < 'org::allbinary::game::canvas::GDInstructionOperands'->property($a, "BoundingBoxLeft") || 'org::allbinary::game::canvas::GDInstructionOperands'->property($a, "BoundingBoxBottom") < 'org::allbinary::game::canvas::GDInstructionOperands'->property($b, "BoundingBoxTop") || 'org::allbinary::game::canvas::GDInstructionOperands'->property($b, "BoundingBoxBottom") < 'org::allbinary::game::canvas::GDInstructionOperands'->property($a, "BoundingBoxTop"))) {
            return 0;
        }
        if (!java::lang::Object::jsame($first->{tileSurfaces}, ($org::allbinary::game::layer::GDGameLayer::NO_TILE_SURFACES // java::lang::Object::jstatic('org::allbinary::game::layer::GDGameLayer', 'NO_TILE_SURFACES')))
            ) {
            return 'org::allbinary::game::canvas::GDInstruction'->intersectsTiles($first, $second);
        }
        if (!java::lang::Object::jsame($second->{tileSurfaces}, ($org::allbinary::game::layer::GDGameLayer::NO_TILE_SURFACES // java::lang::Object::jstatic('org::allbinary::game::layer::GDGameLayer', 'NO_TILE_SURFACES')))
            ) {
            return 'org::allbinary::game::canvas::GDInstruction'->intersectsTiles($second, $first);
        }
        if ($b->{width} == 0 && $b->{height} == 0 && $a->{width} > 0 && $a->{height} > 0) {
            return $second->getCollidableInferface()->isCollision($second, $first);
        }
        return $first->getCollidableInferface()->isCollision($first, $second);
}


sub restrictLinkSource {
    my ($class, $layers, $source) = @_;
        if ($layers->contains($source)) {
            $layers->clear();
            $layers->add($source);
        }
}


# throws Exception
sub followRectangleBorder {
    my ($self, $picked) = @_;
    return $self->SUPER::followRectangleBorder(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::followRectangleBorder');
        $self->collect($self->p(1), $self->{selection});
        if (scalar(@{$picked}) == 1) {
            'org::allbinary::game::canvas::GDInstruction'->restrictLinkSource($self->{selection}, $picked->[0]);
        }
        my $centers = 'java::util::ArrayList'->new();
        $self->collect($self->p(3), $centers);
        my $chooseCorner = ($self->{type} eq "RectangleMovement::MoveToNearestCorner");
        for my $moving (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($moving->isDestroyed() || java::lang::Object::jsame($moving->{rectanglePath}, ($org::allbinary::game::layer::GDRectanglePath::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDRectanglePath', 'EMPTY')))
            ) {
                next;
            }
            my $selectedCenter = -1;
            my $distance = (9**9**9);
            for (my $i = 0; $i < $centers->size(); $i++) {
                my $center = $centers->get($i);
                if (java::lang::Object::jsame($moving, $center)
             || $center->isDestroyed()) {
                    next;
                }
                if ($moving->{linkedGDGameLayerList}->contains($center)) {
                    $selectedCenter = $i;
                    last;
                }
                my $nextDistance = 'org::allbinary::game::canvas::GDInstructionOperands'->distanceToClosestEdge($center, $moving);
                if ($nextDistance < $distance) {
                    $distance = $nextDistance;
                    $selectedCenter = $i;
                }
            }
            if ($selectedCenter < 0) {
                next;
            }
            my $center = $centers->get($selectedCenter);
            if (!($moving->{linkedGDGameLayerList}->contains($center))) {
                'org::allbinary::game::canvas::GDInstruction'->link($moving, $center);
                $self->{variables}->set($moving->{gdObject}, "__RectangleMovement.Linked", 1);
                $self->{variables}->set($moving->{gdObject}, "__RectangleMovement.DistanceToClosestEdge", $distance);
            }
            my $path = $moving->{rectanglePath};
            $path->set("SetLeft", 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxLeft"));
            $path->set("SetRight", 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxRight"));
            $path->set("SetTop", 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxTop"));
            $path->set("SetBottom", 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxBottom"));
            if ($chooseCorner) {
                $path->nearestCorner('org::allbinary::game::canvas::GDInstructionOperands'->movingCenter($moving, 1), 'org::allbinary::game::canvas::GDInstructionOperands'->movingCenter($moving, 0));
            }
        }
        return 1;
}


sub withUnlinkOnDelete {
    my ($self) = @_;
    return $self->SUPER::withUnlinkOnDelete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::withUnlinkOnDelete');
        $self->{unlinkOnDelete} = 1;
        return $self;
}


# throws Exception
sub unlinkAll {
    my ($class, $owner) = @_;
        my $links = $owner->{linkedGDGameLayerList};
        for (my $n = (((($links->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $n >= 0; $n--) {
            my $partner = $links->get($n);
            $partner->{linkedGDGameLayerList}->remove($owner);
        }
        $links->clear();
}


# throws Exception
sub link {
    my ($class, $first, $second) = @_;
        if (java::lang::Object::jsame($first, $second)
             || $first->isDestroyed() || $second->isDestroyed()) {
            return;
        }
        if (!($first->{linkedGDGameLayerList}->contains($second))) {
            $first->{linkedGDGameLayerList}->add($second);
        }
        if (!($second->{linkedGDGameLayerList}->contains($first))) {
            $second->{linkedGDGameLayerList}->add($first);
        }
}


sub bombCoordinate {
    my ($class, $position) = @_;
        return ((((int(java::lang::Object::jround_long(do { my $jl = $position; my $jr = $org::allbinary::game::canvas::GDInstruction::BOMB_CELL; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) * $org::allbinary::game::canvas::GDInstruction::BOMB_CELL) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub canPutBomb {
    my ($self, $player) = @_;
    return $self->SUPER::canPutBomb(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::canPutBomb');
        my $settings = "__behavior." . ($self->p(1) // 'null') . ".";
        my $capacity = java::lang::Object::jd2i($self->numericVariable($player->{gdObject}, ($settings // 'null') . "BombCapacity"));
        my $id = java::lang::Object::jd2i($self->numericVariable($player->{gdObject}, ($settings // 'null') . "Id"));
        my $x = 'org::allbinary::game::canvas::GDInstruction'->bombCoordinate($player->{gdObject}->X());
        my $y = 'org::allbinary::game::canvas::GDInstruction'->bombCoordinate($player->{gdObject}->Y());
        $self->collectScene($self->p(2), $self->{state}->{bombCandidates});
        my $owned = 0;
        for my $bomb (@{java::lang::Object::jforeach($self->{state}->{bombCandidates})}) {
            if ($bomb->isDestroyed()) {
                next;
            }
            if ($bomb->{gdObject}->X() == $x && $bomb->{gdObject}->Y() == $y) {
                return 0;
            }
            if ($self->numericVariable(do { my $jc = $bomb->{gdObject}; $jc }, "__behavior." . ($self->p(3) // 'null') . ".PlayerId") == $id) {
                (++$owned > 2147483647 && ($owned = -2147483648));
            }
        }
        return $owned < $capacity;
}


# throws Exception
sub putBomb {
    my ($self, $player) = @_;
    return $self->SUPER::putBomb(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::putBomb');
        my $factory = $self->{namedObjects}->get($self->p(2));
        if (!defined($factory) || !($self->canPutBomb($player))) {
            return;
        }
        my $settings = "__behavior." . ($self->p(1) // 'null') . ".";
        my $id = java::lang::Object::jd2i($self->numericVariable($player->{gdObject}, ($settings // 'null') . "Id"));
        my $range = java::lang::Object::jd2i($self->numericVariable($player->{gdObject}, ($settings // 'null') . "BombRange"));
        my $x = 'org::allbinary::game::canvas::GDInstruction'->bombCoordinate($player->{gdObject}->X());
        my $y = 'org::allbinary::game::canvas::GDInstruction'->bombCoordinate($player->{gdObject}->Y());
        my $bomb = $factory->create($self->{state}, $x, $y, "");
        my $behavior = "__behavior." . ($self->p(3) // 'null') . ".";
        $self->{variables}->set($bomb->{gdObject}, ($behavior // 'null') . "PlayerId", $id);
        $self->{variables}->set(do { my $jc = $bomb->{gdObject}; $jc }, ($self->p(3) // 'null') . "::PlayerId", $id);
        $self->{variables}->set($bomb->{gdObject}, ($behavior // 'null') . "ExplosionRange", $range);
        $self->{variables}->set($bomb->{gdObject}, "IsOverlaping." . $id, 1);
        $self->{state}->resetObjectTimer($bomb, "Detonator");
        $bomb->{gdObject}->{zOrder} = (((($bomb->{gdObject}->{placementDepthBase} + $y) & 4294967295) ^ 2147483648) - 2147483648) + $org::allbinary::game::canvas::GDInstruction::BOMB_DEPTH;
        $bomb->moveDXYZ(0, 0, (((((0 + $bomb->{gdObject}->{zOrder}) - $bomb->getZP()) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{state}->updateDepth($bomb);
}


# throws Exception
sub bombContact {
    my ($self, $player, $allow) = @_;
    return $self->SUPER::bombContact(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::bombContact');
        my $key = "IsOverlaping." . java::lang::Object::jd2i($self->numericVariable(do { my $jc = $player->{gdObject}; $jc }, "__behavior." . ($self->p(1) // 'null') . ".Id"));
        $self->collectScene($self->p(2), $self->{state}->{bombCandidates});
        for my $bomb (@{java::lang::Object::jforeach($self->{state}->{bombCandidates})}) {
            if ($bomb->isDestroyed()) {
                next;
            }
            my $touching = 'org::allbinary::game::canvas::GDInstruction'->intersects($player, $bomb);
            if ($allow) {
                if ($touching) {
                    $self->{variables}->set($bomb->{gdObject}, $key, 1);
                }
                next;
            }
            if (java::lang::Object::jequals(1, $self->{variables}->get($bomb->{gdObject}, $key))) {
                my $distance = 'Math'->hypot((((($player->{gdObject}->CenterX() - $bomb->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648), (((($player->{gdObject}->CenterY() - $bomb->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648));
                if ($distance <= $org::allbinary::game::canvas::GDInstruction::BOMB_CLEARANCE) {
                    next;
                }
                $self->{variables}->set($bomb->{gdObject}, $key, 0);
            }
            if ($touching) {
                $self->{state}->{topDown}->separate($player, $bomb);
            }
        }
}


# throws Exception
sub calculateGridNeighbors {
    my ($self) = @_;
    return $self->SUPER::calculateGridNeighbors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::calculateGridNeighbors');
        $self->collect($self->p(1), $self->{selection});
        my $neighbors = 'java::util::ArrayList'->new();
        $self->collect($self->p(2), $neighbors);
        for my $cell (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($cell->isDestroyed()) {
                next;
            }
            my $tile = $cell->{gdObject};
            my $centerX = $tile->CenterX();
            my $centerY = $tile->CenterY();
            my $count = 0;
            for (my $row = -1; $row <= 1; $row++) {
                for (my $column = -1; $column <= 1; $column++) {
                    my $x = (((($centerX + (((($column * $tile->{width}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $y = (((($centerY + (((($row * $tile->{width}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    for my $neighbor (@{java::lang::Object::jforeach($neighbors)}) {
                        if (java::lang::Object::jsame($neighbor, $cell)
             || $neighbor->isDestroyed()) {
                            next;
                        }
                        if ($self->linkPoint($neighbor, $x + $self->{originX} * abs($neighbor->{gdObject}->{scaleX}), $y + $self->{originY} * abs($neighbor->{gdObject}->{scaleY}))) {
                            (++$count > 2147483647 && ($count = -2147483648));
                            last;
                        }
                    }
                }
            }
            $self->{variables}->set($tile, ($org::allbinary::game::canvas::GDInstructionOperands::GRID_NEIGHBORS // java::lang::Object::jstatic('org::allbinary::game::canvas::GDInstructionOperands', 'GRID_NEIGHBORS')), $count);
        }
        return 1;
}


# throws Exception
sub linkHexagonalNeighbors {
    my ($self, $picked) = @_;
    return $self->SUPER::linkHexagonalNeighbors(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::linkHexagonalNeighbors');
        $self->collect($self->p(1), $self->{selection});
        if (scalar(@{$picked}) == 1) {
            'org::allbinary::game::canvas::GDInstruction'->restrictLinkSource($self->{selection}, $picked->[0]);
        }
        my $neighbors = 'java::util::ArrayList'->new();
        $self->collect($self->p(2), $neighbors);
        my $width = $self->n(3);
        my $row = $self->n(4) * 0.75;
        for my $source (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($source->isDestroyed()) {
                next;
            }
            for my $neighbor (@{java::lang::Object::jforeach($neighbors)}) {
                if (java::lang::Object::jsame($neighbor, $source)
             || $neighbor->isDestroyed()) {
                    next;
                }
                my $x = $source->{gdObject}->X() + $self->{originX} * abs($neighbor->{gdObject}->{scaleX});
                my $y = $source->{gdObject}->Y() + $self->{originY} * abs($neighbor->{gdObject}->{scaleY});
                if ($self->linkPoint($neighbor, $x + $width, $y) || $self->linkPoint($neighbor, $x - $width, $y) || $self->linkPoint($neighbor, $x + $width / 2.0, $y + $row) || $self->linkPoint($neighbor, $x - $width / 2.0, $y + $row) || $self->linkPoint($neighbor, $x + $width / 2.0, $y - $row) || $self->linkPoint($neighbor, $x - $width / 2.0, $y - $row)) {
                    'org::allbinary::game::canvas::GDInstruction'->link($source, $neighbor);
                }
            }
        }
        return 1;
}


sub linkPoint {
    my ($self, $neighbor, $x, $y) = @_;
    return $self->SUPER::linkPoint(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::linkPoint');
        return $self->{state}->{platforms}->contains($neighbor, int(java::lang::Object::jround_long($x)), int(java::lang::Object::jround_long($y)));
}


# throws Exception
sub canReach {
    my ($self, $picked) = @_;
    return $self->SUPER::canReach(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::canReach');
        my $result = $self->{state}->picks($self->{resultNode});
        $result->reset();
        $self->collectScene($self->p(1), $self->{selection});
        for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
            $result->consider($candidate);
        }
        $self->collect($self->p(1), $self->{selection});
        my $remaining = 'java::util::IdentityHashMap'->new();
        for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
            if (!($candidate->isDestroyed())) {
                $remaining->put($candidate, 1);
            }
        }
        my $queue = 'java::util::ArrayList'->new();
        $self->collect($self->p(2), $queue);
        my $head = 0;
        my $distance = 0;
        my $found = 0;
        while ($head < $queue->size()) {
            my $end = $queue->size();
            while ($head < $end) {
                my $source = $queue->get(($head++ + 0 * ($head > 2147483647 && ($head = -2147483648))));
                if ($source->isDestroyed()) {
                    next;
                }
                if ($distance == 0) {
                    $self->{variables}->set($source->{gdObject}, "__linkTools.weightSum", 0);
                }
                my $links = $source->{linkedGDGameLayerList};
                for (my $i = 0; $i < $links->size(); $i++) {
                    my $adjacent = $links->get($i);
                    if (!defined($remaining->remove($adjacent))) {
                        next;
                    }
                    $result->include($adjacent);
                    $self->{variables}->set($adjacent->{gdObject}, "__linkTools.weightSum", (((($distance + 1) & 4294967295) ^ 2147483648) - 2147483648));
                    $queue->add($adjacent);
                    if (!($found)) {
                        $self->pick($picked, $adjacent);
                    }
                    $found = 1;
                }
            }
            (++$distance > 2147483647 && ($distance = -2147483648));
        }
        return $self->{inverted} != $found;
}


sub withCollisionPair {
    my ($self, $output, $moving) = @_;
    return $self->SUPER::withCollisionPair(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::withCollisionPair');
        $self->{resultNode} = $output;
        $self->{pairSelection} = 1;
        $self->{movingPair} = $moving;
        return $self;
}


# throws Exception
sub selectPhysicsPairs {
    my ($self) = @_;
    return $self->SUPER::selectPhysicsPairs(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectPhysicsPairs');
        my $matches = $self->{state}->picks($self->{resultNode});
        $matches->reset();
        my $targets = 'java::util::ArrayList'->new();
        $self->collect($self->p(2), $targets);
        my $started = ($self->{type} eq "Physics2::CollisionStarted");
        for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            $matches->consider($layer);
        }
        if (!($self->{inverted})) {
            for my $target (@{java::lang::Object::jforeach($targets)}) {
                $matches->consider($target);
            }
        }
        my $found = 0;
        for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($layer->isDestroyed()) {
                next;
            }
            my $hit = 0;
            for my $target (@{java::lang::Object::jforeach($targets)}) {
                if (!java::lang::Object::jsame($layer, $target)
             && !($target->isDestroyed()) && $self->{state}->physics()->touching_jsig_GDGameLayer_GDGameLayer_BOOLEAN($layer, $target, $started)) {
                    $hit = 1;
                    if (!($self->{inverted})) {
                        $matches->include($target);
                    }
                }
            }
            if ($hit != $self->{inverted}) {
                $matches->include($layer);
                $found = 1;
            }
        }
        return $found;
}


# throws Exception
sub selectPair {
    my ($self) = @_;
    return $self->SUPER::selectPair(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectPair');
        my $matches = $self->{state}->picks($self->{resultNode});
        $matches->reset();
        my $targets = 'java::util::ArrayList'->new();
        $self->collect($self->p(1), $targets);
        for my $layer (@{java::lang::Object::jforeach($self->{selection})}) {
            $matches->consider($layer);
        }
        for my $layer (@{java::lang::Object::jforeach($targets)}) {
            $matches->consider($layer);
        }
        my $found = 0;
        for my $source (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($source->isDestroyed()) {
                next;
            }
            my $blocked = 0;
            for my $target (@{java::lang::Object::jforeach($targets)}) {
                if (java::lang::Object::jsame($source, $target)
             || $target->isDestroyed()) {
                    next;
                }
                my $a = $source->{gdObject};
                my $b = $target->{gdObject};
                my $x = $a->X() - $a->{boxOriginX} * abs($a->{scaleX});
                my $y = $a->Y() - $a->{boxOriginY} * abs($a->{scaleY});
                my $u = $b->X() - $b->{boxOriginX} * abs($b->{scaleX});
                my $v = $b->Y() - $b->{boxOriginY} * abs($b->{scaleY});
                if ($x + $a->{width} <= $u || $x >= $u + $b->{width} || $y + $a->{height} <= $v || $y >= $v + $b->{height}) {
                    next;
                }
                if ($self->{inverted}) {
                    $blocked = 1;
                    last;
                }
                if ($self->{movingPair}) {
                    if ((0 + $self->{pairFrame}) == $self->{state}->frameIndex() && (0 + $self->{previousPairX}) == $a->X() && (0 + $self->{previousPairY}) == $a->Y()) {
                        die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Collision loop did not move " . ($a->{name} // 'null'));
                    }
                    $self->{pairFrame} = $self->{state}->frameIndex();
                    $self->{previousPairX} = $a->X();
                    $self->{previousPairY} = $a->Y();
                }
                $matches->include($source);
                $matches->include($target);
                return 1;
            }
            if ($self->{inverted} && !($blocked)) {
                $matches->include($source);
                $found = 1;
            }
        }
        return $found;
}


sub saveActionPair {
    my ($self, $source, $target) = @_;
    return $self->SUPER::saveActionPair(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::saveActionPair');
        $self->{collisionContext}->[0] = $source;
        $self->{collisionContext}->[1] = $target;
        $self->pick($self->{collisionContext}, $source);
        my $targetIndex = (((($self->{collisionActionOffset} + $self->{collisionSlot}) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{collisionSlot} >= 0 && $targetIndex < scalar(@{$self->{collisionContext}})) {
            $self->{collisionContext}->[$targetIndex] = $target;
        }
}


# throws Exception
sub filteredContact {
    my ($self, $source, $target) = @_;
    return $self->SUPER::filteredContact(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::filteredContact');
        my $a = $source->{gdObject};
        my $b = $target->{gdObject};
        if (scalar(@{$self->{parameters}}) > 4 && $a->Angle() == 0 && $b->Angle() == 0) {
            my $tolerance = (("yes" eq ($self->p(4) // "\x{110000}")) ? 1 : 0);
            return (((($a->X() + $a->{width}) & 4294967295) ^ 2147483648) - 2147483648) >= (((($b->X() + $tolerance) & 4294967295) ^ 2147483648) - 2147483648) && (((($b->X() + $b->{width}) & 4294967295) ^ 2147483648) - 2147483648) >= (((($a->X() + $tolerance) & 4294967295) ^ 2147483648) - 2147483648) && (((($a->Y() + $a->{height}) & 4294967295) ^ 2147483648) - 2147483648) >= (((($b->Y() + $tolerance) & 4294967295) ^ 2147483648) - 2147483648) && (((($b->Y() + $b->{height}) & 4294967295) ^ 2147483648) - 2147483648) >= (((($a->Y() + $tolerance) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return 'org::allbinary::game::canvas::GDInstruction'->intersects($source, $target);
}


# throws Exception
sub collisionSelection {
    my ($self, $picked) = @_;
    return $self->SUPER::collisionSelection(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::collisionSelection');
        my $targets = 'java::util::ArrayList'->new();
        $self->collect($self->p(1), $targets);
        my $filter = ($self->{type} eq "CollisionNP");
        my $selection = $self->{state}->picks($self->{resultNode});
        if ($filter) {
            $selection->reset();
        }
        my $matched = 0;
        for my $source (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($source->isDestroyed()) {
                next;
            }
            my $overlap = 0;
            for my $target (@{java::lang::Object::jforeach($targets)}) {
                if (java::lang::Object::jsame($source, $target)
             || $target->isDestroyed()) {
                    next;
                }
                $overlap = ($filter ? $self->filteredContact($source, $target) : 'org::allbinary::game::canvas::GDInstruction'->intersects($source, $target));
                if ($overlap) {
                    if ($filter && !($matched) && !($self->{inverted}) && $self->{collisionActionOffset} >= 0) {
                        $self->saveActionPair($source, $target);
                    }
                    last;
                }
            }
            if ($filter) {
                $selection->consider($source);
                if ($self->{inverted} != $overlap) {
                    if (!($matched)) {
                        $self->pick($picked, $source);
                        $self->pick($self->{createSource}, $source);
                    }
                    $selection->include($source);
                    $matched = 1;
                }
            } elsif ($overlap != ($self->{type} eq "AllCollide")) {
                return $self->{inverted};
            }
        }
        return ($filter ? $matched : !($self->{inverted}));
}


# throws Exception
sub colliding {
    my ($self, $picked) = @_;
    return $self->SUPER::colliding(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::colliding');
        my $candidates = 'java::util::ArrayList'->new();
        $self->collect($self->p(1), $candidates);
        if ($self->{iteratedCollisionTarget} && $self->{collisionSlot} >= 0 && $self->{collisionSlot} < scalar(@{$picked})) {
            my $iteration = $picked->[$self->{collisionSlot}];
            if (!($candidates->contains($iteration))) {
                return $self->{inverted};
            }
            $candidates->clear();
            $candidates->add($iteration);
        }
        if ($self->{targetCollision} >= 0) {
            my $hits = $self->{state}->picks($self->{targetCollision});
            $hits->reset();
            my $found = 0;
            for my $second (@{java::lang::Object::jforeach($candidates)}) {
                $hits->consider($second);
                if ($second->isDestroyed()) {
                    next;
                }
                my $contact = 0;
                for my $first (@{java::lang::Object::jforeach($self->{selection})}) {
                    if (!java::lang::Object::jsame($first, $second)
             && !($first->isDestroyed()) && $self->filteredContact($first, $second)) {
                        $contact = 1;
                        if ($self->{collisionActionOffset} >= 0) {
                            $self->saveActionPair($first, $second);
                        } else {
                            $self->pick($self->{collisionContext}, $first);
                        }
                        if ($self->{collisionSlot} >= 0 && $self->{collisionSlot} < scalar(@{$self->{collisionContext}})) {
                            $self->{collisionContext}->[$self->{collisionSlot}] = $second;
                        }
                        last;
                    }
                }
                if ($contact != $self->{inverted}) {
                    $hits->include($second);
                    $found = 1;
                }
            }
            return $found;
        }
        for my $first (@{java::lang::Object::jforeach($self->{selection})}) {
            if ($first->isDestroyed()) {
                next;
            }
            for my $second (@{java::lang::Object::jforeach($candidates)}) {
                if (java::lang::Object::jsame($first, $second)
             || $second->isDestroyed()) {
                    next;
                }
                if ('org::allbinary::game::canvas::GDInstruction'->intersects($first, $second)) {
                    if ($self->{inverted}) {
                        return 0;
                    }
                    if ($self->{collisionActionOffset} >= 0) {
                        $self->saveActionPair($first, $second);
                    }
                    $self->pick($picked, $first);
                    if ($self->{collisionSlot} >= 0 && $self->{collisionSlot} < scalar(@{$picked})) {
                        $picked->[$self->{collisionSlot}] = $second;
                    }
                    return 1;
                }
            }
        }
        return $self->{inverted};
}


# throws Exception
sub dragCamera {
    my ($self) = @_;
    return $self->SUPER::dragCamera(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dragCamera');
        if ($self->{state}->startedTouches() > 0 && !($self->{state}->hasPointer($self->{cameraPointer}))) {
            $self->{cameraPointer} = $self->{state}->startedId(0);
            $self->{previousPointerX} = $self->{state}->touchCoordinate($self->{cameraPointer}, 1);
            $self->{previousPointerY} = $self->{state}->touchCoordinate($self->{cameraPointer}, 0);
        }
        if (!($self->{state}->hasPointer($self->{cameraPointer}))) {
            $self->{cameraPointer} = -1;
            return;
        }
        my $name = $self->s(2);
        my $direction = $self->s(3);
        my $x = $self->{state}->touchCoordinate($self->{cameraPointer}, 1);
        my $y = $self->{state}->touchCoordinate($self->{cameraPointer}, 0);
        my $dx = (($direction eq "vertical") ? 0 : (((($self->{previousPointerX} - $x) & 4294967295) ^ 2147483648) - 2147483648));
        my $dy = (($direction eq "horizontal") ? 0 : (((($self->{previousPointerY} - $y) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{previousPointerX} = $x;
        $self->{previousPointerY} = $y;
        if ($self->{roomView}) {
            my $zoom = $self->{state}->cameraZoom($name);
            $self->{state}->centerWorldView($name, (((($self->{state}->cameraLeft($name) + int(java::lang::Object::jround_long(do { my $jl = $dx; my $jr = $zoom; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{state}->cameraTop($name) + int(java::lang::Object::jround_long(do { my $jl = $dy; my $jr = $zoom; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648));
            return;
        }
        $self->setCameraOrigin($name, (((($self->{state}->cameraLeft($name) + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{state}->cameraTop($name) + $dy) & 4294967295) ^ 2147483648) - 2147483648));
}


sub withDistanceTargets {
    my ($self, $output) = @_;
    return $self->SUPER::withDistanceTargets(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withDistanceTargets');
        $self->{distanceTargets} = 1;
        $self->{resultNode} = $output;
        return $self;
}


# throws Exception
sub selectDistanceTargets {
    my ($self) = @_;
    return $self->SUPER::selectDistanceTargets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectDistanceTargets');
        my $result = $self->{state}->picks($self->{resultNode});
        $result->reset();
        $self->collect($self->p(1), $self->{selection});
        my $nearest = $self->{state}->{nearestByNode}->get($self->{nearestNode});
        my $matched = 0;
        for ($self->{selected} = 0; (0 + $self->{selected}) < $self->{selection}->size(); (++$self->{selected} > 2147483647 && ($self->{selected} = -2147483648))) {
            my $target = $self->{selection}->get($self->{selected});
            $result->consider($target);
            if (!defined($nearest) || java::lang::Object::jsame($nearest, $target)
             || $nearest->isDestroyed() || $target->isDestroyed()) {
                next;
            }
            my $dx = (((($target->{gdObject}->CenterX() - $nearest->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
            my $dy = (((($target->{gdObject}->CenterY() - $nearest->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
            if (do { my $jc = $self->{inverted}; $jc } != ('Math'->hypot($dx, $dy) < $self->n(2))) {
                $result->include($target);
                $matched = 1;
            }
        }
        return $matched;
}


sub withNearestNode {
    my ($self, $node) = @_;
    return $self->SUPER::withNearestNode(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withNearestNode');
        $self->{nearestNode} = $node;
        return $self;
}


sub withObjectSlot {
    my ($self, $slot) = @_;
    return $self->SUPER::withObjectSlot(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::withObjectSlot');
        $self->{objectSlot} = $slot;
        return $self;
}


sub pick {
    my ($self, $picked, $layer) = @_;
    return $self->SUPER::pick(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::pick');
        if ($self->{objectSlot} >= 0 && $self->{objectSlot} < scalar(@{$picked})) {
            $picked->[$self->{objectSlot}] = $layer;
        }
}


# throws Exception
sub objects {
    my ($self, $name, $index, $picked) = @_;
    return $self->SUPER::objects(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::objects');
        my $sceneIndex = $index >= 0 && ($name eq ($self->{pointerSelection} // "\x{110000}")) && !((length($name) == 0));
        if ((Scalar::Util::blessed($self->{arguments}->get($name)) && $self->{arguments}->get($name)->isa('org::allbinary::game::layer::GDGameLayer'))) {
            $self->{selection}->add($self->{arguments}->get($name));
        } elsif ($sceneIndex) {
            $self->collectScene($name, $self->{selection});
        } else {
            $self->collect($name, $self->{selection});
        }
        if ((($self->{type} eq "VarObjet") && (index($self->p(3), ".Variable(") >= 0) && !((index($self->p(3), ($name // 'null') . ".") == 0))) || $self->{platformCollisionSelection} || ($self->{type} eq "Raycast") || ($self->{type} eq "RaycastToPosition") || ($self->{type} eq "CollisionPoint") || ($self->{type} eq "PickRandomInstance") || ($self->{type} eq "AjoutHasard") || (index($self->{type}, "ObjectStack::Contains") == 0) || ($self->{type} eq "ObjectStack::HasOnTop")) {
        } elsif ($self->{objectSlot} >= 0 && $self->{objectSlot} < scalar(@{$picked})) {
            my $layer = $picked->[$self->{objectSlot}];
            if (defined($layer) && scalar(@{$self->{instanceFilters}}) > 0 && ($name eq ($layer->{gdObject}->{name} // "\x{110000}")) && !($self->{selection}->contains($layer))) {
                return 0;
            }
            if (defined($layer) && (($name eq ($layer->{gdObject}->{name} // "\x{110000}")) || $self->{selection}->contains($layer))) {
                $self->{selection}->clear();
                $self->{selection}->add($layer);
            }
        } else {
            for my $layer (@{java::lang::Object::jforeach($picked)}) {
                if (defined($layer) && scalar(@{$self->{instanceFilters}}) > 0 && ($name eq ($layer->{gdObject}->{name} // "\x{110000}")) && !($self->{selection}->contains($layer))) {
                    return 0;
                }
                if (defined($layer) && (($name eq ($layer->{gdObject}->{name} // "\x{110000}")) || $self->{selection}->contains($layer))) {
                    $self->{selection}->clear();
                    $self->{selection}->add($layer);
                    last;
                }
            }
        }
        if ($self->{createdOrbitTarget} && $index < 0 && $self->{selection}->size() > 1) {
            $self->{selection}->subList(0, (((($self->{selection}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648))->clear();
        }
        if ($index >= 0) {
            if ($index >= $self->{selection}->size()) {
                $self->{selection}->clear();
            } else {
                my $layer = $self->{selection}->get($index);
                $self->{selection}->clear();
                if (!($sceneIndex) || $self->{state}->overPointer($layer, $self->{util}->MouseX(), $self->{util}->MouseY())) {
                    $self->{selection}->add($layer);
                    if ($sceneIndex) {
                        for my $node (@{java::lang::Object::jforeach($self->{instanceFilters})}) {
                            $self->{state}->picks($node)->restrict($self->{selection});
                        }
                    }
                }
            }
        }
        if ($self->{behaviorAction}) {
            my $action = $self->{behaviorExpressions}->get($self->{type});
            for (my $i = 0; $i < $self->{selection}->size(); $i++) {
                $self->{selected} = $i;
                $action->applyTo($self, $self->{selection}->get($i), $self->{healthDefaults});
            }
            return 1;
        }
        if ($self->{pairSelection}) {
            return $self->selectPair();
        }
        if ($self->{resultNode} >= 0 && (($self->{type} eq "Physics2::Collision") || ($self->{type} eq "Physics2::CollisionStarted"))) {
            return $self->selectPhysicsPairs();
        }
        if (($self->{type} eq "NoneCollide") || ($self->{type} eq "AllCollide") || (($self->{type} eq "CollisionNP") && $self->{resultNode} >= 0)) {
            return $self->collisionSelection($picked);
        }
        if (($self->{type} eq "CollisionNP")) {
            return $self->colliding($picked);
        }
        if (($self->{type} eq "RaycastToPosition") || ($self->{type} eq "Raycast")) {
            if ($self->{resultNode} >= 0) {
                $self->{state}->picks($self->{resultNode})->reset();
            }
            return $self->raycast($picked);
        }
        if ($self->{resultNode} >= 0 || ($self->{type} eq "PickRandomInstance") || ($self->{type} eq "AjoutHasard") || ($self->{type} eq "EstTourne")) {
            my $matches = $self->{state}->picks($self->{resultNode});
            $matches->reset();
            if (($self->{type} eq "PickRandomInstance") || ($self->{type} eq "AjoutHasard")) {
                my $chosen = $matches->choose($self->{selection}, $self->{state}->{instanceRandom});
                if ($chosen && !($self->{inverted})) {
                    $matches->restrict($self->{selection});
                    $self->pick($picked, $self->{selection}->get(0));
                }
                return $self->{inverted} != $chosen;
            }
            if (($self->{type} eq "EstTourne")) {
                my $targets = 'java::util::ArrayList'->new();
                $self->collect($self->p(1), $targets);
                return $matches->facing(do { my $jc = $self->{selection}; $jc }, $targets, $self->n(2), $self->{inverted});
            }
            my $found = 0;
            for ($self->{selected} = 0; (0 + $self->{selected}) < $self->{selection}->size(); (++$self->{selected} > 2147483647 && ($self->{selected} = -2147483648))) {
                my $layer = $self->{selection}->get($self->{selected});
                $matches->consider($layer);
                if (!($layer->isDestroyed()) && do { my $jc = $self->{inverted}; $jc } != $self->test($layer)) {
                    $matches->include($layer);
                    if (!($found)) {
                        if (("CollisionPoint" eq ($self->{type} // "\x{110000}"))) {
                            $self->pick($picked, $layer);
                        }
                        $self->pick($self->{createSource}, $layer);
                    }
                    $found = 1;
                }
            }
            return $found;
        }
        if (($self->{type} eq "PickNearest")) {
            $self->{state}->{nearestByNode}->remove($self->{nearestNode});
            if ($self->{selection}->isEmpty()) {
                return 0;
            }
            my $x = $self->n(1);
            my $y = $self->n(2);
            my $nearest = $self->{selection}->get(0);
            my $best = 'Math'->hypot($nearest->{gdObject}->CenterX() - $x, $nearest->{gdObject}->CenterY() - $y);
            for my $candidate (@{java::lang::Object::jforeach($self->{selection})}) {
                my $distance = 'Math'->hypot($candidate->{gdObject}->CenterX() - $x, $candidate->{gdObject}->CenterY() - $y);
                if (($self->{inverted} ? $distance > $best : $distance < $best)) {
                    $nearest = $candidate;
                    $best = $distance;
                }
            }
            $self->pick($picked, $nearest);
            if ($self->{nearestNode} >= 0) {
                $self->{state}->{nearestByNode}->put($self->{nearestNode}, $nearest);
            }
            return 1;
        }
        if ($self->{nearestNode} >= 0 && $self->{selection}->contains($self->{state}->{nearestByNode}->get($self->{nearestNode}))) {
            $self->{selection}->clear();
            $self->{selection}->add($self->{state}->{nearestByNode}->get($self->{nearestNode}));
        }
        if (($self->{type} eq "PickedInstancesCount")) {
            return do { my $jc = $self->{inverted}; $jc } != $self->matches($self->pickedCount($name, $self->{selection}), 1);
        }
        my $action = ((index($self->{type}, "LevelSelector::LevelSelector::") == 0) && !((substr($self->{type}, -length("::IsAnyLevelChosen")) eq "::IsAnyLevelChosen"))) || !java::lang::Object::jsame($self->{orbitDefaults}, $org::allbinary::game::canvas::GDInstruction::NO_ORBIT)
             || ($self->{type} eq "ObjectStack::ObjectStack::AddOnTop") || ($self->{type} eq "ObjectStack::ObjectStack::Remove") || ($self->{type} eq "ObjectStack::ObjectStack::Clear") || (index($self->{type}, "Recolorizer::") == 0) || ($self->{type} eq "PlayingCard::PlayingCard::SetCardId") || ($self->{type} eq "GamepadTester::GamepadTester::SetPlayerId") || ($self->{type} eq "CancellableDraggable::CancellableDraggable::CancelLastDragging") || ($self->{type} eq "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || ($self->{type} eq "Sticker::Sticker::Unstick") || ($self->{type} eq "ObjectStack::ObjectStack::MoveInto") || ($self->{type} eq "ObjectStack::ObjectStack::Shuffle") || ($self->{type} eq "ThreeDFlip::ThreeDFlip::Flip") || ($self->{type} eq "Territory::Territory::Initialize") || ($self->{type} eq "PathPainter::PathPainter::Abort") || ($self->{type} eq "PathPainter::PathPainter::Reset") || ($self->{type} eq "PathPainter::PathPainter::DrawPathOnField") || ($self->{type} eq "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || ((index($self->{type}, "Turret::Turret::") == 0) && !(($self->{type} eq "Turret::Turret::IsMoving"))) || ($self->{type} eq "ThreeDFlip::ThreeDFlip::FlipToSecond") || ((index($self->{type}, "Flash::Flash") == 0) && !((substr($self->{type}, -length("::IsFlashing")) eq "::IsFlashing"))) || ($self->{type} eq "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || (index($self->{type}, "VideoAction::") == 0) || ($self->{type} eq "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || ($self->{type} eq "ObjectSpawner::ObjectSpawner::SpawnObject") || ((index($self->{type}, "MarchingSquares::MarchingSquaresBehavior::") == 0) && !((substr($self->{type}, -length("::ContainsPoint")) eq "::ContainsPoint")) && !((substr($self->{type}, -length("::CheckFieldValue")) eq "::CheckFieldValue")) && !((substr($self->{type}, -length("::CheckFillOutside")) eq "::CheckFillOutside"))) || (index($self->{type}, "PrimitiveDrawing::") == 0) || ((index($self->{type}, "Physics2::Add") == 0) && (index($self->{type}, "Joint") >= 0)) || ($self->{type} eq "Physics2::SetFixedRotation") || ($self->{type} eq "Physics2::SetDynamic") || ($self->{type} eq "Physics2::ApplyImpulse") || ($self->{type} eq "Physics2::ApplyForceTowardPosition") || ($self->{type} eq "Physics2::SetStatic") || ($self->{type} eq "Physics2::LinearVelocityX") || ($self->{type} eq "Physics2::LinearVelocityY") || ($self->{type} eq "Physics2::LinearVelocityAngle") || ($self->{type} eq "Physics2::LinearDamping") || ($self->{type} eq "Physics2::ApplyForce") || ($self->{type} eq "Physics2::ApplyImpulseTowardPosition") || ($self->{type} eq "Physics2::ApplyPolarImpulse") || ($self->{type} eq "Physics2::ApplyPolarForce") || ($self->{type} eq "Physics2::ApplyTorque") || ($self->{type} eq "ModVarObjet") || ($self->{type} eq "OpacityCapability::OpacityBehavior::SetValue") || ($self->{type} eq "Player::PlayerBehavior::PutBomb") || ($self->{type} eq "Player::PlayerBehavior::AllowToWalkOnBomb") || ($self->{type} eq "Player::PlayerBehavior::SeparateFromBomb") || ($self->{type} eq "PauseObjectTimer") || ($self->{type} eq "UnPauseObjectTimer") || ($self->{type} eq "RemoveObjectTimer") || ($self->{type} eq "Delete") || ($self->{type} eq "ResetObjectTimer") || ($self->{type} eq "SetNumberObjectVariable") || ($self->{type} eq "Tween::TweenBehavior::AddObjectPositionTween2") || ($self->{type} eq "Tween::TweenBehavior::AddObjectOpacityTween2") || ($self->{type} eq "Tween::AddObjectOpacityTween") || ($self->{type} eq "Tween::AddObjectScaleTween") || ($self->{type} eq "Tween::AddObjectAngleTween") || ($self->{type} eq "Tween::AddObjectPositionTween") || ($self->{type} eq "Tween::AddObjectPositionXTween") || ($self->{type} eq "Tween::AddObjectPositionYTween") || ($self->{type} eq "Tween::TweenBehavior::AddObjectPositionXTween2") || ($self->{type} eq "Tween::TweenBehavior::AddObjectPositionYTween2") || ($self->{type} eq "Tween::TweenBehavior::AddObjectScaleTween2") || ($self->{type} eq "SetCenter") || ($self->{type} eq "SetCenterX") || ($self->{type} eq "SetCenterY") || ($self->{type} eq "FlippableCapability::FlippableBehavior::FlipY") || ($self->{type} eq "FlippableCapability::FlippableBehavior::FlipX") || ($self->{type} eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || ($self->{type} eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || ($self->{type} eq "ActivateBehavior") || (index($self->{type}, "TopDownMovementBehavior::Simulate") == 0) || ($self->{type} eq "AdvancedJump::HorizontalDash::SimulateDashKey") || ($self->{type} eq "AdvancedJump::DiveDash::SimulateDiveKey") || (index($self->{type}, "HedgehogPlatformer::HedgehogCharacter::Simulate") == 0) || ($self->{type} eq "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || ($self->{type} eq "PlatformBehavior::SimulateLeftKey") || ($self->{type} eq "PlatformBehavior::SimulateRightKey") || ($self->{type} eq "PlatformBehavior::SimulateJumpKey") || ($self->{type} eq "PlatformBehavior::SimulateUpKey") || ($self->{type} eq "PlatformBehavior::SimulateDownKey") || ($self->{type} eq "PlatformBehavior::SimulateLadderKey") || ($self->{type} eq "TextContainerCapability::TextContainerBehavior::SetValue") || ($self->{type} eq "TextInput::TextInputObject::SetText") || ($self->{type} eq "TextObject::String") || ($self->{type} eq "EnableEffect") || ($self->{type} eq "SetEffectStringParameter") || ($self->{type} eq "SetEffectDoubleParameter") || ($self->{type} eq "SnapToGrid::SnapObjectToVirtualGrid") || ($self->{type} eq "SetStringObjectVariable") || ($self->{type} eq "SetBooleanObjectVariable") || ($self->{type} eq "SetObjectVariableAsBoolean") || ($self->{type} eq "Sticker::Sticker::Stick") || ($self->{type} eq "ToggleObjectVariableAsBoolean") || ($self->{type} eq "PushStringToObjectVariable") || ($self->{type} eq "PushNumberToObjectVariable") || ($self->{type} eq "ObjectVariableRemoveAt") || ($self->{type} eq "PlatformBehavior::SetCanJump") || ($self->{type} eq "PlatformBehavior::JumpSpeed") || ($self->{type} eq "PlatformBehavior::SimulateControl") || ($self->{type} eq "PlatformBehavior::JumpSustainTime") || ($self->{type} eq "PlatformBehavior::Gravity") || ($self->{type} eq "PlatformBehavior::MaxFallingSpeed") || ($self->{type} eq "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || ($self->{type} eq "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || ($self->{type} eq "SetX") || ($self->{type} eq "SetY") || ($self->{type} eq "Show") || ($self->{type} eq "Hide") || ($self->{type} eq "BehaviorRemapper::RemapForPlatformer::SetCustom") || ($self->{type} eq "PauseAnimation") || ($self->{type} eq "PlayAnimation") || ($self->{type} eq "AnimatableCapability::AnimatableBehavior::PauseAnimation") || ($self->{type} eq "AnimatableCapability::AnimatableBehavior::PlayAnimation") || ($self->{type} eq "BBText::SetWrappingWidth") || ($self->{type} eq "BBText::SetColor") || ($self->{type} eq "TextObject::Text::SetFontSize") || ($self->{type} eq "TextObject::Scale") || ($self->{type} eq "TextObject::WrappingWidth") || ($self->{type} eq "ResourceBar::ResourceBar::SetValue") || ($self->{type} eq "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || ($self->{type} eq "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || ($self->{type} eq "Tween::StopTween") || ($self->{type} eq "Tween::TweenBehavior::AddObjectVariableTween3") || ($self->{type} eq "Tween::TweenBehavior::AddObjectOpacityTween3") || ((index($self->{type}, "AbilityBar::AbilityBar::") == 0) && !((substr($self->{type}, -length("::WasTriggered")) eq "::WasTriggered"))) || ($self->{type} eq "ScoreCounter::ScoreCounter::SetScore") || ($self->{type} eq "PanelSpriteButton::PanelSpriteButton::SetLabelText") || ($self->{type} eq "PanelSpriteButton::PanelSpriteButton::SetOpacity") || ($self->{type} eq "PanelSpriteButton::PanelSpriteButton::Activate") || ($self->{type} eq "TopDownMovementBehavior::MaxSpeed") || ($self->{type} eq "TopDownMovementBehavior::Deceleration") || (index($self->{type}, "TileMap::Set") == 0) || ($self->{type} eq "TopDownMovementBehavior::IgnoreDefaultControls") || ($self->{type} eq "ChangeLayer") || ($self->{type} eq "ChangeScaleWidth") || ($self->{type} eq "ChangeScaleHeight") || ($self->{type} eq "SetXY") || ($self->{type} eq "MettreXY") || ($self->{type} eq "MettreX") || ($self->{type} eq "MettreY") || ($self->{type} eq "Health::Health::Hit") || ($self->{type} eq "Health::Health::SetHealth") || ($self->{type} eq "MagneticEffect::MagneticEffect::Attraction") || ($self->{type} eq "MagneticEffect::MagneticEffect::StopAttraction") || ((index($self->{type}, "RectangleMovement::RectangleMovement::") == 0) && !((index($self->{type}, "::Is") >= 0))) || ($self->{type} eq "CurvedMovement::SpeedPathMovement::SetPath") || ($self->{type} eq "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || ($self->{type} eq "CurvedMovement::SpeedPathMovement::AccelarateAt") || ($self->{type} eq "AddForceVers") || ($self->{type} eq "AddForceTowardObject") || ($self->{type} eq "PutAroundPosition") || ($self->{type} eq "PutAroundObject") || ($self->{type} eq "AddForceAL") || ($self->{type} eq "AddForceXY") || ($self->{type} eq "ChangeScale") || ($self->{type} eq "ChangePlan") || ($self->{type} eq "SetZOrder") || ($self->{type} eq "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || ($self->{type} eq "SpineObject::SpineObject::SetAnimation") || ($self->{type} eq "ChangeAnimationSpeedScale") || ($self->{type} eq "PlatformBehavior::MaxSpeed") || ($self->{type} eq "FlipX") || ($self->{type} eq "AnimatableCapability::AnimatableBehavior::SetName") || (index($self->{type}, "Bounce::Bounce::BounceOff") == 0) || ($self->{type} eq "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || ($self->{type} eq "DraggablePhysics::DraggablePhysics::SetMaxForce") || ($self->{type} eq "DraggablePhysics::DraggablePhysics::SetMouseButton") || ($self->{type} eq "DraggablePhysics::DraggablePhysics::SetFrequency") || ($self->{type} eq "DraggablePhysics::DraggablePhysics::SetDamping") || ($self->{type} eq "DraggablePhysics::DraggablePhysics::ReleaseDrag") || ($self->{type} eq "PanelSpriteSlider::PanelSpriteSlider::SetValue") || ($self->{type} eq "PanelSpriteSlider::PanelSpriteSlider::Activate") || ($self->{type} eq "ScalableCapability::ScalableBehavior::SetX") || ($self->{type} eq "ScalableCapability::ScalableBehavior::SetY") || ($self->{type} eq "ResizableCapability::ResizableBehavior::SetWidth") || ($self->{type} eq "ResizableCapability::ResizableBehavior::SetHeight") || ($self->{type} eq "FaceForward::FaceForward::SetRotationSpeed") || ($self->{type} eq "Checkbox::Checkbox::SetChecked") || ($self->{type} eq "DraggableSliderControl::DraggableSliderControl::SetValue") || ($self->{type} eq "DraggableSliderControl::DraggableSliderControl::SetValueMax") || ($self->{type} eq "BitmapText::SetTint") || ($self->{type} eq "BitmapText::BitmapTextObject::SetText") || ($self->{type} eq "BitmapText::BitmapTextObject::SetOpacity") || ($self->{type} eq "ScalableCapability::ScalableBehavior::SetValue") || ($self->{type} eq "ChangeColor") || ($self->{type} eq "Opacity") || ($self->{type} eq "Rotate") || ($self->{type} eq "RotateTowardPosition") || ($self->{type} eq "TourneVersPos") || ($self->{type} eq "TourneVers") || ($self->{type} eq "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || ($self->{type} eq "RotateTowardAngle") || ($self->{type} eq "TiledUnitsBar::TiledUnitsBar::SetValue") || ($self->{type} eq "TiledSpriteObject::Width") || ($self->{type} eq "TiledSpriteObject::SetOpacity") || ($self->{type} eq "TiledSpriteObject::XOffset") || ($self->{type} eq "TiledSpriteObject::YOffset") || ($self->{type} eq "SeparateFromObjects") || ($self->{type} eq "AddForceTowardPosition") || ($self->{type} eq "PathfindingBehavior::MaxSpeed") || ($self->{type} eq "PathfindingBehavior::SetDestination") || ($self->{type} eq "NavMeshPathfinding::MoveTo") || ($self->{type} eq "CharacterMovement::ChooseAnimationDirection") || ($self->{type} eq "DrawPathfinding::DrawPathfinding::DrawPathfinding") || ($self->{type} eq "SetAngle") || ($self->{type} eq "ChangeDirection") || ($self->{type} eq "Arreter") || ($self->{type} eq "ClearForces") || ($self->{type} eq "ChangeSprite") || ($self->{type} eq "ChangeAnimation") || ($self->{type} eq "SetAnimationName") || ($self->{type} eq "AnimatableCapability::AnimatableBehavior::SetIndex");
        my $end = $self->{selection}->size();
        for ($self->{selected} = 0; $self->{selected} < $end; (++$self->{selected} > 2147483647 && ($self->{selected} = -2147483648))) {
            my $layer = $self->{selection}->get($self->{selected});
            if ($action) {
                if (!((length($self->{buttonFilter}) == 0)) && do { my $jc = $self->{buttonInverted}; $jc } == $self->buttonMatches($layer, $self->{buttonFilter})) {
                    next;
                }
                if ($self->matchesNumbers($layer->{gdObject}) && $self->matchesStrings($layer->{gdObject}) && $self->matchesCaptions($layer)) {
                    $self->change($layer);
                }
            } elsif ($self->{pointerFilter} && !($self->{state}->overPointer($layer, $self->{util}->MouseX(), $self->{util}->MouseY()))) {
                next;
            } elsif (do { my $jc = $self->{inverted}; $jc } != $self->test($layer)) {
                $self->pick($picked, $layer);
                return 1;
            }
        }
        return $action;
}


# throws Exception
sub test {
    my ($self, $layer) = @_;
    return $self->SUPER::test(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::test');
        if (("GamepadTester::GamepadTester::PlayerId" eq ($self->{type} // "\x{110000}"))) {
            return scalar(@{$layer->{gamepadTester}}) > 0 && $self->matches($layer->{gamepadTester}->[0]->{player}, 1);
        }
        if (("ResizableCapability::ResizableBehavior::Width" eq ($self->{type} // "\x{110000}"))) {
            return $self->matches((java::lang::Object::jsame($layer->{strokeSurface}, ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY')))
             ? $layer->{gdObject}->{width} : $layer->{strokeSurface}->width()), 2);
        }
        if (("ResizableCapability::ResizableBehavior::Height" eq ($self->{type} // "\x{110000}"))) {
            return $self->matches((java::lang::Object::jsame($layer->{strokeSurface}, ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY')))
             ? $layer->{gdObject}->{height} : $layer->{strokeSurface}->height()), 2);
        }
        if ((index($self->{type}, "PathPainter::PathPainter::") == 0)) {
            if (!($self->{state}->{fieldPaths}->containsKey($layer))) {
                return 0;
            }
            my $path = $self->{state}->{fieldPaths}->get($layer);
            my $x = $self->number("CursorX()");
            my $y = $self->number("CursorY()");
            if ($path->step($self->{state}->frameIndex(), $self->{state}->pointerDown("Left"), $x, $y)) {
                $path->display($layer, $x, $y);
            }
            if ((substr($self->{type}, -length("::HasIntersectionWithBall")) eq "::HasIntersectionWithBall")) {
                my $fields = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $fields);
                for my $field (@{java::lang::Object::jforeach($fields)}) {
                    if (!($field->isDestroyed()) && $path->intersects($field->{field}, $x, $y)) {
                        return 1;
                    }
                }
                return 0;
            }
            return $path->condition($self->{type});
        }
        my $anyType = $layer->{gdObject};
        if ((index($self->{type}, "PlayingCard::PlayingCard::Check") == 0)) {
            return $self->checkCard($layer, do { my $jc = $self->{type}; $jc }, $self->p(1), $self->p(2));
        }
        if (("ObjectStack::ObjectStack::CheckHeight" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->stack($layer)->size() == $self->n(2);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" eq ($self->{type} // "\x{110000}"))) {
            return $layer->{field}->contains($self->n(2), $self->n(3));
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" eq ($self->{type} // "\x{110000}"))) {
            return $layer->{field}->valueAt($self->n(2), $self->n(3)) > $self->n(4);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" eq ($self->{type} // "\x{110000}"))) {
            return $layer->{field}->fillOutside() == $self->copySetting(2);
        }
        if (("ToggleSwitch::ToggleSwitch::IsChecked" eq ($self->{type} // "\x{110000}"))) {
            return $layer->control()->checked();
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->justSwitched($layer, $self->{state}->checked($layer));
        }
        if (("PanelSpriteButton::PanelSpriteButton::IsActivated" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->enabled($layer, "ButtonFSM");
        }
        if (((index($self->{type}, "ButtonStates::ButtonFSM::") == 0) || (index($self->{type}, "PanelSpriteButton::PanelSpriteButton::") == 0)) && ((substr($self->{type}, -length("::IsIdle")) eq "::IsIdle") || (substr($self->{type}, -length("::IsClicked")) eq "::IsClicked") || (substr($self->{type}, -length("::IsPressed")) eq "::IsPressed") || (substr($self->{type}, -length("::IsPressedOutside")) eq "::IsPressedOutside") || (substr($self->{type}, -length("::IsHovered")) eq "::IsHovered"))) {
            my $buttonBehavior = ((index($self->{type}, "PanelSpriteButton::") == 0) ? "ButtonFSM" : $self->p(1));
            return $self->{state}->enabled($layer, $buttonBehavior) && $self->buttonMatches($layer, $self->{type});
        }
        if (($self->{type} eq "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return $self->{state}->spawner($layer)->{spawned};
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->checked($layer);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->justSwitched($layer, 1);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->justSwitched($layer, 0);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" eq ($self->{type} // "\x{110000}"))) {
            return $layer->isVisible() && $self->{state}->hovered($layer, $self->{util}->MouseX(), $self->{util}->MouseY());
        }
        if (("DraggablePhysics::DraggablePhysics::IsBeingDragged" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->physics()->dragging($layer);
        }
        if (("MultitouchJoystick::MultitouchJoystick::IsPressed" eq ($self->{type} // "\x{110000}")) || ("MultitouchJoystick::MultitouchButton::IsPressed" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->pressing($layer);
        }
        if (("MultitouchJoystick::MultitouchButton::IsReleased" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->clicked($layer);
        }
        if (("ObjectStack::ObjectStack::Height" eq ($self->{type} // "\x{110000}"))) {
            return $self->matches($self->{state}->stack($layer)->size(), 2);
        }
        if (("ObjectStack::ObjectStack::IsEmpty" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->stack($layer)->isEmpty();
        }
        if (("ObjectStack::Contains" eq ($self->{type} // "\x{110000}")) || ("ObjectStack::ContainsAt" eq ($self->{type} // "\x{110000}")) || ("ObjectStack::HasOnTop" eq ($self->{type} // "\x{110000}")) || ("ObjectStack::ContainsBetween" eq ($self->{type} // "\x{110000}"))) {
            my $owners = 'java::util::ArrayList'->new();
            $self->collect($self->p(1), $owners);
            for my $candidate (@{java::lang::Object::jforeach($self->{context})}) {
                if (defined($candidate) && $owners->contains($candidate)) {
                    $owners->clear();
                    $owners->add($candidate);
                    last;
                }
            }
            my $interval = ($self->{type} eq "ObjectStack::ContainsBetween");
            my $at = ($self->{type} eq "ObjectStack::ContainsAt");
            my $low = ($interval || $at ? java::lang::Object::jd2i($self->n(4)) : 0);
            my $high = ($interval ? java::lang::Object::jd2i($self->n(5)) : ($at ? $low : 2147483647));
            for my $owner (@{java::lang::Object::jforeach($owners)}) {
                my $stack = $self->{state}->stack($owner);
                my $position = $stack->indexOf($layer);
                if ($position < 0) {
                    next;
                }
                if (($self->{type} eq "ObjectStack::HasOnTop")) {
                    if ($position == (((($stack->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                        return 1;
                    }
                } elsif ($position >= $low && $position <= $high) {
                    return 1;
                }
            }
            return 0;
        }
        if (("ThreeDFlip::ThreeDFlip::IsFlipped" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->flipped($layer);
        }
        if (("AdvancedJump::AdvancedJump::CanCoyoteJump" eq ($self->{type} // "\x{110000}"))) {
            return $self->{state}->{platforms}->canCoyoteJump($layer);
        }
        if (("AbilityBar::AbilityBar::WasTriggered" eq ($self->{type} // "\x{110000}"))) {
            return $layer->{abilities}->triggered($self->s(1));
        }
        if (("ScoreCounter::ScoreCounter::Score" eq ($self->{type} // "\x{110000}"))) {
            return $self->matches($layer->score(), 1);
        }
        if (($self->{type} eq "Swipe::Swipe::IsDone")) {
            my $gesture = $self->{state}->{objectSwipe};
            $gesture->{enabled} = 1;
            return (0 + $gesture->{endFrame}) == $self->{state}->frameIndex() && do { use integer; $gesture->{end} - $gesture->{start} } <= $self->{swipeSeconds} * 1000.0 && $gesture->measure("Length") >= $self->{swipeDistance};
        }
        if (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" eq ($self->{type} // "\x{110000}")) && $self->{state}->hasViewControl($layer)) {
            return $self->{state}->draggingControl($layer);
        }
        if ((index($self->{type}, "RectangleMovement::RectangleMovement::Is") == 0)) {
            return $layer->{rectanglePath}->matches(do { my $js = $self->{type}; my $jsb = rindex($self->{type}, ":") + 1; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) });
        }
        if ((index($self->{type}, "Flash::Flash") == 0) && (substr($self->{type}, -length("::IsFlashing")) eq "::IsFlashing")) {
            my $kind = do { my $js = $self->{type}; my $jsb = 7; my $jse = rindex($self->{type}, "::"); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) };
            return $self->{state}->flash($layer, $self->p(1), $kind, 0.1)->running();
        }
        if (($self->{type} eq "CurvedMovement::SpeedPathMovement::Speed")) {
            return $self->matches($self->{state}->{curves}->speed($layer), 2);
        }
        if (($self->{type} eq "Player::PlayerBehavior::CanPutBomb")) {
            return $self->canPutBomb($layer);
        }
        if ($self->{behaviorExpressions}->containsKey($self->{type})) {
            my $node = $self->{behaviorExpressions}->get($self->{type});
            my $args = [(undef) x (((((scalar(@{$self->{parameters}}) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
            $args->[1] = $layer;
            $args->[2] = $self->p(1);
            my $others = 'java::util::ArrayList'->new();
            for (my $p = 2; $p < scalar(@{$self->{parameters}}); $p++) {
                $self->collect($self->p($p), $others);
                $args->[$p + 1] = ($others->isEmpty() ? $self->s($p) : $others->get(0));
            }
            $node->processExtensionParams($args, [(0) x (scalar(@{$args}))], [(0) x (scalar(@{$args}))], [(0.0) x (scalar(@{$args}))]);
            my $result = $node->getReturnValue();
            if ((defined($result) && !ref($result)) && scalar(@{$self->{parameters}}) >= 4) {
                return 'org::allbinary::game::canvas::GDInstructionOperands'->compare((($result) cmp $self->s(3)), $self->p(2), 0);
            }
            if ((defined($result) && !ref($result) && Scalar::Util::looks_like_number($result)) && scalar(@{$self->{parameters}}) >= 4 && (("=" eq ($self->p(2) // "\x{110000}")) || ("!=" eq ($self->p(2) // "\x{110000}")) || (index($self->p(2), "<") == 0) || (index($self->p(2), ">") == 0))) {
                return $self->matches((($result) // java::lang::Object::jnpe()), 2);
            }
            return java::lang::Object::jequals(1, $result);
        }
        my ($stick, $stickX, $stickY, $pushed, $distanceTargets, $limit, $booleanPath, $objectNumber, $value, $effect, $colliders, $vx, $vy, $angle); for my $switch_value ($self->{type}) {
            my $switch_start = 90;
                $switch_start = 0 if $switch_value eq "Tween::Exists";
                $switch_start = 0 if $switch_value eq "Tween::HasFinished";
                $switch_start = 1 if $switch_value eq "Tween::IsPlaying";
                $switch_start = 2 if $switch_value eq "CompareObjectTimer";
                $switch_start = 3 if $switch_value eq "AnimatableCapability::AnimatableBehavior::Index";
                $switch_start = 4 if $switch_value eq "OpacityCapability::OpacityBehavior::Value";
                $switch_start = 5 if $switch_value eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way";
                $switch_start = 5 if $switch_value eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way";
                $switch_start = 6 if $switch_value eq "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround";
                $switch_start = 7 if $switch_value eq "TopDownMovementBehavior::IsMoving";
                $switch_start = 8 if $switch_value eq "Distance";
                $switch_start = 9 if $switch_value eq "ZOrder";
                $switch_start = 9 if $switch_value eq "Plan";
                $switch_start = 10 if $switch_value eq "TileMap::TilemapJsonFile";
                $switch_start = 11 if $switch_value eq "TileMap::DisplayMode";
                $switch_start = 12 if $switch_value eq "TileMap::LayerIndex";
                $switch_start = 13 if $switch_value eq "Sprite";
                $switch_start = 14 if $switch_value eq "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround";
                $switch_start = 15 if $switch_value eq "PathfindingBehavior::Speed";
                $switch_start = 16 if $switch_value eq "BehaviorActivated";
                $switch_start = 17 if $switch_value eq "CharacterMovement::IsMoving";
                $switch_start = 18 if $switch_value eq "NavMeshPathfinding::DestinationReached";
                $switch_start = 19 if $switch_value eq "NavMeshPathfinding::PathFound";
                $switch_start = 20 if $switch_value eq "Physics2::IsSleeping";
                $switch_start = 21 if $switch_value eq "Physics2::JointFirstObject";
                $switch_start = 22 if $switch_value eq "PathfindingBehavior::PathFound";
                $switch_start = 23 if $switch_value eq "ScalableCapability::ScalableBehavior::X";
                $switch_start = 24 if $switch_value eq "ScalableCapability::ScalableBehavior::Y";
                $switch_start = 25 if $switch_value eq "ResizableCapability::ResizableBehavior::Width";
                $switch_start = 26 if $switch_value eq "ResizableCapability::ResizableBehavior::Height";
                $switch_start = 27 if $switch_value eq "ScaleWidth";
                $switch_start = 28 if $switch_value eq "BBText::IsWrappingWidth";
                $switch_start = 29 if $switch_value eq "Video::ToggleRequested";
                $switch_start = 30 if $switch_value eq "Video::WasPlaying";
                $switch_start = 31 if $switch_value eq "Video::WasPaused";
                $switch_start = 32 if $switch_value eq "Video::Play";
                $switch_start = 33 if $switch_value eq "Video::Pause";
                $switch_start = 34 if $switch_value eq "Video::Mute";
                $switch_start = 35 if $switch_value eq "Video::Loop";
                $switch_start = 36 if $switch_value eq "Video::Volume";
                $switch_start = 37 if $switch_value eq "Video::CurrentTime";
                $switch_start = 38 if $switch_value eq "Opacity";
                $switch_start = 38 if $switch_value eq "CompareOpacity";
                $switch_start = 38 if $switch_value eq "TextObject::Opacity";
                $switch_start = 39 if $switch_value eq "PosX";
                $switch_start = 40 if $switch_value eq "PosY";
                $switch_start = 41 if $switch_value eq "ObjectVariableChildCount";
                $switch_start = 42 if $switch_value eq "BooleanObjectVariable";
                $switch_start = 43 if $switch_value eq "ObjectVariableAsBoolean";
                $switch_start = 44 if $switch_value eq "TextInput::TextInputObject::Focused";
                $switch_start = 45 if $switch_value eq "CompareObjectText";
                $switch_start = 45 if $switch_value eq "TextInput::TextInputObject::Text";
                $switch_start = 46 if $switch_value eq "TextContainerCapability::TextContainerBehavior::Value";
                $switch_start = 47 if $switch_value eq "VarObjet";
                $switch_start = 48 if $switch_value eq "NumberObjectVariable";
                $switch_start = 49 if $switch_value eq "StringObjectVariable";
                $switch_start = 50 if $switch_value eq "IsEffectEnabled";
                $switch_start = 51 if $switch_value eq "Checkbox::Checkbox::IsChecked";
                $switch_start = 52 if $switch_value eq "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged";
                $switch_start = 53 if $switch_value eq "LevelSelector::LevelSelector::IsAnyLevelChosen";
                $switch_start = 54 if $switch_value eq "TopDownMovementBehavior::XVelocity";
                $switch_start = 55 if $switch_value eq "TopDownMovementBehavior::YVelocity";
                $switch_start = 56 if $switch_value eq "Visible";
                $switch_start = 57 if $switch_value eq "Invisible";
                $switch_start = 58 if $switch_value eq "Arret";
                $switch_start = 59 if $switch_value eq "Animation";
                $switch_start = 60 if $switch_value eq "PlatformBehavior::CanJump";
                $switch_start = 61 if $switch_value eq "PlatformBehavior::IsJumping";
                $switch_start = 62 if $switch_value eq "Turret::Turret::IsMoving";
                $switch_start = 63 if $switch_value eq "PlatformBehavior::IsMoving";
                $switch_start = 64 if $switch_value eq "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle";
                $switch_start = 65 if $switch_value eq "PlatformBehavior::IsFalling";
                $switch_start = 66 if $switch_value eq "PlatformBehavior::IsOnLadder";
                $switch_start = 67 if $switch_value eq "PlatformBehavior::IsOnFloor";
                $switch_start = 68 if $switch_value eq "PanelSpriteButton::PanelSpriteButton::IsClicked";
                $switch_start = 68 if $switch_value eq "ButtonStates::ButtonFSM::IsClicked";
                $switch_start = 69 if $switch_value eq "ObjectTimerPaused";
                $switch_start = 70 if $switch_value eq "ObjectTimer";
                $switch_start = 71 if $switch_value eq "ButtonStates::ButtonFSM::IsHovered";
                $switch_start = 72 if $switch_value eq "PanelSpriteButton::PanelSpriteButton::IsPressed";
                $switch_start = 72 if $switch_value eq "ButtonStates::ButtonFSM::IsPressed";
                $switch_start = 73 if $switch_value eq "FlippableCapability::FlippableBehavior::FlippedX";
                $switch_start = 74 if $switch_value eq "FlippableCapability::FlippableBehavior::FlippedY";
                $switch_start = 75 if $switch_value eq "HasNoForces";
                $switch_start = 76 if $switch_value eq "DraggableBehavior::Dragged";
                $switch_start = 77 if $switch_value eq "CancellableDraggable::CancellableDraggable::DraggingIsCancelled";
                $switch_start = 78 if $switch_value eq "DraggableBehavior::Dropped";
                $switch_start = 79 if $switch_value eq "Physics2::IsStatic";
                $switch_start = 80 if $switch_value eq "Physics2::LinearVelocityLength";
                $switch_start = 81 if $switch_value eq "Physics2::CollisionStarted";
                $switch_start = 81 if $switch_value eq "Physics2::Collision";
                $switch_start = 82 if $switch_value eq "CollisionPoint";
                $switch_start = 83 if $switch_value eq "SpineObject::SpineObject::Animation";
                $switch_start = 84 if $switch_value eq "AnimatableCapability::AnimatableBehavior::Name";
                $switch_start = 85 if $switch_value eq "AnimationName";
                $switch_start = 86 if $switch_value eq "SourisSurObjet";
                $switch_start = 86 if $switch_value eq "IsCursorOnObject";
                $switch_start = 87 if $switch_value eq "AnimatableCapability::AnimatableBehavior::HasAnimationEnded";
                $switch_start = 88 if $switch_value eq "AnimationEnded";
                $switch_start = 88 if $switch_value eq "AnimationEnded2";
                $switch_start = 89 if $switch_value eq "AngleOfDisplacement";
                $switch_start = 89 if $switch_value eq "IsTotalForceAngleAround";
            if ($switch_start <= 0) {
                return $self->{state}->{tweens}->finished($layer, $self->s(2));
            }
            if ($switch_start <= 1) {
                return $self->{state}->{tweens}->playing($layer, $self->s(2));
            }
            if ($switch_start <= 2) {
                return $self->matches($self->{state}->objectSeconds($layer, $self->s(1)), 2);
            }
            if ($switch_start <= 3) {
                return $self->matches($anyType->{animation}, 2);
            }
            if ($switch_start <= 4) {
                return $self->matches($anyType->{opacity}, 2);
            }
            if ($switch_start <= 5) {
                if (!(((Scalar::Util::blessed($anyType) && $anyType->isa('org::allbinary::game::layer::SoftJoystickInterface')))) || !($self->{state}->pointerDown())) {
                    return 0;
                }
                $stick = $anyType;
                if (!($self->{state}->hasPointer($stick->getId()))) {
                    return 0;
                }
                $stickX = $stick->StickForceX();
                $stickY = $stick->StickForceY();
                if (java::lang::Object::jfmax(abs($stickX), abs($stickY)) < 0.1) {
                    return 0;
                }
                if ((substr($self->{type}, -length("8Way")) eq "8Way")) {
                    my $vertical = (abs($stickY) > 0.4142 * abs($stickX) ? (($stickY < 0.0 ? "Down" : "Up")) : "");
                    my $horizontal = (abs($stickX) > 0.4142 * abs($stickY) ? (($stickX < 0.0 ? "Left" : "Right")) : "");
                    return (($vertical // 'null') . ($horizontal // 'null'))->equalsIgnoreCase($self->s(1));
                }
                $pushed = (abs($stickX) > abs($stickY) ? (($stickX < 0.0 ? "Left" : "Right")) : (($stickY < 0.0 ? "Down" : "Up")));
                return (lc($pushed) eq lc($self->s(1)));
            }
            if ($switch_start <= 6) {
                return $self->{state}->{topDown}->movingAround($layer, $self->n(2), $self->n(3));
            }
            if ($switch_start <= 7) {
                return $self->{state}->{topDown}->moving($layer) || $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled() != 0 || $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled() != 0;
            }
            if ($switch_start <= 8) {
                $distanceTargets = 'java::util::ArrayList'->new();
                $self->collect($self->p(1), $distanceTargets);
                $limit = $self->n(2);
                for my $otherLayer (@{java::lang::Object::jforeach($distanceTargets)}) {
                    if (!java::lang::Object::jsame($layer, $otherLayer)
             && !($otherLayer->isDestroyed()) && 'Math'->hypot((((($otherLayer->{gdObject}->CenterX() - $anyType->CenterX()) & 4294967295) ^ 2147483648) - 2147483648), (((($otherLayer->{gdObject}->CenterY() - $anyType->CenterY()) & 4294967295) ^ 2147483648) - 2147483648)) < $limit) {
                        return 1;
                    }
                }
                return 0;
            }
            if ($switch_start <= 9) {
                return $self->matches((((($anyType->{zOrder} - $anyType->{placementDepthBase}) & 4294967295) ^ 2147483648) - 2147483648), 1);
            }
            if ($switch_start <= 10) {
                return ($layer->{tiledScene}->{file} eq ($self->p(1) // "\x{110000}"));
            }
            if ($switch_start <= 11) {
                return ($layer->{tiledScene}->{mode} eq ($self->s(1) // "\x{110000}"));
            }
            if ($switch_start <= 12) {
                return $self->matches($layer->{tiledScene}->{index}, 1);
            }
            if ($switch_start <= 13) {
                return $self->matches($layer->getIndexedAnimationInterface()->getFrame(), 1);
            }
            if ($switch_start <= 14) {
                return $self->{state}->{paths}->movingAround($layer, $self->n(2), $self->n(3));
            }
            if ($switch_start <= 15) {
                return $self->matches($self->{state}->{paths}->speed($layer), 2);
            }
            if ($switch_start <= 16) {
                return $self->{state}->enabled($layer, $self->p(1));
            }
            if ($switch_start <= 17) {
                return $self->{state}->{topDown}->moving($layer) || $self->{state}->enabled($layer, $self->p(2)) && $self->{state}->{navigation}->distanceSquared($layer) > 9;
            }
            if ($switch_start <= 18) {
                return $self->{state}->{navigation}->reached($layer);
            }
            if ($switch_start <= 19) {
                return $self->{state}->{navigation}->found($layer);
            }
            if ($switch_start <= 20) {
                return $self->{state}->physics()->sleeping($layer);
            }
            if ($switch_start <= 21) {
                return $self->{state}->physics()->firstJointBody($layer, java::lang::Object::jd2i($self->n(2)));
            }
            if ($switch_start <= 22) {
                return $self->{state}->{paths}->found($layer);
            }
            if ($switch_start <= 23) {
                return $self->matches($anyType->{scaleX}, 2);
            }
            if ($switch_start <= 24) {
                return $self->matches($anyType->{scaleY}, 2);
            }
            if ($switch_start <= 25) {
                return $self->matches($anyType->{width}, 2);
            }
            if ($switch_start <= 26) {
                return $self->matches($anyType->{height}, 2);
            }
            if ($switch_start <= 27) {
                return $self->matches($anyType->{scaleX}, 1);
            }
            if ($switch_start <= 28) {
                return $self->matches($layer->textStyle()->{wrap}, 1);
            }
            if ($switch_start <= 29) {
                {;
                    if (!($self->{state}->overPointer($layer, $self->{util}->MouseX(), $self->{util}->MouseY()))) {
                        return $anyType->{video}->toggleRequested(0);
                    }
                    if ($self->{state}->held("Space")) {
                        return $anyType->{video}->toggleRequested(1);
                    }
                    if (!($self->{state}->pointerReleased("Left"))) {
                        return $anyType->{video}->toggleRequested(0);
                    }
                    my $videoControls = 'java::util::ArrayList'->new();
                    $self->collect($self->p(1), $videoControls);
                    for my $button (@{java::lang::Object::jforeach($videoControls)}) {
                        if ($self->{state}->clicked($button)) {
                            return $anyType->{video}->toggleRequested(1);
                        }
                    }
                    $self->collect($self->p(2), $videoControls);
                    for my $control (@{java::lang::Object::jforeach($videoControls)}) {
                        if ($self->{state}->clicked($control)) {
                            return $anyType->{video}->toggleRequested(0);
                        }
                    }
                    return $anyType->{video}->toggleRequested($self->{state}->clicked($layer));
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 30) {
                return $anyType->{video}->wasPlaying();
            }
            if ($switch_start <= 31) {
                return !($anyType->{video}->wasPlaying());
            }
            if ($switch_start <= 32) {
                return $anyType->{video}->playing();
            }
            if ($switch_start <= 33) {
                return !($anyType->{video}->playing());
            }
            if ($switch_start <= 34) {
                return $anyType->{video}->muted();
            }
            if ($switch_start <= 35) {
                return $anyType->{video}->looping();
            }
            if ($switch_start <= 36) {
                return $self->matches($anyType->{video}->volume(), 1);
            }
            if ($switch_start <= 37) {
                return $self->matches($anyType->{video}->time(), 1);
            }
            if ($switch_start <= 38) {
                return $self->matches($anyType->{opacity}, 1);
            }
            if ($switch_start <= 39) {
                return $self->matches($anyType->X(), 1);
            }
            if ($switch_start <= 40) {
                return $self->matches($anyType->Y(), 1);
            }
            if ($switch_start <= 41) {
                return $self->matches($self->{variables}->count($anyType, $self->structurePath($self->p(1))), 2);
            }
            if ($switch_start <= 42) {
                $booleanPath = ((index($self->p(1), "[") >= 0) ? $self->structurePath($self->p(1)) : $self->p(1));
                return ($self->{variables}->has($anyType, $booleanPath) && java::lang::Object::jequals(1, $self->{variables}->get($anyType, $booleanPath))) == (lc($self->p(2)) eq 'true' ? 1 : 0);
            }
            if ($switch_start <= 43) {
                return java::lang::Object::jequals(1, $self->{variables}->get($anyType, $self->p(1))) == (lc($self->p(2)) eq 'true' ? 1 : 0);
            }
            if ($switch_start <= 44) {
                return $layer->getDimensionalBehavior()->getAnimationBehavior()->hasFocus();
            }
            if ($switch_start <= 45) {
                return 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($layer->Text() cmp $self->s(2)), $self->p(1), 0);
            }
            if ($switch_start <= 46) {
                return 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($layer->Text() cmp $self->s(3)), $self->p(2), 0);
            }
            if ($switch_start <= 47) {
                if ((index($self->p(3), ".Variable(") >= 0) || (Scalar::Util::blessed($self->{variables}->get($anyType, $self->p(1))) && $self->{variables}->get($anyType, $self->p(1))->isa('String'))) {
                    return $self->matches($self->numericVariable($anyType, $self->p(1)), 2);
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 48) {
                $objectNumber = $self->{variables}->get($anyType, $self->p(1));
                return $self->matches(((defined($objectNumber) && !ref($objectNumber) && Scalar::Util::looks_like_number($objectNumber)) ? (($objectNumber) // java::lang::Object::jnpe()) : 0), 2);
            }
            if ($switch_start <= 49) {
                $value = ($self->{variables}->has($anyType, $self->p(1)) ? java::lang::Object::jstring($self->{variables}->get($anyType, $self->p(1))) : "");
                return 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($value cmp $self->s(3)), $self->p(2), 0);
            }
            if ($switch_start <= 50) {
                $effect = $self->s(1);
                return $anyType->hasEffect($effect) && !(("false" eq ($self->{state}->effects($layer)->get($effect) // "\x{110000}")));
            }
            if ($switch_start <= 51) {
                return $layer->control()->checked();
            }
            if ($switch_start <= 52) {
                return $self->{state}->enabled($layer, "PanelSpriteSlider") && $self->{state}->pressing($layer);
            }
            if ($switch_start <= 53) {
                return $layer->{selector}->{chosen} > 0;
            }
            if ($switch_start <= 54) {
                return $self->matches($self->{state}->{topDown}->velocity($layer, 1), 2);
            }
            if ($switch_start <= 55) {
                return $self->matches($self->{state}->{topDown}->velocity($layer, 0), 2);
            }
            if ($switch_start <= 56) {
                return $layer->isVisible();
            }
            if ($switch_start <= 57) {
                return !($layer->isVisible());
            }
            if ($switch_start <= 58) {
                return $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled() == 0 && $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled() == 0 && $layer->getVelocityProperties()->getVelocityZBasicDecimalP()->getUnscaled() == 0;
            }
            if ($switch_start <= 59) {
                return $self->matches($anyType->{animation}, 1);
            }
            if ($switch_start <= 60) {
                return $self->{state}->{platforms}->canJump($layer);
            }
            if ($switch_start <= 61) {
                return $self->{state}->{platforms}->jumping($layer);
            }
            if ($switch_start <= 62) {
                return $layer->{gdObject}->turret($self->p(1))->moving();
            }
            if ($switch_start <= 63) {
                return $self->{state}->{platforms}->moving($layer);
            }
            if ($switch_start <= 64) {
                return $self->{state}->{platforms}->movingEvenALittle($layer);
            }
            if ($switch_start <= 65) {
                return $self->{state}->{platforms}->falling($layer);
            }
            if ($switch_start <= 66) {
                return $self->{state}->{platforms}->onLadder($layer);
            }
            if ($switch_start <= 67) {
                return $self->{state}->{platforms}->grounded($layer);
            }
            if ($switch_start <= 68) {
                return $self->{state}->clicked($layer);
            }
            if ($switch_start <= 69) {
                return $self->{state}->objectTimerPaused($layer, $self->s(1));
            }
            if ($switch_start <= 70) {
                return $self->{state}->objectTimerReached($layer, $self->s(1), $self->n(2));
            }
            if ($switch_start <= 71) {
                return $self->{state}->hovered($layer, $self->{util}->MouseX(), $self->{util}->MouseY());
            }
            if ($switch_start <= 72) {
                return $self->{state}->pressing($layer);
            }
            if ($switch_start <= 73) {
                return $anyType->{scaleX} < 0.0;
            }
            if ($switch_start <= 74) {
                return $anyType->{scaleY} < 0.0;
            }
            if ($switch_start <= 75) {
                return $self->{state}->{eventForces}->speed($layer) == 0.0 && $layer->isMovingX() == 0 && $layer->isMovingY() == 0;
            }
            if ($switch_start <= 76) {
                return $self->{state}->dragging($layer, $self->p(1));
            }
            if ($switch_start <= 77) {
                return $self->{state}->dragCancelled($layer);
            }
            if ($switch_start <= 78) {
                return $self->{state}->dropped($layer);
            }
            if ($switch_start <= 79) {
                return $self->{state}->physics()->stationary($layer);
            }
            if ($switch_start <= 80) {
                return $self->matches('Math'->hypot($self->{state}->physics()->velocity($layer, 1), $self->{state}->physics()->velocity($layer, 0)), 2);
            }
            if ($switch_start <= 81) {
                $colliders = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $colliders);
                return $self->{state}->physics()->touching_jsig_GDGameLayer_ArrayList_BOOLEAN($layer, $colliders, ("Physics2::CollisionStarted" eq ($self->{type} // "\x{110000}")));
            }
            if ($switch_start <= 82) {
                return $self->{state}->{platforms}->contains($layer, int(java::lang::Object::jround_long($self->n(1) + $self->{originX} * abs($anyType->{scaleX}))), int(java::lang::Object::jround_long($self->n(2) + $self->{originY} * abs($anyType->{scaleY}))));
            }
            if ($switch_start <= 83) {
                return 'org::allbinary::game::canvas::GDInstructionOperands'->compare((0 + $anyType->{animationMixingDuration}), $self->p(1), $self->n(2));
            }
            if ($switch_start <= 84) {
                return 'org::allbinary::game::canvas::GDInstructionOperands'->compare(($anyType->getAnimationFromIndex($anyType->{animation}) cmp $self->s(3)), $self->p(2), 0);
            }
            if ($switch_start <= 85) {
                return ($self->s(1) eq ($anyType->getAnimationFromIndex($anyType->{animation}) // "\x{110000}"));
            }
            if ($switch_start <= 86) {
                return $self->{state}->hovered($layer, $self->{util}->MouseX(), $self->{util}->MouseY());
            }
            if ($switch_start <= 87) {
                return $layer->singleFrameEnded() || $layer->hasAnimationEnded();
            }
            if ($switch_start <= 88) {
                return $layer->hasAnimationEnded();
            }
            if ($switch_start <= 89) {
                $vx = $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled();
                $vy = $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled();
                $angle = ($self->{state}->{eventForces}->speed($layer) > 0.0 ? $self->{state}->{eventForces}->angle($layer) : ((atan2($vy, $vx)) * 180 / 3.14159265358979));
                if (("AngleOfDisplacement" eq ($self->{type} // "\x{110000}"))) {
                    return abs($self->n(1) - (($angle < 0.0 ? $angle + 360.0 : $angle))) < $self->n(2) / 2.0;
                }
                return 'org::allbinary::game::canvas::GDInstruction'->around($angle, $self->n(1), $self->n(2));
            }
            if ($switch_start <= 90) {
                return $self->matches('org::allbinary::game::canvas::GDInstructionOperands'->property($anyType, $self->{type}), 1);
            }
        }
}


sub around {
    my ($class, $angle, $target, $tolerance) = @_;
        return abs('Math'->IEEEremainder($angle - $target, 360)) <= $tolerance;
}


# throws Exception
sub centerPosition {
    my ($self, $position, $size, $op) = @_;
    return $self->SUPER::centerPosition(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::centerPosition');
        my $center = $position + $size * 0.5;
        my $value = $self->n((((($op + 1) & 4294967295) ^ 2147483648) - 2147483648));
        for my $switch_value ($self->p($op)) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value eq "+";
                $switch_start = 1 if $switch_value eq "-";
                $switch_start = 2 if $switch_value eq "*";
                $switch_start = 3 if $switch_value eq "/";
            if ($switch_start <= 0) {
                return (((($position + java::lang::Object::jd2i($value)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($switch_start <= 1) {
                return (((($position - java::lang::Object::jd2i($value)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($switch_start <= 2) {
                return java::lang::Object::jd2i(($center * $value - $size * 0.5));
            }
            if ($switch_start <= 3) {
                return ($value == 0.0 ? $position : java::lang::Object::jd2i((do { my $jl = $center; my $jr = $value; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } - $size * 0.5)));
            }
            if ($switch_start <= 4) {
                return java::lang::Object::jd2i(($value - $size * 0.5));
            }
        }
}


# throws Exception
sub reflect {
    my ($self, $factory) = @_;
    return $self->SUPER::reflect(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::reflect');
        $self->collect($self->p(5), $self->{selection});
        if ($self->{selection}->isEmpty()) {
            return 0;
        }
        my $surface = $self->{selection}->get(0)->getYP();
        $self->collect($self->p(2), $self->{selection});
        for ($self->{selected} = 0; (0 + $self->{selected}) < $self->{selection}->size(); (++$self->{selected} > 2147483647 && ($self->{selected} = -2147483648))) {
            my $source = $self->{selection}->get($self->{selected});
            if ($source->isDestroyed()) {
                next;
            }
            if (!($self->{state}->{reflections}->containsKey($source))) {
                $self->{state}->{reflections}->put($source, 'java::util::HashMap'->new());
            }
            my $copies = $self->{state}->{reflections}->get($source);
            my $target = $self->p(1);
            my $x = $source->getXP();
            my $y = ((((((((2 * $surface) & 4294967295) ^ 2147483648) - 2147483648) - $source->getYP() - $source->{gdObject}->{height} + java::lang::Object::jd2i($self->n(3))) & 4294967295) ^ 2147483648) - 2147483648);
            if (!($copies->containsKey($target)) || $copies->get($target)->isDestroyed()) {
                $copies->put($target, $factory->create(do { my $jc = $self->{state}; $jc }, $x, $y, $self->s(7)));
            }
            my $mirror = $copies->get($target);
            if (("yes" eq ($self->p(8) // "\x{110000}")) || ("true" eq ($self->p(8) // "\x{110000}"))) {
                $mirror->setDestroyed(1);
                $copies->remove($target);
                next;
            }
            $mirror->setVisible($source->isVisible() && $y >= $source->getYP() + $self->n(9));
            $mirror->reflect($source, $x, $y, java::lang::Object::jd2i($self->n(4)));
        }
        return 1;
}


# throws Exception
sub bounce {
    my ($self, $layer) = @_;
    return $self->SUPER::bounce(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::bounce');
        my $obstacles = 'java::util::ArrayList'->new();
        $self->collect($self->p(2), $obstacles);
        for my $obstacle (@{java::lang::Object::jforeach($obstacles)}) {
            if (java::lang::Object::jsame($obstacle, $layer)
             || $obstacle->isDestroyed()) {
                next;
            }
            if (!java::lang::Object::jsame($obstacle->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ) {
                my $shift = [(0.0) x (2)];
                if (!('org::allbinary::game::canvas::GDInstruction'->fieldContact($obstacle->{field}, $layer, $shift))) {
                    next;
                }
                my $horizontal = $shift->[0] != 0.0;
                my $sign = ((($horizontal ? $shift->[0] : $shift->[1])) < 0.0 ? -1 : 1);
                if ($horizontal) {
                    my $value = $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled();
                    $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->setint((((($sign * ((((abs($value)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
                } else {
                    my $value = $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled();
                    $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->setint((((($sign * ((((abs($value)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
                }
                $self->{state}->{eventForces}->reflect($layer, $horizontal, $sign);
                $layer->setPosition((((($layer->getXP() + java::lang::Object::jd2i($shift->[0])) & 4294967295) ^ 2147483648) - 2147483648), (((($layer->getYP() + java::lang::Object::jd2i($shift->[1])) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
                do { my $jo = $layer->{gdObject}; $jo->{forceAngle} = $layer->linearVelocityAngle() };
                $layer->updateGDObject(0);
                last;
            }
            if ($obstacle->{gdObject}->{orbitSurface} && $layer->{gdObject}->Angle() == 0 && $self->{state}->{eventForces}->speed($layer) > 0.0 && ($self->{type} eq "Bounce::Bounce::BounceOff")) {
                my $contact = [(0.0) x (3)];
                if (!('org::allbinary::game::canvas::GDInstruction'->orbitContact($obstacle->{gdObject}, $layer->{gdObject}, $contact))) {
                    next;
                }
                $self->{state}->{eventForces}->reflectNormal($layer, $contact->[0], $contact->[1]);
                $layer->setPosition((((($layer->getXP() + int(java::lang::Object::jround_long($contact->[0] * $contact->[2]))) & 4294967295) ^ 2147483648) - 2147483648), (((($layer->getYP() + int(java::lang::Object::jround_long($contact->[1] * $contact->[2]))) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
                $layer->updateGDObject(0);
                last;
            }
            my $dx = ((((List::Util::min($layer->getX2(), $obstacle->getX2()) - List::Util::max($layer->getXP(), $obstacle->getXP())) & 4294967295) ^ 2147483648) - 2147483648);
            my $dy = ((((List::Util::min($layer->getY2(), $obstacle->getY2()) - List::Util::max($layer->getYP(), $obstacle->getYP())) & 4294967295) ^ 2147483648) - 2147483648);
            if ($dx < 0 || $dy < 0) {
                next;
            }
            my $horizontal = (substr($self->{type}, -length("Horizontally")) eq "Horizontally") || (!((substr($self->{type}, -length("Vertically")) eq "Vertically")) && $dx < $dy);
            my $x = $layer->getXP();
            my $y = $layer->getYP();
            if ($horizontal) {
                my $sign = ((((($x + $layer->getX2()) & 4294967295) ^ 2147483648) - 2147483648) < (((($obstacle->getXP() + $obstacle->getX2()) & 4294967295) ^ 2147483648) - 2147483648) ? -1 : 1);
                my $value = $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled();
                $layer->getVelocityProperties()->getVelocityXBasicDecimalP()->setint((((($sign * ((((abs($value)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
                $self->{state}->{eventForces}->reflect($layer, 1, $sign);
                $layer->setPosition((((($x + (((($sign * ((((($dx + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $y, $layer->getZP());
            } else {
                my $sign = ((((($y + $layer->getY2()) & 4294967295) ^ 2147483648) - 2147483648) < (((($obstacle->getYP() + $obstacle->getY2()) & 4294967295) ^ 2147483648) - 2147483648) ? -1 : 1);
                my $value = $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled();
                $layer->getVelocityProperties()->getVelocityYBasicDecimalP()->setint((((($sign * ((((abs($value)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
                $self->{state}->{eventForces}->reflect($layer, 0, $sign);
                $layer->setPosition($x, (((($y + (((($sign * ((((($dy + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
            }
            do { my $jo = $layer->{gdObject}; $jo->{forceAngle} = $layer->linearVelocityAngle() };
            $layer->updateGDObject(0);
            last;
        }
}


# throws Exception
sub speedValue {
    my ($self, $current, $operator) = @_;
    return $self->SUPER::speedValue(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::speedValue');
        my $operand = $self->n((((($operator + 1) & 4294967295) ^ 2147483648) - 2147483648));
        for my $switch_value ($self->p($operator)) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value eq "+";
                $switch_start = 1 if $switch_value eq "-";
                $switch_start = 2 if $switch_value eq "*";
                $switch_start = 3 if $switch_value eq "/";
            if ($switch_start <= 0) {
                return $current + $operand;
            }
            if ($switch_start <= 1) {
                return $current - $operand;
            }
            if ($switch_start <= 2) {
                return $current * $operand;
            }
            if ($switch_start <= 3) {
                return ($operand == 0.0 ? $current : do { my $jl = $current; my $jr = $operand; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            }
            if ($switch_start <= 4) {
                return $operand;
            }
        }
}


# throws Exception
sub spawn {
    my ($self, $index, $picked, $target) = @_;
    return $self->SUPER::spawn(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::spawn');
        $self->{spawnTarget}->[0] = $target;
        return $self->execute($index, $picked);
}


sub moveStackRange {
    my ($class, $destination, $height, $source, $lower, $upper) = @_;
        my $first = List::Util::max(0, $lower);
        my $last = List::Util::min($upper, (((($source->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        if ($first > $last) {
            return;
        }
        my $position = ($height < 0 ? List::Util::max(0, (((($destination->size() + $height) & 4294967295) ^ 2147483648) - 2147483648)) : List::Util::min($height, $destination->size()));
        my $moved = 'java::util::ArrayList'->new($source->subList($first, (((($last + 1) & 4294967295) ^ 2147483648) - 2147483648)));
        $source->subList($first, (((($last + 1) & 4294967295) ^ 2147483648) - 2147483648))->clear();
        $destination->addAll(List::Util::min($position, $destination->size()), $moved);
}


# throws Exception
sub change {
    my ($self, $layer) = @_;
    return $self->SUPER::change(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::change');
        if (!java::lang::Object::jsame($layer->{strokeSurface}, ($org::allbinary::game::layer::GDStrokeSurface::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDStrokeSurface', 'EMPTY')))
             && (index($self->{type}, "PrimitiveDrawing::") == 0)) {
            my $surface = $layer->{strokeSurface};
            my ($centerX, $centerY); for my $switch_value ($self->{type}) {
                my $switch_start = 4;
                    $switch_start = 0 if $switch_value eq "PrimitiveDrawing::Drawer::ClearShapes";
                    $switch_start = 1 if $switch_value eq "PrimitiveDrawing::OutlineColor";
                    $switch_start = 1 if $switch_value eq "PrimitiveDrawing::FillColor";
                    $switch_start = 2 if $switch_value eq "PrimitiveDrawing::LineV2";
                    $switch_start = 3 if $switch_value eq "PrimitiveDrawing::Circle";
                if ($switch_start <= 0) {
                    $surface->clear();
                    return;
                }
                if ($switch_start <= 1) {
                    $surface->setColor(($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->s(1)));
                    return;
                }
                if ($switch_start <= 2) {
                    {;
                        my $x = $self->n(3);
                        my $y = $self->n(4);
                        my $start = $surface->width() == 0 && $self->{state}->pressNumber() > 0;
                        my $priorX = ($start ? $x : $self->n(1));
                        my $priorY = ($start ? $y : $self->n(2));
                        $surface->stroke($priorX - $layer->getXP(), $priorY - $layer->getYP(), $x - $layer->getXP(), $y - $layer->getYP(), $self->n(5));
                        return;
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 3) {
                    $centerX = $self->n(1) - $layer->getXP();
                    $centerY = $self->n(2) - $layer->getYP();
                    $surface->stroke($centerX, $centerY, $centerX, $centerY, 2.0 * $self->n(3));
                    return;
                }
                if ($switch_start <= 4) {
                    last;
                }
            }
        }
        if ($self->{fieldCellWidth} > 0 && java::lang::Object::jsame($layer->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ) {
            $layer->initField($self->{util}->SceneWindowWidth(), $self->{util}->SceneWindowHeight(), $self->{fieldCellWidth}, $self->{fieldCellHeight});
            $layer->{field}->setInterpolated(1);
            $layer->{field}->setFill(255, 255, 255, 255);
        }
        if ((index($self->{type}, "Flash::Flash") == 0)) {
            my $kind = do { my $js = $self->{type}; my $jsb = 7; my $jse = rindex($self->{type}, "::"); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) };
            my $flash = $self->{state}->flash($layer, $self->p(1), $kind, 0.1);
            if ((substr($self->{type}, -length("::Stop")) eq "::Stop")) {
                $flash->stop($layer, $self->{state});
            } elsif ((substr($self->{type}, -length("::SetHalfPeriodTime")) eq "::SetHalfPeriodTime")) {
                $flash->period($self->adjusted($flash->period(), 2));
            } elsif ((substr($self->{type}, -length("::Flash")) eq "::Flash")) {
                my $opacity = ($kind eq "FlashOpacity");
                $flash->start($layer, do { my $jc = $self->{state}; $jc }, $self->n(($opacity ? 3 : 2)), (($kind eq "FlashColor") ? $self->{util}->createTint('org::allbinary::game::canvas::GDInstruction'->tintColor($self->s(3))) : $layer->{gdObject}->{basicColor}), ($opacity ? $self->n(4) : 0), (($kind eq "FlashEffect") ? $self->s(3) : ""));
            }
            return;
        }
        my ($priorId, $playerId, $additions, $stack, $removals, $owner, $legacyFlip, $flip, $diskX, $diskY, $absolute, $shiftX, $shiftY, $jointId, $output, $handle, $joint, $physics, $velocityX, $v, $radians, $velocity, $forceAngleRadians, $magnitude, $enabled, $speedSetting, $motionSetting, $x, $y, $duration, $animationOperand, $oldAnimation, $change, $nextAnimation, $nameIndex, $nextX, $nextY, $horizontal, $current, $operand, $result, $field, $number, $priorNumber, $updated, $scaleValue, $starPath, $stars, $operandZ, $hitArgs, $healthArgs, $magnets, $magnet, $magneticX, $magneticY, $separation, $destinations, $target, $heading, $forceX, $forceY, $walking, $navigating, $fromAngle, $angleDistance, $turnLimit, $barriers, $aimX, $aimY, $dx, $dy, $setting, $inputValue, $tint, $changeWidth, $dimension, $operatorIndex, $value, $opacity, $scale, $delta, $previous, $prefix, $bases, $effect, $effects); JL_N234829: for my $switch_value ($self->{type}) {
            my $switch_start = 215;
                $switch_start = 0 if $switch_value eq "PlayingCard::PlayingCard::SetCardId";
                $switch_start = 1 if $switch_value eq "GamepadTester::GamepadTester::SetPlayerId";
                $switch_start = 2 if $switch_value eq "Player::PlayerBehavior::PutBomb";
                $switch_start = 3 if $switch_value eq "Player::PlayerBehavior::AllowToWalkOnBomb";
                $switch_start = 4 if $switch_value eq "Player::PlayerBehavior::SeparateFromBomb";
                $switch_start = 5 if $switch_value eq "ObjectStack::ObjectStack::MoveInto";
                $switch_start = 6 if $switch_value eq "ObjectStack::ObjectStack::AddOnTop";
                $switch_start = 7 if $switch_value eq "ObjectStack::ObjectStack::Remove";
                $switch_start = 8 if $switch_value eq "ObjectStack::ObjectStack::Clear";
                $switch_start = 9 if $switch_value eq "ObjectStack::ObjectStack::Shuffle";
                $switch_start = 10 if $switch_value eq "ThreeDFlip::ThreeDFlip::Flip";
                $switch_start = 11 if $switch_value eq "ThreeDFlip::ThreeDFlip::FlipToSecond";
                $switch_start = 12 if $switch_value eq "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity";
                $switch_start = 13 if $switch_value eq "ObjectSpawner::ObjectSpawner::SetSpawnPeriod";
                $switch_start = 14 if $switch_value eq "ObjectSpawner::ObjectSpawner::SpawnObject";
                $switch_start = 15 if $switch_value eq "FlipX";
                $switch_start = 16 if $switch_value eq "FlippableCapability::FlippableBehavior::FlipX";
                $switch_start = 16 if $switch_value eq "FlippableCapability::FlippableBehavior::FlipY";
                $switch_start = 17 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::ClearField";
                $switch_start = 18 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::SetCellWidth";
                $switch_start = 19 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::SetCellHeight";
                $switch_start = 20 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::SetFillOutside";
                $switch_start = 21 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::SetThreshold";
                $switch_start = 22 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::MergeField";
                $switch_start = 23 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::TransformField";
                $switch_start = 24 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::FloodFrom";
                $switch_start = 24 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom";
                $switch_start = 25 if $switch_value eq "Territory::Territory::Initialize";
                $switch_start = 26 if $switch_value eq "PathPainter::PathPainter::DrawPathOnField";
                $switch_start = 27 if $switch_value eq "PathPainter::PathPainter::Abort";
                $switch_start = 27 if $switch_value eq "PathPainter::PathPainter::Reset";
                $switch_start = 28 if $switch_value eq "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked";
                $switch_start = 29 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::ClampField";
                $switch_start = 30 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::SetGridValue";
                $switch_start = 31 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::AddHill";
                $switch_start = 32 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::AddLine";
                $switch_start = 33 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::AddDisk";
                $switch_start = 33 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::MaskDisk";
                $switch_start = 34 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::DrawField";
                $switch_start = 35 if $switch_value eq "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes";
                $switch_start = 36 if $switch_value eq "SnapToGrid::SnapObjectToVirtualGrid";
                $switch_start = 37 if $switch_value eq "PrimitiveDrawing::OutlineOpacity";
                $switch_start = 38 if $switch_value eq "PrimitiveDrawing::OutlineSize";
                $switch_start = 39 if $switch_value eq "PrimitiveDrawing::Rectangle";
                $switch_start = 40 if $switch_value eq "PrimitiveDrawing::FillOpacity";
                $switch_start = 41 if $switch_value eq "PrimitiveDrawing::OutlineColor";
                $switch_start = 41 if $switch_value eq "PrimitiveDrawing::FillColor";
                $switch_start = 41 if $switch_value eq "PrimitiveDrawing::LineV2";
                $switch_start = 41 if $switch_value eq "PrimitiveDrawing::Line";
                $switch_start = 41 if $switch_value eq "PrimitiveDrawing::Circle";
                $switch_start = 42 if $switch_value eq "Physics2::AddDistanceJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddRevoluteJointBetweenTwoBodies";
                $switch_start = 42 if $switch_value eq "Physics2::AddPrismaticJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddPulleyJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddGearJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddWheelJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddWeldJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddRopeJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddFrictionJoint";
                $switch_start = 42 if $switch_value eq "Physics2::AddMotorJoint";
                $switch_start = 43 if $switch_value eq "Physics2::AddMouseJoint";
                $switch_start = 44 if $switch_value eq "Physics2::AddRevoluteJoint";
                $switch_start = 45 if $switch_value eq "Physics2::SetFixedRotation";
                $switch_start = 46 if $switch_value eq "Physics2::SetDynamic";
                $switch_start = 47 if $switch_value eq "Physics2::SetStatic";
                $switch_start = 48 if $switch_value eq "Physics2::LinearVelocityX";
                $switch_start = 48 if $switch_value eq "Physics2::LinearVelocityY";
                $switch_start = 49 if $switch_value eq "Physics2::LinearVelocityAngle";
                $switch_start = 50 if $switch_value eq "Physics2::LinearDamping";
                $switch_start = 51 if $switch_value eq "Physics2::ApplyForce";
                $switch_start = 52 if $switch_value eq "Physics2::ApplyPolarImpulse";
                $switch_start = 52 if $switch_value eq "Physics2::ApplyPolarForce";
                $switch_start = 53 if $switch_value eq "Physics2::ApplyTorque";
                $switch_start = 54 if $switch_value eq "Physics2::ApplyImpulse";
                $switch_start = 55 if $switch_value eq "Physics2::ApplyImpulseTowardPosition";
                $switch_start = 56 if $switch_value eq "Physics2::ApplyForceTowardPosition";
                $switch_start = 57 if $switch_value eq "ActivateBehavior";
                $switch_start = 58 if $switch_value eq "PanelSpriteButton::PanelSpriteButton::Activate";
                $switch_start = 59 if $switch_value eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl";
                $switch_start = 60 if $switch_value eq "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress";
                $switch_start = 61 if $switch_value eq "TileMap::SetAnimationSpeedScale";
                $switch_start = 62 if $switch_value eq "TileMap::SetDisplayMode";
                $switch_start = 63 if $switch_value eq "TileMap::SetLayerIndex";
                $switch_start = 64 if $switch_value eq "TileMap::SetTilemapJsonFile";
                $switch_start = 65 if $switch_value eq "TopDownMovementBehavior::IgnoreDefaultControls";
                $switch_start = 66 if $switch_value eq "TopDownMovementBehavior::MaxSpeed";
                $switch_start = 66 if $switch_value eq "TopDownMovementBehavior::Deceleration";
                $switch_start = 67 if $switch_value eq "TopDownMovementBehavior::SimulateLeftKey";
                $switch_start = 68 if $switch_value eq "TopDownMovementBehavior::SimulateRightKey";
                $switch_start = 69 if $switch_value eq "TopDownMovementBehavior::SimulateUpKey";
                $switch_start = 70 if $switch_value eq "TopDownMovementBehavior::SimulateDownKey";
                $switch_start = 71 if $switch_value eq "TopDownMovementBehavior::SimulateControl";
                $switch_start = 72 if $switch_value eq "AdvancedJump::HorizontalDash::SimulateDashKey";
                $switch_start = 73 if $switch_value eq "AdvancedJump::DiveDash::SimulateDiveKey";
                $switch_start = 74 if $switch_value eq "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey";
                $switch_start = 75 if $switch_value eq "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey";
                $switch_start = 76 if $switch_value eq "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey";
                $switch_start = 76 if $switch_value eq "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey";
                $switch_start = 77 if $switch_value eq "PlatformBehavior::SimulateLeftKey";
                $switch_start = 78 if $switch_value eq "PlatformBehavior::SimulateRightKey";
                $switch_start = 79 if $switch_value eq "PlatformBehavior::SimulateUpKey";
                $switch_start = 80 if $switch_value eq "PlatformBehavior::SimulateDownKey";
                $switch_start = 81 if $switch_value eq "PlatformBehavior::SimulateLadderKey";
                $switch_start = 82 if $switch_value eq "PlatformBehavior::SimulateJumpKey";
                $switch_start = 83 if $switch_value eq "Tween::StopTween";
                $switch_start = 84 if $switch_value eq "Tween::TweenBehavior::AddObjectVariableTween3";
                $switch_start = 85 if $switch_value eq "Tween::TweenBehavior::AddObjectOpacityTween3";
                $switch_start = 86 if $switch_value eq "Tween::TweenBehavior::AddObjectOpacityTween2";
                $switch_start = 86 if $switch_value eq "Tween::AddObjectOpacityTween";
                $switch_start = 87 if $switch_value eq "Tween::TweenBehavior::AddObjectScaleTween2";
                $switch_start = 87 if $switch_value eq "Tween::AddObjectScaleTween";
                $switch_start = 88 if $switch_value eq "Tween::AddObjectAngleTween";
                $switch_start = 89 if $switch_value eq "Tween::TweenBehavior::AddObjectPositionTween2";
                $switch_start = 89 if $switch_value eq "Tween::AddObjectPositionTween";
                $switch_start = 90 if $switch_value eq "Tween::TweenBehavior::AddObjectPositionXTween2";
                $switch_start = 90 if $switch_value eq "Tween::TweenBehavior::AddObjectPositionYTween2";
                $switch_start = 91 if $switch_value eq "Tween::AddObjectPositionXTween";
                $switch_start = 91 if $switch_value eq "Tween::AddObjectPositionYTween";
                $switch_start = 92 if $switch_value eq "SetCenter";
                $switch_start = 92 if $switch_value eq "SetCenterX";
                $switch_start = 92 if $switch_value eq "SetCenterY";
                $switch_start = 93 if $switch_value eq "PlatformBehavior::MaxSpeed";
                $switch_start = 94 if $switch_value eq "SpineObject::SpineObject::SetAnimation";
                $switch_start = 95 if $switch_value eq "ChangeAnimationSpeedScale";
                $switch_start = 95 if $switch_value eq "AnimatableCapability::AnimatableBehavior::SetSpeedScale";
                $switch_start = 96 if $switch_value eq "Show";
                $switch_start = 96 if $switch_value eq "Hide";
                $switch_start = 97 if $switch_value eq "PauseAnimation";
                $switch_start = 97 if $switch_value eq "AnimatableCapability::AnimatableBehavior::PauseAnimation";
                $switch_start = 98 if $switch_value eq "PlayAnimation";
                $switch_start = 98 if $switch_value eq "AnimatableCapability::AnimatableBehavior::PlayAnimation";
                $switch_start = 99 if $switch_value eq "ChangeSprite";
                $switch_start = 100 if $switch_value eq "ChangeAnimation";
                $switch_start = 100 if $switch_value eq "AnimatableCapability::AnimatableBehavior::SetIndex";
                $switch_start = 101 if $switch_value eq "AnimatableCapability::AnimatableBehavior::SetName";
                $switch_start = 101 if $switch_value eq "SetAnimationName";
                $switch_start = 102 if $switch_value eq "TextContainerCapability::TextContainerBehavior::SetValue";
                $switch_start = 103 if $switch_value eq "TextInput::TextInputObject::SetText";
                $switch_start = 103 if $switch_value eq "TextObject::String";
                $switch_start = 104 if $switch_value eq "PlatformBehavior::JumpSpeed";
                $switch_start = 105 if $switch_value eq "PlatformBehavior::Gravity";
                $switch_start = 106 if $switch_value eq "PlatformBehavior::MaxFallingSpeed";
                $switch_start = 107 if $switch_value eq "PlatformBehavior::JumpSustainTime";
                $switch_start = 108 if $switch_value eq "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight";
                $switch_start = 109 if $switch_value eq "PlatformerTrajectory::PlatformerEvaluator::DrawJump";
                $switch_start = 110 if $switch_value eq "PrimitiveDrawing::Drawer::ClearShapes";
                $switch_start = 111 if $switch_value eq "PlatformBehavior::SetCanJump";
                $switch_start = 112 if $switch_value eq "PlatformBehavior::SimulateControl";
                $switch_start = 113 if $switch_value eq "ChangeLayer";
                $switch_start = 114 if $switch_value eq "SetXY";
                $switch_start = 114 if $switch_value eq "MettreXY";
                $switch_start = 115 if $switch_value eq "SetX";
                $switch_start = 115 if $switch_value eq "SetY";
                $switch_start = 115 if $switch_value eq "MettreX";
                $switch_start = 115 if $switch_value eq "MettreY";
                $switch_start = 116 if $switch_value eq "VideoAction::Play";
                $switch_start = 117 if $switch_value eq "VideoAction::Pause";
                $switch_start = 118 if $switch_value eq "VideoAction::Mute";
                $switch_start = 119 if $switch_value eq "VideoAction::Loop";
                $switch_start = 120 if $switch_value eq "VideoAction::SetVolume";
                $switch_start = 121 if $switch_value eq "VideoAction::SetTime";
                $switch_start = 122 if $switch_value eq "ModVarObjet";
                $switch_start = 122 if $switch_value eq "SetNumberObjectVariable";
                $switch_start = 123 if $switch_value eq "Bounce::Bounce::BounceOff";
                $switch_start = 123 if $switch_value eq "Bounce::Bounce::BounceOffHorizontally";
                $switch_start = 123 if $switch_value eq "Bounce::Bounce::BounceOffVertically";
                $switch_start = 124 if $switch_value eq "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue";
                $switch_start = 125 if $switch_value eq "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue";
                $switch_start = 126 if $switch_value eq "ResourceBar::ResourceBar::SetValue";
                $switch_start = 127 if $switch_value eq "AbilityBar::AbilityBar::AddAbility";
                $switch_start = 128 if $switch_value eq "AbilityBar::AbilityBar::SetLocked";
                $switch_start = 129 if $switch_value eq "AbilityBar::AbilityBar::SetHighlighted";
                $switch_start = 130 if $switch_value eq "AbilityBar::AbilityBar::ResetAllCooldowns";
                $switch_start = 131 if $switch_value eq "ScoreCounter::ScoreCounter::SetScore";
                $switch_start = 132 if $switch_value eq "PanelSpriteButton::PanelSpriteButton::SetLabelText";
                $switch_start = 133 if $switch_value eq "TextObject::Text::SetFontSize";
                $switch_start = 134 if $switch_value eq "TextObject::Scale";
                $switch_start = 135 if $switch_value eq "TextObject::WrappingWidth";
                $switch_start = 136 if $switch_value eq "BBText::SetWrappingWidth";
                $switch_start = 137 if $switch_value eq "BBText::SetColor";
                $switch_start = 138 if $switch_value eq "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX";
                $switch_start = 138 if $switch_value eq "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY";
                $switch_start = 138 if $switch_value eq "OrbitingObjects::OrbitingObjectEmitter::SetQuantity";
                $switch_start = 138 if $switch_value eq "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed";
                $switch_start = 138 if $switch_value eq "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed";
                $switch_start = 138 if $switch_value eq "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects";
                $switch_start = 139 if $switch_value eq "ScalableCapability::ScalableBehavior::SetY";
                $switch_start = 139 if $switch_value eq "ChangeScaleHeight";
                $switch_start = 140 if $switch_value eq "ScalableCapability::ScalableBehavior::SetX";
                $switch_start = 140 if $switch_value eq "ChangeScaleWidth";
                $switch_start = 141 if $switch_value eq "ChangeScale";
                $switch_start = 142 if $switch_value eq "LevelSelector::LevelSelector::SetUnlockedLevelCount";
                $switch_start = 143 if $switch_value eq "LevelSelector::LevelSelector::SetStarsFromArray";
                $switch_start = 144 if $switch_value eq "LevelSelector::LevelSelector::GoToPageOfLevel";
                $switch_start = 145 if $switch_value eq "SetZOrder";
                $switch_start = 145 if $switch_value eq "ChangePlan";
                $switch_start = 146 if $switch_value eq "Health::Health::Hit";
                $switch_start = 147 if $switch_value eq "Health::Health::SetHealth";
                $switch_start = 148 if $switch_value eq "Turret::Turret::MoveClockwise";
                $switch_start = 149 if $switch_value eq "Turret::Turret::MoveCounterClockwise";
                $switch_start = 150 if $switch_value eq "Turret::Turret::MoveToward";
                $switch_start = 151 if $switch_value eq "Turret::Turret::SetAimingAngleToward";
                $switch_start = 152 if $switch_value eq "Turret::Turret::SetAimingAngle";
                $switch_start = 153 if $switch_value eq "PutAroundObject";
                $switch_start = 154 if $switch_value eq "PutAroundPosition";
                $switch_start = 155 if $switch_value eq "MagneticEffect::MagneticEffect::StopAttraction";
                $switch_start = 156 if $switch_value eq "MagneticEffect::MagneticEffect::Attraction";
                $switch_start = 157 if $switch_value eq "RectangleMovement::RectangleMovement::ToogleClockwise";
                $switch_start = 158 if $switch_value eq "RectangleMovement::RectangleMovement::TeleportToCorner";
                $switch_start = 159 if $switch_value eq "RectangleMovement::RectangleMovement::SetLeft";
                $switch_start = 159 if $switch_value eq "RectangleMovement::RectangleMovement::SetRight";
                $switch_start = 159 if $switch_value eq "RectangleMovement::RectangleMovement::SetTop";
                $switch_start = 159 if $switch_value eq "RectangleMovement::RectangleMovement::SetBottom";
                $switch_start = 159 if $switch_value eq "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration";
                $switch_start = 159 if $switch_value eq "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration";
                $switch_start = 160 if $switch_value eq "CurvedMovement::SpeedPathMovement::SetPath";
                $switch_start = 161 if $switch_value eq "CurvedMovement::SpeedPathMovement::SetPositionOnPath";
                $switch_start = 162 if $switch_value eq "CurvedMovement::SpeedPathMovement::AccelarateAt";
                $switch_start = 163 if $switch_value eq "TourneVers";
                $switch_start = 163 if $switch_value eq "AddForceTowardObject";
                $switch_start = 163 if $switch_value eq "AddForceVers";
                $switch_start = 164 if $switch_value eq "AddForceAL";
                $switch_start = 165 if $switch_value eq "AddForceXY";
                $switch_start = 166 if $switch_value eq "Delete";
                $switch_start = 167 if $switch_value eq "PauseObjectTimer";
                $switch_start = 167 if $switch_value eq "UnPauseObjectTimer";
                $switch_start = 168 if $switch_value eq "RemoveObjectTimer";
                $switch_start = 169 if $switch_value eq "ResetObjectTimer";
                $switch_start = 170 if $switch_value eq "DrawPathfinding::DrawPathfinding::DrawPathfinding";
                $switch_start = 171 if $switch_value eq "PathfindingBehavior::MaxSpeed";
                $switch_start = 172 if $switch_value eq "CharacterMovement::ChooseAnimationDirection";
                $switch_start = 173 if $switch_value eq "NavMeshPathfinding::MoveTo";
                $switch_start = 174 if $switch_value eq "PathfindingBehavior::SetDestination";
                $switch_start = 175 if $switch_value eq "MultitouchJoystick::MultitouchJoystick::ActivateJoystick";
                $switch_start = 176 if $switch_value eq "RotateTowardAngle";
                $switch_start = 177 if $switch_value eq "TiledUnitsBar::TiledUnitsBar::SetValue";
                $switch_start = 178 if $switch_value eq "TiledSpriteObject::XOffset";
                $switch_start = 179 if $switch_value eq "TiledSpriteObject::YOffset";
                $switch_start = 180 if $switch_value eq "SeparateFromObjects";
                $switch_start = 181 if $switch_value eq "AddForceTowardPosition";
                $switch_start = 182 if $switch_value eq "TourneVersPos";
                $switch_start = 182 if $switch_value eq "RotateTowardPosition";
                $switch_start = 183 if $switch_value eq "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked";
                $switch_start = 184 if $switch_value eq "DraggablePhysics::DraggablePhysics::SetMouseButton";
                $switch_start = 185 if $switch_value eq "DraggablePhysics::DraggablePhysics::ReleaseDrag";
                $switch_start = 186 if $switch_value eq "DraggablePhysics::DraggablePhysics::SetMaxForce";
                $switch_start = 186 if $switch_value eq "DraggablePhysics::DraggablePhysics::SetFrequency";
                $switch_start = 186 if $switch_value eq "DraggablePhysics::DraggablePhysics::SetDamping";
                $switch_start = 187 if $switch_value eq "FaceForward::FaceForward::SetRotationSpeed";
                $switch_start = 188 if $switch_value eq "PanelSpriteSlider::PanelSpriteSlider::SetValue";
                $switch_start = 189 if $switch_value eq "PanelSpriteSlider::PanelSpriteSlider::Activate";
                $switch_start = 190 if $switch_value eq "Checkbox::Checkbox::SetChecked";
                $switch_start = 191 if $switch_value eq "DraggableSliderControl::DraggableSliderControl::SetValue";
                $switch_start = 192 if $switch_value eq "DraggableSliderControl::DraggableSliderControl::SetValueMax";
                $switch_start = 193 if $switch_value eq "BitmapText::SetTint";
                $switch_start = 194 if $switch_value eq "BitmapText::BitmapTextObject::SetText";
                $switch_start = 195 if $switch_value eq "BehaviorRemapper::RemapForPlatformer::SetCustom";
                $switch_start = 196 if $switch_value eq "Recolorizer::SpriteRecolorizer::Recolorize";
                $switch_start = 196 if $switch_value eq "Recolorizer::PanelSpriteRecolorizer::Recolorize";
                $switch_start = 196 if $switch_value eq "Recolorizer::TiledSpriteRecolorizer::Recolorize";
                $switch_start = 197 if $switch_value eq "Recolorizer::SpriteRecolorizer::ResetColor";
                $switch_start = 197 if $switch_value eq "Recolorizer::PanelSpriteRecolorizer::ResetColor";
                $switch_start = 197 if $switch_value eq "Recolorizer::TiledSpriteRecolorizer::ResetColor";
                $switch_start = 198 if $switch_value eq "ChangeColor";
                $switch_start = 199 if $switch_value eq "ResizableCapability::ResizableBehavior::SetWidth";
                $switch_start = 199 if $switch_value eq "ResizableCapability::ResizableBehavior::SetHeight";
                $switch_start = 200 if $switch_value eq "TiledSpriteObject::Width";
                $switch_start = 201 if $switch_value eq "OpacityCapability::OpacityBehavior::SetValue";
                $switch_start = 201 if $switch_value eq "TiledSpriteObject::SetOpacity";
                $switch_start = 201 if $switch_value eq "PanelSpriteButton::PanelSpriteButton::SetOpacity";
                $switch_start = 201 if $switch_value eq "BitmapText::BitmapTextObject::SetOpacity";
                $switch_start = 201 if $switch_value eq "Opacity";
                $switch_start = 202 if $switch_value eq "ScalableCapability::ScalableBehavior::SetValue";
                $switch_start = 203 if $switch_value eq "Rotate";
                $switch_start = 204 if $switch_value eq "ChangeDirection";
                $switch_start = 204 if $switch_value eq "SetAngle";
                $switch_start = 205 if $switch_value eq "Arreter";
                $switch_start = 205 if $switch_value eq "ClearForces";
                $switch_start = 206 if $switch_value eq "SetStringObjectVariable";
                $switch_start = 207 if $switch_value eq "CancellableDraggable::CancellableDraggable::CancelLastDragging";
                $switch_start = 207 if $switch_value eq "CancellableDraggable::CancellableDraggable::CancelLastDraggingS";
                $switch_start = 208 if $switch_value eq "Sticker::Sticker::Unstick";
                $switch_start = 209 if $switch_value eq "Sticker::Sticker::Stick";
                $switch_start = 210 if $switch_value eq "SetObjectVariableAsBoolean";
                $switch_start = 210 if $switch_value eq "SetBooleanObjectVariable";
                $switch_start = 211 if $switch_value eq "ToggleObjectVariableAsBoolean";
                $switch_start = 212 if $switch_value eq "PushStringToObjectVariable";
                $switch_start = 213 if $switch_value eq "ObjectVariableRemoveAt";
                $switch_start = 214 if $switch_value eq "PushNumberToObjectVariable";
            if ($switch_start <= 0) {
                $self->setCardId($layer, $self->p(1), $self->n(2));
                last;
            }
            if ($switch_start <= 1) {
                $priorId = (scalar(@{$layer->{gamepadTester}}) == 0 ? 1 : $layer->{gamepadTester}->[0]->{player});
                $playerId = java::lang::Object::jd2i($self->adjusted($priorId, 1));
                $layer->{gamepadTester} = [($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGamepadTester'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGamepadTester'))->new($self->{state}, $playerId, $self->{testerControls}, $self->{testerWidth}, $self->{testerHeight}, $self->{testerSceneWidth}, $self->{testerSceneHeight})];
                $layer->setTextGeometry($self->{testerWidth}, $self->{testerHeight});
                last;
            }
            if ($switch_start <= 2) {
                $self->putBomb($layer);
                last;
            }
            if ($switch_start <= 3) {
                $self->bombContact($layer, 1);
                last;
            }
            if ($switch_start <= 4) {
                $self->bombContact($layer, 0);
                last;
            }
            if ($switch_start <= 5) {
                {;
                    my $sources = 'java::util::ArrayList'->new();
                    $self->collect($self->p(3), $sources);
                    my $height = java::lang::Object::jd2i($self->n(2));
                    my $lower = java::lang::Object::jd2i($self->n(5));
                    my $upper = java::lang::Object::jd2i($self->n(6));
                    for my $source (@{java::lang::Object::jforeach($sources)}) {
                        'org::allbinary::game::canvas::GDInstruction'->moveStackRange($self->{state}->stack($layer), $height, $self->{state}->stack($source), $lower, $upper);
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 6) {
                $additions = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $additions);
                if ($self->{newestStackMember} && $additions->size() > 1) {
                    $additions->subList(0, (((($additions->size() - 1) & 4294967295) ^ 2147483648) - 2147483648))->clear();
                }
                $stack = $self->{state}->stack($layer);
                for my $addition (@{java::lang::Object::jforeach($additions)}) {
                    if (!($stack->contains($addition))) {
                        $stack->add($addition);
                    }
                }
                last;
            }
            if ($switch_start <= 7) {
                $removals = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $removals);
                $self->{state}->stack($layer)->removeAll($removals);
                last;
            }
            if ($switch_start <= 8) {
                $self->{state}->stack($layer)->clear();
                last;
            }
            if ($switch_start <= 9) {
                {;
                    my $cards = $self->{state}->stack($layer);
                    for (my $i = (((($cards->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i > 0; $i--) {
                        my $otherIndex = java::lang::Object::jd2i((rand() * ((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648))));
                        my $card = $cards->get($i);
                        $cards->set($i, $cards->get($otherIndex));
                        $cards->set($otherIndex, $card);
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 10) {
                $layer->{gdObject}->{scaleX} = -$layer->{gdObject}->{scaleX};
                last;
            }
            if ($switch_start <= 11) {
                $self->{state}->flip($layer, ("yes" eq ($self->p(2) // "\x{110000}")) || ("true" eq ($self->p(2) // "\x{110000}")));
                last;
            }
            if ($switch_start <= 12) {
                $owner = $self->{state}->spawner($layer);
                $owner->{capacity} = java::lang::Object::jd2i($self->adjusted($owner->{capacity}, 2));
                last;
            }
            if ($switch_start <= 13) {
                do { my $jo = $self->{state}->spawner($layer); $jo->{period} = java::lang::Object::jfmax(0, $self->n(2)) };
                last;
            }
            if ($switch_start <= 14) {
                $self->{state}->spawner($layer)->spawn($self->{state}, $layer, $self->{spawnTarget}->[0]);
                last;
            }
            if ($switch_start <= 15) {
                $legacyFlip = ("yes" eq ($self->p(1) // "\x{110000}")) || ("oui" eq ($self->p(1) // "\x{110000}")) || (lc($self->p(1)) eq 'true' ? 1 : 0);
                do { my $jo = $layer->{gdObject}; $jo->{scaleX} = abs($layer->{gdObject}->{scaleX}) * (($legacyFlip ? -1 : 1)) };
                last;
            }
            if ($switch_start <= 16) {
                $flip = ("yes" eq ($self->p(2) // "\x{110000}")) || ("oui" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0);
                if ((substr($self->{type}, -length("FlipY")) eq "FlipY")) {
                    do { my $jo = $layer->{gdObject}; $jo->{scaleY} = abs($layer->{gdObject}->{scaleY}) * (($flip ? -1 : 1)) };
                } else {
                    do { my $jo = $layer->{gdObject}; $jo->{scaleX} = abs($layer->{gdObject}->{scaleX}) * (($flip ? -1 : 1)) };
                }
                last;
            }
            if ($switch_start <= 17) {
                $layer->{field}->clear();
                last;
            }
            if ($switch_start <= 18) {
                $layer->{field}->setCellSize($self->n(2), $layer->{field}->cellHeight());
                last;
            }
            if ($switch_start <= 19) {
                $layer->{field}->setCellSize($layer->{field}->cellWidth(), $self->n(2));
                last;
            }
            if ($switch_start <= 20) {
                $layer->{field}->setFillOutside($self->copySetting(2));
                last;
            }
            if ($switch_start <= 21) {
                $layer->{field}->setThreshold($self->n(2));
                last;
            }
            if ($switch_start <= 22) {
                {;
                    my $fields = 'java::util::ArrayList'->new();
                    $self->collect($self->p(2), $fields);
                    my $operation = $self->s(4);
                    for my $field (@{java::lang::Object::jforeach($fields)}) {
                        if (!($field->isDestroyed())) {
                            $layer->{field}->merge($field->{field}, $operation);
                        }
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 23) {
                $layer->{field}->transform($self->n(2), $self->n(3));
                last;
            }
            if ($switch_start <= 24) {
                $layer->{field}->flood($self->n(2), $self->n(3), $self->n(4), $self->n(5), ((length($self->p(6)) == 0) ? 0 : $self->n(6)), (substr($self->{type}, -length("::UpsidedownFloodFrom")) eq "::UpsidedownFloodFrom"));
                last;
            }
            if ($switch_start <= 25) {
                $layer->{field}->initializeTerritory(19);
                last;
            }
            if ($switch_start <= 26) {
                {;
                    if (!($self->{state}->{fieldPaths}->containsKey($layer))) {
                        last JL_N234829;
                    }
                    my $fields = 'java::util::ArrayList'->new();
                    $self->collect($self->p(2), $fields);
                    for my $field (@{java::lang::Object::jforeach($fields)}) {
                        if (!($field->isDestroyed())) {
                            $self->{state}->{fieldPaths}->get($layer)->deposit($field->{field});
                        }
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 27) {
                {;
                    if (!($self->{state}->{fieldPaths}->containsKey($layer))) {
                        last JL_N234829;
                    }
                    my $path = $self->{state}->{fieldPaths}->get($layer);
                    my $cursorX = $self->number("CursorX()");
                    my $cursorY = $self->number("CursorY()");
                    $path->reset((substr($self->{type}, -length("::Reset")) eq "::Reset") && $self->{state}->pointerDown("Left"), $cursorX, $cursorY);
                    $path->display($layer, $cursorX, $cursorY);
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 28) {
                $self->{state}->setSwitch($layer, !($self->{state}->checked($layer)));
                last;
            }
            if ($switch_start <= 29) {
                $layer->{field}->clamp($self->n(2), $self->n(3));
                last;
            }
            if ($switch_start <= 30) {
                $layer->{field}->setGridValue(java::lang::Object::jd2i($self->n(2)), java::lang::Object::jd2i($self->n(3)), $self->n(4));
                last;
            }
            if ($switch_start <= 31) {
                $layer->{field}->hill($self->n(2), $self->n(3), $self->n(4), $self->n(5), $self->n(6), $self->n(7), $self->s(8));
                last;
            }
            if ($switch_start <= 32) {
                $layer->{field}->stroke($self->n(2), $self->n(3), $self->n(4), $self->n(5), $self->n(6), $self->n(7), 0);
                last;
            }
            if ($switch_start <= 33) {
                $diskX = $self->n(2);
                $diskY = $self->n(3);
                $layer->{field}->stroke($diskX, $diskY, $diskX, $diskY, $self->n(4), $self->n(5), (substr($self->{type}, -length("MaskDisk")) eq "MaskDisk"), (substr($self->{type}, -length("AddDisk")) eq "AddDisk") && ("Addition" eq ($self->s(6) // "\x{110000}")));
                last;
            }
            if ($switch_start <= 34) {
                $layer->{field}->draw();
                last;
            }
            if ($switch_start <= 35) {
                $layer->{field}->updateHitboxes();
                last;
            }
            if ($switch_start <= 36) {
                {;
                    my $cellWidth = $self->n(2);
                    my $cellHeight = $self->n(3);
                    if ($cellWidth <= 0.0 || $cellHeight <= 0.0) {
                        last JL_N234829;
                    }
                    my $offsetX = $self->n(4);
                    my $offsetY = $self->n(5);
                    my $x = int(java::lang::Object::jround_long($cellWidth * POSIX::floor(do { my $jl = ($layer->{gdObject}->X() - $offsetX); my $jr = $cellWidth; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + 0.5) + $offsetX));
                    my $y = int(java::lang::Object::jround_long($cellHeight * POSIX::floor(do { my $jl = ($layer->{gdObject}->Y() - $offsetY); my $jr = $cellHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + 0.5) + $offsetY));
                    $layer->setPosition($x, $y, $layer->getZP());
                    $layer->updateGDObject(0);
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 37) {
                if ((Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                    my $outline = $layer->{primitiveDrawing};
                    $outline->{outlineOpacity} = List::Util::max(0, List::Util::min(255, java::lang::Object::jd2i($self->adjusted($outline->{outlineOpacity}, 1))));
                }
                last;
            }
            if ($switch_start <= 38) {
                if ($self->{drawingStyle} && (Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                    my $outlines = $layer->{primitiveDrawing};
                    $outlines->{outlineSize} = List::Util::max(0, java::lang::Object::jd2i($self->adjusted($outlines->{outlineSize}, 1)));
                    last;
                }
                do { my $jo = $layer->control(); $jo->{thickness} = List::Util::max(0, int(java::lang::Object::jround_long($self->adjusted($layer->control()->{thickness}, 1)))) };
                last;
            }
            if ($switch_start <= 39) {
                if ($self->{drawingStyle} && (Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                    my $rectangles = $layer->{primitiveDrawing};
                    my $ox = ($rectangles->{absolute} ? $layer->getXP() : 0);
                    my $oy = ($rectangles->{absolute} ? $layer->getYP() : 0);
                    $rectangles->rectangle(((((java::lang::Object::jd2i($self->n(1)) - $ox) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->n(2)) - $oy) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->n(3)) - $ox) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->n(4)) - $oy) & 4294967295) ^ 2147483648) - 2147483648));
                    last;
                }
                $self->{state}->addViewControl($layer);
                $absolute = (Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing')) && ($layer->{primitiveDrawing})->{absolute};
                $shiftX = ($absolute ? $layer->getXP() : 0);
                $shiftY = ($absolute ? $layer->getYP() : 0);
                $layer->control()->rectangle(((((java::lang::Object::jd2i($self->n(1)) - $shiftX) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->n(2)) - $shiftY) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->n(3)) - $shiftX) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->n(4)) - $shiftY) & 4294967295) ^ 2147483648) - 2147483648), $layer->control()->{outline});
                last;
            }
            if ($switch_start <= 40) {
                if (!java::lang::Object::jsame($layer->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ) {
                    $layer->{field}->setFillOpacity(java::lang::Object::jd2i($self->adjusted($layer->{field}->fillOpacity(), 1)));
                }
                if ((Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                    my $painter = $layer->{primitiveDrawing};
                    $painter->{fillOpacity} = List::Util::max(0, List::Util::min(255, java::lang::Object::jd2i($self->adjusted($painter->{fillOpacity}, 1))));
                }
                last;
            }
            if ($switch_start <= 41) {
                if (!java::lang::Object::jsame($layer->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
             && ($self->{type} eq "PrimitiveDrawing::FillColor")) {
                    $layer->{field}->setFillColor(($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->s(1)));
                    last;
                }
                if ((Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                    my $drawing = $layer->{primitiveDrawing};
                    if ((substr($self->{type}, -length("Color")) eq "Color")) {
                        my $rgb = $self->s(1);
                        $drawing->color((substr($self->{type}, -length("FillColor")) eq "FillColor"), ((";;" eq ($rgb // "\x{110000}")) ? 0 : ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($rgb)));
                    } else {
                        my $originX = ($drawing->{absolute} ? $layer->getXP() : 0);
                        my $originY = ($drawing->{absolute} ? $layer->getYP() : 0);
                        my $circle = (substr($self->{type}, -length("Circle")) eq "Circle");
                        $drawing->draw($circle, ((((int(java::lang::Object::jround_long($self->n(1))) - $originX) & 4294967295) ^ 2147483648) - 2147483648), ((((int(java::lang::Object::jround_long($self->n(2))) - $originY) & 4294967295) ^ 2147483648) - 2147483648), ($circle ? 0 : ((((int(java::lang::Object::jround_long($self->n(3))) - $originX) & 4294967295) ^ 2147483648) - 2147483648)), ($circle ? 0 : ((((int(java::lang::Object::jround_long($self->n(4))) - $originY) & 4294967295) ^ 2147483648) - 2147483648)), int(java::lang::Object::jround_long($self->n(($circle ? 3 : 5)))));
                    }
                }
                last;
            }
            if ($switch_start <= 42) {
                $jointId = 0;
                if (("Physics2::AddGearJoint" eq ($self->{type} // "\x{110000}"))) {
                    $jointId = $self->{state}->physics()->gear($self);
                } else {
                    my $partners = 'java::util::ArrayList'->new();
                    $self->collect($self->p((("Physics2::AddMotorJoint" eq ($self->{type} // "\x{110000}")) ? 2 : 4)), $partners);
                    if ($partners->isEmpty()) {
                        last;
                    }
                    $jointId = $self->{state}->physics()->connect(do { my $jc = $self->{type}; $jc }, $layer, $self->sourceLayer($partners), $self);
                }
                $output = $self->p(((((scalar(@{$self->{parameters}}) - 1) & 4294967295) ^ 2147483648) - 2147483648));
                if ($jointId > 0 && !((length($output) == 0))) {
                    $self->{variables}->set($self->{scene}, $output, $jointId);
                }
                last;
            }
            if ($switch_start <= 43) {
                $handle = $self->{state}->physics()->mouse($layer, $self->n(2), $self->n(3), ((length($self->p(4)) == 0) ? 500 : $self->n(4)), ((length($self->p(5)) == 0) ? 10 : $self->n(5)), ((length($self->p(6)) == 0) ? 1 : $self->n(6)));
                if (!((length($self->p(7)) == 0))) {
                    $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->p(7), $handle);
                }
                last;
            }
            if ($switch_start <= 44) {
                if (!($self->{state}->physics()->ready())) {
                    $self->{state}->afterSeconds_jsig_DOUBLE_Runnable(0, do {
                        package org::allbinary::game::canvas::GDInstruction::AnonymousN245897 { our @ISA = ('java::lang::Object');
                        

                        sub run {
                            my ($self) = @_;
                            try {
                                $self->{jouter}->execute();
                            } catch ($jexception) {
                                $jexception = java::lang::Throwable::jwrap($jexception);
                                if ($jexception->isa('java::lang::Exception')) { my $error = $jexception;
                                die java::lang::Throwable::jnew('java::lang::IllegalStateException', $error);
                                } else { die $jexception; }
                    }
                        }
                        }
                        my $anonymous = 'org::allbinary::game::canvas::GDInstruction::AnonymousN245897'->can('new') ? 'org::allbinary::game::canvas::GDInstruction::AnonymousN245897'->new() : bless({}, 'org::allbinary::game::canvas::GDInstruction::AnonymousN245897'); $anonymous->{jouter} = $self; $anonymous
                    });
                    last;
                }
                $joint = $self->{state}->physics()->pivot($layer, $self->n(2), $self->n(3), ("yes" eq ($self->p(4) // "\x{110000}")), $self->n(5), $self->n(6), $self->n(7), ("yes" eq ($self->p(8) // "\x{110000}")), $self->n(9), $self->n(10));
                if (!((length($self->p(11)) == 0))) {
                    $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->p(11), $joint);
                }
                last;
            }
            if ($switch_start <= 45) {
                $self->{state}->physics()->fixedRotation($layer, ("yes" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 46) {
                $self->{state}->physics()->dynamic($layer);
                last;
            }
            if ($switch_start <= 47) {
                $self->{state}->physics()->stationaryMode($layer);
                last;
            }
            if ($switch_start <= 48) {
                $physics = $self->{state}->physics();
                $velocityX = (substr($self->{type}, -length("X")) eq "X");
                $v = $self->speedValue($physics->velocity($layer, $velocityX), 2);
                $physics->velocity($layer, ($velocityX ? $v : $physics->velocity($layer, 1)), ($velocityX ? $physics->velocity($layer, 0) : $v));
                last;
            }
            if ($switch_start <= 49) {
                $radians = (($self->n(2)) * 3.14159265358979 / 180);
                $velocity = $self->n(3);
                $self->{state}->physics()->velocity($layer, $velocity * cos($radians), $velocity * sin($radians));
                last;
            }
            if ($switch_start <= 50) {
                $self->{state}->physics()->damping($layer, $self->speedValue($self->{state}->physics()->damping($layer), 2));
                last;
            }
            if ($switch_start <= 51) {
                $self->{state}->physics()->forceAt($layer, $self->n(2), $self->n(3), $self->n(4), $self->n(5));
                last;
            }
            if ($switch_start <= 52) {
                $forceAngleRadians = (($self->n(2)) * 3.14159265358979 / 180);
                $magnitude = $self->n(3);
                if (($self->{type} eq "Physics2::ApplyPolarImpulse")) {
                    $self->{state}->physics()->impulseAt($layer, cos($forceAngleRadians) * $magnitude, sin($forceAngleRadians) * $magnitude, $self->n(4), $self->n(5));
                } else {
                    $self->{state}->physics()->forceAt($layer, cos($forceAngleRadians) * $magnitude, sin($forceAngleRadians) * $magnitude, $self->n(4), $self->n(5));
                }
                last;
            }
            if ($switch_start <= 53) {
                $self->{state}->physics()->torque($layer, $self->n(2));
                last;
            }
            if ($switch_start <= 54) {
                $self->{state}->physics()->impulseAt($layer, $self->n(2), $self->n(3), $self->n(4), $self->n(5));
                last;
            }
            if ($switch_start <= 55) {
                $self->{state}->physics()->impulseToward($layer, $self->n(2), $self->n(3), $self->n(4), $self->n(5), $self->n(6));
                last;
            }
            if ($switch_start <= 56) {
                $self->{state}->physics()->force($layer, $self->n(2), $self->n(3), $self->n(4), $self->n(5), $self->n(6));
                last;
            }
            if ($switch_start <= 57) {
                $enabled = ("yes" eq ($self->p(2) // "\x{110000}")) || ("oui" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0);
                if (("PlatformerObject" eq ($self->p(1) // "\x{110000}"))) {
                    $self->{state}->{platforms}->active($layer, $enabled);
                } else {
                    $self->{state}->enableBehavior($layer, $self->p(1), $enabled);
                }
                last;
            }
            if ($switch_start <= 58) {
                $self->{state}->enableBehavior($layer, "ButtonFSM", ("yes" eq ($self->p(1) // "\x{110000}")) || ("oui" eq ($self->p(1) // "\x{110000}")) || (lc($self->p(1)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 59) {
                $self->{state}->enableBehavior($layer, "Joystick", ("yes" eq ($self->p(1) // "\x{110000}")) || (lc($self->p(1)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 60) {
                if ((Scalar::Util::blessed($layer->{gdObject}) && $layer->{gdObject}->isa('org::allbinary::game::layer::SoftJoystickInterface')) && $self->{state}->startedTouches() > 0) {
                    my $id = $self->{state}->startedId(0);
                    ($layer->{gdObject})->setId($id);
                    $layer->setPosition((((($self->{state}->touchCoordinate($id, 1) - int($layer->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{state}->touchCoordinate($id, 0) - int($layer->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
                    $layer->updateGDObject(0);
                    $self->{state}->enableBehavior($layer, "Joystick", 1);
                }
                last;
            }
            if ($switch_start <= 61) {
                do { my $jo = $layer->{tiledScene}; $jo->{speed} = $self->adjusted($layer->{tiledScene}->{speed}, 1) };
                last;
            }
            if ($switch_start <= 62) {
                do { my $jo = $layer->{tiledScene}; $jo->{mode} = $self->s(1) };
                last;
            }
            if ($switch_start <= 63) {
                do { my $jo = $layer->{tiledScene}; $jo->{index} = java::lang::Object::jd2i($self->adjusted($layer->{tiledScene}->{index}, 1)) };
                last;
            }
            if ($switch_start <= 64) {
                do { my $jo = $layer->{tiledScene}; $jo->{file} = $self->p(1) };
                last;
            }
            if ($switch_start <= 65) {
                $self->{state}->{topDown}->ignoreDefaultControls($layer, ("yes" eq ($self->p(2) // "\x{110000}")) || (lc("true") eq lc($self->p(2))));
                last;
            }
            if ($switch_start <= 66) {
                $speedSetting = (substr($self->{type}, -length("::MaxSpeed")) eq "::MaxSpeed");
                $motionSetting = $self->{state}->{topDown}->setting($layer, $speedSetting, $self->{initialMotionSetting});
                $self->{state}->{topDown}->configure($layer, $speedSetting, $self->adjusted($motionSetting, 2));
                last;
            }
            if ($switch_start <= 67) {
                $self->{state}->{topDown}->control($layer, "Left");
                last;
            }
            if ($switch_start <= 68) {
                $self->{state}->{topDown}->control($layer, "Right");
                last;
            }
            if ($switch_start <= 69) {
                $self->{state}->{topDown}->control($layer, "Up");
                last;
            }
            if ($switch_start <= 70) {
                $self->{state}->{topDown}->control($layer, "Down");
                last;
            }
            if ($switch_start <= 71) {
                $self->{state}->{topDown}->control($layer, $self->s(2));
                last;
            }
            if ($switch_start <= 72) {
                if ($self->{state}->enabled($layer, $self->p(1))) {
                    $self->{state}->{platforms}->dash($layer);
                }
                last;
            }
            if ($switch_start <= 73) {
                if ($self->{state}->enabled($layer, $self->p(1))) {
                    $self->{state}->{platforms}->dive($layer);
                }
                last;
            }
            if ($switch_start <= 74) {
                $self->{state}->{hedgehog}->control($layer, "Left");
                last;
            }
            if ($switch_start <= 75) {
                $self->{state}->{hedgehog}->control($layer, "Right");
                last;
            }
            if ($switch_start <= 76) {
                $self->{state}->{hedgehog}->control($layer, "Jump");
                last;
            }
            if ($switch_start <= 77) {
                $self->{state}->{platforms}->control($layer, "Left");
                last;
            }
            if ($switch_start <= 78) {
                $self->{state}->{platforms}->control($layer, "Right");
                last;
            }
            if ($switch_start <= 79) {
                $self->{state}->{platforms}->control($layer, "Up");
                last;
            }
            if ($switch_start <= 80) {
                $self->{state}->{platforms}->control($layer, "Down");
                last;
            }
            if ($switch_start <= 81) {
                $self->{state}->{platforms}->control($layer, "Ladder");
                last;
            }
            if ($switch_start <= 82) {
                $self->{state}->{platforms}->control($layer, "Jump");
                last;
            }
            if ($switch_start <= 83) {
                $self->{state}->{tweens}->stop($layer, $self->s(2), ("yes" eq ($self->p(3) // "\x{110000}")) || (lc($self->p(3)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 84) {
                $self->{state}->{tweens}->startVariable($layer, $self->s(2), $self->structurePath($self->p(3)), do { my $jc = $self->{variables}; $jc }, $self->n(4), $self->s(5), $self->{state}->sceneTime(), java::lang::Object::jd2l((1000.0 * $self->n(6))), ("yes" eq ($self->p(7) // "\x{110000}")) || (lc($self->p(7)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 85) {
                $self->{state}->{tweens}->startOpacity($layer, $self->s(3), $self->n(4), $self->s(5), $self->{state}->sceneTime(), java::lang::Object::jd2l((1000.0 * $self->n(6))), ("yes" eq ($self->p(7) // "\x{110000}")) || (lc($self->p(7)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 86) {
                $self->{state}->{tweens}->startOpacity($layer, $self->s(2), $self->n(3), $self->s(4), $self->{state}->sceneTime(), java::lang::Object::jd2l(($self->n(5) * (((substr($self->{type}, -length("Tween2")) eq "Tween2") ? 1000 : 1)))), ("yes" eq ($self->p(6) // "\x{110000}")) || ("oui" eq ($self->p(6) // "\x{110000}")) || (lc($self->p(6)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 87) {
                $self->{state}->{tweens}->startScale($layer, $self->s(2), $self->n(3), $self->n(4), $self->s(5), $self->{state}->sceneTime(), java::lang::Object::jround_long($self->n(6) * (((substr($self->{type}, -length("Tween2")) eq "Tween2") ? 1000 : 1))), ("yes" eq ($self->p(7) // "\x{110000}")) || ("oui" eq ($self->p(7) // "\x{110000}")) || (lc($self->p(7)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 88) {
                $self->{state}->{tweens}->startAngle($layer, $self->s(2), $self->n(3), $self->s(4), $self->{state}->sceneTime(), java::lang::Object::jd2l($self->n(5)), ("yes" eq ($self->p(6) // "\x{110000}")) || ("oui" eq ($self->p(6) // "\x{110000}")));
                last;
            }
            if ($switch_start <= 89) {
                $self->{state}->{tweens}->startPosition($layer, $self->s(2), $self->n(3), $self->n(4), $self->s(5), $self->{state}->sceneTime(), java::lang::Object::jd2l(($self->n(6) * (((substr($self->{type}, -length("Tween2")) eq "Tween2") ? 1000 : 1)))), ("yes" eq ($self->p(7) // "\x{110000}")) || ("oui" eq ($self->p(7) // "\x{110000}")));
                last;
            }
            if ($switch_start <= 90) {
                $self->{state}->{tweens}->start($layer, $self->s(2), (substr($self->{type}, -length("XTween2")) eq "XTween2"), $self->n(3), $self->s(4), $self->{state}->sceneTime(), java::lang::Object::jd2l(($self->n(5) * 1000.0)), ("yes" eq ($self->p(6) // "\x{110000}")) || ("oui" eq ($self->p(6) // "\x{110000}")) || (lc($self->p(6)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 91) {
                $self->{state}->{tweens}->start($layer, $self->s(2), (substr($self->{type}, -length("XTween")) eq "XTween"), $self->n(3), $self->s(4), $self->{state}->sceneTime(), java::lang::Object::jd2l($self->n(5)), ("yes" eq ($self->p(6) // "\x{110000}")) || ("oui" eq ($self->p(6) // "\x{110000}")));
                last;
            }
            if ($switch_start <= 92) {
                $x = (($self->{type} eq "SetCenterY") ? $layer->getXP() : $self->centerPosition($layer->getXP(), $layer->{gdObject}->{width}, 1));
                $y = (($self->{type} eq "SetCenterX") ? $layer->getYP() : $self->centerPosition($layer->getYP(), (0 + $layer->{gdObject}->{height}), (($self->{type} eq "SetCenter") ? 3 : 1)));
                $layer->setPosition($x, $y, $layer->getZP());
                $layer->updateGDObject(0);
                last;
            }
            if ($switch_start <= 93) {
                $self->{state}->{platforms}->setMaximumSpeed($layer, $self->speedValue($self->{state}->{platforms}->maximumSpeed($layer), 2));
                last;
            }
            if ($switch_start <= 94) {
                $duration = $self->adjusted($layer->{gdObject}->{animationMixingDuration}, 1);
                if ('Float'->isFinite($duration)) {
                    do { my $jo = $layer->{gdObject}; $jo->{animationMixingDuration} = java::lang::Object::jfmax(0, $duration) };
                }
                last;
            }
            if ($switch_start <= 95) {
                do { my $jo = $layer->{gdObject}; $jo->{timeScale} = $self->speedValue((0 + $layer->{gdObject}->{timeScale}), (("ChangeAnimationSpeedScale" eq ($self->{type} // "\x{110000}")) ? 1 : 2)) };
                last;
            }
            if ($switch_start <= 96) {
                $layer->setVisible(($self->{type} eq "Show"));
                last;
            }
            if ($switch_start <= 97) {
                $layer->pauseAnimation();
                last;
            }
            if ($switch_start <= 98) {
                $layer->{animationPaused} = 0;
                last;
            }
            if ($switch_start <= 99) {
                $layer->changeFrame(java::lang::Object::jd2i($self->n(2)));
                last;
            }
            if ($switch_start <= 100) {
                $animationOperand = (("ChangeAnimation" eq ($self->{type} // "\x{110000}")) ? 2 : 3);
                if (("=" eq ($self->p((((($animationOperand - 1) & 4294967295) ^ 2147483648) - 2147483648)) // "\x{110000}")) && (index($self->p($animationOperand), "\"") == 0)) {
                    if ($layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimation($self->s($animationOperand)))) {
                        $layer->resetAnimation();
                    }
                    last;
                }
                $oldAnimation = $layer->{gdObject}->{animation};
                $change = java::lang::Object::jd2i($self->n($animationOperand));
                $nextAnimation = 0;
                for my $switch_value ($self->p((((($animationOperand - 1) & 4294967295) ^ 2147483648) - 2147483648))) {
                    my $switch_start = 4;
                        $switch_start = 0 if $switch_value eq "+";
                        $switch_start = 1 if $switch_value eq "-";
                        $switch_start = 2 if $switch_value eq "*";
                        $switch_start = 3 if $switch_value eq "/";
                    if ($switch_start <= 0) {
                        $nextAnimation = (((($oldAnimation + $change) & 4294967295) ^ 2147483648) - 2147483648);
                        last;
                    }
                    if ($switch_start <= 1) {
                        $nextAnimation = (((($oldAnimation - $change) & 4294967295) ^ 2147483648) - 2147483648);
                        last;
                    }
                    if ($switch_start <= 2) {
                        $nextAnimation = (((($oldAnimation * $change) & 4294967295) ^ 2147483648) - 2147483648);
                        last;
                    }
                    if ($switch_start <= 3) {
                        if ($change == 0) {
                            return;
                        }
                        $nextAnimation = ((((int($oldAnimation / $change)) & 4294967295) ^ 2147483648) - 2147483648);
                        last;
                    }
                    if ($switch_start <= 4) {
                        $nextAnimation = $change;
                        # Java falls through to the next case
                    }
                }
                if ($layer->{gdObject}->setAnimationByIndex($nextAnimation)) {
                    $layer->resetAnimation();
                }
                last;
            }
            if ($switch_start <= 101) {
                $nameIndex = (($self->{type} eq "SetAnimationName") ? 1 : 3);
                if ($layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimation($self->s($nameIndex)))) {
                    $layer->resetAnimation();
                }
                last;
            }
            if ($switch_start <= 102) {
                $layer->setText_jsig_String($self->s(3));
                last;
            }
            if ($switch_start <= 103) {
                $layer->setText((("+" eq ($self->p(1) // "\x{110000}")) ? ($layer->Text() // 'null') . ($self->s(2) // 'null') : $self->s(2)));
                last;
            }
            if ($switch_start <= 104) {
                $self->{state}->{platforms}->jumpSpeed($layer, $self->adjusted($self->{state}->{platforms}->jumpSpeed($layer), 2));
                last;
            }
            if ($switch_start <= 105) {
                $self->{state}->{platforms}->gravity($layer, $self->adjusted($self->{state}->{platforms}->gravity($layer), 2));
                last;
            }
            if ($switch_start <= 106) {
                $self->{state}->{platforms}->maxFall($layer, $self->adjusted($self->{state}->{platforms}->maxFall($layer), 2));
                last;
            }
            if ($switch_start <= 107) {
                $self->{state}->{platforms}->sustain($layer, $self->adjusted($self->{state}->{platforms}->sustain($layer), 2));
                last;
            }
            if ($switch_start <= 108) {
                $self->{state}->{platforms}->jumpHeight($layer, $self->n(2));
                last;
            }
            if ($switch_start <= 109) {
                {;
                    my $jumpPainters = 'java::util::ArrayList'->new();
                    $self->collect($self->p(2), $jumpPainters);
                    for my $jumpPainter (@{java::lang::Object::jforeach($jumpPainters)}) {
                        if ((Scalar::Util::blessed($jumpPainter->{primitiveDrawing}) && $jumpPainter->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                            $self->{state}->{platforms}->drawJump($layer, $jumpPainter->{primitiveDrawing});
                        }
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 110) {
                if ((Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))) {
                    ($layer->{primitiveDrawing})->clearShapes();
                }
                last;
            }
            if ($switch_start <= 111) {
                $self->{state}->{platforms}->allowJump($layer);
                last;
            }
            if ($switch_start <= 112) {
                $self->{state}->{platforms}->control($layer, $self->s(2));
                last;
            }
            if ($switch_start <= 113) {
                {;
                    my $destination = $self->s(1);
                    my $anyType = $layer->{gdObject};
                    if (($destination eq ($anyType->{gdLayerName} // "\x{110000}"))) {
                        last JL_N234829;
                    }
                    my $offset = $self->{state}->layerDepthOffset($destination);
                    $anyType->{gdLayerName} = $destination;
                    if ($offset > 200 || $anyType->{placementDepthBase} > 200) {
                        my $logical = (((($anyType->{zOrder} - $anyType->{placementDepthBase}) & 4294967295) ^ 2147483648) - 2147483648);
                        $anyType->{placementDepthBase} = $offset;
                        $anyType->{zOrder} = (((($logical + $offset) & 4294967295) ^ 2147483648) - 2147483648);
                        if ($layer->getZP() != $anyType->{zOrder}) {
                            $layer->setPosition($layer->getXP(), $layer->getYP(), $anyType->{zOrder});
                            $self->{state}->updateDepth($layer);
                        }
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 114) {
                if (("+" eq ($self->p(1) // "\x{110000}")) && ("+" eq ($self->p(3) // "\x{110000}"))) {
                    $self->{state}->{eventForces}->moveBy($layer, $self->n(2), $self->n(4), $self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                    last;
                }
                $nextX = java::lang::Object::jd2i(($self->n(2) * ((("*" eq ($self->p(1) // "\x{110000}")) ? $layer->{gdObject}->X() : 1))));
                $nextY = java::lang::Object::jd2i(($self->n(4) * ((("*" eq ($self->p(3) // "\x{110000}")) ? $layer->{gdObject}->Y() : 1))));
                $layer->{gdObject}->setX_jsig_INT($nextX);
                $layer->{gdObject}->setY_jsig_INT($nextY);
                $layer->updatePosition();
                last;
            }
            if ($switch_start <= 115) {
                $horizontal = ($self->{type} eq "MettreX") || ($self->{type} eq "SetX");
                $current = ($horizontal ? $layer->{gdObject}->X() : $layer->{gdObject}->Y());
                $operand = $self->n(2);
                $result = 0;
                for my $switch_value ($self->p(1)) {
                    my $switch_start = 5;
                        $switch_start = 0 if $switch_value eq "=";
                        $switch_start = 0 if $switch_value eq "";
                        $switch_start = 1 if $switch_value eq "+";
                        $switch_start = 2 if $switch_value eq "-";
                        $switch_start = 3 if $switch_value eq "*";
                        $switch_start = 4 if $switch_value eq "/";
                    if ($switch_start <= 0) {
                        $result = java::lang::Object::jd2i($operand);
                        last;
                    }
                    if ($switch_start <= 1) {
                        $result = java::lang::Object::jd2i(($current + $operand));
                        last;
                    }
                    if ($switch_start <= 2) {
                        $result = java::lang::Object::jd2i(($current - $operand));
                        last;
                    }
                    if ($switch_start <= 3) {
                        $result = java::lang::Object::jd2i(($current * $operand));
                        last;
                    }
                    if ($switch_start <= 4) {
                        if ($operand == 0.0) {
                            return;
                        }
                        $result = java::lang::Object::jd2i((do { my $jl = $current; my $jr = $operand; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                        last;
                    }
                    if ($switch_start <= 5) {
                        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $self->p(1));
                    }
                }
                if ($horizontal) {
                    $layer->{gdObject}->setX_jsig_INT($result);
                } else {
                    $layer->{gdObject}->setY_jsig_INT($result);
                }
                $layer->updatePosition();
                last;
            }
            if ($switch_start <= 116) {
                $layer->{gdObject}->{video}->play();
                last;
            }
            if ($switch_start <= 117) {
                $layer->{gdObject}->{video}->pause();
                last;
            }
            if ($switch_start <= 118) {
                $layer->{gdObject}->{video}->mute((lc("yes") eq lc($self->p(1))) || (lc("true") eq lc($self->p(1))));
                last;
            }
            if ($switch_start <= 119) {
                $layer->{gdObject}->{video}->loop((lc("yes") eq lc($self->p(1))) || (lc("true") eq lc($self->p(1))));
                last;
            }
            if ($switch_start <= 120) {
                $layer->{gdObject}->{video}->volume($self->adjusted($layer->{gdObject}->{video}->volume(), 1));
                last;
            }
            if ($switch_start <= 121) {
                $layer->{gdObject}->{video}->seek($self->adjusted($layer->{gdObject}->{video}->time(), 1));
                last;
            }
            if ($switch_start <= 122) {
                $field = ((index($self->p(1), "[") >= 0) ? $self->structurePath($self->p(1)) : $self->p(1));
                $number = $self->n(3);
                $priorNumber = (("=" eq ($self->p(2) // "\x{110000}")) || !($self->{variables}->has($layer->{gdObject}, $field)) ? 0 : (($self->{variables}->get($layer->{gdObject}, $field)) // java::lang::Object::jnpe()));
                $updated = 0.0;
                for my $switch_value ($self->p(2)) {
                    my $switch_start = 4;
                        $switch_start = 0 if $switch_value eq "+";
                        $switch_start = 1 if $switch_value eq "-";
                        $switch_start = 2 if $switch_value eq "*";
                        $switch_start = 3 if $switch_value eq "/";
                    if ($switch_start <= 0) {
                        $updated = $priorNumber + $number;
                        last;
                    }
                    if ($switch_start <= 1) {
                        $updated = $priorNumber - $number;
                        last;
                    }
                    if ($switch_start <= 2) {
                        $updated = $priorNumber * $number;
                        last;
                    }
                    if ($switch_start <= 3) {
                        if ($number == 0.0) {
                            return;
                        }
                        $updated = do { my $jl = $priorNumber; my $jr = $number; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                        last;
                    }
                    if ($switch_start <= 4) {
                        $updated = $number;
                        # Java falls through to the next case
                    }
                }
                $self->{variables}->set($layer->{gdObject}, $field, $updated);
                last;
            }
            if ($switch_start <= 123) {
                $self->bounce($layer);
                last;
            }
            if ($switch_start <= 124) {
                $layer->control()->setMaximum($self->adjusted($layer->control()->maximum(), 1));
                last;
            }
            if ($switch_start <= 125) {
                if ($layer->{viewControl}->isMeter()) {
                    $layer->control()->setValue($self->adjusted($layer->control()->value(), 1));
                    last;
                }
                $layer->setBarValue($self->adjusted($layer->barValue(), 1));
                last;
            }
            if ($switch_start <= 126) {
                $layer->setBarValue($self->adjusted($layer->barValue(), 1));
                last;
            }
            if ($switch_start <= 127) {
                $layer->{abilities}->add($self->s(1), $self->s(2), $self->s(3), $self->s(4), $self->n(5), java::lang::Object::jd2i($self->n(6)));
                last;
            }
            if ($switch_start <= 128) {
                $layer->{abilities}->lock($self->s(1), ("yes" eq ($self->p(2) // "\x{110000}")) || ("oui" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 129) {
                $layer->{abilities}->highlight($self->s(1), ("yes" eq ($self->p(2) // "\x{110000}")) || ("oui" eq ($self->p(2) // "\x{110000}")) || (lc($self->p(2)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 130) {
                $layer->{abilities}->reset();
                last;
            }
            if ($switch_start <= 131) {
                $layer->setScore($self->adjusted($layer->score(), 1));
                last;
            }
            if ($switch_start <= 132) {
                if ($layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimation($self->s(1)))) {
                    $layer->resetAnimation();
                }
                last;
            }
            if ($switch_start <= 133) {
                do { my $jo = $layer->textStyle(); $jo->{fontPixels} = $self->adjusted($layer->textStyle()->{fontPixels}, 1) };
                $layer->textStyle()->refreshDimensions();
                last;
            }
            if ($switch_start <= 134) {
                do { my $jo = $layer->textStyle(); $jo->{fontScale} = abs($self->adjusted($layer->textStyle()->{fontScale}, 1)) };
                $layer->textStyle()->refreshDimensions();
                last;
            }
            if ($switch_start <= 135) {
                do { my $jo = $layer->textStyle(); $jo->{naturalWrap} = $self->adjusted($layer->textStyle()->{naturalWrap}, 1) };
                $layer->textStyle()->refreshDimensions();
                last;
            }
            if ($switch_start <= 136) {
                do { my $jo = $layer->textStyle(); $jo->{wrap} = List::Util::max(0, java::lang::Object::jd2i($self->adjusted($layer->textStyle()->{wrap}, 1))) };
                last;
            }
            if ($switch_start <= 137) {
                do { my $jo = $layer->textStyle(); $jo->{color} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->s(1)) };
                last;
            }
            if ($switch_start <= 138) {
                $self->orbit($layer);
                last;
            }
            if ($switch_start <= 139) {
                do { my $jo = $layer->{gdObject}; $jo->{scaleY} = java::lang::Object::jfmax(0, $self->adjusted((0 + $layer->{gdObject}->{scaleY}), (($self->{type} eq "ChangeScaleHeight") ? 1 : 2))) };
                $layer->setScalable();
                $layer->updateGDObject(0);
                $layer->updateSize();
                last;
            }
            if ($switch_start <= 140) {
                $layer->setScaleWidth(java::lang::Object::jfmax(0, $self->adjusted((0 + $layer->{gdObject}->{scaleX}), (($self->{type} eq "ChangeScaleWidth") ? 1 : 2))));
                last;
            }
            if ($switch_start <= 141) {
                $scaleValue = $self->n(2);
                $layer->{gdObject}->{scaleX} = $scaleValue;
                $layer->{gdObject}->{scaleY} = $scaleValue;
                $layer->updateSize();
                last;
            }
            if ($switch_start <= 142) {
                do { my $jo = $layer->{selector}; $jo->{unlocked} = java::lang::Object::jd2i($self->adjusted($layer->{selector}->{unlocked}, 1)) };
                last;
            }
            if ($switch_start <= 143) {
                $starPath = $self->structurePath($self->p(1));
                $stars = $self->{variables}->get($self->owner($starPath), $starPath);
                if ((ref($stars) eq 'ARRAY')) {
                    $layer->{selector}->setStars($stars);
                }
                last;
            }
            if ($switch_start <= 144) {
                $layer->{selector}->goToLevel(java::lang::Object::jd2i($self->n(1)));
                last;
            }
            if ($switch_start <= 145) {
                $operandZ = $self->n(2);
                do { my $jo = $layer->{gdObject}; $jo->{zOrder} = java::lang::Object::jd2i(((("+" eq ($self->p(1) // "\x{110000}")) ? $layer->{gdObject}->{zOrder} + $operandZ : (("-" eq ($self->p(1) // "\x{110000}")) ? $layer->{gdObject}->{zOrder} - $operandZ : $operandZ)))) };
                if (("=" eq ($self->p(1) // "\x{110000}"))) {
                    do { my $jo = $layer->{gdObject}; $jo->{zOrder} = (((($jo->{zOrder} + ($layer->{gdObject}->{placementDepthBase})) & 4294967295) ^ 2147483648) - 2147483648) };
                }
                if ($layer->getZP() != $layer->{gdObject}->{zOrder}) {
                    $layer->moveDXYZ(0, 0, (((((0 + $layer->{gdObject}->{zOrder}) - $layer->getZP()) & 4294967295) ^ 2147483648) - 2147483648));
                    $self->{state}->updateDepth($layer);
                }
                last;
            }
            if ($switch_start <= 146) {
                $hitArgs = [$self->{healthDefaults}, $layer, $self->p(1), $self->n(2), $self->p(3), $self->p(4)];
                $self->{behaviorExpressions}->get($self->{type})->processExtensionParams($hitArgs, [(0) x (6)], [(0) x (6)], [(0.0) x (6)]);
                last;
            }
            if ($switch_start <= 147) {
                $healthArgs = ["", $layer, $self->p(1), $self->n(2)];
                $self->{behaviorExpressions}->get($self->{type})->processExtensionParams($healthArgs, [(0) x (4)], [(0) x (4)], [(0.0) x (4)]);
                last;
            }
            if ($switch_start <= 148) {
                $layer->{gdObject}->turret($self->p(1))->moveClockwise();
                last;
            }
            if ($switch_start <= 149) {
                $layer->{gdObject}->turret($self->p(1))->moveCounterClockwise();
                last;
            }
            if ($switch_start <= 150) {
                $layer->{gdObject}->turret($self->p(1))->moveToward(do { my $jc = $layer->{gdObject}; $jc }, $self->n(2), $self->n(3), $self->n(4));
                last;
            }
            if ($switch_start <= 151) {
                $layer->{gdObject}->turret($self->p(1))->aimToward($layer, $self->n(2), $self->n(3));
                last;
            }
            if ($switch_start <= 152) {
                $layer->{gdObject}->turret($self->p(1))->aim($layer, $self->n(2));
                last;
            }
            if ($switch_start <= 153) {
                {;
                    my $centers = 'java::util::ArrayList'->new();
                    $self->collect($self->p(1), $centers);
                    if ($centers->isEmpty()) {
                        last JL_N234829;
                    }
                    my $pivot = $self->sourceLayer($centers)->{gdObject};
                    my $radius = $self->n(2);
                    my $bearing = (($self->n(3)) * 3.14159265358979 / 180);
                    $layer->setPosition(((((int(java::lang::Object::jround_long($pivot->CenterX() + $radius * cos($bearing))) - int($layer->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), ((((int(java::lang::Object::jround_long($pivot->CenterY() + $radius * sin($bearing))) - int($layer->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
                    $layer->updateGDObject(0);
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 154) {
                {;
                    my $radius = $self->n(3);
                    my $bearing = (($self->n(4)) * 3.14159265358979 / 180);
                    $layer->setPosition(((((int(java::lang::Object::jround_long($self->n(1) + $radius * cos($bearing))) - int($layer->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), ((((int(java::lang::Object::jround_long($self->n(2) + $radius * sin($bearing))) - int($layer->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
                    $layer->updateGDObject(0);
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 155) {
                $self->{state}->{attracted}->remove($layer);
                last;
            }
            if ($switch_start <= 156) {
                $magnets = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $magnets);
                if ($magnets->isEmpty()) {
                    last;
                }
                $magnet = $self->sourceLayer($magnets);
                $magneticX = (((($magnet->{gdObject}->CenterX() - $layer->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
                $magneticY = (((($magnet->{gdObject}->CenterY() - $layer->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
                $separation = 'Math'->hypot($magneticX, $magneticY);
                if ($separation < $self->n(3)) {
                    $self->{state}->{attracted}->put($layer, 1);
                }
                if ($self->{state}->{attracted}->containsKey($layer)) {
                    if ($separation == 0.0 || 'org::allbinary::game::canvas::GDInstruction'->intersects($layer, $magnet)) {
                        $self->{state}->{eventForces}->stop($layer);
                    } else {
                        my $speed = $self->n(4);
                        if ('Double'->isFinite($speed)) {
                            $self->{state}->{eventForces}->impulse($layer, ((atan2($magneticY, $magneticX)) * 180 / 3.14159265358979), $speed, $self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                        }
                    }
                    if (!(("yes" eq ($self->p(5) // "\x{110000}"))) && !((lc($self->p(5)) eq 'true' ? 1 : 0)) && $separation >= $self->n(3)) {
                        $self->{state}->{attracted}->remove($layer);
                    }
                }
                last;
            }
            if ($switch_start <= 157) {
                $layer->{rectanglePath}->toggle();
                last;
            }
            if ($switch_start <= 158) {
                $layer->{rectanglePath}->corner($self->s(2));
                last;
            }
            if ($switch_start <= 159) {
                $layer->{rectanglePath}->set(do { my $js = $self->{type}; my $jsb = rindex($self->{type}, ":") + 1; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, $self->n(2));
                last;
            }
            if ($switch_start <= 160) {
                $self->{state}->{curves}->assign($layer, $self->s(2), ("yes" eq ($self->p(4) // "\x{110000}")) || ("true" eq ($self->p(4) // "\x{110000}")));
                last;
            }
            if ($switch_start <= 161) {
                $self->{state}->{curves}->position($layer, $self->n(3));
                last;
            }
            if ($switch_start <= 162) {
                $self->{state}->{curves}->accelerate($layer, $self->n(2), $self->n(3));
                last;
            }
            if ($switch_start <= 163) {
                $destinations = 'java::util::ArrayList'->new();
                $self->collect($self->p(1), $destinations);
                if ($destinations->isEmpty()) {
                    last;
                }
                $target = $destinations->get(0)->{gdObject};
                $heading = ((atan2((((($target->CenterY() - $layer->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648), (((($target->CenterX() - $layer->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648))) * 180 / 3.14159265358979);
                if (("TourneVers" eq ($self->{type} // "\x{110000}"))) {
                    if ($target->CenterX() != $layer->{gdObject}->CenterX() || $target->CenterY() != $layer->{gdObject}->CenterY()) {
                        $layer->{gdObject}->setAngle(((int(java::lang::Object::jround_long($heading)) + 32768) % 65536 - 32768), $layer);
                    }
                    last;
                }
                if ($self->n(3) == 0.0) {
                    $self->{state}->{eventForces}->impulse($layer, $heading, $self->n(2), $self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                } elsif (($self->{type} eq "AddForceTowardObject") && ("1" eq ($self->p(3) // "\x{110000}"))) {
                    $self->{state}->{eventForces}->add($layer, $heading, $self->n(2));
                } else {
                    $layer->AddForceUsingPolarCoordinates_jsig_DOUBLE_DOUBLE_DOUBLE($heading, $self->n(2), $self->n(3));
                }
                last;
            }
            if ($switch_start <= 164) {
                if (($self->{accumulatedForce} || $self->{createdOrbitTarget} || (index($self->p(2), ".Value(") >= 0)) && $self->n(3) != 0.0) {
                    $self->{state}->{eventForces}->add($layer, $self->n(1), $self->n(2));
                } elsif ($self->n(3) == 0.0 && !((index($self->p(1), "LinearVelocityAngle(") >= 0))) {
                    $self->{state}->{eventForces}->impulse($layer, $self->n(1), $self->n(2), $self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                } else {
                    $layer->AddForceUsingPolarCoordinates_jsig_DOUBLE_DOUBLE_DOUBLE(((index($self->p(1), "LinearVelocityAngle(") >= 0) ? $layer->linearVelocityAngle() : $self->n(1)), $self->n(2), $self->n(3));
                }
                last;
            }
            if ($switch_start <= 165) {
                $forceX = $self->n(1);
                $forceY = $self->n(2);
                if (("1" eq ($self->p(3) // "\x{110000}"))) {
                    $self->{state}->{eventForces}->setVelocity($layer, $forceX, $forceY);
                } else {
                    $self->{state}->{eventForces}->impulseXY($layer, $forceX, $forceY, (0 + $self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta}), $self->{state}->frameIndex());
                }
                last;
            }
            if ($switch_start <= 166) {
                if ($self->{unlinkOnDelete}) {
                    'org::allbinary::game::canvas::GDInstruction'->unlinkAll($layer);
                }
                $self->{state}->forgetStroke($layer);
                $self->{state}->{flock}->remove($layer);
                $layer->setDestroyed(1);
                last;
            }
            if ($switch_start <= 167) {
                $self->{state}->pauseObjectTimer($layer, $self->s(1), ("PauseObjectTimer" eq ($self->{type} // "\x{110000}")));
                last;
            }
            if ($switch_start <= 168) {
                $self->{state}->removeObjectTimer($layer, $self->s(1));
                last;
            }
            if ($switch_start <= 169) {
                $self->{state}->resetObjectTimer($layer, $self->s(1));
                last;
            }
            if ($switch_start <= 170) {
                $layer->{pathOverlay} = $self->{state}->{paths};
                last;
            }
            if ($switch_start <= 171) {
                $self->{state}->{paths}->setSpeedLimit($layer, $self->adjusted($self->{state}->{paths}->limit($layer), 2));
                last;
            }
            if ($switch_start <= 172) {
                $walking = $self->{state}->{topDown}->moving($layer);
                $navigating = $self->{state}->enabled($layer, $self->p(2)) && $self->{state}->{navigation}->distanceSquared($layer) > 9;
                $self->{state}->enableBehavior($layer, $self->p(4), $walking);
                $self->{state}->enableBehavior($layer, $self->p(5), $navigating);
                if (!($walking) && !($navigating) && $layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimation("Idle"))) {
                    $layer->resetAnimation();
                }
                last;
            }
            if ($switch_start <= 173) {
                if ($self->{state}->enabled($layer, $self->p(1))) {
                    $self->{state}->{navigation}->destination($layer, int(java::lang::Object::jround_long($self->n(2))), int(java::lang::Object::jround_long($self->n(3))));
                }
                last;
            }
            if ($switch_start <= 174) {
                $self->{state}->{paths}->destination($layer, java::lang::Object::jd2i($self->n(3)), java::lang::Object::jd2i($self->n(4)));
                last;
            }
            if ($switch_start <= 175) {
                if (!($self->{creationBindings}->isEmpty())) {
                    $self->{state}->activateJoystick($layer, $self->{creationBindings}->get(0));
                }
                last;
            }
            if ($switch_start <= 176) {
                $fromAngle = $layer->{gdObject}->Angle();
                $angleDistance = 'Math'->IEEEremainder($self->n(1) - $fromAngle, 360);
                $turnLimit = ($self->n(2) == 0.0 ? 180 : abs($self->n(2)) * $self->{util}->TimeDelta());
                $layer->{gdObject}->setAngle(((int(java::lang::Object::jround_long($fromAngle + java::lang::Object::jfmax(-$turnLimit, java::lang::Object::jfmin($turnLimit, $angleDistance)))) + 32768) % 65536 - 32768), $layer);
                last;
            }
            if ($switch_start <= 177) {
                $layer->setUnits($self->n(2));
                last;
            }
            if ($switch_start <= 178) {
                $layer->{textureOffsetX} = $self->adjusted($layer->{textureOffsetX}, 1);
                last;
            }
            if ($switch_start <= 179) {
                $layer->{textureOffsetY} = $self->adjusted($layer->{textureOffsetY}, 1);
                last;
            }
            if ($switch_start <= 180) {
                $barriers = 'java::util::ArrayList'->new();
                $self->collect($self->p(1), $barriers);
                for my $barrier (@{java::lang::Object::jforeach($barriers)}) {
                    if (!java::lang::Object::jsame($barrier, $layer)
             && !($barrier->isDestroyed())) {
                        if ($self->{state}->{navigation}->containsObstacle($barrier)) {
                            $self->{state}->{topDown}->useNavigationCollision($layer);
                        } else {
                            $self->{state}->{topDown}->separate($layer, $barrier);
                        }
                    }
                }
                last;
            }
            if ($switch_start <= 181) {
                $aimX = $self->n(1) - $layer->{gdObject}->CenterX();
                $aimY = $self->n(2) - $layer->{gdObject}->CenterY();
                if ($aimX != 0.0 || $aimY != 0.0) {
                    my $targetHeading = ((atan2($aimY, $aimX)) * 180 / 3.14159265358979);
                    if (("1" eq ($self->p(4) // "\x{110000}"))) {
                        $self->{state}->{eventForces}->add($layer, $targetHeading, $self->n(3));
                    } else {
                        $self->{state}->{eventForces}->impulse($layer, $targetHeading, $self->n(3), $self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                    }
                }
                last;
            }
            if ($switch_start <= 182) {
                $dx = $self->n(1) - $layer->{gdObject}->X() - $layer->{gdObject}->{width} * 0.5;
                $dy = $self->n(2) - $layer->{gdObject}->Y() - $layer->{gdObject}->{height} * 0.5;
                if ($dx != 0.0 || $dy != 0.0) {
                    my $destination = ((atan2($dy, $dx)) * 180 / 3.14159265358979);
                    my $speed = abs($self->n(3));
                    my $limit = ($speed == 0.0 ? 180 : $speed * $self->{util}->TimeDelta());
                    my $rotation = 'Math'->IEEEremainder($destination - $layer->{gdObject}->Angle(), 360);
                    my $angle = $layer->{gdObject}->Angle() + java::lang::Object::jfmax(-$limit, java::lang::Object::jfmin($limit, $rotation));
                    $layer->{gdObject}->setAngle(((int(java::lang::Object::jround_long($angle)) + 32768) % 65536 - 32768), $layer);
                }
                last;
            }
            if ($switch_start <= 183) {
                $setting = (scalar(@{$self->{parameters}}) > 2 && !((length($self->p(2)) == 0)) ? $self->p(2) : $self->p(1));
                $self->{state}->setSwitch($layer, (lc("yes") eq lc($setting)) || (lc($setting) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 184) {
                $self->{state}->physics()->dragButton($layer, $self->s(3));
                last;
            }
            if ($switch_start <= 185) {
                $self->{state}->physics()->release($layer);
                last;
            }
            if ($switch_start <= 186) {
                $self->{state}->physics()->dragSetting($layer, do { my $js = $self->{type}; my $jsb = rindex($self->{type}, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, $self->n(3));
                last;
            }
            if ($switch_start <= 187) {
                $self->{variables}->set(do { my $jc = $layer->{gdObject}; $jc }, "__behavior." . ($self->p(1) // 'null') . ".RotationSpeed", $self->n(2));
                last;
            }
            if ($switch_start <= 188) {
                $self->{state}->{panelControls}->set($layer, $self->n(2));
                last;
            }
            if ($switch_start <= 189) {
                $self->{state}->enableBehavior($layer, "PanelSpriteSlider", ("yes" eq ($self->p(1) // "\x{110000}")) || ("oui" eq ($self->p(1) // "\x{110000}")) || (lc($self->p(1)) eq 'true' ? 1 : 0));
                last;
            }
            if ($switch_start <= 190) {
                $layer->control()->setChecked($self->copySetting(2));
                last;
            }
            if ($switch_start <= 191) {
                $inputValue = List::Util::min($self->n(2), $self->{state}->{sliderMaximum}->getOrDefault($layer, 1.7976931348623157e+308));
                $self->{state}->{sliderValues}->put($layer, $inputValue);
                if ($self->{state}->hasViewControl($layer)) {
                    $layer->control()->setValue($inputValue);
                }
                last;
            }
            if ($switch_start <= 192) {
                {;
                    my $maximum = $self->n(2);
                    $self->{state}->{sliderMaximum}->put($layer, $maximum);
                    $self->{state}->{sliderValues}->put($layer, List::Util::min($maximum, $self->{state}->{sliderValues}->getOrDefault($layer, 0.0)));
                    if ($self->{state}->hasViewControl($layer)) {
                        $layer->control()->setMaximum($maximum);
                    }
                    last JL_N234829;
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 193) {
                $layer->{bitmapText}->setTint('org::allbinary::game::canvas::GDInstruction'->tintColor($self->s(1)));
                last;
            }
            if ($switch_start <= 194) {
                $layer->{bitmapText}->setText((((("+" eq ($self->p(1) // "\x{110000}")) ? $layer->{bitmapText}->text() : "")) // 'null') . ($self->s(2) // 'null'));
                last;
            }
            if ($switch_start <= 195) {
                $self->{state}->{platforms}->mapControls($layer, $self->p(2), $self->p(3), $self->p(4), $self->p(5), $self->p(6));
                last;
            }
            if ($switch_start <= 196) {
                $self->recolor($layer);
                last;
            }
            if ($switch_start <= 197) {
                $layer->{recolorizer} = ($org::allbinary::game::canvas::GDRecolorizer::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDRecolorizer', 'EMPTY'));
                last;
            }
            if ($switch_start <= 198) {
                $tint = ((index($self->p(1), "RandomColor::") >= 0) ? (((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{util}->Random(0xffffff)) & 4294967295) ^ 2147483648) - 2147483648)) : 'org::allbinary::game::canvas::GDInstruction'->tintColor($self->s(1)));
                do { my $jo = $layer->{gdObject}; $jo->{basicColor} = $self->{util}->createTint($tint) };
                $layer->setBasicColor($layer->{gdObject}->{basicColor});
                last;
            }
            if ($switch_start <= 199) {
                $changeWidth = (substr($self->{type}, -length("::SetWidth")) eq "::SetWidth");
                $dimension = List::Util::max(0, int(java::lang::Object::jround_long($self->adjusted(($changeWidth ? $layer->{gdObject}->{width} : $layer->{gdObject}->{height}), 2))));
                $layer->{gdObject}->updateSize(($changeWidth ? $dimension : $layer->{gdObject}->{width}), ($changeWidth ? $layer->{gdObject}->{height} : $dimension));
                $layer->updateSize();
                last;
            }
            if ($switch_start <= 200) {
                $layer->{gdObject}->updateSize(List::Util::max(0, int(java::lang::Object::jround_long($self->adjusted($layer->{gdObject}->{width}, 1)))), $layer->{gdObject}->{height});
                $layer->updateSize();
                last;
            }
            if ($switch_start <= 201) {
                $operatorIndex = (($self->{type} eq "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                $value = $self->n((((($operatorIndex + 1) & 4294967295) ^ 2147483648) - 2147483648));
                $opacity = 0.0;
                for my $switch_value ($self->p($operatorIndex)) {
                    my $switch_start = 4;
                        $switch_start = 0 if $switch_value eq "+";
                        $switch_start = 1 if $switch_value eq "-";
                        $switch_start = 2 if $switch_value eq "*";
                        $switch_start = 3 if $switch_value eq "/";
                    if ($switch_start <= 0) {
                        $opacity = $layer->{gdObject}->{opacity} + $value;
                        last;
                    }
                    if ($switch_start <= 1) {
                        $opacity = $layer->{gdObject}->{opacity} - $value;
                        last;
                    }
                    if ($switch_start <= 2) {
                        $opacity = $layer->{gdObject}->{opacity} * $value;
                        last;
                    }
                    if ($switch_start <= 3) {
                        $opacity = ($value == 0.0 ? $layer->{gdObject}->{opacity} : do { my $jl = $layer->{gdObject}->{opacity}; my $jr = $value; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                        last;
                    }
                    if ($switch_start <= 4) {
                        $opacity = $value;
                        # Java falls through to the next case
                    }
                }
                do { my $jo = $layer->{gdObject}; $jo->{opacity} = List::Util::max(0, List::Util::min(255, $opacity)) };
                $layer->updateGDObject($self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                last;
            }
            if ($switch_start <= 202) {
                $scale = $self->adjusted($layer->{gdObject}->{scaleX}, 2);
                $layer->{gdObject}->{scaleX} = $scale;
                $layer->{gdObject}->{scaleY} = $scale;
                $layer->setScalable();
                $layer->updateGDObject($self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                last;
            }
            if ($switch_start <= 203) {
                $self->{state}->{eventForces}->rotate($layer, $self->n(1) * $self->{util}->TimeDelta());
                last;
            }
            if ($switch_start <= 204) {
                $delta = $self->n(2);
                $previous = $layer->{gdObject}->Angle();
                $layer->{gdObject}->setAngle(((int(java::lang::Object::jd2i(((("+" eq ($self->p(1) // "\x{110000}")) ? $previous + $delta : (("-" eq ($self->p(1) // "\x{110000}")) ? $previous - $delta : $delta))))) + 32768) % 65536 - 32768), $layer);
                last;
            }
            if ($switch_start <= 205) {
                $self->{state}->{eventForces}->stop($layer);
                last;
            }
            if ($switch_start <= 206) {
                $prefix = (("+" eq ($self->p(2) // "\x{110000}")) && $self->{variables}->has(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1)) ? java::lang::Object::jstring($self->{variables}->get(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1))) : "");
                $self->{variables}->set(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1), ($prefix // 'null') . ($self->s(3) // 'null'));
                last;
            }
            if ($switch_start <= 207) {
                if ($self->{selection}->size() == 1 || $self->{state}->dropped($layer)) {
                    my $milliseconds = $self->n(2) * (((substr($self->{type}, -length("DraggingS")) eq "DraggingS") ? 1000 : 1));
                    $self->{state}->cancelDrag($layer, java::lang::Object::jround_long($milliseconds), $self->s(3));
                }
                last;
            }
            if ($switch_start <= 208) {
                $self->{state}->unstick($layer);
                last;
            }
            if ($switch_start <= 209) {
                $bases = 'java::util::ArrayList'->new();
                $self->collect($self->p(2), $bases);
                if (!($bases->isEmpty())) {
                    my $base = $self->sourceLayer($bases);
                    if (scalar(@{$self->{instanceFilters}}) > 0 && $bases->size() > 1) {
                        for my $candidate (@{java::lang::Object::jforeach($bases)}) {
                            if ('org::allbinary::game::canvas::GDInstruction'->intersects($layer, $candidate)) {
                                $base = $candidate;
                                last;
                            }
                        }
                    }
                    $self->{state}->stick($layer, $base);
                }
                last;
            }
            if ($switch_start <= 210) {
                if ((lc("Toggle") eq lc($self->p(2)))) {
                    $self->toggle(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1));
                } else {
                    $self->{variables}->set(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1), (lc($self->p(2)) eq 'true' ? 1 : 0) || ("yes" eq ($self->p(2) // "\x{110000}")));
                }
                last;
            }
            if ($switch_start <= 211) {
                $self->toggle(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1));
                last;
            }
            if ($switch_start <= 212) {
                $self->{variables}->pushString(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1), $self->s(2));
                last;
            }
            if ($switch_start <= 213) {
                $self->{variables}->resize(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1), java::lang::Object::jd2i($self->n(2)), 0, 0);
                last;
            }
            if ($switch_start <= 214) {
                $self->{variables}->resize(do { my $jc = $layer->{gdObject}; $jc }, $self->p(1), 0, $self->n(2), 1);
                last;
            }
            if ($switch_start <= 215) {
                $effect = $self->s(1);
                if (!($layer->{gdObject}->hasEffect($effect))) {
                    return;
                }
                $effects = $self->{state}->effects($layer);
                if (($self->{type} eq "EnableEffect")) {
                    $effects->put($effect, ("" . ((("yes" eq ($self->p(2) // "\x{110000}")) || ("oui" eq ($self->p(2) // "\x{110000}")) ? "true" : "false"))));
                } else {
                    $effects->put(($effect // 'null') . "/" . ($self->s(2) // 'null'), (($self->{type} eq "SetEffectDoubleParameter") ? ("" . (java::lang::Object::jdouble_text($self->n(3)))) : $self->s(3)));
                }
                $self->applyEffectColor($layer, $effect, $effects);
                # Java falls through to the next case
            }
        }
}


sub tintColor {
    my ($class, $color) = @_;
        if (length($color) == 7 && (index($color, "#") == 0)) {
            return ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | java::lang::Object::jparse_int((1 <= length($color) ? substr($color, 1) : java::lang::Object::jsubstring($color, 1)), 16)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $first = index($color, ";");
        my $last = rindex($color, ";");
        if ($first < 1 || $last <= $first) {
            die java::lang::Throwable::jnew('java::lang::NumberFormatException', $color);
        }
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->getARGB(255, java::lang::Object::jparse_int(((($first) <= length($color) && ($first) >= 0 ? substr($color, 0, ($first)) : java::lang::Object::jsubstring($color, 0, ($first))) =~ s/^\s+|\s+$//gr)), java::lang::Object::jparse_int(((($first + 1) >= 0 && ($last) <= length($color) && ($first + 1) <= ($last) ? substr($color, ($first + 1), ($last) - ($first + 1)) : java::lang::Object::jsubstring($color, ($first + 1), ($last))) =~ s/^\s+|\s+$//gr)), java::lang::Object::jparse_int(((($last + 1) >= 0 && ($last + 1) <= length($color) ? substr($color, ($last + 1)) : java::lang::Object::jsubstring($color, ($last + 1))) =~ s/^\s+|\s+$//gr)));
}


sub applyEffectColor {
    my ($self, $layer, $effect, $effects) = @_;
    return $self->SUPER::applyEffectColor(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::applyEffectColor');
        my $color = $effects->getOrDefault(($effect // 'null') . "/color", "");
        if (("false" eq ($effects->get($effect) // "\x{110000}"))) {
            if (($effect eq ($effects->get("/activeColor") // "\x{110000}")) && $self->{state}->{originalColors}->containsKey($layer)) {
                do { my $jo = $layer->{gdObject}; $jo->{basicColor} = $self->{state}->{originalColors}->remove($layer) };
                $layer->setBasicColor($layer->{gdObject}->{basicColor});
                $effects->remove("/activeColor");
            }
            return;
        }
        if ((length($color) == 0)) {
            return;
        }
        my $argb = 0;
        try {
            $argb = 'org::allbinary::game::canvas::GDInstruction'->tintColor($color);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::NumberFormatException')) { my $invalidColor = $jexception;
            return;
            } else { die $jexception; }}
        if (!($self->{state}->{originalColors}->containsKey($layer))) {
            $self->{state}->{originalColors}->put($layer, $layer->{gdObject}->{basicColor});
        }
        $effects->put("/activeColor", $effect);
        do { my $jo = $layer->{gdObject}; $jo->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::SmallBasicColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::SmallBasicColorCacheFactory'))->getInstance()->getAndOrCreate($argb) };
        $layer->setBasicColor($layer->{gdObject}->{basicColor});
}


sub clamp {
    my ($class, $offset, $min, $max, $size) = @_;
        if ((((($max - $min) & 4294967295) ^ 2147483648) - 2147483648) < $size) {
            return (((($min + int(((((($max - $min - $size) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return List::Util::max($min, List::Util::min($offset, (((($max - $size) & 4294967295) ^ 2147483648) - 2147483648)));
}


sub expressionProperty {
    my ($self, $anyType, $name) = @_;
    return $self->SUPER::expressionProperty(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::expressionProperty');
        if (("ClampCamera" eq ($self->{type} // "\x{110000}")) || ("SetCameraCenterX" eq ($self->{type} // "\x{110000}")) || ("SetCameraCenterY" eq ($self->{type} // "\x{110000}"))) {
            if (("X" eq ($name // "\x{110000}"))) {
                return (((($anyType->X() + $self->{state}->cameraLeft($anyType->{gdLayerName}) - $self->{state}->projectedOrigin($anyType->{gdLayerName}, 1)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if (("Y" eq ($name // "\x{110000}"))) {
                return (((($anyType->Y() + $self->{state}->cameraTop($anyType->{gdLayerName}) - $self->{state}->projectedOrigin($anyType->{gdLayerName}, 0)) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        return $self->SUPER::expressionProperty($anyType, $name);
}


sub pickedViewLayer {
    my ($self) = @_;
    return $self->SUPER::pickedViewLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pickedViewLayer');
        for my $layer (@{java::lang::Object::jforeach($self->{context})}) {
            if (defined($layer) && $self->{selection}->contains($layer)) {
                return $layer;
            }
        }
        return $self->{selection}->get(0);
}


# throws Exception
sub clampCamera {
    my ($self) = @_;
    return $self->SUPER::clampCamera(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clampCamera');
        my $name = $self->s(5);
        my $width = $self->{util}->SceneWindowWidth();
        my $height = $self->{util}->SceneWindowHeight();
        my $zoom = $self->{state}->cameraZoom($name);
        my $visibleWidth = List::Util::max(1, int(java::lang::Object::jround_long(do { my $jl = $width; my $jr = $zoom; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $visibleHeight = List::Util::max(1, int(java::lang::Object::jround_long(do { my $jl = $height; my $jr = $zoom; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $dx = int(((((($width - $visibleWidth) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
        my $dy = int(((((($height - $visibleHeight) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
        my $left = ((((java::lang::Object::jd2i($self->n(1)) - $dx) & 4294967295) ^ 2147483648) - 2147483648);
        my $top = ((((java::lang::Object::jd2i($self->n(2)) - $dy) & 4294967295) ^ 2147483648) - 2147483648);
        my $right = ((((java::lang::Object::jd2i($self->n(3)) - $dx) & 4294967295) ^ 2147483648) - 2147483648);
        my $bottom = ((((java::lang::Object::jd2i($self->n(4)) - $dy) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{state}->limitFollow($name, $left, $top, $right, $bottom, $visibleWidth, $visibleHeight);
        $self->setCameraOrigin($name, 'org::allbinary::game::canvas::GDInstruction'->clamp($self->{state}->cameraLeft($name), $left, $right, $visibleWidth), 'org::allbinary::game::canvas::GDInstruction'->clamp($self->{state}->cameraTop($name), $top, $bottom, $visibleHeight));
}


# throws Exception
sub moveCamera {
    my ($self, $horizontal) = @_;
    return $self->SUPER::moveCamera(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::moveCamera');
        my $name = $self->s(3);
        my $left = $self->{state}->cameraLeft($name);
        my $top = $self->{state}->cameraTop($name);
        my $halfSize = int((($horizontal ? $self->{util}->SceneWindowWidth() : $self->{util}->SceneWindowHeight())) / 2);
        my $center = (((((($horizontal ? $left : $top)) + $halfSize) & 4294967295) ^ 2147483648) - 2147483648);
        my $operand = $self->n(2);
        my $next = 0;
        for my $switch_value ($self->p(1)) {
            my $switch_start = 5;
                $switch_start = 0 if $switch_value eq "+";
                $switch_start = 1 if $switch_value eq "-";
                $switch_start = 2 if $switch_value eq "*";
                $switch_start = 3 if $switch_value eq "/";
                $switch_start = 4 if $switch_value eq "=";
                $switch_start = 4 if $switch_value eq "";
            if ($switch_start <= 0) {
                $next = java::lang::Object::jd2i(($center + $operand));
                last;
            }
            if ($switch_start <= 1) {
                $next = java::lang::Object::jd2i(($center - $operand));
                last;
            }
            if ($switch_start <= 2) {
                $next = java::lang::Object::jd2i(($center * $operand));
                last;
            }
            if ($switch_start <= 3) {
                if ($operand == 0.0) {
                    return 0;
                }
                $next = java::lang::Object::jd2i((do { my $jl = $center; my $jr = $operand; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                last;
            }
            if ($switch_start <= 4) {
                $next = java::lang::Object::jd2i($operand);
                last;
            }
            if ($switch_start <= 5) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Camera operator " . ($self->p(1) // 'null'));
            }
        }
        if ($self->{roomView}) {
            $self->{state}->centerWorldView($name, ($horizontal ? (((($next - $halfSize) & 4294967295) ^ 2147483648) - 2147483648) : $left), ($horizontal ? $top : (((($next - $halfSize) & 4294967295) ^ 2147483648) - 2147483648)));
        } else {
            $self->setCameraOrigin($name, ($horizontal ? (((($next - $halfSize) & 4294967295) ^ 2147483648) - 2147483648) : $left), ($horizontal ? $top : (((($next - $halfSize) & 4294967295) ^ 2147483648) - 2147483648)));
        }
        return 1;
}


# throws Exception
sub setCameraOrigin {
    my ($self, $name, $nextX, $nextY) = @_;
    return $self->SUPER::setCameraOrigin(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setCameraOrigin');
        if ($self->{state}->hasPhysics() || $self->{state}->{platforms}->hasBodies()) {
            $self->{state}->centerWorldView($name, $nextX, $nextY);
            return;
        }
        my $deltaX = (((($self->{state}->cameraLeft($name) - $nextX) & 4294967295) ^ 2147483648) - 2147483648);
        my $deltaY = (((($self->{state}->cameraTop($name) - $nextY) & 4294967295) ^ 2147483648) - 2147483648);
        if ($deltaX == 0 && $deltaY == 0) {
            return;
        }
        my $manager = $self->{state}->{layerManager};
        if (defined($manager)) {
            for (my $i = 0; $i < $manager->getSize(); $i++) {
                if ((Scalar::Util::blessed($manager->getLayerAt($i)) && $manager->getLayerAt($i)->isa('org::allbinary::game::layer::GDGameLayer'))) {
                    my $layer = $manager->getLayerAt($i);
                    if (($name eq ($layer->{gdObject}->{gdLayerName} // "\x{110000}"))) {
                        $layer->setPosition((((($layer->getXP() + $deltaX) & 4294967295) ^ 2147483648) - 2147483648), (((($layer->getYP() + $deltaY) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
                        $layer->updateGDObject($self->{util}->{globalsGameTickTimeDelayHelper}->{timeDelta});
                    }
                }
            }
        }
        $self->{state}->{cameraX}->put($name, $nextX);
        $self->{state}->{cameraY}->put($name, $nextY);
}


sub hit {
    my ($class, $x, $y, $dx, $dy, $left, $top, $right, $bottom, $far) = @_;
        my $enter = 0.0;
        my $exit = 1.0;
        if ($dx == 0.0) {
            if ($x < $left || $x > $right) {
                return (9**9**9 - 9**9**9);
            }
        } else {
            $enter = java::lang::Object::jfmax($enter, do { my $jl = ((($dx > 0.0 ? $left : $right)) - $x); my $jr = $dx; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            $exit = java::lang::Object::jfmin($exit, do { my $jl = ((($dx > 0.0 ? $right : $left)) - $x); my $jr = $dx; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        }
        if ($dy == 0.0) {
            if ($y < $top || $y > $bottom) {
                return (9**9**9 - 9**9**9);
            }
        } else {
            $enter = java::lang::Object::jfmax($enter, do { my $jl = ((($dy > 0.0 ? $top : $bottom)) - $y); my $jr = $dy; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            $exit = java::lang::Object::jfmin($exit, do { my $jl = ((($dy > 0.0 ? $bottom : $top)) - $y); my $jr = $dy; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        }
        return ($enter > $exit ? (9**9**9 - 9**9**9) : ($far ? $exit : $enter));
}


sub boxHit {
    my ($class, $state, $distance, $left, $top, $right, $bottom, $z, $depth) = @_;
        my $dx = $state->{rayDX} * $distance;
        my $dy = $state->{rayDY} * $distance;
        my $entry = 'org::allbinary::game::canvas::GDInstruction'->hit($state->{rayX}, $state->{rayY}, $dx, $dy, $left, $top, $right, $bottom, 0);
        my $exit = 'org::allbinary::game::canvas::GDInstruction'->hit($state->{rayX}, $state->{rayY}, $dx, $dy, $left, $top, $right, $bottom, 1);
        my $dz = $state->{rayDZ} * $distance;
        if ($dz == 0.0) {
            if ($state->{rayZ} < $z || $state->{rayZ} > $z + $depth) {
                return (9**9**9 - 9**9**9);
            }
        } else {
            $entry = java::lang::Object::jfmax($entry, do { my $jl = ((($dz > 0.0 ? $z : $z + $depth)) - $state->{rayZ}); my $jr = $dz; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            $exit = java::lang::Object::jfmin($exit, do { my $jl = ((($dz > 0.0 ? $z + $depth : $z)) - $state->{rayZ}); my $jr = $dz; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        }
        return ($entry <= $exit ? $entry * $distance : (9**9**9 - 9**9**9));
}


# throws Exception
sub castViewRay {
    my ($self, $picked) = @_;
    return $self->SUPER::castViewRay(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::castViewRay');
        if (!($self->{state}->{hasViewRay})) {
            die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Camera view ray unavailable");
        }
        my $range = $self->n(2);
        if (!(($range > 0.0))) {
            return 0;
        }
        $self->collect($self->p(1), $self->{selection});
        my $best = -1;
        my $nearest = (9**9**9);
        for (my $index = 0; $index < $self->{selection}->size(); $index++) {
            my $layer = $self->{selection}->get($index);
            if ($layer->isDestroyed()) {
                next;
            }
            my $anyType = $layer->{gdObject};
            if (!($self->{variables}->has($anyType, "ProjectionDepth"))) {
                next;
            }
            my $z = (($self->{variables}->get($anyType, "ProjectionZ")) // java::lang::Object::jnpe());
            my $depth = (($self->{variables}->get($anyType, "ProjectionDepth")) // java::lang::Object::jnpe());
            my $hit = 'org::allbinary::game::canvas::GDInstruction'->boxHit(do { my $jc = $self->{state}; $jc }, $range, $anyType->X(), $anyType->Y(), $anyType->X2(), $anyType->Y2(), $z, $depth);
            if ($hit < $nearest) {
                $nearest = $hit;
                $best = $index;
            }
        }
        if ($best < 0) {
            return 0;
        }
        $self->{state}->{intersectionX} = $self->{state}->{rayX} + $nearest * $self->{state}->{rayDX};
        $self->{state}->{intersectionY} = $self->{state}->{rayY} + $nearest * $self->{state}->{rayDY};
        $self->pick($picked, $self->{selection}->get($best));
        return 1;
}


sub withRayMask {
    my ($self, $name, $animation, $polygons) = @_;
    return $self->SUPER::withRayMask(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::withRayMask');
        my $masks = [(undef) x (((((scalar(@{$self->{rayMasks}}) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        java::lang::System::arraycopy($self->{rayMasks}, 0, $masks, 0, scalar(@{$self->{rayMasks}}));
        do { my $ja = $masks; my $ji = scalar(@{$self->{rayMasks}}); $ja->[$ji] = 'org::allbinary::game::canvas::RayMask'->new($name, $animation, $polygons) };
        $self->{rayMasks} = $masks;
        return $self;
}


sub hitPolygon {
    my ($class, $points, $x, $y, $dx, $dy, $far) = @_;
        my $best = (9**9**9 - 9**9**9);
        for (my $i = 0; $i < scalar(@{$points}); $i = (((($i + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $next = do { use integer; ((((($i + 2) & 4294967295) ^ 2147483648) - 2147483648)) % scalar(@{$points}) };
            my $edgeX = $points->[$next] - $points->[$i];
            my $edgeY = $points->[$next + 1] - $points->[$i + 1];
            my $cross = $dx * $edgeY - $dy * $edgeX;
            if (abs($cross) < 1e-10) {
                next;
            }
            my $px = $points->[$i] - $x;
            my $py = $points->[$i + 1] - $y;
            my $t = do { my $jl = ($px * $edgeY - $py * $edgeX); my $jr = $cross; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $u = do { my $jl = ($px * $dy - $py * $dx); my $jr = $cross; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if ($u < 0.0 || $u > 1.0 || $t < 0.0 || $t > 1.0) {
                next;
            }
            if (($best != $best) || (($far ? $t > $best : $t < $best))) {
                $best = $t;
            }
        }
        return $best;
}


sub spriteHit {
    my ($self, $anyType, $x, $y, $dx, $dy, $far) = @_;
    return $self->SUPER::spriteHit(@_[1..$#_]) if (@_ != 7 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::spriteHit');
        for my $mask (@{java::lang::Object::jforeach($self->{rayMasks})}) {
            if (!(($mask->{name} eq ($anyType->{name} // "\x{110000}"))) || $mask->{animation} != $anyType->{animation}) {
                next;
            }
            if ($anyType->{scaleX} == 0.0 || $anyType->{scaleY} == 0.0) {
                return (9**9**9 - 9**9**9);
            }
            my $originX = ($anyType->{scaleX} < 0.0 ? $anyType->X2() : $anyType->X());
            my $originY = ($anyType->{scaleY} < 0.0 ? $anyType->Y2() : $anyType->Y());
            my $best = (9**9**9 - 9**9**9);
            for my $polygon (@{java::lang::Object::jforeach($mask->{polygons})}) {
                my $t = 'org::allbinary::game::canvas::GDInstruction'->hitPolygon($polygon, do { my $jl = ($x - $originX); my $jr = $anyType->{scaleX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = ($y - $originY); my $jr = $anyType->{scaleY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $dx; my $jr = $anyType->{scaleX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $dy; my $jr = $anyType->{scaleY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, $far);
                if (($best != $best) || (($far ? $t > $best : $t < $best))) {
                    $best = $t;
                }
            }
            return $best;
        }
        return 'org::allbinary::game::canvas::GDInstruction'->hit($x, $y, $dx, $dy, $anyType->X(), $anyType->Y(), $anyType->X2(), $anyType->Y2(), $far);
}


# throws Exception
sub raycast {
    my ($self, $picked) = @_;
    return $self->SUPER::raycast(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::raycast');
        my $x = $self->n(1);
        my $y = $self->n(2);
        my $polar = ($self->{type} eq "Raycast");
        my $first = $self->n(3);
        my $second = $self->n(4);
        my $dx = ($polar ? cos((($first) * 3.14159265358979 / 180)) * $second : $first - $x);
        my $dy = ($polar ? sin((($first) * 3.14159265358979 / 180)) * $second : $second - $y);
        my $far = $self->{inverted};
        my $best = ($far ? -1 : 2);
        my $found = -1;
        for (my $i = 0; $i < $self->{selection}->size(); $i++) {
            my $anyType = $self->{selection}->get($i)->{gdObject};
            my $radians = ((($polar ? $anyType->Angle() : 0)) * 3.14159265358979 / 180);
            my $cos = cos($radians);
            my $sin = sin($radians);
            my $ox = $x + $self->{originX} * abs($anyType->{scaleX}) - $anyType->CenterX();
            my $oy = $y + $self->{originY} * abs($anyType->{scaleY}) - $anyType->CenterY();
            my $fraction = $self->spriteHit($anyType, $anyType->CenterX() + $ox * $cos + $oy * $sin, $anyType->CenterY() + $oy * $cos - $ox * $sin, $dx * $cos + $dy * $sin, $dy * $cos - $dx * $sin, $far);
            if (($far ? $fraction >= $best : $fraction <= $best)) {
                $best = $fraction;
                $found = $i;
            }
        }
        if ($found < 0) {
            return 0;
        }
        $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->p(5), $x + $best * $dx);
        $self->{variables}->set(do { my $jc = $self->{scene}; $jc }, $self->p(6), $y + $best * $dy);
        if ($self->{resultNode} >= 0) {
            my $hits = $self->{state}->picks($self->{resultNode});
            for my $target (@{java::lang::Object::jforeach($self->{selection})}) {
                $hits->consider($target);
            }
            $hits->include($self->{selection}->get($found));
        }
        $self->pick($picked, $self->{selection}->get($found));
        return 1;
}
{
    package org::allbinary::game::canvas::RayMask;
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
        $self->{name} = undef unless exists $self->{name};
        $self->{animation} = 0 unless exists $self->{animation};
        $self->{polygons} = undef unless exists $self->{polygons};
    }
    

    sub new {
        my ($class, $name, $animation, $polygons) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{name} = $name;
            $self->{animation} = $animation;
            $self->{polygons} = $polygons;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::lang::reflect::Array ();
use java::lang::reflect::Field ();
# use java::lang::reflect::Modifier ();
# lazy: use org::allbinary::game::configuration::persistance::GDStructure ();
use java::util::HashMap ();
use java::util::IdentityHashMap ();
# use java::util::Map ();
use java::util::ArrayList ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::GDGameLayer ();
use org::allbinary::game::layer::GDMarchingField ();
use org::allbinary::game::layer::GDRectanglePath ();
use org::allbinary::game::layer::GDStrokeSurface ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
# lazy: use javax::microedition::lcdui::Image ();
use org::allbinary::game::layer::GDRenderView ();
use org::allbinary::game::layer::GDChatBubble ();
# lazy: use org::allbinary::game::layer::GDRichText ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
# lazy: use org::allbinary::game::layer::SoftJoystickInterface ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDScreenshot ();
# lazy: use org::allbinary::game::layout::GDPointer ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();
# lazy: use org::allbinary::input::motion::button::TouchScreenTypesFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::graphics::color::SmallBasicColorCacheFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::json::me::JSONArray ();
use org::json::me::JSONObject ();
use org::allbinary::game::canvas::GDInstructionOperands ();
# lazy: use org::allbinary::game::canvas::GDGameInputProcessor ();
use org::allbinary::game::canvas::GDRecolorizer ();
use java::lang::System ();
# lazy: use org::allbinary::game::canvas::GDGlobals ();
# lazy: use org::allbinary::game::canvas::GDFlashTransition ();
use org::allbinary::game::canvas::GDDialogueBox ();
use org::allbinary::game::canvas::GDWeaponHud ();
use org::allbinary::game::canvas::GDUpgradePicker ();
use org::allbinary::game::canvas::GDShopDialog ();
use org::allbinary::game::canvas::GDSettingsDialog ();
use org::allbinary::game::canvas::GDDirectories ();
# lazy: use org::allbinary::game::canvas::GDAbsorbus ();
# lazy: use org::allbinary::game::canvas::GDJointConnector ();
# lazy: use org::allbinary::game::canvas::GDDungeonGenerator ();
use org::allbinary::game::canvas::GDGameOverDialog ();
use org::allbinary::game::canvas::GDCharacterSelector ();
use org::allbinary::game::canvas::GDTitleMenu ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();
# lazy: use org::allbinary::game::canvas::GDLinkedGrid ();
# lazy: use org::allbinary::game::canvas::GDGamepadTester ();

1;

