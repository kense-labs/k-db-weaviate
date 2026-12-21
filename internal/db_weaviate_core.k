namespace db_weaviate_core;

import std;

inline fn hybrid_score(vec_score: i64, kw_score: i64, alpha: i64) -> i64 {
    return (vec_score * alpha + kw_score * (100 - alpha)) / 100;
}
