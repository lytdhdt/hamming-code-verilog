module hamming_top(
    input        clk,
    input        rst_n,
    input        data_in,
    input        encode_start,
    input        decode_start,
    output       encoded_data,
    output       decoded_data,
    output       encoder_ready,
    output       decoder_ready,
    output       error_detected
);

// 编码器实例化
hamming_encoder encoder_inst(
    .clk      (clk),
    .rst_n    (rst_n),
    .data_in  (data_in),
    .start    (encode_start),
    .data_out (encoded_data),
    .ready    (encoder_ready)
);

// 译码器实例化
hamming_decoder decoder_inst(
    .clk      (clk),
    .rst_n    (rst_n),
    .data_in  (encoded_data),
    .start    (decode_start),
    .data_out (decoded_data),
    .ready    (decoder_ready),
    .error    (error_detected)
);

endmodule