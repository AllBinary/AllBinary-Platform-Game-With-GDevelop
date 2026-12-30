// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDDungeonGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rooms", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m12__range(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_min, l_max] = jargs
    let l_min = jr.as_i(l_min)
    let l_max = jr.as_i(l_max)
    jr.as_i(jr.add(l_min, jr.call(jr.get_field(this, "random"), "nextInt_1", [jr.call_static("Math", "max_2", [jr.JInt(1), jr.add(jr.sub(l_max, l_min), jr.JInt(1))])])))
}

fn c1_m13__free(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_w, l_h] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
    jr.method(fn() {
            {
            let l_row = jr.cell(jr.as_i(jr.sub(l_y, jr.JInt(1))))
            jr.for_simple(fn() { jr.le(jr.get(l_row), jr.add(l_y, l_h)) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            {
                let l_col = jr.cell(jr.as_i(jr.sub(l_x, jr.JInt(1))))
                jr.for_simple(fn() { jr.le(jr.get(l_col), jr.add(l_x, l_w)) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.ne(jr.aget(jr.get_field(this, "tiles"), jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "width")), jr.get(l_col))), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m14__rooms(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count, l_min_w, l_max_w, l_min_h, l_max_h, l_attempts, l_thickness, l_loop, l_extra] = jargs
    let l_count = jr.as_i(l_count)
    let l_min_w = jr.as_i(l_min_w)
    let l_max_w = jr.as_i(l_max_w)
    let l_min_h = jr.as_i(l_min_h)
    let l_max_h = jr.as_i(l_max_h)
    let l_attempts = jr.as_i(l_attempts)
    let l_thickness = jr.as_i(l_thickness)
    let l_extra = jr.as_i(l_extra)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.gt(l_min_w, jr.sub(jr.get_field(this, "width"), jr.JInt(2)))) { True -> jr.JBool(True) False -> jr.gt(l_min_h, jr.sub(jr.get_field(this, "height"), jr.JInt(2))) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_attempt = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { case jr.truth(jr.lt(jr.get(l_attempt), l_attempts)) { True -> jr.lt(jr.call(jr.get_field(this, "rooms"), "size_0", []), l_count) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_attempt) }, fn(jv) { jr.set(l_attempt, jv) }, 1, True) Nil }, fn() {
            let l_w = jr.as_i(jr.call(this, "range_2", [jr.call_static("Math", "max_2", [jr.JInt(1), l_min_w]), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "width"), jr.JInt(2)), l_max_w])]))
            let l_h = jr.as_i(jr.call(this, "range_2", [jr.call_static("Math", "max_2", [jr.JInt(1), l_min_h]), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "height"), jr.JInt(2)), l_max_h])]))
            let l_x = jr.as_i(jr.call(this, "range_2", [jr.JInt(1), jr.sub(jr.sub(jr.get_field(this, "width"), l_w), jr.JInt(1))]))
            let l_y = jr.as_i(jr.call(this, "range_2", [jr.JInt(1), jr.sub(jr.sub(jr.get_field(this, "height"), l_h), jr.JInt(1))]))
            case jr.truth(jr.not(jr.call(this, "free_4", [l_x, l_y, l_w, l_h]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "rooms"), "add_1", [jr.array_of("I", [l_x, l_y, l_w, l_h])])
            {
                let l_row = jr.cell(jr.as_i(l_y))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), jr.add(l_y, l_h)) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                {
                    let l_col = jr.cell(jr.as_i(l_x))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), jr.add(l_x, l_w)) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.get_field(this, "tiles"), jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "width")), jr.get(l_col)), jr.as_i(jr.call(jr.get_field(this, "rooms"), "size_0", [])))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            let l_size = jr.as_i(jr.call(jr.get_field(this, "rooms"), "size_0", []))
            case jr.truth(jr.lt(l_size, jr.JInt(2))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(this, "join_3", [jr.sub(jr.get(l_i), jr.JInt(1)), jr.get(l_i), l_thickness])
            Nil
        })
            Nil
        }
            case jr.truth(case jr.truth(l_loop) { True -> jr.gt(l_size, jr.JInt(2)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "join_3", [jr.sub(l_size, jr.JInt(1)), jr.JInt(0), l_thickness])
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_extra) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_start = jr.as_i(jr.call(jr.get_field(this, "random"), "nextInt_1", [l_size]))
            jr.call(this, "join_3", [l_start, jr.rem(jr.add(l_start, jr.call(this, "range_2", [jr.JInt(1), jr.sub(l_size, jr.JInt(1))])), l_size), l_thickness])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m15__join(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from, l_to, l_thickness] = jargs
    let l_from = jr.as_i(l_from)
    let l_to = jr.as_i(l_to)
    let l_thickness = jr.as_i(l_thickness)
        let l_a = jr.call(jr.get_field(this, "rooms"), "get_1", [l_from])
        let l_b = jr.call(jr.get_field(this, "rooms"), "get_1", [l_to])
        let l_x = jr.cell(jr.as_i(jr.add(jr.aget(l_a, jr.JInt(0)), jr.div(jr.aget(l_a, jr.JInt(2)), jr.JInt(2)))))
        let l_y = jr.cell(jr.as_i(jr.add(jr.aget(l_a, jr.JInt(1)), jr.div(jr.aget(l_a, jr.JInt(3)), jr.JInt(2)))))
        let l_target_x = jr.as_i(jr.add(jr.aget(l_b, jr.JInt(0)), jr.div(jr.aget(l_b, jr.JInt(2)), jr.JInt(2))))
        let l_target_y = jr.as_i(jr.add(jr.aget(l_b, jr.JInt(1)), jr.div(jr.aget(l_b, jr.JInt(3)), jr.JInt(2))))
        let l_horizontal = jr.call(jr.get_field(this, "random"), "nextBoolean_0", [])
        let l_size = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "min_2", [l_thickness, jr.call_static("Math", "min_2", [jr.get_field(this, "width"), jr.get_field(this, "height")])])]))
        jr.while_simple(fn() { case jr.truth(jr.ne(jr.get(l_x), l_target_x)) { True -> jr.JBool(True) False -> jr.ne(jr.get(l_y), l_target_y) } }, fn() {
            case jr.truth(case jr.truth(jr.ne(jr.get(l_x), l_target_x)) { True -> case jr.truth(l_horizontal) { True -> jr.JBool(True) False -> jr.eq(jr.get(l_y), l_target_y) } False -> jr.JBool(False) }) {
                True -> {
                jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, case jr.truth(jr.lt(jr.get(l_x), l_target_x)) { True -> jr.JInt(1) False -> jr.JInt(-1) }) }, fn(jv) { jr.set(l_x, jv) })
                Nil
            }
                False -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, case jr.truth(jr.lt(jr.get(l_y), l_target_y)) { True -> jr.JInt(1) False -> jr.JInt(-1) }) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
            }
            {
                let l_row = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.get(l_y), jr.div(l_size, jr.JInt(2)))])))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "height"), jr.JInt(1)), jr.add(jr.get(l_y), jr.div(jr.add(l_size, jr.JInt(1)), jr.JInt(2)))])) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                {
                    let l_col = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.get(l_x), jr.div(l_size, jr.JInt(2)))])))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "width"), jr.JInt(1)), jr.add(jr.get(l_x), jr.div(jr.add(l_size, jr.JInt(1)), jr.JInt(2)))])) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    let l_cell = jr.as_i(jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "width")), jr.get(l_col)))
                    case jr.truth(jr.eq(jr.aget(jr.get_field(this, "tiles"), l_cell), jr.JInt(0))) {
                        True -> {
                        jr.aset(jr.get_field(this, "tiles"), l_cell, jr.as_i(jr.get_static("GDDungeonGenerator", "CORRIDOR")))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.incr(fn() { jr.get_field(this, "steps") }, fn(jv) { jr.set_field(this, "steps", jv) }, 1, True)
            Nil
        })
    jr.JNull
}

