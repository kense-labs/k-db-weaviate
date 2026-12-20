import std;
import db_weaviate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var s = db_weaviate::ObjectStore { .. };
    db_weaviate::add_object(s, 1, 80, 20);
    db_weaviate::add_object(s, 2, 20, 80);
    let alphas: i64[4] = [0, 50, 100, 120];
    let certs:  i64[3] = [30, 60, 101];
    var idx: i64 = 0;
    for ai in 0..4 {
        let a = alphas[ai];
        for ci in 0..3 {
            let c = certs[ci];
            for cf in 0..3 {
                let exp = a >= 0 && a <= 100 && c >= 0 && c <= 100;
                var m:   i64 = 0;
                var top: i64 = 0;
                if exp {
                    let s1 = (80 * a + 20 * (100 - a)) / 100;
                    let s2 = (20 * a + 80 * (100 - a)) / 100;
                    if (cf == 0 || cf == 1) && s1 >= c { m += 1; if s1 > top { top = s1; } }
                    if (cf == 0 || cf == 2) && s2 >= c { m += 1; if s2 > top { top = s2; } }
                }
                let r = db_weaviate::query_objects(s, 3, cf, a, c);
                let post = if exp { r.rc == 0 && r.matched == m && r.top_score == top } else { r.rc > 0 && r.matched == 0 && r.req_id == 3 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
