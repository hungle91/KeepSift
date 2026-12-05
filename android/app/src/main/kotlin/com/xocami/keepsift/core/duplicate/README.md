DuplicateEngine: exact and similar stages, grouping, recommender (§5.3).

- `DHash.kt`: the dHash function for stage 2.
- `Sharpness.kt`: sharpness and brightness of a thumbnail.
- `ExactGroupFinder.kt`: stage 1, byte-identical photos by SHA-1.
- `ThumbnailHasher.kt`: stage 2 steps 1–2, dHash, sharpness and brightness from thumbnails into `hash_cache`.
- `SimilarGroups.kt`: stage 2 steps 4–5, the pair rules and the capped grouping both scan modes share.
- `BurstGroupFinder.kt`: stage 2 step 3 for the standard scan, burst groups within the time window.
- `Recommender.kt`: the keeper of a group and its reason code and params (§5.3 GroupBuilder + Recommender).