fn c1_m16__cave(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_fraction, l_brush, l_border] = jargs
    let l_fraction = jr.as_d(l_fraction)
    let l_brush = jr.as_i(l_brush)
    let l_border = jr.as_i(l_border)
    jr.method(fn() {
            let l_margin = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), l_border]))
            case jr.truth(jr.gt(l_margin, jr.div(jr.sub(jr.call_static("Math", "min_2", [jr.get_field(this, "width"), jr.get_field(this, "height")]), jr.JInt(1)), jr.JInt(2)))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_target = jr.as_i(jr.call_static("Math", "min_2", [jr.mul(jr.sub(jr.get_field(this, "width"), jr.mul(jr.JInt(2), l_margin)), jr.sub(jr.get_field(this, "height"), jr.mul(jr.JInt(2), l_margin))), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.call_static("Math", "min_2", [jr.JInt(1), l_fraction]), jr.alen(jr.get_field(this, "tiles")))]))]))
            let l_frontier = jr.new_array("I", 1, [jr.alen(jr.get_field(this, "tiles"))])
            let l_queued = jr.new_array("Z", 1, [jr.alen(jr.get_field(this, "tiles"))])
            let l_center = jr.as_i(jr.add(jr.mul(jr.div(jr.get_field(this, "height"), jr.JInt(2)), jr.get_field(this, "width")), jr.div(jr.get_field(this, "width"), jr.JInt(2))))
            let l_head = jr.cell(jr.as_i(l_center))
            jr.aset(l_frontier, jr.JInt(0), jr.as_i(jr.get(l_head)))
            jr.aset(l_queued, jr.get(l_head), jr.JBool(True))
            let l_active = jr.cell(jr.as_i(jr.JInt(1)))
            let l_carved = jr.cell(jr.as_i(jr.JInt(0)))
            let l_retraced = jr.cell(jr.as_i(jr.JInt(0)))
            let l_directions = jr.array_of("I", [jr.JInt(1), jr.JInt(-1), jr.get_field(this, "width"), jr.neg(jr.get_field(this, "width"))])
            let l_size = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "min_2", [l_brush, jr.call_static("Math", "min_2", [jr.get_field(this, "width"), jr.get_field(this, "height")])])]))
            jr.while_loop("", fn() { case jr.truth(jr.lt(jr.get(l_carved), l_target)) { True -> jr.gt(jr.get(l_active), jr.JInt(0)) False -> jr.JBool(False) } }, fn() {
            case jr.truth(jr.ge(jr.get(l_retraced), jr.mul(l_size, jr.JInt(4)))) {
                True -> {
                let l_index = jr.as_i(jr.call(jr.get_field(this, "random"), "nextInt_1", [jr.get(l_active)]))
                jr.set(l_head, jr.as_i(jr.aget(l_frontier, l_index)))
                jr.aset(l_frontier, l_index, jr.as_i(jr.aget(l_frontier, jr.incr(fn() { jr.get(l_active) }, fn(jv) { jr.set(l_active, jv) }, -1, False))))
                case jr.truth(jr.ne(jr.aget(jr.get_field(this, "tiles"), jr.get(l_head)), jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.incr(fn() { jr.get_field(this, "restarts") }, fn(jv) { jr.set_field(this, "restarts", jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            let l_previous = jr.as_i(jr.get(l_carved))
            let l_x = jr.as_i(jr.rem(jr.get(l_head), jr.get_field(this, "width")))
            let l_y = jr.as_i(jr.div(jr.get(l_head), jr.get_field(this, "width")))
            {
                let l_row = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [l_margin, jr.sub(l_y, jr.div(l_size, jr.JInt(2)))])))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "height"), l_margin), jr.add(l_y, jr.div(jr.add(l_size, jr.JInt(1)), jr.JInt(2)))])) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                {
                    let l_col = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [l_margin, jr.sub(l_x, jr.div(l_size, jr.JInt(2)))])))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_col), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "width"), l_margin), jr.add(l_x, jr.div(jr.add(l_size, jr.JInt(1)), jr.JInt(2)))])) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    let l_cell = jr.as_i(jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "width")), jr.get(l_col)))
                    case jr.truth(jr.ne(jr.aget(jr.get_field(this, "tiles"), l_cell), jr.JInt(0))) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.aset(jr.get_field(this, "tiles"), l_cell, jr.as_i(jr.get_static("GDDungeonGenerator", "FLOOR")))
                    jr.incr(fn() { jr.get(l_carved) }, fn(jv) { jr.set(l_carved, jv) }, 1, True)
                    jr.for_each_simple(l_directions, fn(l_delta) { {
                        let l_next = jr.as_i(jr.add(l_cell, l_delta))
                        let l_nx = jr.as_i(jr.rem(l_next, jr.get_field(this, "width")))
                        let l_ny = jr.as_i(jr.div(l_next, jr.get_field(this, "width")))
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.aget(l_queued, l_next))) { True -> jr.eq(jr.aget(jr.get_field(this, "tiles"), l_next), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.ge(l_nx, l_margin) False -> jr.JBool(False) }) { True -> jr.lt(l_nx, jr.sub(jr.get_field(this, "width"), l_margin)) False -> jr.JBool(False) }) { True -> jr.ge(l_ny, l_margin) False -> jr.JBool(False) }) { True -> jr.lt(l_ny, jr.sub(jr.get_field(this, "height"), l_margin)) False -> jr.JBool(False) }) {
                            True -> {
                            jr.aset(l_frontier, jr.incr(fn() { jr.get(l_active) }, fn(jv) { jr.set(l_active, jv) }, 1, True), jr.as_i(l_next))
                            jr.aset(l_queued, l_next, jr.JBool(True))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.incr(fn() { jr.get_field(this, "steps") }, fn(jv) { jr.set_field(this, "steps", jv) }, 1, True)
            jr.set(l_retraced, jr.as_i(case jr.truth(jr.eq(l_previous, jr.get(l_carved))) { True -> jr.add(jr.get(l_retraced), jr.JInt(1)) False -> jr.JInt(0) }))
            let l_next = jr.as_i(jr.add(jr.get(l_head), jr.aget(l_directions, jr.call(jr.get_field(this, "random"), "nextInt_1", [jr.JInt(4)]))))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.rem(l_next, jr.get_field(this, "width")), l_margin)) { True -> jr.JBool(True) False -> jr.ge(jr.rem(l_next, jr.get_field(this, "width")), jr.sub(jr.get_field(this, "width"), l_margin)) }) { True -> jr.JBool(True) False -> jr.lt(jr.div(l_next, jr.get_field(this, "width")), l_margin) }) { True -> jr.JBool(True) False -> jr.ge(jr.div(l_next, jr.get_field(this, "width")), jr.sub(jr.get_field(this, "height"), l_margin)) }) {
                True -> {
                jr.set(l_head, jr.as_i(l_center))
                jr.incr(fn() { jr.get_field(this, "restarts") }, fn(jv) { jr.set_field(this, "restarts", jv) }, 1, True)
                Nil
            }
                False -> {
                jr.set(l_head, jr.as_i(l_next))
                Nil
            }
            }
            Nil
        })
        jr.JNull
    })
}

