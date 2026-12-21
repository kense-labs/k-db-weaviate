namespace db_weaviate;

import std;
import .internal.db_weaviate_core;

struct ObjectStore {
    count:    i64     = 0,
    class_id: i64[16] = [0; 16],
    vec_sc:   i64[16] = [0; 16],
    kw_sc:    i64[16] = [0; 16],
}

struct SemanticReply {
    ok:        bool = false,
    rc:        i64  = 0,
    req_id:    i64  = 0,
    matched:   i64  = 0,
    top_score: i64  = 0,
}

inline fn weaviate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "alpha or certainty weight outside 0..100";
}

inline fn add_object(s: ObjectStore&, cid: i64, vec_sc: i64, kw_sc: i64) -> bool {
    if s.count >= 16 || cid <= 0 { return false; }
    let i = s.count;
    s.class_id[(i) & 15] = cid;
    s.vec_sc[(i) & 15] = vec_sc;
    s.kw_sc[(i) & 15] = kw_sc;
    s.count = i + 1;
    return true;
}

inline fn query_objects(s: ObjectStore&, req_id: i64, class_filter: i64, alpha: i64, certainty: i64) -> SemanticReply {
    if req_id <= 0 || alpha < 0 || alpha > 100 || certainty < 0 || certainty > 100 {
        return SemanticReply { ok: false, rc: 1, req_id: req_id, matched: 0, top_score: 0 };
    }
    var m:   i64 = 0;
    var top: i64 = 0;
    for i in 0..s.count {
        if class_filter > 0 && s.class_id[(i) & 15] != class_filter { continue; }
        let sc = db_weaviate_core::hybrid_score(s.vec_sc[(i) & 15], s.kw_sc[(i) & 15], alpha);
        if sc >= certainty {
            m += 1;
            if sc > top { top = sc; }
        }
    }
    return SemanticReply { ok: true, rc: 0, req_id: req_id, matched: m, top_score: top };
}
