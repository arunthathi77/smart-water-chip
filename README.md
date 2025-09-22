  PROJECT TITLE : MULTI-PARAMETER WATER QUALITY MEASUREMENT AND MONITOR

  ABSTRACT : This project involves the design and implementation of a custom VLSI chip to create a highly integrated, low-power system for measuring and monitoring key water parameters. The chip interfaces with multiple sensors to collect data on water quality (TDS, pH, Turbidity), temperature, and flow rate, providing a compact and efficient solution for various applications, from household use to industrial monitoring.


 REPOSITORY PATH :
 [Repository Path](https://github.com/user-attachments/assets/2d31d4ae-330e-425a-8503-e28212eda317)

smart-water-chip/
│── src/
│   ├── microwatt_core.vhdl
│   ├── water_sensor_interface.vhdl
│   ├── top_module.vhdl
│── tb/
│   ├── tb_microwatt.vhdl
│   ├── tb_water_sensor.vhdl
│── sw/
│   ├── main.c
│   ├── uart.c
│── openlane/
│   ├── config.tcl
│   ├── user_project_wrapper.v
│── docs/
│   ├── README.md
│   ├── block_diagram.png