fn c1_m17__neighbors(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell] = jargs
    let l_cell = jr.as_i(l_cell)
        let l_count = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_dy = jr.cell(jr.as_i(jr.JInt(-1)))
            jr.for_simple(fn() { jr.le(jr.get(l_dy), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_dy) }, fn(jv) { jr.set(l_dy, jv) }, 1, True) Nil }, fn() {
            {
                let l_dx = jr.cell(jr.as_i(jr.JInt(-1)))
                jr.for_loop("", fn() { jr.le(jr.get(l_dx), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_dx) }, fn(jv) { jr.set(l_dx, jv) }, 1, True) Nil }, fn() {
                let l_x = jr.as_i(jr.add(jr.rem(l_cell, jr.get_field(this, "width")), jr.get(l_dx)))
                let l_y = jr.as_i(jr.add(jr.div(l_cell, jr.get_field(this, "width")), jr.get(l_dy)))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get(l_dx), jr.JInt(0))) { True -> jr.eq(jr.get(l_dy), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.lt(l_x, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.get_field(this, "width")) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.get_field(this, "height")) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_adjacent = jr.as_i(jr.aget(jr.get_field(this, "tiles"), jr.add(jr.mul(l_y, jr.get_field(this, "width")), l_x)))
                case jr.truth(jr.ne(l_adjacent, jr.JInt(0))) {
                    True -> {
                    jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.as_i(jr.get(l_count))
}

fn c1_m18__entrance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell] = jargs
    let l_cell = jr.as_i(l_cell)
    case jr.truth(jr.eq(jr.aget(jr.get_field(this, "tiles"), l_cell), jr.get_static("GDDungeonGenerator", "CORRIDOR"))) { True -> case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.aget(jr.get_field(this, "tiles"), jr.sub(l_cell, jr.JInt(1))), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.gt(jr.aget(jr.get_field(this, "tiles"), jr.add(l_cell, jr.JInt(1))), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.gt(jr.aget(jr.get_field(this, "tiles"), jr.sub(l_cell, jr.get_field(this, "width"))), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.gt(jr.aget(jr.get_field(this, "tiles"), jr.add(l_cell, jr.get_field(this, "width"))), jr.JInt(0)) } False -> jr.JBool(False) }
}

fn c1_m19__enabled(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    case jr.truth(case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [l_value])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [l_value]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("1"), "equals_1", [l_value]) }
}

