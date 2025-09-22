module user_project_wrapper (
    input  wire clk,
    input  wire resetn,
    input  wire [7:0] water_sensor_data,
    input  wire       water_sensor_valid,
    output wire       uart_tx
);

    // Instantiate top module from VHDL (synthesized as Verilog)
    top_module u_top (
        .clk(clk),
        .resetn(resetn),
        .sensor_data(water_sensor_data),
        .sensor_valid(water_sensor_valid),
        .uart_tx(uart_tx)
    );

endmodule
