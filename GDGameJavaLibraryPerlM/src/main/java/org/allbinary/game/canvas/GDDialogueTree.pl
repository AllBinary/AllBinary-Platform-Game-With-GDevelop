# Generated Code Do Not Modify

# Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
package org::allbinary::game::canvas::GDDialogueTree;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';

tie our $RESOURCES, 'java::lang::LazyStatic', sub { 'java::util::HashMap'->new() };
our $HEX = "0123456789abcdef";

sub _init_fields {
    my ($self) = @_;
    $self->{branches} = 'java::util::HashMap'->new();
    $self->{visited} = 'java::util::HashSet'->new();
    $self->{flags} = 'java::util::HashMap'->new();
    $self->{lines} = 'java::util::ArrayList'->new();
    $self->{choices} = 'java::util::ArrayList'->new();
    $self->{destinations} = 'java::util::ArrayList'->new();
    $self->{enabled} = 'java::util::ArrayList'->new();
    $self->{offsets} = 'java::util::ArrayList'->new();
    $self->{directives} = 'java::util::ArrayList'->new();
    $self->{commands} = 'java::util::HashMap'->new();
    $self->{nextDirective} = 0 unless exists $self->{nextDirective};
    $self->{kind} = "";
    $self->{line} = "";
    $self->{command} = "";
    $self->{parameters} = "";
    $self->{cursor} = 0 unless exists $self->{cursor};
    $self->{visible} = 0 unless exists $self->{visible};
    $self->{selected} = 0 unless exists $self->{selected};
    $self->{changed} = -1;
    $self->{called} = -1;
    $self->{waitUntil} = 0 unless exists $self->{waitUntil};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


# throws IOException
sub register {
    my ($class, $name, $chunks) = @_;
        my $count = 0;
        for my $chunk (@{java::lang::Object::jforeach($chunks)}) {
            if ((length($chunk) & 1) != 0) {
                die java::lang::Throwable::jnew('java::io::IOException', "Incomplete dialogue data");
            }
            $count = (((($count + (int(length($chunk) / 2))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $bytes = [(0) x ($count)];
        my $index = 0;
        for my $chunk (@{java::lang::Object::jforeach($chunks)}) {
            for (my $i = 0; $i < length($chunk); $i = (((($i + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $high = index($org::allbinary::game::canvas::GDDialogueTree::HEX, (($i) >= 0 && ($i) < length($chunk) ? substr($chunk, $i, 1) : java::lang::Object::jsioobe($i, $chunk)));
                my $low = index($org::allbinary::game::canvas::GDDialogueTree::HEX, (($i + 1) >= 0 && ($i + 1) < length($chunk) ? substr($chunk, $i + 1, 1) : java::lang::Object::jsioobe($i + 1, $chunk)));
                if ($high < 0 || $low < 0) {
                    die java::lang::Throwable::jnew('java::io::IOException', "Invalid dialogue data");
                }
                $bytes->[$index++] = ((int((((((((((($high << 4) & 4294967295) ^ 2147483648) - 2147483648)) | $low) & 4294967295) ^ 2147483648) - 2147483648))) + 128) % 256 - 128);
            }
        }
        $org::allbinary::game::canvas::GDDialogueTree::RESOURCES->put($name, pack("C*", @{$bytes}));
}


# throws Exception
sub load {
    my ($self, $file) = @_;
        if ((length($file) == 0) || (index($file, "..") >= 0) || (index($file, ":") >= 0) || (index($file, "/") >= 0) || (index($file, "\\") >= 0)) {
            die java::lang::Throwable::jnew('java::io::IOException', "Expected a local dialogue resource");
        }
        if (!($org::allbinary::game::canvas::GDDialogueTree::RESOURCES->containsKey($file))) {
            die java::lang::Throwable::jnew('java::io::IOException', "Missing dialogue file " . ($file // 'null'));
        }
        $self->read($org::allbinary::game::canvas::GDDialogueTree::RESOURCES->get($file));
}


# throws Exception
sub read {
    my ($self, $data) = @_;
        my $tree = ($java::lang::Object::jloaded{'org::json::me::JSONArray'} // java::lang::Object::jload('org::json::me::JSONArray'))->new($data);
        $self->{branches}->clear();
        $self->{kind} = "";
        for (my $i = 0; $i < java::lang::Object::jstring_call($tree, 'length'); $i++) {
            my $node = $tree->getJSONObject($i);
            $self->{branches}->put(($node->getString("title") =~ s/^\s+|\s+$//gr), $node->getString("body"));
        }
}


sub condition {
    my ($self, $text) = @_;
        my $and = index($text, " and ");
        if ($and >= 0) {
            return $self->condition((($and) <= length($text) && ($and) >= 0 ? substr($text, 0, ($and)) : java::lang::Object::jsubstring($text, 0, ($and)))) && $self->condition((($and + 5) >= 0 && ($and + 5) <= length($text) ? substr($text, ($and + 5)) : java::lang::Object::jsubstring($text, ($and + 5))));
        }
        my $eq = index($text, "==");
        my $key = java::lang::Object::jstring_call((($eq < 0 ? $text : (($eq) <= length($text) && ($eq) >= 0 ? substr($text, 0, ($eq)) : java::lang::Object::jsubstring($text, 0, ($eq)))))->replace("\$", ""), 'trim');
        my $expected = $eq < 0 || (lc("true") eq lc(((($eq + 2) >= 0 && ($eq + 2) <= length($text) ? substr($text, ($eq + 2)) : java::lang::Object::jsubstring($text, ($eq + 2))) =~ s/^\s+|\s+$//gr)));
        return $self->{flags}->getOrDefault($key, 0) == $expected;
}


sub active {
    my ($self) = @_;
        return $self->{enabled}->isEmpty() || $self->{enabled}->get((((($self->{enabled}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
}


sub start {
    my ($self, $title, $frame) = @_;
        $self->{kind} = "";
        if (!($self->{branches}->containsKey($title))) {
            return;
        }
        $self->{visited}->add($title);
        $self->{lines}->clear();
        $self->{enabled}->clear();
        $self->{choices}->clear();
        $self->{destinations}->clear();
        $self->{cursor} = 0;
        $self->{waitUntil} = 0;
        $self->{line} = "";
        $self->{visible} = 0;
        my $body = $self->{branches}->get($title);
        for (my $at = 0; $at < length($body); ) {
            my $end = index($body, "\n", $at);
            my $line = ((($at) >= 0 && (($end < 0 ? length($body) : $end)) <= length($body) && ($at) <= (($end < 0 ? length($body) : $end)) ? substr($body, ($at), (($end < 0 ? length($body) : $end)) - ($at)) : java::lang::Object::jsubstring($body, ($at), (($end < 0 ? length($body) : $end)))) =~ s/^\s+|\s+$//gr);
            if (!((length($line) == 0))) {
                $self->{lines}->add($line);
            }
            $at = ($end < 0 ? length($body) : (((($end + 1) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $self->next($frame);
}


sub command {
    my ($self, $token, $frame) = @_;
        my $space = index($token, " ");
        my $name = ($space < 0 ? $token : (($space) <= length($token) && ($space) >= 0 ? substr($token, 0, ($space)) : java::lang::Object::jsubstring($token, 0, ($space))));
        my $arguments = ($space < 0 ? "" : ((($space + 1) >= 0 && ($space + 1) <= length($token) ? substr($token, ($space + 1)) : java::lang::Object::jsubstring($token, ($space + 1))) =~ s/^\s+|\s+$//gr));
        if (("if" eq ($name // "\x{110000}"))) {
            $self->{enabled}->add($self->active() && $self->condition($arguments));
        } elsif (("else" eq ($name // "\x{110000}")) && !($self->{enabled}->isEmpty())) {
            my $prior = $self->{enabled}->remove((((($self->{enabled}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{enabled}->add($self->active() && !($prior));
        } elsif (("endif" eq ($name // "\x{110000}")) && !($self->{enabled}->isEmpty())) {
            $self->{enabled}->remove((((($self->{enabled}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        } elsif ($self->active()) {
            my $separator = index($arguments, " to ");
            if (("set" eq ($name // "\x{110000}")) && $separator > 0) {
                $self->{flags}->put((join("", split(quotemeta("\$"), (($separator) <= length($arguments) && ($separator) >= 0 ? substr($arguments, 0, ($separator)) : java::lang::Object::jsubstring($arguments, 0, ($separator))), -1)) =~ s/^\s+|\s+$//gr), ("" . ((((($separator + 4) >= 0 && ($separator + 4) <= length($arguments) ? substr($arguments, ($separator + 4)) : java::lang::Object::jsubstring($arguments, ($separator + 4))) =~ s/^\s+|\s+$//gr) ? "true" : "false"))));
            } elsif (("wait" eq ($name // "\x{110000}"))) {
                $self->{waitUntil} = int(Time::HiRes::time() * 1000) + java::lang::Object::jparse_int($arguments);
            } else {
                if ($self->{called} != $frame) {
                    $self->{commands}->clear();
                }
                $self->{commands}->put($name, $arguments);
                $self->{command} = $name;
                $self->{parameters} = $arguments;
                $self->{called} = $frame;
            }
        }
}


sub next {
    my ($self, $frame) = @_;
        $self->{kind} = "";
        $self->{choices}->clear();
        $self->{destinations}->clear();
        while ((0 + $self->{cursor}) < $self->{lines}->size()) {
            my $value = $self->{lines}->get(($self->{cursor}++ + 0 * ($self->{cursor} > 2147483647 && ($self->{cursor} = -2147483648))));
            while ((index($value, "<<") == 0) && (index($value, ">>") >= 0)) {
                my $end = index($value, ">>");
                $self->command(((($end) <= length($value) && 2 <= ($end) ? substr($value, 2, ($end) - 2) : java::lang::Object::jsubstring($value, 2, ($end))) =~ s/^\s+|\s+$//gr), $frame);
                $value = ((($end + 2) >= 0 && ($end + 2) <= length($value) ? substr($value, ($end + 2)) : java::lang::Object::jsubstring($value, ($end + 2))) =~ s/^\s+|\s+$//gr);
            }
            if (!($self->active()) || (length($value) == 0)) {
                next;
            }
            my $option = index($value, "[[");
            if ($option > 0) {
                $self->{lines}->add($self->{cursor}, (($option) >= 0 && ($option) <= length($value) ? substr($value, ($option)) : java::lang::Object::jsubstring($value, ($option))));
                $value = ((($option) <= length($value) && ($option) >= 0 ? substr($value, 0, ($option)) : java::lang::Object::jsubstring($value, 0, ($option))) =~ s/^\s+|\s+$//gr);
            }
            if ((index($value, "[[") == 0) && (index($value, "]]") >= 0)) {
                while ((index($value, "[[") == 0) && (index($value, "]]") >= 0)) {
                    my $close = index($value, "]]");
                    my $item = ((($close) <= length($value) && 2 <= ($close) ? substr($value, 2, ($close) - 2) : java::lang::Object::jsubstring($value, 2, ($close))) =~ s/^\s+|\s+$//gr);
                    my $bar = index($item, "|");
                    $self->{choices}->add(($bar < 0 ? $item : ((($bar) <= length($item) && ($bar) >= 0 ? substr($item, 0, ($bar)) : java::lang::Object::jsubstring($item, 0, ($bar))) =~ s/^\s+|\s+$//gr)));
                    $self->{destinations}->add(((($bar + 1) >= 0 && ($bar + 1) <= length($item) ? substr($item, ($bar + 1)) : java::lang::Object::jsubstring($item, ($bar + 1))) =~ s/^\s+|\s+$//gr));
                    $value = ((($close + 2) >= 0 && ($close + 2) <= length($value) ? substr($value, ($close + 2)) : java::lang::Object::jsubstring($value, ($close + 2))) =~ s/^\s+|\s+$//gr);
                }
                if ((0 + $self->{cursor}) < $self->{lines}->size() && (index($self->{lines}->get($self->{cursor}), "[[") == 0)) {
                    next;
                }
                $self->{kind} = "options";
                $self->{selected} = 0;
                $self->{changed} = $frame;
                return;
            }
            $self->{kind} = "text";
            $self->{offsets}->clear();
            $self->{directives}->clear();
            $self->{nextDirective} = 0;
            my $content = 'java::lang::StringBuilder'->new();
            my $start = 0;
            while ($start < length($value)) {
                my $open = index($value, "<<", $start);
                my $close = ($open < 0 ? -1 : index($value, ">>", (((($open + 2) & 4294967295) ^ 2147483648) - 2147483648)));
                if ($close < 0) {
                    $content->append((($start) >= 0 && ($start) <= length($value) ? substr($value, ($start)) : java::lang::Object::jsubstring($value, ($start))));
                    last;
                }
                $content->append((($start) >= 0 && ($open) <= length($value) && ($start) <= ($open) ? substr($value, ($start), ($open) - ($start)) : java::lang::Object::jsubstring($value, ($start), ($open))));
                $self->{offsets}->add(java::lang::Object::jstring_call($content, 'length'));
                $self->{directives}->add(((($open + 2) >= 0 && ($close) <= length($value) && ($open + 2) <= ($close) ? substr($value, ($open + 2), ($close) - ($open + 2)) : java::lang::Object::jsubstring($value, ($open + 2), ($close))) =~ s/^\s+|\s+$//gr));
                $start = (((($close + 2) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $self->{line} = java::lang::Object::jstring($content);
            $self->{visible} = 0;
            return;
        }
}


sub optionCount {
    my ($self) = @_;
        return $self->{choices}->size();
}


sub option {
    my ($self, $index) = @_;
        return ($index >= 0 && $index < $self->{choices}->size() ? $self->{choices}->get($index) : "");
}


sub expression {
    my ($self, $function, $argument) = @_;
        my ($parts, $index, $text); for my $switch_value ($function) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value eq "LineText";
                $switch_start = 1 if $switch_value eq "ClippedLineText";
                $switch_start = 2 if $switch_value eq "CommandParameter";
                $switch_start = 3 if $switch_value eq "VerticalOptionsList";
            if ($switch_start <= 0) {
                return $self->{line};
            }
            if ($switch_start <= 1) {
                return (($self->{visible}) <= length($self->{line}) && ($self->{visible}) >= 0 ? substr($self->{line}, 0, ($self->{visible})) : java::lang::Object::jsubstring($self->{line}, 0, ($self->{visible})));
            }
            if ($switch_start <= 2) {
                if (("-1" eq ($argument // "\x{110000}"))) {
                    return $self->{command};
                }
                $parts = [split(" ", $self->{parameters})];
                $index = java::lang::Object::jparse_int($argument);
                return ($index >= 0 && $index < scalar(@{$parts}) ? $parts->[$index] : "");
            }
            if ($switch_start <= 3) {
                $text = 'java::lang::StringBuilder'->new();
                for (my $i = 0; $i < $self->{choices}->size(); $i++) {
                    if ($i > 0) {
                        $text->append("\n");
                    }
                    $text->append(($i == $self->{selected} ? $argument : " "))->append($self->{choices}->get($i));
                }
                return java::lang::Object::jstring($text);
            }
            if ($switch_start <= 4) {
                return "";
            }
        }
}


sub select {
    my ($self, $index, $frame) = @_;
        my $count = $self->{choices}->size();
        if ($count == 0) {
            return;
        }
        my $next = do { use integer; ((((((do { use integer; $index % $count }) + $count) & 4294967295) ^ 2147483648) - 2147483648)) % $count };
        if ($self->{selected} != $next) {
            $self->{selected} = $next;
            $self->{changed} = $frame;
        }
}


sub runDirectives {
    my ($self, $frame) = @_;
        while ((0 + $self->{nextDirective}) < $self->{offsets}->size() && $self->{offsets}->get($self->{nextDirective}) <= $self->{visible}) {
            $self->command($self->{directives}->get(($self->{nextDirective}++ + 0 * ($self->{nextDirective} > 2147483647 && ($self->{nextDirective} = -2147483648)))), $frame);
        }
}


# throws Exception
sub saveState {
    my ($self) = @_;
        my $data = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
        my $variables = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
        my $seen = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
        for my $name (@{java::lang::Object::jforeach($self->{flags}->keySet())}) {
            $variables->put($name, $self->{flags}->get($name));
        }
        for my $name (@{java::lang::Object::jforeach($self->{visited})}) {
            $seen->put($name, 1);
        }
        $data->put("variables", $variables);
        $data->put("visited", $seen);
        return java::lang::Object::jstring($data);
}


# throws Exception
sub loadState {
    my ($self, $value) = @_;
        if ((length($value) == 0)) {
            return;
        }
        my $data = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new($value);
        my $variables = $data->getJSONObject("variables");
        my $seen = $data->getJSONObject("visited");
        $self->{flags}->clear();
        $self->{visited}->clear();
        for my $key (@{java::lang::Object::jforeach($variables->keysAsArray())}) {
            $self->{flags}->put(java::lang::Object::jstring($key), ("" . ((java::lang::Object::jstring($variables->get(java::lang::Object::jstring($key))) ? "true" : "false"))));
        }
        for my $key (@{java::lang::Object::jforeach($seen->keysAsArray())}) {
            if ((lc(java::lang::Object::jstring($seen->get(java::lang::Object::jstring($key)))) eq 'true' ? 1 : 0)) {
                $self->{visited}->add(java::lang::Object::jstring($key));
            }
        }
}


# throws Exception
sub execute {
    my ($self, $instruction, $type, $frame) = @_;
        my ($requested, $path, $owner); for my $switch_value ($type) {
            my $switch_start = 22;
                $switch_start = 0 if $switch_value eq "KeyPressed";
                $switch_start = 1 if $switch_value eq "KeyReleased";
                $switch_start = 2 if $switch_value eq "LoadDialogueFromJsonFile";
                $switch_start = 3 if $switch_value eq "StartDialogueFromBranch";
                $switch_start = 4 if $switch_value eq "IsDialogueRunning";
                $switch_start = 5 if $switch_value eq "IsDialogueLineType";
                $switch_start = 6 if $switch_value eq "IsCommandCalled";
                $switch_start = 7 if $switch_value eq "GoToNextLine";
                $switch_start = 8 if $switch_value eq "HasClippedTextScrollingCompleted";
                $switch_start = 9 if $switch_value eq "CompleteClippedTextScrolling";
                $switch_start = 10 if $switch_value eq "ScrollClippedText";
                $switch_start = 11 if $switch_value eq "SelectPreviousOption";
                $switch_start = 12 if $switch_value eq "SelectNextOption";
                $switch_start = 13 if $switch_value eq "SelectOption";
                $switch_start = 14 if $switch_value eq "ConfirmSelectOption";
                $switch_start = 15 if $switch_value eq "HasSelectedOptionChanged";
                $switch_start = 16 if $switch_value eq "WasBranchVisited";
                $switch_start = 17 if $switch_value eq "SetBooleanVariable";
                $switch_start = 18 if $switch_value eq "CompareDialogueStateBooleanVariable";
                $switch_start = 19 if $switch_value eq "SaveState";
                $switch_start = 20 if $switch_value eq "LoadState";
                $switch_start = 21 if $switch_value eq "ClearState";
            if ($switch_start <= 0) {
                return $instruction->{state}->held($instruction->p(1));
            }
            if ($switch_start <= 1) {
                return $instruction->{state}->justReleased($instruction->p(1));
            }
            if ($switch_start <= 2) {
                $self->load($instruction->p(1));
                last;
            }
            if ($switch_start <= 3) {
                $self->start($instruction->text($instruction->p(0)), $frame);
                last;
            }
            if ($switch_start <= 4) {
                return !((length($self->{kind}) == 0));
            }
            if ($switch_start <= 5) {
                return ($self->{kind} eq ($instruction->text($instruction->p(0)) // "\x{110000}"));
            }
            if ($switch_start <= 6) {
                $requested = $instruction->text($instruction->p(0));
                if ($self->{called} != $frame || !($self->{commands}->containsKey($requested))) {
                    return 0;
                }
                $self->{command} = $requested;
                $self->{parameters} = $self->{commands}->get($requested);
                return 1;
            }
            if ($switch_start <= 7) {
                $self->next($frame);
                last;
            }
            if ($switch_start <= 8) {
                return $self->{visible} >= length($self->{line});
            }
            if ($switch_start <= 9) {
                $self->{visible} = length($self->{line});
                $self->runDirectives($frame);
                last;
            }
            if ($switch_start <= 10) {
                if ($self->{visible} < length($self->{line}) && int(Time::HiRes::time() * 1000) >= $self->{waitUntil}) {
                    my $first = do { my $js = $self->{line}; my $ji = ($self->{visible}++ + 0 * ($self->{visible} > 2147483647 && ($self->{visible} = -2147483648))); $ji >= 0 && $ji < length($js) ? substr($js, $ji, 1) : java::lang::Object::jsioobe($ji, $js) };
                    if (ord($first) >= 0xd800 && ord($first) <= 0xdbff && $self->{visible} < length($self->{line})) {
                        (++$self->{visible} > 2147483647 && ($self->{visible} = -2147483648));
                    }
                    $self->runDirectives($frame);
                }
                last;
            }
            if ($switch_start <= 11) {
                $self->select((((($self->{selected} - 1) & 4294967295) ^ 2147483648) - 2147483648), $frame);
                last;
            }
            if ($switch_start <= 12) {
                $self->select((((($self->{selected} + 1) & 4294967295) ^ 2147483648) - 2147483648), $frame);
                last;
            }
            if ($switch_start <= 13) {
                $self->select(java::lang::Object::jd2i($instruction->n(0)), $frame);
                last;
            }
            if ($switch_start <= 14) {
                if (!($self->{destinations}->isEmpty())) {
                    $self->start($self->{destinations}->get($self->{selected}), $frame);
                }
                last;
            }
            if ($switch_start <= 15) {
                return $frame == $self->{changed};
            }
            if ($switch_start <= 16) {
                return $self->{visited}->contains($instruction->text($instruction->p(0)));
            }
            if ($switch_start <= 17) {
                $self->{flags}->put($instruction->text($instruction->p(0)), ("" . (($instruction->p(1) ? "true" : "false"))));
                last;
            }
            if ($switch_start <= 18) {
                return java::lang::Object::jsame($self->{flags}->getOrDefault($instruction->text($instruction->p(0)), 0), (lc($instruction->p(1)) eq 'true' ? 1 : 0))
            ;
            }
            if ($switch_start <= 19) {
                $instruction->{variables}->set($instruction->owner($instruction->p(0)), $instruction->p(0), $self->saveState());
                last;
            }
            if ($switch_start <= 20) {
                $path = $instruction->p(0);
                $owner = $instruction->owner($path);
                if ($instruction->{variables}->has($owner, $path)) {
                    $self->loadState(java::lang::Object::jstring($instruction->{variables}->get($owner, $path)));
                }
                last;
            }
            if ($switch_start <= 21) {
                $self->{flags}->clear();
                $self->{visited}->clear();
                last;
            }
            if ($switch_start <= 22) {
                return 0;
            }
        }
        return 1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::lang::StringBuilder ();
# use java::io::IOException ();
use java::util::ArrayList ();
use java::util::HashMap ();
use java::util::HashSet ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
use java::lang::System ();

1;

