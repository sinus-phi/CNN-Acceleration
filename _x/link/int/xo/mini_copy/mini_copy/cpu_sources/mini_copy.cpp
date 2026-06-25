extern "C" void mini_copy(const int n, const int *in, int *out) {
#pragma HLS INTERFACE mode=m_axi port=in  bundle=gmem depth=1024 offset=slave
#pragma HLS INTERFACE mode=m_axi port=out bundle=gmem depth=1024 offset=slave
#pragma HLS INTERFACE mode=s_axilite port=n
#pragma HLS INTERFACE mode=s_axilite port=in
#pragma HLS INTERFACE mode=s_axilite port=out
#pragma HLS INTERFACE mode=s_axilite port=return
  for (int i = 0; i < n; ++i) {
#pragma HLS PIPELINE II=1
    out[i] = in[i];
  }
}
