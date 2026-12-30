#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify

package org::allbinary::game::layout::GDObject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $NO_SHARED_FRAME = [(undef) x (0)];
our $NO_TURRETS = [(undef) x (0)];
our $NO_PARTS = [(undef) x (0)];
our $NO_ANIMATION_PARTS = [(undef) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{noDecimalTrigTable} = ($java::lang::Object::jloaded{'org::allbinary::math::NoDecimalTrigTable'} // java::lang::Object::jload('org::allbinary::math::NoDecimalTrigTable'))->getInstance();
    $self->{initialVariables} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDInitialVariables'} // java::lang::Object::jload('org::allbinary::game::layout::GDInitialVariables'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{type} = undef unless exists $self->{type};
    $self->{behaviorArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::GDBehaviorUtil'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::GDBehaviorUtil'))->getInstance()->{MAX})];
    $self->{isBehaviorEnabledArray} = [(0) x (10)];
    $self->{hasBehaviorArray} = [(0) x (10)];
    $self->{offsetBehavior} = undef unless exists $self->{offsetBehavior};
    $self->{xP} = 0 unless exists $self->{xP};
    $self->{yP} = 0 unless exists $self->{yP};
    $self->{zOrder} = 0 unless exists $self->{zOrder};
    $self->{placementDepthBase} = 0 unless exists $self->{placementDepthBase};
    $self->{gdLayerName} = "";
    $self->{sharedFrame} = $org::allbinary::game::layout::GDObject::NO_SHARED_FRAME;
    $self->{rotationP} = 0.0 unless exists $self->{rotationP};
    $self->{rotationZP} = 0.0 unless exists $self->{rotationZP};
    $self->{angleP} = 0 unless exists $self->{angleP};
    $self->{movement_angle} = 0 unless exists $self->{movement_angle};
    $self->{scaleX} = 1.0;
    $self->{scaleY} = 1.0;
    $self->{initScaleX} = 1.0;
    $self->{initScaleY} = 1.0;
    $self->{customScale} = 1.0;
    $self->{maskAnchorX} = 0.0 unless exists $self->{maskAnchorX};
    $self->{maskAnchorY} = 0.0 unless exists $self->{maskAnchorY};
    $self->{animation} = 0 unless exists $self->{animation};
    $self->{video} = ($org::allbinary::game::layout::GDVideoTimeline::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layout::GDVideoTimeline', 'EMPTY'));
    $self->{turrets} = $org::allbinary::game::layout::GDObject::NO_TURRETS;
    $self->{timeScale} = 1.0;
    $self->{animationMixingDuration} = 0.0 unless exists $self->{animationMixingDuration};
    $self->{opacity} = 255.0;
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{NULL_COLOR};
    $self->{widthAtInitialScale} = 0 unless exists $self->{widthAtInitialScale};
    $self->{heightAtInitialScale} = 0 unless exists $self->{heightAtInitialScale};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{halfWidth} = 0 unless exists $self->{halfWidth};
    $self->{halfHeight} = 0 unless exists $self->{halfHeight};
    $self->{updateSinceSetAngle} = 0 unless exists $self->{updateSinceSetAngle};
    $self->{forceAngle} = 0;
    $self->{remainderX} = 0.0 unless exists $self->{remainderX};
    $self->{remainderY} = 0.0 unless exists $self->{remainderY};
    $self->{centeredParts} = $org::allbinary::game::layout::GDObject::NO_PARTS;
    $self->{animationParts} = $org::allbinary::game::layout::GDObject::NO_ANIMATION_PARTS;
    $self->{orbitSurface} = 0 unless exists $self->{orbitSurface};
    $self->{boxOriginX} = 0.0 unless exists $self->{boxOriginX};
    $self->{boxOriginY} = 0.0 unless exists $self->{boxOriginY};
    $self->{centerAtOrigin} = 0 unless exists $self->{centerAtOrigin};
    $self->{offsetX} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))->getInstance()->getInverseScale();
    $self->{offsetY} = 1.00;
}


