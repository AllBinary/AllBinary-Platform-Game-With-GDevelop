# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::layer::GDPrimitiveDrawing;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::animation::Animation';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{animationListArray} = [($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new()];
    $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(scalar(@{$self->{animationListArray}}));
    $self->{colorAnimationInUseList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{colorAnimationCacheList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{aRetangleFilledAnimationInUseList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{aRetangleFilledAnimationCacheList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{animationList} = $self->{animationListArray}->[scalar(@{$self->{animationListArray}}) - 1];
    $self->{composite} = [(0) x (0)];
    $self->{fill} = 0xffffff;
    $self->{outline} = 0 unless exists $self->{outline};
    $self->{clearBetweenFrames} = 1;
    $self->{strokes} = 'java::util::ArrayList'->new();
    $self->{strokeIndex} = 0 unless exists $self->{strokeIndex};
    $self->{nextStroke} = 0 unless exists $self->{nextStroke};
    $self->{absolute} = 0 unless exists $self->{absolute};
    $self->{filled} = 1;
    $self->{fillOpacity} = 255;
    $self->{outlineSize} = 1;
    $self->{outlineOpacity} = 255;
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'fill', 'outline', 'clearBetweenFrames', 'strokeIndex', 'nextStroke', 'absolute', 'filled', 'fillOpacity', 'outlineSize', 'outlineOpacity'} = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub over {
    my ($class, $foreground, $background) = @_;
        my $front = ((($foreground) & 4294967295) >> 24);
        my $back = int((((((((($background) & 4294967295) >> 24)) * (((((255 - $front) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) / 255);
        if ($back == 0) {
            return $foreground;
        }
        my $alpha = (((($front + $back) & 4294967295) ^ 2147483648) - 2147483648);
        my $result = (((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $shift = 0; $shift <= 16; $shift = (((($shift + (8)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $channel = ((((int(((((((((((do { use integer; $foreground >> (($shift) & 31) } & 255) * $front) & 4294967295) ^ 2147483648) - 2147483648) + (((((do { use integer; $background >> (($shift) & 31) } & 255) * $back) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) / $alpha)) & 4294967295) ^ 2147483648) - 2147483648);
            $result = (((($result | ((((($channel << (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return $result;
}


sub paintStrokes {
    my ($self, $graphics, $list, $start, $x, $y) = @_;
    return $self->SUPER::paintStrokes(@_[1..$#_]) if (@_ != 6 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::paintStrokes');
        my $end = $start;
        my $left = 2147483647;
        my $top = 2147483647;
        my $right = (-2147483648);
        my $bottom = (-2147483648);
        while ($end < $list->size() && (Scalar::Util::blessed($list->get($end)) && $list->get($end)->isa('org::allbinary::game::layer::Stroke'))) {
            my $stroke = $list->get($end);
            if ($stroke->{rectangle} || $stroke->{outlineAlpha} < 255 || ($stroke->{opacity} == 255 && $self->{clearBetweenFrames}) || $stroke->{thickness} > 0 || $stroke->{fill} < 0) {
                last;
            }
            my $radius = ($stroke->{circle} ? $stroke->{size} : int(((((($stroke->{size} + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            my $bx = ($stroke->{circle} ? $stroke->{x1} : $stroke->{x2});
            my $by = ($stroke->{circle} ? $stroke->{y1} : $stroke->{y2});
            $left = List::Util::min($left, (((($x + List::Util::min($stroke->{x1}, $bx) - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            $right = List::Util::max($right, (((($x + List::Util::max($stroke->{x1}, $bx) + $radius + 1) & 4294967295) ^ 2147483648) - 2147483648));
            $top = List::Util::min($top, (((($y + List::Util::min($stroke->{y1}, $by) - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            $bottom = List::Util::max($bottom, (((($y + List::Util::max($stroke->{y1}, $by) + $radius + 1) & 4294967295) ^ 2147483648) - 2147483648));
            (++$end > 2147483647 && ($end = -2147483648));
        }
        if ($end <= (((($start + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $start;
        }
        $left = List::Util::max($left, $graphics->getClipX());
        $top = List::Util::max($top, $graphics->getClipY());
        $right = List::Util::min($right, (((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648));
        $bottom = List::Util::min($bottom, (((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        my $width = (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648);
        my $height = (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648);
        if ($width <= 0 || $height <= 0) {
            return $end;
        }
        if (scalar(@{$self->{composite}}) < (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{composite} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        }
        'java::util::Arrays'->fill($self->{composite}, 0, (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648), 0);
        for (my $i = $start; $i < $end; $i++) {
            my $stroke = $list->get($i);
            $stroke->raster($self->{composite}, $left, $top, $width, $height, $x, $y);
        }
        $graphics->drawRGB($self->{composite}, 0, $width, $left, $top, $width, $height, 1);
        return $end;
}


sub drawBand {
    my ($self, $x, $upper, $lower) = @_;
    return $self->SUPER::drawBand(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::drawBand');
        if (scalar(@{$x}) < 2 || scalar(@{$x}) != scalar(@{$upper}) || scalar(@{$x}) != scalar(@{$lower})) {
            return;
        }
        $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->add('org::allbinary::game::layer::Band'->new($x, $upper, $lower, $self));
}


sub clearShapes {
    my ($self) = @_;
    return $self->SUPER::clearShapes(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clearShapes');
        $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->clear();
        $self->{strokeIndex} = $self->{nextStroke};
}


sub rectangle {
    my ($self, $x, $y, $x2, $y2) = @_;
    return $self->SUPER::rectangle(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::rectangle');
        $self->draw(0, $x, $y, $x2, $y2, 1);
        $self->{strokes}->get((((($self->{strokeIndex} - 2) & 4294967295) ^ 2147483648) - 2147483648))->{rectangle} = 1;
}


sub color {
    my ($self, $changeFill, $value) = @_;
    return $self->SUPER::color(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::color');
        if ($changeFill) {
            $self->{fill} = $value;
        } else {
            $self->{outline} = $value;
        }
}


sub draw {
    my ($self, $circle, $x, $y, $endX, $endY, $size) = @_;
    return $self->SUPER::draw(@_[1..$#_]) if (@_ != 7) && __PACKAGE__->can('SUPER::draw');
        while ($self->{strokes}->size() <= $self->{strokeIndex}) {
            $self->{strokes}->add('org::allbinary::game::layer::Stroke'->new());
        }
        my $stroke = $self->{strokes}->get($self->{strokeIndex});
        $self->{strokeIndex} = (((($self->{strokeIndex} + (2)) & 4294967295) ^ 2147483648) - 2147483648);
        $stroke->{circle} = $circle;
        $stroke->{rectangle} = 0;
        $stroke->{outlineAlpha} = $self->{outlineOpacity};
        $stroke->{x1} = $x;
        $stroke->{y1} = $y;
        $stroke->{x2} = $endX;
        $stroke->{y2} = $endY;
        $stroke->{size} = List::Util::max(1, $size);
        $stroke->{fill} = ($self->{filled} ? $self->{fill} : -1);
        $stroke->{opacity} = $self->{fillOpacity};
        $stroke->{outline} = $self->{outline};
        $stroke->{thickness} = $self->{outlineSize};
        $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->add($stroke);
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        if (!($self->{clearBetweenFrames})) {
            $self->{animationList} = $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()];
            return;
        }
        $self->{nextStroke} = (((($self->{nextStroke} ^ (1)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{strokeIndex} = $self->{nextStroke};
        $self->{animationList} = $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()];
        $self->{circularIndexUtil}->next();
        $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->clear();
        $self->{colorAnimationCacheList}->addAllList($self->{colorAnimationInUseList});
        $self->{colorAnimationInUseList}->clear();
        $self->{aRetangleFilledAnimationCacheList}->addAllList($self->{aRetangleFilledAnimationInUseList});
        $self->{aRetangleFilledAnimationInUseList}->clear();
}


sub addFillColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::addFillColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::addFillColor');
        if ($self->{colorAnimationCacheList}->size() == 0) {
            my $colorAnimation = 'org::allbinary::animation::Animation'->new();
            $colorAnimation->setBasicColorP($basicColor);
            $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->add($colorAnimation);
            $self->{colorAnimationInUseList}->add($colorAnimation);
        } else {
            my $colorAnimation = $self->{colorAnimationCacheList}->removeAt((((($self->{colorAnimationCacheList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $colorAnimation->setBasicColorP($basicColor);
            $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->add($colorAnimation);
            $self->{colorAnimationInUseList}->add($colorAnimation);
        }
}


sub addFillRectangle {
    my ($self, $x, $y, $x2, $y2) = @_;
    return $self->SUPER::addFillRectangle(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::addFillRectangle');
        if ($self->{aRetangleFilledAnimationCacheList}->size() == 0) {
            my $rectangleFilledAnimation = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::ARectangleFilledAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::ARectangleFilledAnimation'))->new();
            $rectangleFilledAnimation->{x} = $x;
            $rectangleFilledAnimation->{y} = $y;
            $rectangleFilledAnimation->setWidth((((($x2 - $x) & 4294967295) ^ 2147483648) - 2147483648));
            $rectangleFilledAnimation->setHeight((((($y2 - $y) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->add($rectangleFilledAnimation);
            $self->{aRetangleFilledAnimationInUseList}->add($rectangleFilledAnimation);
        } else {
            my $rectangleFilledAnimation = $self->{aRetangleFilledAnimationCacheList}->removeAt((((($self->{aRetangleFilledAnimationCacheList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $rectangleFilledAnimation->{x} = $x;
            $rectangleFilledAnimation->{y} = $y;
            $rectangleFilledAnimation->setWidth((((($x2 - $x) & 4294967295) ^ 2147483648) - 2147483648));
            $rectangleFilledAnimation->setHeight((((($y2 - $y) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{animationListArray}->[$self->{circularIndexUtil}->getIndex()]->add($rectangleFilledAnimation);
            $self->{aRetangleFilledAnimationInUseList}->add($rectangleFilledAnimation);
        }
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        my $animationList = $self->{animationList};
        my $size = $animationList->size();
        for (my $index = 0; $index < $size; $index++) {
            if ((Scalar::Util::blessed($animationList->get($index)) && $animationList->get($index)->isa('org::allbinary::game::layer::Stroke'))) {
                my $end = $self->paintStrokes($graphics, $animationList, $index, $x, $y);
                if ($end > $index) {
                    $index = (((($end - 1) & 4294967295) ^ 2147483648) - 2147483648);
                    next;
                }
            }
            ($animationList->get($index))->paintXY($graphics, $x, $y);
        }
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        my $animationList = $self->{animationList};
        my $size = $animationList->size();
        my $animation = undef;
        for (my $index = 0; $index < $size; $index++) {
            $animation = $animationList->get($index);
            $animation->paintThreedXYZ($graphics, $x, $y, $z);
        }
}
{
    package org::allbinary::game::layer::Stroke;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::animation::Animation';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{x1} = 0 unless exists $self->{x1};
        $self->{y1} = 0 unless exists $self->{y1};
        $self->{x2} = 0 unless exists $self->{x2};
        $self->{y2} = 0 unless exists $self->{y2};
        $self->{size} = 0 unless exists $self->{size};
        $self->{fill} = 0 unless exists $self->{fill};
        $self->{outline} = 0 unless exists $self->{outline};
        $self->{thickness} = 0 unless exists $self->{thickness};
        $self->{opacity} = 0 unless exists $self->{opacity};
        $self->{circle} = 0 unless exists $self->{circle};
        $self->{rectangle} = 0 unless exists $self->{rectangle};
        $self->{outlineAlpha} = 0 unless exists $self->{outlineAlpha};
        $self->{pixels} = [(0) x (0)];
    }

    sub new {
        my ($class) = @_;
        @{$java::lang::Object::jpre{$class}}{'x1', 'y1', 'x2', 'y2', 'size', 'fill', 'outline', 'thickness', 'opacity', 'circle', 'rectangle', 'outlineAlpha'} = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new();
        _init_fields($self);
        return $self;
    }
    

    sub paintWithOutline {
        my ($self, $graphics, $ax, $ay, $bx, $by) = @_;
        return $self->SUPER::paintWithOutline(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::paintWithOutline');
            my $sizeRadius = ($self->{rectangle} ? 0 : (($self->{circle} ? $self->{size} : $self->{size} * 0.5)));
            my $extent = ((((java::lang::Object::jd2i(POSIX::ceil($sizeRadius)) + $self->{thickness}) & 4294967295) ^ 2147483648) - 2147483648);
            my $minX = List::Util::min($ax, $bx);
            my $minY = List::Util::min($ay, $by);
            my $maxX = List::Util::max($ax, $bx);
            my $maxY = List::Util::max($ay, $by);
            my $left = List::Util::max($graphics->getClipX(), (((($minX - $extent) & 4294967295) ^ 2147483648) - 2147483648));
            my $top = List::Util::max($graphics->getClipY(), (((($minY - $extent) & 4294967295) ^ 2147483648) - 2147483648));
            my $right = List::Util::min((((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($maxX + $extent + 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $bottom = List::Util::min((((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648), (((($maxY + $extent + 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $width = (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648);
            my $height = (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648);
            if ($width <= 0 || $height <= 0) {
                return;
            }
            if (scalar(@{$self->{pixels}}) < (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->{pixels} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
            }
            my $inside = ($self->{fill} < 0 ? 0 : ((((((((($self->{opacity} << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($self->{fill} & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
            my $outside = ($self->{outline} < 0 ? 0 : ((((((((($self->{outlineAlpha} << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($self->{outline} & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
            my $dx = (((($bx - $ax) & 4294967295) ^ 2147483648) - 2147483648);
            my $dy = (((($by - $ay) & 4294967295) ^ 2147483648) - 2147483648);
            my $length = $dx * $dx + $dy * $dy;
            my $edge = $sizeRadius + $self->{thickness};
            my $index = 0;
            for (my $row = $top; $row < $bottom; $row++) {
                for (my $col = $left; $col < $right; $col++) {
                    if ($self->{rectangle}) {
                        my $distance = List::Util::max(List::Util::max((((($minX - $col) & 4294967295) ^ 2147483648) - 2147483648), (((($col - $maxX + 1) & 4294967295) ^ 2147483648) - 2147483648)), List::Util::max((((($minY - $row) & 4294967295) ^ 2147483648) - 2147483648), (((($row - $maxY + 1) & 4294967295) ^ 2147483648) - 2147483648)));
                        $self->{pixels}->[$index++] = ($distance <= 0 ? $inside : ($distance <= $self->{thickness} ? $outside : 0));
                    } else {
                        my $s = ($length == 0.0 ? 0 : java::lang::Object::jfmin(1, java::lang::Object::jfmax(0, do { my $jl = (((((($col - $ax) & 4294967295) ^ 2147483648) - 2147483648)) * $dx + ((((($row - $ay) & 4294967295) ^ 2147483648) - 2147483648)) * $dy); my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
                        my $x = (((($col - $ax) & 4294967295) ^ 2147483648) - 2147483648) - $s * $dx;
                        my $y = (((($row - $ay) & 4294967295) ^ 2147483648) - 2147483648) - $s * $dy;
                        my $square = $x * $x + $y * $y;
                        $self->{pixels}->[$index++] = ($square <= $sizeRadius * $sizeRadius ? $inside : ($square <= $edge * $edge ? $outside : 0));
                    }
                }
            }
            $graphics->drawRGB($self->{pixels}, 0, $width, $left, $top, $width, $height, 1);
    }
    

    sub paintFill {
        my ($self, $graphics, $ax, $ay, $bx, $by) = @_;
        return $self->SUPER::paintFill(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::paintFill');
            if ($self->{opacity} == 0 || $self->{fill} < 0) {
                return;
            }
            my $radius = ($self->{circle} ? $self->{size} : int(((((($self->{size} + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            my $left = List::Util::max($graphics->getClipX(), ((((List::Util::min($ax, $bx) - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            my $top = List::Util::max($graphics->getClipY(), ((((List::Util::min($ay, $by) - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            my $right = List::Util::min((((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648), ((((List::Util::max($ax, $bx) + $radius + 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $bottom = List::Util::min((((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648), ((((List::Util::max($ay, $by) + $radius + 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $width = (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648);
            my $height = (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648);
            if ($width <= 0 || $height <= 0) {
                return;
            }
            if (scalar(@{$self->{pixels}}) < (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->{pixels} = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
            }
            'java::util::Arrays'->fill($self->{pixels}, 0, (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648), 0);
            $self->raster($self->{pixels}, $left, $top, $width, $height, (((($ax - $self->{x1}) & 4294967295) ^ 2147483648) - 2147483648), (((($ay - $self->{y1}) & 4294967295) ^ 2147483648) - 2147483648));
            $graphics->drawRGB($self->{pixels}, 0, $width, $left, $top, $width, $height, 1);
    }
    

    sub raster {
        my ($self, $buffer, $minX, $minY, $width, $height, $originX, $originY) = @_;
        return $self->SUPER::raster(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::raster');
            if ($self->{opacity} == 0 || $self->{fill} < 0) {
                return;
            }
            my $ax = (((($originX + $self->{x1}) & 4294967295) ^ 2147483648) - 2147483648);
            my $ay = (((($originY + $self->{y1}) & 4294967295) ^ 2147483648) - 2147483648);
            my $bx = ($self->{circle} ? $ax : (((($originX + $self->{x2}) & 4294967295) ^ 2147483648) - 2147483648));
            my $by = ($self->{circle} ? $ay : (((($originY + $self->{y2}) & 4294967295) ^ 2147483648) - 2147483648));
            my $radius = ($self->{circle} ? $self->{size} : int(((((($self->{size} + 1) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            my $left = List::Util::max($minX, ((((List::Util::min($ax, $bx) - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            my $top = List::Util::max($minY, ((((List::Util::min($ay, $by) - $radius) & 4294967295) ^ 2147483648) - 2147483648));
            my $right = List::Util::min((((($minX + $width) & 4294967295) ^ 2147483648) - 2147483648), ((((List::Util::max($ax, $bx) + $radius + 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $bottom = List::Util::min((((($minY + $height) & 4294967295) ^ 2147483648) - 2147483648), ((((List::Util::max($ay, $by) + $radius + 1) & 4294967295) ^ 2147483648) - 2147483648));
            my $color = ((((((((($self->{opacity} << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($self->{fill} & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            my $dx = (((($bx - $ax) & 4294967295) ^ 2147483648) - 2147483648);
            my $dy = (((($by - $ay) & 4294967295) ^ 2147483648) - 2147483648);
            my $length = $dx * $dx + $dy * $dy;
            my $extent = ($self->{circle} ? $self->{size} : $self->{size} * 0.5);
            for (my $row = $top; $row < $bottom; $row++) {
                my $index = ((((((((((((($row - $minY) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648) + $left - $minX) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $col = $left; $col < $right; $col++) {
                    my $t = ($length == 0.0 ? 0 : java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, do { my $jl = (((((($col - $ax) & 4294967295) ^ 2147483648) - 2147483648)) * $dx + ((((($row - $ay) & 4294967295) ^ 2147483648) - 2147483648)) * $dy); my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
                    my $x = (((($col - $ax) & 4294967295) ^ 2147483648) - 2147483648) - $t * $dx;
                    my $y = (((($row - $ay) & 4294967295) ^ 2147483648) - 2147483648) - $t * $dy;
                    if ($x * $x + $y * $y <= $extent * $extent) {
                        $buffer->[$index] = 'org::allbinary::game::layer::GDPrimitiveDrawing'->over($color, $buffer->[$index]);
                    }
                    (++$index > 2147483647 && ($index = -2147483648));
                }
            }
    }
    

    sub paintXY {
        my ($self, $graphics, $x, $y) = @_;
        return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
            my $ax = (((($x + $self->{x1}) & 4294967295) ^ 2147483648) - 2147483648);
            my $ay = (((($y + $self->{y1}) & 4294967295) ^ 2147483648) - 2147483648);
            if ($self->{rectangle} || $self->{outlineAlpha} < 255) {
                $self->paintWithOutline($graphics, $ax, $ay, ($self->{circle} ? $ax : (((($x + $self->{x2}) & 4294967295) ^ 2147483648) - 2147483648)), ($self->{circle} ? $ay : (((($y + $self->{y2}) & 4294967295) ^ 2147483648) - 2147483648)));
                return;
            }
            if ($self->{opacity} < 255) {
                $self->paintFill($graphics, $ax, $ay, ($self->{circle} ? $ax : (((($x + $self->{x2}) & 4294967295) ^ 2147483648) - 2147483648)), ($self->{circle} ? $ay : (((($y + $self->{y2}) & 4294967295) ^ 2147483648) - 2147483648)));
            }
            if ($self->{circle}) {
                if ($self->{fill} >= 0 && $self->{opacity} == 255) {
                    $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{fill}) & 4294967295) ^ 2147483648) - 2147483648));
                    $graphics->fillArc((((($ax - $self->{size}) & 4294967295) ^ 2147483648) - 2147483648), (((($ay - $self->{size}) & 4294967295) ^ 2147483648) - 2147483648), ((((2 * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648), ((((2 * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648), 0, 360);
                }
                if ($self->{outline} >= 0) {
                    $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{outline}) & 4294967295) ^ 2147483648) - 2147483648));
                    for (my $i = 0; $i < $self->{thickness}; $i++) {
                        my $radius = (((($self->{size} + $i) & 4294967295) ^ 2147483648) - 2147483648);
                        $graphics->drawArc((((($ax - $radius) & 4294967295) ^ 2147483648) - 2147483648), (((($ay - $radius) & 4294967295) ^ 2147483648) - 2147483648), ((((2 * $radius) & 4294967295) ^ 2147483648) - 2147483648), ((((2 * $radius) & 4294967295) ^ 2147483648) - 2147483648), 0, 360);
                    }
                }
                return;
            }
            my $bx = (((($x + $self->{x2}) & 4294967295) ^ 2147483648) - 2147483648);
            my $by = (((($y + $self->{y2}) & 4294967295) ^ 2147483648) - 2147483648);
            my $horizontal = ((((abs((((($bx - $ax) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) >= ((((abs((((($by - $ay) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            my $first = ((((-((int($self->{size} / 2)))) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $index = ((((-($self->{thickness})) & 4294967295) ^ 2147483648) - 2147483648); $index < (((($self->{size} + $self->{thickness}) & 4294967295) ^ 2147483648) - 2147483648); $index++) {
                if ($index >= 0 && $index < $self->{size} && $self->{opacity} < 255) {
                    next;
                }
                my $color = ($index < 0 || $index >= $self->{size} ? $self->{outline} : $self->{fill});
                if ($color < 0) {
                    next;
                }
                $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $color) & 4294967295) ^ 2147483648) - 2147483648));
                my $dx = ($horizontal ? 0 : (((($first + $index) & 4294967295) ^ 2147483648) - 2147483648));
                my $dy = ($horizontal ? (((($first + $index) & 4294967295) ^ 2147483648) - 2147483648) : 0);
                $graphics->drawLine((((($ax + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($ay + $dy) & 4294967295) ^ 2147483648) - 2147483648), (((($bx + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($by + $dy) & 4294967295) ^ 2147483648) - 2147483648));
            }
    }
    }

{
    # A filled strip between two sampled curves sharing ascending horizontal coordinates. 
    package org::allbinary::game::layer::Band;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::animation::Animation';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{x} = undef unless exists $self->{x};
        $self->{upper} = undef unless exists $self->{upper};
        $self->{lower} = undef unless exists $self->{lower};
        $self->{fill} = 0 unless exists $self->{fill};
        $self->{outline} = 0 unless exists $self->{outline};
        $self->{thickness} = 0 unless exists $self->{thickness};
    }
    

    sub new {
        my ($class, $x, $upper, $lower, $painter) = @_;
        @{$java::lang::Object::jpre{$class}}{'fill', 'outline', 'thickness'} = (0, 0, 0); my $self = $class->SUPER::new();
        _init_fields($self);
            $self->{x} = $x;
            $self->{upper} = $upper;
            $self->{lower} = $lower;
            $self->{fill} = ($painter->{filled} && $painter->{fillOpacity} > 0 ? $painter->{fill} : -1);
            $self->{outline} = ($painter->{outlineOpacity} > 0 ? $painter->{outline} : -1);
            $self->{thickness} = $painter->{outlineSize};
        return $self;
    }
    

    sub paintXY {
        my ($self, $graphics, $left, $top) = @_;
        return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
            if ($self->{fill} >= 0) {
                $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{fill}) & 4294967295) ^ 2147483648) - 2147483648));
                my $min = (((($graphics->getClipX() - $left) & 4294967295) ^ 2147483648) - 2147483648);
                my $max = (((($min + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $i = 1; $i < scalar(@{$self->{x}}); $i++) {
                    my $start = $self->{x}->[$i - 1];
                    my $width = (((($self->{x}->[$i] - $start) & 4294967295) ^ 2147483648) - 2147483648);
                    my $end = List::Util::min($max, $self->{x}->[$i]);
                    for (my $column = List::Util::max($min, $start); $column < $end; $column++) {
                        my $fraction = do { my $jl = ((((($column - $start) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                        my $a = (((($self->{upper}->[$i - 1] + int(java::lang::Object::jround_long($fraction * ((((($self->{upper}->[$i] - $self->{upper}->[$i - 1]) & 4294967295) ^ 2147483648) - 2147483648))))) & 4294967295) ^ 2147483648) - 2147483648);
                        my $b = (((($self->{lower}->[$i - 1] + int(java::lang::Object::jround_long($fraction * ((((($self->{lower}->[$i] - $self->{lower}->[$i - 1]) & 4294967295) ^ 2147483648) - 2147483648))))) & 4294967295) ^ 2147483648) - 2147483648);
                        $graphics->drawLine((((($left + $column) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $a) & 4294967295) ^ 2147483648) - 2147483648), (((($left + $column) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $b) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                }
            }
            if ($self->{outline} < 0) {
                return;
            }
            $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{outline}) & 4294967295) ^ 2147483648) - 2147483648));
            for (my $offset = 0; $offset < $self->{thickness}; $offset++) {
                for (my $i = 1; $i < scalar(@{$self->{x}}); $i++) {
                    $graphics->drawLine((((($left + $self->{x}->[$i - 1]) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{upper}->[$i - 1] - $offset) & 4294967295) ^ 2147483648) - 2147483648), (((($left + $self->{x}->[$i]) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{upper}->[$i] - $offset) & 4294967295) ^ 2147483648) - 2147483648));
                    $graphics->drawLine((((($left + $self->{x}->[$i - 1]) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{lower}->[$i - 1] + $offset) & 4294967295) ^ 2147483648) - 2147483648), (((($left + $self->{x}->[$i]) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{lower}->[$i] + $offset) & 4294967295) ^ 2147483648) - 2147483648));
                }
                my $last = ((((scalar(@{$self->{x}}) - 1) & 4294967295) ^ 2147483648) - 2147483648);
                $graphics->drawLine((((($left + $self->{x}->[$last] + $offset) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{upper}->[$last]) & 4294967295) ^ 2147483648) - 2147483648), (((($left + $self->{x}->[$last] + $offset) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{lower}->[$last]) & 4294967295) ^ 2147483648) - 2147483648));
            }
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::vector::ARectangleFilledAnimation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

