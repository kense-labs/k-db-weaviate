import std;
import db_weaviate from "..";

fn main() {
    var s = db_weaviate::ObjectStore { .. };
    assert(db_weaviate::add_object(s, 1, 90, 50));
    assert(db_weaviate::add_object(s, 2, 40, 100));

    let r = db_weaviate::query_objects(s, 1, 0, 50, 70);
    assert(r.ok && r.matched == 2 && r.top_score == 70);

    let bad = db_weaviate::query_objects(s, 2, 0, 105, 50);
    assert(!bad.ok && bad.rc == 1 && bad.req_id == 2);
    assert(db_weaviate::weaviate_diagnostic(bad.rc) == "alpha or certainty weight outside 0..100");
    print("E2E OK");
}
