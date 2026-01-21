module hamming_encoder(
    input        clk,
    input        rst_n,
    input        data_in,
    input        start,
    output reg   data_out,
    output reg   ready
);

reg [3:0] info_bits;      // 存储4位信息位
reg [6:0] hamming_code;   // 7位汉明码
reg [3:0] counter;        // 控制计数器：0-3输入, 4计算, 5-11输出

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        counter     <= 0;
        info_bits   <= 4'b0;
        hamming_code<= 7'b0;
        data_out    <= 1'b0;
        ready       <= 1'b1;
    end 
    else begin
        if (start && ready) begin
            
            counter   <= 1;
            info_bits <= 4'b0;
            ready     <= 1'b0;
        end 
        else if (counter > 0) begin
            counter <= counter + 1;
            
            case (counter)
                // 输入
                1,2,3,4: begin
                    info_bits <= {info_bits[2:0], data_in};
                end
                
                // 计算校验位并构建汉明码
                5: begin
                    
                    hamming_code[6] <= info_bits[3];                // a6
                    hamming_code[5] <= info_bits[2];                // a5
                    hamming_code[4] <= info_bits[1];                // a4
                    hamming_code[3] <= info_bits[0];                // a3
                    hamming_code[2] <= info_bits[3] ^ info_bits[2] ^ info_bits[1];  // a2 = a6 ⊕ a5 ⊕ a4
                    hamming_code[1] <= info_bits[3] ^ info_bits[2] ^ info_bits[0];  // a1 = a6 ⊕ a5 ⊕ a3
                    hamming_code[0] <= info_bits[3] ^ info_bits[1] ^ info_bits[0];  // a0 = a6 ⊕ a4 ⊕ a3
                end
                
                // 输出阶段：串行输出7位汉明码
                6,7,8,9,10,11,12: begin
                    data_out <= hamming_code[12 - counter];  
                end
                
                // 复位并返回就绪状态
                13: begin
                    counter <= 0;
                    ready   <= 1'b1;
                end
            endcase
        end
    end
end

endmodule