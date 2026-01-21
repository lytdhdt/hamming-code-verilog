module hamming_decoder(
    input        clk,
    input        rst_n,
    input        data_in,
    input        start,
    output reg   data_out,
    output reg   ready,
    output reg   error
);

// 状态定义
localparam IDLE          = 2'b00;
localparam SHIFT_IN      = 2'b01;
localparam CALC_SYNDROME = 2'b10;
localparam SHIFT_OUT     = 2'b11;

reg [1:0]   state;
reg [1:0]   next_state;
reg [6:0]   received_code;
reg [3:0]   corrected_info;
reg [2:0]   bit_counter;
reg [2:0]   syndrome;

// 状态寄存器
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
    end 
    else begin
        state <= next_state;
    end
end

// 下一状态逻辑
always @(*) begin
    case (state)
        IDLE:          next_state = (start) ? SHIFT_IN : IDLE;
        SHIFT_IN:      next_state = (bit_counter == 6) ? CALC_SYNDROME : SHIFT_IN;
        CALC_SYNDROME: next_state = SHIFT_OUT;
        SHIFT_OUT:     next_state = (bit_counter == 3) ? IDLE : SHIFT_OUT;
        default:       next_state = IDLE;
    endcase
end

// 输出和数据处理逻辑
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        received_code  <= 7'b0;
        corrected_info <= 4'b0;
        bit_counter    <= 3'b0;
        data_out       <= 1'b0;
        ready          <= 1'b1;
        error          <= 1'b0;
        syndrome       <= 3'b0;
    end 
    else begin
        case (state)
            IDLE: begin
                ready       <= 1'b1;
                bit_counter <= 3'b0;
                data_out    <= 1'b0;
                if (start) begin
                    ready        <= 1'b0;
                    received_code<= 7'b0;
                end
            end
            
            SHIFT_IN: begin
                received_code <= {received_code[5:0], data_in};
                bit_counter   <= bit_counter + 1;
            end
            
            CALC_SYNDROME: begin
                // 计算校正子
                syndrome[2] <= received_code[6] ^ received_code[5] ^ received_code[4] ^ received_code[2];  // S1
                syndrome[1] <= received_code[6] ^ received_code[5] ^ received_code[3] ^ received_code[1];  // S2
                syndrome[0] <= received_code[6] ^ received_code[4] ^ received_code[3] ^ received_code[0];  // S3
                
                // 错误纠正
                case (syndrome)
                    3'b001: begin received_code[0] <= ~received_code[0]; error <= 1'b1; end
                    3'b010: begin received_code[1] <= ~received_code[1]; error <= 1'b1; end
                    3'b100: begin received_code[2] <= ~received_code[2]; error <= 1'b1; end
                    3'b011: begin received_code[3] <= ~received_code[3]; error <= 1'b1; end
                    3'b101: begin received_code[4] <= ~received_code[4]; error <= 1'b1; end
                    3'b110: begin received_code[5] <= ~received_code[5]; error <= 1'b1; end
                    3'b111: begin received_code[6] <= ~received_code[6]; error <= 1'b1; end
                    default: error <= 1'b0;
                endcase
                
                // 提取纠正后的信息位
                corrected_info <= received_code[6:3];
                bit_counter    <= 3'b0;
            end
            
            SHIFT_OUT: begin
                // 直接输出corrected_info的位，确保4位都输出
                case (bit_counter)
                    0: data_out <= corrected_info[3];  // 第1位
                    1: data_out <= corrected_info[2];  // 第2位
                    2: data_out <= corrected_info[1];  // 第3位
                    3: data_out <= corrected_info[0];  // 第4位
                    default: data_out <= 1'b0;
                endcase
                bit_counter <= bit_counter + 1;
                
                if (bit_counter == 3) begin
                    ready <= 1'b1;
                end
            end
            
            default: begin
               
            end
        endcase
    end
end

endmodule