fn c1_m20__generate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_call, l_cave, l_objects, l_images] = jargs
    jr.method(fn() {
            let l_tile = jr.as_i(jr.to_i(jr.call(l_call, "n_1", [jr.JInt(1)])))
            let l_width = jr.as_i(jr.to_i(jr.call(l_call, "n_1", [jr.JInt(2)])))
            let l_height = jr.as_i(jr.to_i(jr.call(l_call, "n_1", [jr.JInt(3)])))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(l_tile, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_width, jr.JInt(3)) }) { True -> jr.JBool(True) False -> jr.lt(l_height, jr.JInt(3)) }) { True -> jr.JBool(True) False -> jr.gt(l_width, jr.div(jr.get_static("GDDungeonGenerator", "MAX_CELLS"), l_height)) }) { True -> jr.JBool(True) False -> jr.gt(l_tile, jr.div(jr.get_static("Integer", "MAX_VALUE"), jr.call_static("Math", "max_2", [l_width, l_height]))) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_map = jr.new("GDDungeonGenerator", [l_width, l_height, jr.get_field(jr.get_field(l_call, "state"), "instanceRandom")])
            let l_layer = jr.call_static("GDInstructionOperands", "unquote_1", [jr.call(l_call, "p_1", [case jr.truth(l_cave) { True -> jr.JInt(6) False -> jr.JInt(8) }])])
            let l_clear = jr.call_static("GDDungeonGenerator", "enabled_1", [jr.call(l_call, "p_1", [case jr.truth(l_cave) { True -> jr.JInt(11) False -> jr.JInt(19) }])])
            let l_floor = jr.call(l_call, "p_1", [jr.JInt(5)])
            let l_wall = jr.call(l_call, "p_1", [case jr.truth(l_cave) { True -> jr.JInt(12) False -> jr.JInt(20) }])
            case jr.truth(case jr.truth(jr.not(jr.call(l_objects, "containsKey_1", [l_floor]))) { True -> jr.JBool(True) False -> case jr.truth(jr.not(l_cave)) { True -> jr.not(jr.call(l_objects, "containsKey_1", [jr.call(l_call, "p_1", [jr.JInt(6)])])) False -> jr.JBool(False) } }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(l_cave) {
            True -> {
            jr.call(l_map, "cave_3", [jr.call(l_call, "n_1", [jr.JInt(8)]), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(9)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(10)]))])
            Nil
        }
            False -> {
            jr.call(l_map, "rooms_9", [jr.to_i(jr.call(l_call, "n_1", [jr.JInt(7)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(9)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(10)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(11)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(12)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(15)])), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(17)])), jr.call_static("GDDungeonGenerator", "enabled_1", [jr.call(l_call, "p_1", [jr.JInt(16)])]), jr.to_i(jr.call(l_call, "n_1", [jr.JInt(18)]))])
            Nil
        }
        }
            jr.call(jr.get_field(l_call, "variables"), "set_3", [jr.get_field(l_call, "scene"), jr.JStr("__DungeonGenerator.StepsTaken"), jr.get_field(l_map, "steps")])
            jr.call(jr.get_field(l_call, "variables"), "set_3", [jr.get_field(l_call, "scene"), jr.JStr("__DungeonGenerator.WalkerRestarts"), jr.get_field(l_map, "restarts")])
            let l_state = jr.get_field(l_call, "state")
            case jr.truth(jr.call(jr.get_field(l_state, "dungeonLayers"), "add_1", [l_layer])) {
            True -> {
            jr.call(l_state, "centerWorldView_3", [l_layer, jr.div(jr.sub(jr.mul(l_width, l_tile), jr.call(jr.get_field(l_call, "util"), "SceneWindowWidth_0", [])), jr.JInt(2)), jr.div(jr.sub(jr.mul(l_height, l_tile), jr.call(jr.get_field(l_call, "util"), "SceneWindowHeight_0", [])), jr.JInt(2))])
            let l_preview = jr.as_d(jr.call(l_call, "numericVariable_2", [jr.get_field(l_call, "scene"), jr.JStr("ZoomTarget")]))
            case jr.truth(jr.gt(l_preview, jr.JDouble(0.0))) {
                True -> {
                jr.call(l_state, "setCameraZoom_2", [l_layer, l_preview])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(l_map, "rooms"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_bounds = jr.call(jr.get_field(l_map, "rooms"), "get_1", [jr.get(l_i)])
            let l_room = jr.call_static("GDDungeonGenerator", "place_8", [l_state, jr.call(l_objects, "get_1", [l_floor]), jr.call(l_images, "get_1", [l_floor]), l_layer, jr.mul(l_tile, jr.aget(l_bounds, jr.JInt(0))), jr.mul(l_tile, jr.aget(l_bounds, jr.JInt(1))), jr.mul(l_tile, jr.aget(l_bounds, jr.JInt(2))), jr.mul(l_tile, jr.aget(l_bounds, jr.JInt(3)))])
            jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_room, "gdObject"), jr.JStr("__DungeonGenerator.RoomID"), jr.add(jr.get(l_i), jr.JInt(1))])
            jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_room, "gdObject"), jr.JStr("__DungeonGenerator.RoomWidth"), jr.aget(l_bounds, jr.JInt(2))])
            jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_room, "gdObject"), jr.JStr("__DungeonGenerator.RoomHeight"), jr.aget(l_bounds, jr.JInt(3))])
            jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_room, "gdObject"), jr.JStr("__DungeonGenerator.Visited"), jr.JBool(True)])
            Nil
        })
            Nil
        }
            {
            let l_cell = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_cell), jr.alen(jr.get_field(l_map, "tiles"))) }, fn() { jr.incr(fn() { jr.get(l_cell) }, fn(jv) { jr.set(l_cell, jv) }, 1, True) Nil }, fn() {
            let l_kind = jr.as_i(jr.aget(jr.get_field(l_map, "tiles"), jr.get(l_cell)))
            case jr.truth(jr.gt(l_kind, jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_name = jr.cell(jr.JNull)
            case jr.truth(jr.eq(l_kind, jr.get_static("GDDungeonGenerator", "FLOOR"))) {
                True -> {
                jr.set(l_name, l_floor)
                Nil
            }
                False -> case jr.truth(jr.eq(l_kind, jr.get_static("GDDungeonGenerator", "CORRIDOR"))) {
                True -> {
                jr.set(l_name, jr.call(l_call, "p_1", [jr.JInt(6)]))
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_objects, "containsKey_1", [l_wall])) { True -> jr.ne(jr.call(l_map, "neighbors_1", [jr.get(l_cell)]), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.set(l_name, l_wall)
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.not(l_clear)) { True -> jr.call(l_objects, "containsKey_1", [jr.call(l_call, "p_1", [jr.JInt(4)])]) False -> jr.JBool(False) }) {
                True -> {
                jr.set(l_name, jr.call(l_call, "p_1", [jr.JInt(4)]))
                Nil
            }
                False -> {
                jr.cont("")
                Nil
            }
            }
            }
            }
            }
            let l_item = jr.call_static("GDDungeonGenerator", "place_8", [l_state, jr.call(l_objects, "get_1", [jr.get(l_name)]), jr.call(l_images, "get_1", [jr.get(l_name)]), l_layer, jr.mul(l_tile, jr.rem(jr.get(l_cell), l_width)), jr.mul(l_tile, jr.div(jr.get(l_cell), l_width)), l_tile, l_tile])
            case jr.truth(jr.eq(l_kind, jr.get_static("GDDungeonGenerator", "CORRIDOR"))) {
                True -> {
                jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_item, "gdObject"), jr.JStr("__DungeonGenerator.IsRoomEntrance"), case jr.truth(jr.call(l_map, "entrance_1", [jr.get(l_cell)])) { True -> jr.JInt(1) False -> jr.JInt(0) }])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(l_kind, jr.get_static("GDDungeonGenerator", "FLOOR"))) { True -> jr.call_static("GDDungeonGenerator", "enabled_1", [jr.call(l_call, "p_1", [jr.JInt(13)])]) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_item, "gdObject"), jr.JStr("__DungeonGenerator.Neighbors"), jr.call(l_map, "neighbors_1", [jr.get(l_cell)])])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m21__place(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_factory, l_image, l_layer, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_item = jr.call(l_factory, "createSized_7", [l_state, l_x, l_y, l_layer, l_width, l_height, case jr.truth(jr.call(l_image, "isEmpty_0", [])) { True -> jr.get_static("GDObject", "NO_SHARED_FRAME") False -> jr.call(l_state, "worldImage_1", [l_image]) }])
        jr.call(l_item, "setTextGeometry_2", [l_width, l_height])
        jr.set_field(l_item, "viewZoom", jr.as_d(jr.call(l_state, "cameraZoom_1", [l_layer])))
        jr.set_field(l_item, "viewOriginX", jr.as_i(jr.call(l_state, "cameraLeft_1", [l_layer])))
        jr.set_field(l_item, "viewOriginY", jr.as_i(jr.call(l_state, "cameraTop_1", [l_layer])))
    l_item
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_random] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        case jr.truth(case jr.truth(case jr.truth(jr.lt(l_width, jr.JInt(3))) { True -> jr.JBool(True) False -> jr.lt(l_height, jr.JInt(3)) }) { True -> jr.JBool(True) False -> jr.gt(l_width, jr.div(jr.get_static("GDDungeonGenerator", "MAX_CELLS"), l_height)) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Invalid dungeon grid")]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "tiles", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
        jr.set_field(this, "random", l_random)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDDungeonGenerator",
        "org.allbinary.game.canvas.GDDungeonGenerator",
        "Object",
        [],
        False,
        [#("random", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("tiles", jr.JNull), #("rooms", jr.JNull), #("steps", jr.JInt(0)), #("restarts", jr.JInt(0))],
        [#("CORRIDOR", jr.as_i(jr.JInt(-1))), #("FLOOR", jr.as_i(jr.JInt(-2))), #("MAX_CELLS", jr.as_i(jr.JInt(65536)))],
        [
            jr.Method("range_2", ["int", "int"], False, c1_m12__range), 
            jr.Method("free_4", ["int", "int", "int", "int"], False, c1_m13__free), 
            jr.Method("rooms_9", ["int", "int", "int", "int", "int", "int", "int", "boolean", "int"], False, c1_m14__rooms), 
            jr.Method("join_3", ["int", "int", "int"], False, c1_m15__join), 
            jr.Method("cave_3", ["double", "int", "int"], False, c1_m16__cave), 
            jr.Method("neighbors_1", ["int"], False, c1_m17__neighbors), 
            jr.Method("entrance_1", ["int"], False, c1_m18__entrance), 
            jr.Method("enabled_1", ["String"], True, c1_m19__enabled), 
            jr.Method("generate_4", ["GDInstruction", "boolean", "HashMap", "HashMap"], True, c1_m20__generate), 
            jr.Method("place_8", ["GDInstructionState", "GDExtensionObjectList", "String", "String", "int", "int", "int", "int"], True, c1_m21__place), 
            jr.Method("jinit_3", ["int", "int", "Random"], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

