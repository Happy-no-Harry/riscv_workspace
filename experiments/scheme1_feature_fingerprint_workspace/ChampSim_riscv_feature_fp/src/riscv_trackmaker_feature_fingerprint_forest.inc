// Minimal scheme-1 classifier selected by search_minimal_fingerprint_forest.py.
namespace trackmaker_riscv_feature_fingerprint_forest {

trackmaker_load_class classify(const register_fingerprint& fp)
{
  if (!fp.valid) {
    return TRACKMAKER_LOAD_SIMPLE;
  }

  const auto load_count = count_bits6(fp.recent_load_mask);
  if (load_count == 0) {
    return TRACKMAKER_LOAD_AFFINE;
  }
  if (load_count == 1) {
    return TRACKMAKER_LOAD_DEP_1;
  }
  return TRACKMAKER_LOAD_DEP_DEEP;
}

} // namespace trackmaker_riscv_feature_fingerprint_forest
