# Generated Code Do Not Modify

# Inverse-square samples in scene space. Render and collision share the same threshold contour. 
package org::allbinary::game::layer::GDMarchingField;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDMarchingField'->new(0, 0, 1, 1) };

sub _init_fields {
    my ($self) = @_;
    $self->{cellWidth} = 0.0 unless exists $self->{cellWidth};
    $self->{cellHeight} = 0.0 unless exists $self->{cellHeight};
    $self->{threshold} = 1.0;
    $self->{outside} = 0 unless exists $self->{outside};
    $self->{interpolated} = 0 unless exists $self->{interpolated};
    $self->{territoryBorder} = 19.0;
    $self->{values} = undef unless exists $self->{values};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{runs} = [(0) x (0)];
    $self->{bounds} = [(0) x (0)];
    $self->{dirty} = 0 unless exists $self->{dirty};
    $self->{hitboxesDirty} = 0 unless exists $self->{hitboxesDirty};
    $self->{pixels} = [(0) x (0)];
    $self->{fill} = 0 unless exists $self->{fill};
    $self->{firstRow} = 0 unless exists $self->{firstRow};
    $self->{lastRow} = 0 unless exists $self->{lastRow};
    $self->{floodQueue} = [(0) x (0)];
}


sub setFill {
    my ($self, $red, $green, $blue, $alpha) = @_;
        $self->{fill} = ((((((((((((((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($red << 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | ((((($green << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | $blue) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{pixels} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
        $self->{dirty} = 1;
}


sub fillOpacity {
    my ($self) = @_;
        return ((($self->{fill}) & 4294967295) >> 24);
}


sub setFillColor {
    my ($self, $color) = @_;
        my $next = ((((((((($self->{fill} & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($color & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{fill} != $next && !java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            $self->{fill} = $next;
            $self->{dirty} = 1;
        }
}


sub setFillOpacity {
    my ($self, $opacity) = @_;
        my $next = ((((((((($self->{fill} & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648)) | (((((List::Util::max(0, List::Util::min(255, $opacity)) << 24) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{fill} != $next && !java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            $self->{fill} = $next;
            $self->{dirty} = 1;
        }
}


sub threshold {
    my ($self) = @_;
        return $self->{threshold};
}


sub cellWidth {
    my ($self) = @_;
        return $self->{cellWidth};
}


sub cellHeight {
    my ($self) = @_;
        return $self->{cellHeight};
}


sub fillOutside {
    my ($self) = @_;
        return $self->{outside};
}


sub setInterpolated {
    my ($self, $value) = @_;
        $self->{interpolated} = $value;
}


sub setThreshold {
    my ($self, $threshold) = @_;
        if (!java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
             && $self->{threshold} != $threshold) {
            $self->{threshold} = $threshold;
            $self->{dirty} = 1;
            $self->{hitboxesDirty} = 1;
        }
}


sub setFillOutside {
    my ($self, $value) = @_;
        if (!java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
             && $self->{outside} != $value) {
            $self->{outside} = $value;
            $self->{dirty} = 1;
        }
}


sub setCellSize {
    my ($self, $width, $height) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
             || $width < 1.0 || $height < 1.0 || ($width != $width) || ($height != $height)) {
            return;
        }
        if ($width != $self->{cellWidth} || $height != $self->{cellHeight}) {
            $self->{cellWidth} = $width;
            $self->{cellHeight} = $height;
            if ($self->{interpolated}) {
                $self->clear();
            }
            $self->{dirty} = 1;
            $self->{hitboxesDirty} = 1;
        }
}


sub valueAt {
    my ($self, $x, $y) = @_;
        my $column = java::lang::Object::jd2i(POSIX::floor(do { my $jl = $x; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        my $row = java::lang::Object::jd2i(POSIX::floor(do { my $jl = $y; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        if ($row < 0 || $column < 0 || $row >= scalar(@{$self->{values}}) || $column >= scalar(@{$self->{values}->[0]})) {
            return 0.0;
        }
        if (!($self->{interpolated})) {
            return $self->{values}->[$row]->[$column];
        }
        if ((((($row + 1) & 4294967295) ^ 2147483648) - 2147483648) >= $self->rows() || (((($column + 1) & 4294967295) ^ 2147483648) - 2147483648) >= $self->columns()) {
            return 0.0;
        }
        my $gridX = do { my $jl = $x; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $gridY = do { my $jl = $y; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $weighted = 0.0;
        my $total = 0.0;
        for (my $v = $row; $v <= (((($row + 1) & 4294967295) ^ 2147483648) - 2147483648); $v++) {
            for (my $u = $column; $u <= (((($column + 1) & 4294967295) ^ 2147483648) - 2147483648); $u++) {
                my $distance = 'Math'->hypot($u - $gridX, $v - $gridY);
                if ($distance == 0.0) {
                    return $self->{values}->[$v]->[$u];
                }
                $weighted += do { my $jl = $self->{values}->[$v]->[$u]; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                $total += do { my $jl = 1.0; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
        }
        return do { my $jl = $weighted; my $jr = $total; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub contains {
    my ($self, $x, $y) = @_;
        if ($self->{interpolated} && $self->{outside}) {
            return $self->valueAt($x, $y) < $self->{threshold};
        }
        return $self->valueAt($x, $y) > $self->{threshold};
}


sub initializeTerritory {
    my ($self, $border) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            return;
        }
        $self->{territoryBorder} = $border;
        $self->clear();
        $self->stroke(0, 0, $self->{width}, 0, $border, 1.5, 0);
        $self->stroke($self->{width}, 0, $self->{width}, $self->{height}, $border, 1.5, 0);
        $self->stroke($self->{width}, $self->{height}, 0, $self->{height}, $border, 1.5, 0);
        $self->stroke(0, $self->{height}, 0, 0, $border, 1.5, 0);
        $self->draw();
        $self->updateHitboxes();
}


sub completion {
    my ($self) = @_;
        my $start = $self->{territoryBorder} * 1.5;
        my $strideX = ($self->{width} - 2.0 * $start) / 9.0;
        my $strideY = ($self->{height} - 2.0 * $start) / 9.0;
        my $count = 0;
        for (my $y = 0; $y < 10; $y++) {
            for (my $x = 0; $x < 10; $x++) {
                if ($self->valueAt($start + $x * $strideX, $start + $y * $strideY) > 1.0) {
                    (++$count > 2147483647 && ($count = -2147483648));
                }
            }
        }
        return $count;
}


sub visit {
    my ($self, $x, $y, $threshold, $fillValue, $erase, $count) = @_;
        if ($x < 0 || $x >= $self->columns() || $y < 0 || $y >= $self->rows()) {
            return $count;
        }
        my $old = $self->{values}->[$y]->[$x];
        if ($old == $fillValue || (($erase ? $old <= $threshold : $old >= $threshold))) {
            return $count;
        }
        $self->{values}->[$y]->[$x] = $fillValue;
        do { my $ja = $self->{floodQueue}; my $ji = $count; $ja->[$ji] = (((((((($y * $self->columns()) & 4294967295) ^ 2147483648) - 2147483648) + $x) & 4294967295) ^ 2147483648) - 2147483648) };
        return (((($count + 1) & 4294967295) ^ 2147483648) - 2147483648);
}


sub flood {
    my ($self, $originX, $originY, $limit, $thickness, $cappingRatio, $erase) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            return;
        }
        my $columns = $self->columns();
        my $rows = $self->rows();
        if (scalar(@{$self->{floodQueue}}) < (((($rows * $columns) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{floodQueue} = [(0) x ((((($rows * $columns) & 4294967295) ^ 2147483648) - 2147483648))];
        }
        my $radius = do { my $jl = $thickness; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $fillValue = ($erase ? 0 : java::lang::Object::jfmax($limit, $radius * $radius * 1024.0 * 1024.0));
        my $count = $self->visit(int(java::lang::Object::jround_long(do { my $jl = $originX; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })), int(java::lang::Object::jround_long(do { my $jl = $originY; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })), $limit, $fillValue, $erase, 0);
        if ($count == 0) {
            return;
        }
        for (my $i = 0; $i < $count; $i++) {
            my $x = do { use integer; $self->{floodQueue}->[$i] % $columns };
            my $y = ((((int($self->{floodQueue}->[$i] / $columns)) & 4294967295) ^ 2147483648) - 2147483648);
            $count = $self->visit((((($x - 1) & 4294967295) ^ 2147483648) - 2147483648), $y, $limit, $fillValue, $erase, $count);
            $count = $self->visit((((($x + 1) & 4294967295) ^ 2147483648) - 2147483648), $y, $limit, $fillValue, $erase, $count);
            $count = $self->visit($x, (((($y - 1) & 4294967295) ^ 2147483648) - 2147483648), $limit, $fillValue, $erase, $count);
            $count = $self->visit($x, (((($y + 1) & 4294967295) ^ 2147483648) - 2147483648), $limit, $fillValue, $erase, $count);
        }
        if ($cappingRatio > 0.0 && $thickness > 0.0) {
            for (my $i = 0; $i < $count; $i++) {
                my $x = do { use integer; $self->{floodQueue}->[$i] % $columns };
                my $y = ((((int($self->{floodQueue}->[$i] / $columns)) & 4294967295) ^ 2147483648) - 2147483648);
                if (($x > 0 && $self->{values}->[$y]->[$x - 1] != $fillValue) || ((((($x + 1) & 4294967295) ^ 2147483648) - 2147483648) < $columns && $self->{values}->[$y]->[$x + 1] != $fillValue) || ($y > 0 && $self->{values}->[$y - 1]->[$x] != $fillValue) || ((((($y + 1) & 4294967295) ^ 2147483648) - 2147483648) < $rows && $self->{values}->[$y + 1]->[$x] != $fillValue)) {
                    $self->stroke($x * $self->{cellWidth}, $y * $self->{cellHeight}, $x * $self->{cellWidth}, $y * $self->{cellHeight}, $thickness, $cappingRatio, $erase);
                    $self->{values}->[$y]->[$x] = $fillValue;
                }
            }
        }
        $self->{dirty} = 1;
        $self->{hitboxesDirty} = 1;
}


sub width {
    my ($self) = @_;
        return $self->{width};
}


sub height {
    my ($self) = @_;
        return $self->{height};
}


sub columns {
    my ($self) = @_;
        return scalar(@{$self->{values}->[0]});
}


sub rows {
    my ($self) = @_;
        return scalar(@{$self->{values}});
}


sub setGridValue {
    my ($self, $column, $row, $value) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
             || $column < 0 || $row < 0 || $column >= $self->columns() || $row >= $self->rows()) {
            return;
        }
        if ($self->{values}->[$row]->[$column] != $value) {
            $self->{values}->[$row]->[$column] = $value;
            $self->{dirty} = 1;
            $self->{hitboxesDirty} = 1;
        }
}


sub transform {
    my ($self, $coefficient, $offset) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            return;
        }
        for my $row (@{java::lang::Object::jforeach($self->{values})}) {
            for (my $x = 0; $x < scalar(@{$row}); $x++) {
                $row->[$x] = ($coefficient == 0.0 ? $offset : $coefficient * $row->[$x] + $offset);
            }
        }
        $self->{dirty} = 1;
        $self->{hitboxesDirty} = 1;
}


sub clamp {
    my ($self, $minimum, $maximum) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            return;
        }
        for my $row (@{java::lang::Object::jforeach($self->{values})}) {
            for (my $x = 0; $x < scalar(@{$row}); $x++) {
                $row->[$x] = java::lang::Object::jfmax($minimum, java::lang::Object::jfmin($maximum, $row->[$x]));
            }
        }
        $self->{dirty} = 1;
        $self->{hitboxesDirty} = 1;
}


sub combine {
    my ($class, $old, $value, $operation) = @_;
        for my $switch_value ($operation) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value eq "Addition";
                $switch_start = 1 if $switch_value eq "Subtraction";
                $switch_start = 2 if $switch_value eq "Multiplication";
                $switch_start = 3 if $switch_value eq "Minimum";
            if ($switch_start <= 0) {
                return $old + $value;
            }
            if ($switch_start <= 1) {
                return $old - $value;
            }
            if ($switch_start <= 2) {
                return $old * $value;
            }
            if ($switch_start <= 3) {
                return java::lang::Object::jfmin($old, $value);
            }
            if ($switch_start <= 4) {
                return java::lang::Object::jfmax($old, $value);
            }
        }
}


sub hill {
    my ($self, $centerX, $centerY, $height, $radius, $opacity, $cappingRatio, $operation) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
             || $radius <= 0.0) {
            return;
        }
        my $peak = java::lang::Object::jfmax(1, $height);
        my $scale = do { my $jl = log($peak) * $self->{cellWidth} * $self->{cellWidth}; my $jr = ($radius * $radius); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $reach = $radius * $cappingRatio;
        my $firstX = List::Util::max(0, java::lang::Object::jd2i(POSIX::floor(do { my $jl = ($centerX - $reach); my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $lastX = List::Util::min((((($self->columns() - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(POSIX::ceil(do { my $jl = ($centerX + $reach); my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $firstY = List::Util::max(0, java::lang::Object::jd2i(POSIX::floor(do { my $jl = ($centerY - $reach); my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $lastY = List::Util::min((((($self->rows() - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(POSIX::ceil(do { my $jl = ($centerY + $reach); my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        for (my $y = $firstY; $y <= $lastY; $y++) {
            my $dy = $y - do { my $jl = $centerY; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            for (my $x = $firstX; $x <= $lastX; $x++) {
                my $dx = $x - do { my $jl = $centerX; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $distanceSquared = java::lang::Object::jfmax(do { my $jl = 1.0; my $jr = (((((1024 * 1024) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, $dx * $dx + $dy * $dy);
                my $strength = $opacity * $peak * exp(-$distanceSquared * $scale);
                $self->setGridValue($x, $y, 'org::allbinary::game::layer::GDMarchingField'->combine($self->{values}->[$y]->[$x], $strength, $operation));
            }
        }
}


sub normal {
    my ($self, $pointX, $pointY, $component) = @_;
        if ($pointX < 0.0 || $pointY < 0.0 || $pointX > $self->{width} || $pointY > $self->{height}) {
            return 0.0;
        }
        if ($self->rows() < 3 || $self->columns() < 3) {
            return ($component == 2 ? 1 : 0);
        }
        my $gridX = java::lang::Object::jfmax(1, java::lang::Object::jfmin((((($self->columns() - 2) & 4294967295) ^ 2147483648) - 2147483648), do { my $jl = $pointX; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        my $gridY = java::lang::Object::jfmax(1, java::lang::Object::jfmin((((($self->rows() - 2) & 4294967295) ^ 2147483648) - 2147483648), do { my $jl = $pointY; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        my $column = java::lang::Object::jd2i($gridX);
        my $row = java::lang::Object::jd2i($gridY);
        my $nx = 0.0;
        my $ny = 0.0;
        my $nz = 0.0;
        for (my $y = $row; $y <= POSIX::ceil($gridY); $y++) {
            for (my $x = $column; $x <= POSIX::ceil($gridX); $x++) {
                my $z = $self->{values}->[$y]->[$x];
                my $left = $self->{values}->[$y]->[$x - 1] - $z;
                my $right = $self->{values}->[$y]->[$x + 1] - $z;
                my $top = $self->{values}->[$y - 1]->[$x] - $z;
                my $bottom = $self->{values}->[$y + 1]->[$x] - $z;
                my $l = do { my $jl = 1.0; my $jr = 'Math'->hypot(1, $left); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $r = do { my $jl = 1.0; my $jr = 'Math'->hypot(1, $right); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $t = do { my $jl = 1.0; my $jr = 'Math'->hypot(1, $top); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $b = do { my $jl = 1.0; my $jr = 'Math'->hypot(1, $bottom); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $distance = 'Math'->hypot($gridX - $x, $gridY - $y);
                my $weight = ($distance == 0.0 ? 1 : do { my $jl = 1.0; my $jr = $distance; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                $nx += ($left * $l - $right * $r) * ($t + $b) * $weight;
                $ny += ($top * $t - $bottom * $b) * ($l + $r) * $weight;
                $nz += ($l + $r) * ($t + $b) * $weight;
            }
        }
        my $length = sqrt($nx * $nx + $ny * $ny + $nz * $nz);
        if ($length == 0.0) {
            return ($component == 2 ? 1 : 0);
        }
        return do { my $jl = (($component == 0 ? $nx : ($component == 1 ? $ny : $nz))); my $jr = $length; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub merge {
    my ($self, $source, $operation) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
             || java::lang::Object::jsame($source, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            return;
        }
        my $rows = List::Util::min(scalar(@{$self->{values}}), scalar(@{$source->{values}}));
        my $columns = List::Util::min(scalar(@{$self->{values}->[0]}), scalar(@{$source->{values}->[0]}));
        for (my $row = 0; $row < $rows; $row++) {
            my $output = $self->{values}->[$row];
            my $input = $source->{values}->[$row];
            for (my $column = 0; $column < $columns; $column++) {
                my $old = $output->[$column];
                my $value = $input->[$column];
                $output->[$column] = 'org::allbinary::game::layer::GDMarchingField'->combine($old, $value, $operation);
                if ($output->[$column] != $old) {
                    $self->{dirty} = 1;
                    $self->{hitboxesDirty} = 1;
                }
            }
        }
}


sub clear {
    my ($self) = @_;
        my $columns = ((((1 + java::lang::Object::jd2i(POSIX::ceil(do { my $jl = $self->{width}; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648);
        my $rows = ((((1 + java::lang::Object::jd2i(POSIX::ceil(do { my $jl = $self->{height}; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648);
        if (scalar(@{$self->{values}}) != $rows || scalar(@{$self->{values}->[0]}) != $columns) {
            $self->{values} = [map { [(0.0) x ($columns)] } 1 .. ($rows)];
        } else {
            for my $row (@{java::lang::Object::jforeach($self->{values})}) {
                'java::util::Arrays'->fill($row, 0.0);
            }
        }
        $self->{dirty} = 1;
        $self->{hitboxesDirty} = 1;
}


sub new {
    my ($class, $width, $height, $cellWidth, $cellHeight) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{cellWidth} = List::Util::max(1, $cellWidth);
        $self->{cellHeight} = List::Util::max(1, $cellHeight);
        $self->{values} = (do { my $jd1 = ((((1 + java::lang::Object::jd2i(POSIX::ceil(do { my $jl = $height; my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648); my $jd2 = ((((1 + java::lang::Object::jd2i(POSIX::ceil(do { my $jl = $width; my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648); [map { [(0.0) x ($jd2)] } 1 .. ($jd1)] });
    return $self;
}


sub stroke_j7 {
    my ($self, $startX, $startY, $endX, $endY, $radius, $cap, $erase) = @_;
        $self->stroke($startX, $startY, $endX, $endY, $radius, $cap, $erase, 0);
}


sub stroke_j8 {
    my ($self, $startX, $startY, $endX, $endY, $radius, $cap, $erase, $additive) = @_;
        if ($radius <= 0.0 || java::lang::Object::jsame($self, $org::allbinary::game::layer::GDMarchingField::EMPTY)
            ) {
            return;
        }
        my $dx = $endX - $startX;
        my $dy = $endY - $startY;
        my $length2 = $dx * $dx + $dy * $dy;
        my $r2 = $radius * $radius;
        my $reach = ($cap <= 0.0 ? (9**9**9) : $cap * $radius);
        my $firstX = List::Util::max(0, java::lang::Object::jd2i(POSIX::ceil(do { my $jl = (java::lang::Object::jfmin($startX, $endX) - $reach); my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $lastX = List::Util::min(((((scalar(@{$self->{values}->[0]}) - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(POSIX::floor(do { my $jl = (java::lang::Object::jfmax($startX, $endX) + $reach); my $jr = $self->{cellWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $firstY = List::Util::max(0, java::lang::Object::jd2i(POSIX::ceil(do { my $jl = (java::lang::Object::jfmin($startY, $endY) - $reach); my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        my $lastY = List::Util::min(((((scalar(@{$self->{values}}) - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(POSIX::floor(do { my $jl = (java::lang::Object::jfmax($startY, $endY) + $reach); my $jr = $self->{cellHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
        for (my $row = $firstY; $row <= $lastY; $row++) {
            my $y = $row * $self->{cellHeight} - $startY;
            for (my $col = $firstX; $col <= $lastX; $col++) {
                my $x = $col * $self->{cellWidth} - $startX;
                my $t = ($length2 == 0.0 ? 0 : java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, do { my $jl = ($x * $dx + $y * $dy); my $jr = $length2; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
                my $a = $x - $t * $dx;
                my $b = $y - $t * $dy;
                my $d2 = $a * $a + $b * $b;
                if ($cap > 0.0 && $d2 > $cap * $cap * $r2) {
                    next;
                }
                my $old = $self->{values}->[$row]->[$col];
                my $strength = do { my $jl = $r2; my $jr = java::lang::Object::jfmax($d2, 0.000001); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $value = ($erase ? java::lang::Object::jfmin($old, do { my $jl = $d2; my $jr = $r2; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) : ($additive ? $old + $strength : java::lang::Object::jfmax($old, $strength)));
                if ($old != $value) {
                    $self->{values}->[$row]->[$col] = $value;
                    $self->{dirty} = 1;
                    $self->{hitboxesDirty} = 1;
                }
            }
        }
}

sub stroke {
    my ($invocant, @arguments) = @_;
    return stroke_j7($invocant, @arguments) if scalar(@arguments) == 7;
    return stroke_j8($invocant, @arguments) if scalar(@arguments) == 8;
    die "No method stroke takes " . scalar(@arguments) . " arguments";
}


sub spans {
    my ($self, $vertical) = @_;
        my $across = ($vertical ? $self->{height} : $self->{width});
        my $along = ($vertical ? $self->{width} : $self->{height});
        my $step = ($vertical ? $self->{cellHeight} : $self->{cellWidth});
        my $stride = ($vertical ? $self->{cellWidth} : $self->{cellHeight});
        my $axis = ($vertical ? 1 : 0);
        my $cells = (((((($vertical ? scalar(@{$self->{values}}) : scalar(@{$self->{values}->[0]}))) - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $strips = (((((($vertical ? scalar(@{$self->{values}->[0]}) : scalar(@{$self->{values}}))) - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $inverse = !($vertical) && $self->{outside};
        my $result = [(0) x (128)];
        my $size = 0;
        for (my $offset = 0; $offset < $along; $offset = (((($offset + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $index = java::lang::Object::jd2i((do { my $jl = $offset; my $jr = $stride; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
            if ($index >= $strips) {
                last;
            }
            my $fraction = java::lang::Object::jfmin(1, do { my $jl = (java::lang::Object::jdrem($offset, $stride) + 0.5); my $jr = $stride; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            my $start = -1;
            my $previous = 0.0;
            my $wasInside = 0;
            for (my $i = 0; $i <= $cells; $i++) {
                my $lo = ($vertical ? $self->{values}->[$i]->[$index] : $self->{values}->[$index]->[$i]);
                my $hi = ($vertical ? $self->{values}->[$i]->[$index + 1] : $self->{values}->[$index + 1]->[$i]);
                my $value = $lo + ($hi - $lo) * $fraction;
                my $inside = $inverse != ($value >= $self->{threshold});
                if ($inside != $wasInside || ($inside && $i == $cells)) {
                    my $edge = 0;
                    if ($inside && $wasInside) {
                        $edge = $across;
                    } elsif ($i == 0) {
                        $edge = 0;
                    } else {
                        $edge = List::Util::min($across, int(java::lang::Object::jround_long(((((($i - 1) & 4294967295) ^ 2147483648) - 2147483648) + do { my $jl = ($self->{threshold} - $previous); my $jr = ($value - $previous); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * $step)));
                    }
                    if ($inside && !($wasInside)) {
                        $start = $edge;
                    }
                    $wasInside = $inside;
                    if (!($inside) || $i == $cells) {
                        if ((((($size + 4) & 4294967295) ^ 2147483648) - 2147483648) > scalar(@{$result})) {
                            $result = 'java::util::Arrays'->copyOf($result, ((((scalar(@{$result}) * 2) & 4294967295) ^ 2147483648) - 2147483648));
                        }
                        my $end = ($inside ? $across : $edge);
                        my $thickness = List::Util::min(2, (((($along - $offset) & 4294967295) ^ 2147483648) - 2147483648));
                        if ($end == $start) {
                            $previous = $value;
                            next;
                        }
                        if ($size >= 4 && $result->[$size - 4 + $axis] == $start && $result->[$size - 2 + $axis] == (((($end - $start) & 4294967295) ^ 2147483648) - 2147483648) && (((($result->[$size - 3 - $axis] + $result->[$size - 1 - $axis]) & 4294967295) ^ 2147483648) - 2147483648) == $offset) {
                            do { my $ja = $result; my $ji = $size - 1 - $axis; $ja->[$ji] = (((($ja->[$ji] + ($thickness)) & 4294967295) ^ 2147483648) - 2147483648) };
                            $previous = $value;
                            next;
                        }
                        $result->[$size++] = ($vertical ? $offset : $start);
                        $result->[$size++] = ($vertical ? $start : $offset);
                        $result->[$size++] = ($vertical ? $thickness : (((($end - $start) & 4294967295) ^ 2147483648) - 2147483648));
                        $result->[$size++] = ($vertical ? (((($end - $start) & 4294967295) ^ 2147483648) - 2147483648) : $thickness);
                    }
                }
                $previous = $value;
            }
        }
        return 'java::util::Arrays'->copyOf($result, $size);
}


sub draw {
    my ($self) = @_;
        if ($self->{dirty}) {
            $self->{runs} = $self->spans(0);
            if (scalar(@{$self->{pixels}}) > 0) {
                'java::util::Arrays'->fill($self->{pixels}, 0);
                $self->{firstRow} = $self->{height};
                $self->{lastRow} = 0;
                for (my $i = 0; $i < scalar(@{$self->{runs}}); $i = (((($i + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                    my $top = $self->{runs}->[$i + 1];
                    my $bottom = (((($top + $self->{runs}->[$i + 3]) & 4294967295) ^ 2147483648) - 2147483648);
                    $self->{firstRow} = List::Util::min($self->{firstRow}, $top);
                    $self->{lastRow} = List::Util::max($self->{lastRow}, $bottom);
                    for (my $y = $top; $y < $bottom; $y++) {
                        my $start = (((((((($self->{width} * $y) & 4294967295) ^ 2147483648) - 2147483648) + $self->{runs}->[$i]) & 4294967295) ^ 2147483648) - 2147483648);
                        'java::util::Arrays'->fill($self->{pixels}, $start, (((($start + $self->{runs}->[$i + 2]) & 4294967295) ^ 2147483648) - 2147483648), $self->{fill});
                    }
                }
            }
            $self->{dirty} = 0;
        }
}


sub updateHitboxes {
    my ($self) = @_;
        if ($self->{hitboxesDirty}) {
            $self->{bounds} = $self->spans(1);
            $self->{hitboxesDirty} = 0;
        }
}


sub hitboxes {
    my ($self) = @_;
        return $self->{bounds};
}


sub paintFill {
    my ($self, $graphics) = @_;
        if ($self->{lastRow} > $self->{firstRow}) {
            $graphics->drawRGB($self->{pixels}, (((($self->{firstRow} * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648), $self->{width}, 0, $self->{firstRow}, $self->{width}, (((($self->{lastRow} - $self->{firstRow}) & 4294967295) ^ 2147483648) - 2147483648), 1);
        }
}


sub paint {
    my ($self, $graphics, $image, $x, $y) = @_;
        my $spans = $self->{runs};
        for (my $i = 0; $i < scalar(@{$spans}); $i = (((($i + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $image->region($graphics, $x, $y, $spans->[$i], $spans->[$i + 1], $spans->[$i + 2], $spans->[$i + 3]);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Graphics ();

1;