sub configureTurret {
    my ($self, $name, $minimum, $maximum, $speedMax, $acceleration, $deceleration, $rotate) = @_;
        my $configured = [(undef) x (((((scalar(@{$self->{turrets}}) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        java::lang::System::arraycopy($self->{turrets}, 0, $configured, 0, scalar(@{$self->{turrets}}));
        do { my $ja = $configured; my $ji = scalar(@{$self->{turrets}}); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDTurret'} // java::lang::Object::jload('org::allbinary::game::layout::GDTurret'))->new($name, $minimum, $maximum, $speedMax, $acceleration, $deceleration, $rotate) };
        $self->{turrets} = $configured;
}


sub turret {
    my ($self, $name) = @_;
        for my $turret (@{java::lang::Object::jforeach($self->{turrets})}) {
            if (($turret->{name} eq ($name // "\x{110000}"))) {
                return $turret;
            }
        }
        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unknown turret " . ($name // 'null'));
}


sub configureClip {
    my ($self, $frames, $strip, $rate, $loop, $volume) = @_;
        $self->{video} = 'org::allbinary::game::layout::GDVideoTimeline'->new($frames, $strip, $rate, $loop, $volume);
}


sub new {
    my ($class, $width, $height, $name, $type) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{type} = $type;
        $self->updateSize($width, $height);
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        if ($features->isFeature($openGLFeatureFactory->{OPENGL_2D_AND_3D}) || $features->isFeature($openGLFeatureFactory->{OPENGL_3D})) {
            $self->{offsetBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::BaseOffsetBehavior'} // java::lang::Object::jload('org::allbinary::game::layout::BaseOffsetBehavior'))->getInstance();
        } else {
            $self->{offsetBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::OffsetBehavior'} // java::lang::Object::jload('org::allbinary::game::layout::OffsetBehavior'))->getInstance();
        }
    return $self;
}


sub set_j4_1 {
    my ($self, $unknown, $x, $y, $zOrder) = @_;
        $self->set_jsig_String_INT_INT_INT($unknown, java::lang::Object::jd2i($x), java::lang::Object::jd2i($y), $zOrder);
}
BEGIN { *set_jsig_String_DOUBLE_DOUBLE_INT = \&set_j4_1; }


sub set_j4_2 {
    my ($self, $unknown, $x, $y, $zOrder) = @_;
        $self->{xP} = $x;
        $self->{yP} = $y;
        $self->{remainderX} = 0.0;
        $self->{remainderY} = 0.0;
        $self->{zOrder} = $zOrder;
        $self->{placementDepthBase} = 0;
}
BEGIN { *set_jsig_String_INT_INT_INT = \&set_j4_2; }

sub set {
    my ($invocant, @arguments) = @_;
    return set_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method set takes " . scalar(@arguments) . " arguments";
}

sub set_j4 {
    my ($invocant, @arguments) = @_;
    return set_j4_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]) && !ref($arguments[2]) && !ref($arguments[3]);
    return set_j4_2($invocant, @arguments);
}


sub updateScale {
    my ($self, $scaleX, $scaleY) = @_;
        $self->{initScaleX} = $scaleX;
        $self->{initScaleY} = $scaleY;
        $self->updateSize(java::lang::Object::jd2i(($self->{width} * $scaleX)), java::lang::Object::jd2i(($self->{height} * $scaleY)));
}


sub updateSize {
    my ($self, $width, $height) = @_;
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{halfWidth} = int($width / 2);
        $self->{halfHeight} = int($height / 2);
}


sub hasEffect {
    my ($self, $name) = @_;
        return 0;
}


sub usesMultipleDirections {
    my ($self) = @_;
        return 0;
}


sub Direction {
    my ($self) = @_;
        return $self->directionOrAngle();
}


sub Animation {
    my ($self) = @_;
        return $self->{animation};
}


sub directionOrAngle {
    my ($self) = @_;
        my $angle = $self->Angle();
        if ($self->usesMultipleDirections()) {
            my $normalized = do { use integer; ((((((do { use integer; $angle % 360 }) + 360) & 4294967295) ^ 2147483648) - 2147483648)) % 360 };
            return do { use integer; (int(((((($normalized + 22) & 4294967295) ^ 2147483648) - 2147483648)) / 45)) % 8 };
        }
        return $angle;
}


sub ForceAngle {
    my ($self) = @_;
        return $self->{forceAngle};
}


sub animationFrameCount {
    my ($self) = @_;
        return 0;
}


sub setAnimationByIndex {
    my ($self, $index) = @_;
        return $self->setAnimation($self->getAnimationFromIndex($index));
}


sub getAnimationFromIndex {
    my ($self, $index) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub getAnimation {
    my ($self, $animationName) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setAnimation {
    my ($self, $animationName) = @_;
        return 0;
}


sub Width {
    my ($self, $graphicsCanBeNull) = @_;
        return $self->{width};
}


sub Height {
    my ($self, $graphicsCanBeNull) = @_;
        return $self->{height};
}


sub addX {
    my ($self, $change) = @_;
        $self->{remainderX} += $change;
        my $delta = int(java::lang::Object::jround_long($self->{remainderX}));
        $self->{remainderX} -= $delta;
        $self->{xP} = (((($self->{xP} + ($delta)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub setX_j1_1 {
    my ($self, $x) = @_;
        $self->setX_jsig_INT(java::lang::Object::jd2i($x));
}
BEGIN { *setX_jsig_DOUBLE = \&setX_j1_1; }


sub setX_j1_2 {
    my ($self, $x) = @_;
        $self->{xP} = $x;
}
BEGIN { *setX_jsig_INT = \&setX_j1_2; }

sub setX {
    my ($invocant, @arguments) = @_;
    return setX_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method setX takes " . scalar(@arguments) . " arguments";
}

sub setX_j1 {
    my ($invocant, @arguments) = @_;
    return setX_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return setX_j1_2($invocant, @arguments);
}


sub addY {
    my ($self, $change) = @_;
        $self->{remainderY} += $change;
        my $delta = int(java::lang::Object::jround_long($self->{remainderY}));
        $self->{remainderY} -= $delta;
        $self->{yP} = (((($self->{yP} + ($delta)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub setY_j1_1 {
    my ($self, $y) = @_;
        $self->setY_jsig_INT(java::lang::Object::jd2i($y));
}
BEGIN { *setY_jsig_DOUBLE = \&setY_j1_1; }


sub setY_j1_2 {
    my ($self, $y) = @_;
        $self->{yP} = $y;
}
BEGIN { *setY_jsig_INT = \&setY_j1_2; }

sub setY {
    my ($invocant, @arguments) = @_;
    return setY_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method setY takes " . scalar(@arguments) . " arguments";
}

sub setY_j1 {
    my ($invocant, @arguments) = @_;
    return setY_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return setY_j1_2($invocant, @arguments);
}


sub X {
    my ($self) = @_;
        return $self->{xP};
}


sub Y {
    my ($self) = @_;
        return $self->{yP};
}


sub AngleToObject {
    my ($self, $other) = @_;
        return $self->AngleToPosition($other->CenterX(), $other->CenterY());
}


sub AngleToPosition {
    my ($self, $x, $y) = @_;
        return int(java::lang::Object::jround_long(((atan2((((($y - $self->CenterY()) & 4294967295) ^ 2147483648) - 2147483648), (((($x - $self->CenterX()) & 4294967295) ^ 2147483648) - 2147483648))) * 180 / 3.14159265358979)));
}


sub BoundingBoxLeft {
    my ($self) = @_;
        return $self->X();
}


sub BoundingBoxBottom {
    my ($self) = @_;
        return $self->Y2();
}


sub BoundingBoxTop {
    my ($self) = @_;
        return $self->Y();
}


sub XFromAngleAndDistance {
    my ($self, $degrees, $distance) = @_;
        return $self->CenterX() + $distance * cos((($degrees) * 3.14159265358979 / 180));
}


sub YFromAngleAndDistance {
    my ($self, $degrees, $distance) = @_;
        return $self->CenterY() + $distance * sin((($degrees) * 3.14159265358979 / 180));
}


sub BoundingBoxCenterX {
    my ($self) = @_;
        return $self->CenterX();
}


sub BoundingBoxCenterY {
    my ($self) = @_;
        return $self->CenterY();
}


sub BoundingBoxRight {
    my ($self) = @_;
        return $self->X2();
}


sub ScaleX {
    my ($self) = @_;
        return $self->{scaleX};
}


sub ScaleY {
    my ($self) = @_;
        return $self->{scaleY};
}


sub collisionParts {
    my ($self) = @_;
        return ($self->{animation} >= 0 && $self->{animation} < scalar(@{$self->{animationParts}}) ? $self->{animationParts}->[$self->{animation}] : $self->{centeredParts});
}


sub intersectsCenteredParts {
    my ($self, $box) = @_;
        if ($self->{scaleX} == 0.0 || $self->{scaleY} == 0.0) {
            return 0;
        }
        my $cx = do { my $jl = ($box->X() + $box->{width} * 0.5 - $box->{boxOriginX} * abs($box->{scaleX}) - $self->X()); my $jr = $self->{scaleX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $cy = do { my $jl = ($box->Y() + $box->{height} * 0.5 - $box->{boxOriginY} * abs($box->{scaleY}) - $self->Y()); my $jr = $self->{scaleY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $halfWidth = abs(do { my $jl = $box->{width} * 0.5; my $jr = $self->{scaleX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        my $halfHeight = abs(do { my $jl = $box->{height} * 0.5; my $jr = $self->{scaleY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        for my $vertices (@{java::lang::Object::jforeach($self->collisionParts())}) {
            my $separated = 0;
            for (my $edge = -4; $edge < scalar(@{$vertices}); $edge = (((($edge + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $next = ((((($edge + 2) & 4294967295) ^ 2147483648) - 2147483648) == scalar(@{$vertices}) ? 0 : (((($edge + 2) & 4294967295) ^ 2147483648) - 2147483648));
                my $nx = ($edge < 0 ? (($edge == -4 ? 1 : 0)) : $vertices->[$next + 1] - $vertices->[$edge + 1]);
                my $ny = ($edge < 0 ? (($edge == -2 ? 1 : 0)) : $vertices->[$edge] - $vertices->[$next]);
                if ($nx == 0.0 && $ny == 0.0) {
                    next;
                }
                my $radius = $halfWidth * abs($nx) + $halfHeight * abs($ny);
                my $min = (9**9**9);
                my $max = (-9**9**9);
                for (my $point = 0; $point < scalar(@{$vertices}); $point = (((($point + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
                    my $distance = ($vertices->[$point] - $cx) * $nx + ($vertices->[$point + 1] - $cy) * $ny;
                    $min = java::lang::Object::jfmin($min, $distance);
                    $max = java::lang::Object::jfmax($max, $distance);
                }
                if ($min > $radius || $max < -$radius) {
                    $separated = 1;
                    last;
                }
            }
            if (!($separated)) {
                return 1;
            }
        }
        return 0;
}


sub rotateAboutOrigin {
    my ($self, $originX, $originY) = @_;
        $self->{centerAtOrigin} = 1;
        my $radians = (($self->Angle()) * 3.14159265358979 / 180);
        my $cosine = cos($radians);
        my $sine = sin($radians);
        my $x = $self->{width} * 0.5 - $originX;
        my $y = $self->{height} * 0.5 - $originY;
        $self->{boxOriginX} = $self->{width} * 0.5 - ($x * $cosine - $y * $sine);
        $self->{boxOriginY} = $self->{height} * 0.5 - ($x * $sine + $y * $cosine);
}


sub CenterX {
    my ($self) = @_;
        return ($self->{centerAtOrigin} ? $self->X() : (((($self->X() + int($self->{width} / 2) - java::lang::Object::jd2i(($self->{width} * $self->{maskAnchorX}))) & 4294967295) ^ 2147483648) - 2147483648));
}


sub CenterY {
    my ($self) = @_;
        return ($self->{centerAtOrigin} ? $self->Y() : (((($self->Y() + int($self->{height} / 2) - java::lang::Object::jd2i(($self->{height} * $self->{maskAnchorY}))) & 4294967295) ^ 2147483648) - 2147483648));
}


sub X2 {
    my ($self) = @_;
        return (((($self->{xP} + $self->{width}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub Y2 {
    my ($self) = @_;
        return (((($self->{yP} + $self->{height}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub PointX {
    my ($self, $point) = @_;
        my $adjustedAngle = $self->{angleP};
        while ($adjustedAngle > 359) {
            $adjustedAngle = (((($adjustedAngle - (360)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        while ($adjustedAngle < 0) {
            $adjustedAngle = (((($adjustedAngle + (360)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $x = ((((int((((((do { use integer; $self->{noDecimalTrigTable}->cos($adjustedAngle) * ((((($point->getX() - $self->{halfWidth} - (int($self->{halfWidth} / 2))) & 4294967295) ^ 2147483648) - 2147483648)) })) & 4294967295) ^ 2147483648) - 2147483648) / $self->{noDecimalTrigTable}->{SCALE})) & 4294967295) ^ 2147483648) - 2147483648);
        return java::lang::Object::jd2i(($self->{xP} + ($x * $self->{offsetX}) + $self->{offsetBehavior}->PointX($self->{halfWidth})));
}


sub PointY {
    my ($self, $point) = @_;
        my $adjustedAngle = $self->{angleP};
        while ($adjustedAngle > 359) {
            $adjustedAngle = (((($adjustedAngle - (360)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        while ($adjustedAngle < 0) {
            $adjustedAngle = (((($adjustedAngle + (360)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ($point->getX() > $self->{halfWidth}) {
            my $y = ((((int((((((do { use integer; $self->{noDecimalTrigTable}->sin($adjustedAngle) * ((((($point->getY() - (int($self->{halfHeight} / 2))) & 4294967295) ^ 2147483648) - 2147483648)) })) & 4294967295) ^ 2147483648) - 2147483648) / $self->{noDecimalTrigTable}->{SCALE})) & 4294967295) ^ 2147483648) - 2147483648);
            return java::lang::Object::jd2i(($self->{yP} + ($y * $self->{offsetY}) + $self->{offsetBehavior}->PointY($self->{halfHeight})));
        } else {
            my $y = ((((int((((((do { use integer; $self->{noDecimalTrigTable}->sin($adjustedAngle) * ((((-(((((($point->getY() - (int($self->{halfHeight} / 2))) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648) })) & 4294967295) ^ 2147483648) - 2147483648) / $self->{noDecimalTrigTable}->{SCALE})) & 4294967295) ^ 2147483648) - 2147483648);
            return java::lang::Object::jd2i(($self->{yP} + ($y * $self->{offsetY}) + $self->{offsetBehavior}->PointY($self->{halfHeight})));
        }
}


sub setAngle_j1 {
    my ($self, $angle) = @_;
        $self->{angleP} = $angle;
}


sub setAngle_j2 {
    my ($self, $angle, $gameLayer) = @_;
        $self->{updateSinceSetAngle} = 0;
        my $adjustedAngle = $angle;
        while ($adjustedAngle > 359) {
            $adjustedAngle = ((int($adjustedAngle - 360) + 32768) % 65536 - 32768);
        }
        while ($adjustedAngle < 0) {
            $adjustedAngle = ((int($adjustedAngle + 360) + 32768) % 65536 - 32768);
        }
        my $change = ((int(((((($adjustedAngle - $self->{angleP}) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768);
        $self->{angleP} = $adjustedAngle;
        $gameLayer->setRotation($change);
}

sub setAngle {
    my ($invocant, @arguments) = @_;
    return setAngle_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return setAngle_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method setAngle takes " . scalar(@arguments) . " arguments";
}


sub Angle_j1 {
    my ($self, $gameLayer) = @_;
        return $self->{angleP};
}


sub Angle_j0 {
    my ($self) = @_;
        return $self->{angleP};
}

sub Angle {
    my ($invocant, @arguments) = @_;
    return Angle_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return Angle_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method Angle takes " . scalar(@arguments) . " arguments";
}


sub Variable_j1_1 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *Variable_jsig_INT = \&Variable_j1_1; }


sub Variable_j1_2 {
    my ($self, $value) = @_;
        return $value;
}
BEGIN { *Variable_jsig_FLOAT = \&Variable_j1_2; }

sub Variable {
    my ($invocant, @arguments) = @_;
    return Variable_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method Variable takes " . scalar(@arguments) . " arguments";
}

sub Variable_j1 {
    my ($invocant, @arguments) = @_;
    return Variable_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return Variable_j1_2($invocant, @arguments);
}


sub VariableChildCount_j1_1 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *VariableChildCount_jsig_INTArray = \&VariableChildCount_j1_1; }


sub VariableChildCount_j1_2 {
    my ($self, $array) = @_;
        return scalar(@{$array});
}
BEGIN { *VariableChildCount_jsig_StringArray = \&VariableChildCount_j1_2; }

sub VariableChildCount {
    my ($invocant, @arguments) = @_;
    return VariableChildCount_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method VariableChildCount takes " . scalar(@arguments) . " arguments";
}

sub VariableChildCount_j1 {
    my ($invocant, @arguments) = @_;
    return VariableChildCount_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return VariableChildCount_j1_2($invocant, @arguments);
}


sub ObjectName {
    my ($self) = @_;
        return $self->{name};
}


sub reset {
    my ($self) = @_;
}


sub getBehavior {
    my ($self, $index) = @_;
        return $self->{behaviorArray}->[$index];
}


sub toShortString {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $gdObjectStrings = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))->getInstance();
        my $positionStrings = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        return java::lang::Object::jstring($stringBuilder->append($gdObjectStrings->{GDOBJECT})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append($self->{name})->append($commonSeps->{SPACE})->append($positionStrings->{X_LABEL})->appendint($self->{xP})->append($positionStrings->{Y_LABEL})->appendint($self->{yP})->append($commonLabels->{WIDTH_LABEL})->appendint($self->{width})->append($commonLabels->{HEIGHT_LABEL})->appendint($self->{height}));
}


sub toString {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $graphicsStrings = ($java::lang::Object::jloaded{'org::allbinary::graphics::GraphicsStrings'} // java::lang::Object::jload('org::allbinary::graphics::GraphicsStrings'))->getInstance();
        my $positionStrings = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $gdObjectStrings = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObjectStrings'} // java::lang::Object::jload('org::allbinary::game::layout::GDObjectStrings'))->getInstance();
        my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        return java::lang::Object::jstring($stringBuilder->append($gdObjectStrings->{GDOBJECT})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append($self->{name})->appendint(java::lang::Object::jhash($self))->append($commonSeps->{SPACE})->append($positionStrings->{X_LABEL})->appendint($self->{xP})->append($positionStrings->{Y_LABEL})->appendint($self->{yP})->append($commonSeps->{SPACE})->append($positionStrings->{Z_LABEL})->appendint($self->{zOrder})->append($commonSeps->{SPACE})->append($commonLabels->{WIDTH_LABEL})->appendint($self->{width})->append($commonSeps->{SPACE})->append($commonLabels->{HEIGHT_LABEL})->appendint($self->{height})->append($commonSeps->{SPACE})->append($commonLabels->{WIDTH_LABEL})->appendint($self->{halfWidth})->append($commonSeps->{SPACE})->append($commonLabels->{HEIGHT_LABEL})->appendint($self->{halfHeight})->append($commonSeps->{SPACE})->append($graphicsStrings->{ANIMATION})->appendint($self->{animation})->append($commonSeps->{SPACE})->append($graphicsStrings->{ANGLE})->append($commonSeps->{COLON})->appendint($self->{angleP})->append($commonSeps->{SPACE})->append($graphicsStrings->{MOVEMENT_ANGLE})->append($commonSeps->{COLON})->appendint($self->{movement_angle})->append($commonSeps->{SPACE})->append($graphicsStrings->{ROTATION})->append($commonSeps->{COLON})->appendfloat($self->{rotationP})->append($commonSeps->{SPACE})->append($graphicsStrings->{OPACITY})->append($commonSeps->{COLON})->appendfloat($self->{opacity}));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
# lazy: use org::allbinary::game::layer::behavior::GDBehavior ();
# lazy: use org::allbinary::game::layer::behavior::GDBehaviorUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::GraphicsStrings ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::NoDecimalTrigTable ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::game::layout::GDInitialVariables ();
use org::allbinary::game::layout::GDVideoTimeline ();
use java::lang::System ();
# lazy: use org::allbinary::game::layout::GDTurret ();
# lazy: use org::allbinary::game::layout::OffsetBehavior ();
# lazy: use org::allbinary::game::layout::BaseOffsetBehavior ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDObjectStrings ();

1;

