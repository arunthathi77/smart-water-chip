# Smart Water Quality Chip

This project implements a **Smart Water Quality Monitoring Chip** using the **Microwatt POWER CPU Core**. The chip integrates multiple water quality sensors with digital interfaces and transmits results using **UART**.

---

## 🚀 Features
- Measures **TDS** (Total Dissolved Solids)  
- Monitors **pH levels**  
- Detects **Water Flow Rate**  
- Tracks **Temperature**  
- Uses **Microwatt Core** as the CPU  
- **UART TX** for easy data output  
- FPGA/ASIC-ready design in **VHDL**  

---

## 🏗️ Block Diagram

```
+-------------+   +-------------+   +-----------+   +--------+
|   Sensors   |-->| Microwatt   |-->|  UART TX  |-->| Output |
| (TDS, pH,   |   |   Core      |   |           |   |        |
| Flow, Temp) |   |             |   |           |   |        |
+-------------+   +-------------+   +-----------+   +--------+
```

---

## 📐 Chip Layout (Concept)

```
+--------------------------------------------------+
|                SMART WATER CHIP                  |
|                                                  |
|   [TDS IN] [PH IN] [FLOW IN] [TEMP IN]           |
|                                                  |
|   +------------------------------------------+   |
|   | Sensor Interfaces + Microwatt Core + UART|   |
|   +------------------------------------------+   |
|                                                  |
|   [CLK] [RESET]   [VDD] [GND]   [UART OUT]       |
+--------------------------------------------------+
```

---

## 📂 Repository Structure

```
/src  
   |-- microwatt_core.vhdl  
   |-- tds_sensor_interface.vhdl  
   |-- ph_sensor_interface.vhdl  
   |-- flow_sensor_interface.vhdl  
   |-- temp_sensor_interface.vhdl  
   |-- uart_tx.vhdl  
   |-- top_module.vhdl  

/testbench  
   |-- tb_top_module.vhdl  

/docs  
   |-- block_diagram.png  
   |-- chip_layout.png  
   |-- project_report.pdf  
```

---

## 🛠️ Tools Used
- **VHDL** for design  
- **GHDL / ModelSim** for simulation  
- **Vivado / Quartus** for FPGA synthesis  
- **Python / C** for UART data parsing  

---

## 🎯 Applications
- Drinking water quality monitoring  
- Smart irrigation  
- Industrial water treatment plants  
- Environmental monitoring  

---

## 📌 How to Run
1. Clone this repository:  
   ```bash
   git clone https://github.com/your-username/smart-water-chip.git
   cd smart-water-chip
   ```
2. Open `src/` in your FPGA/VHDL tool (Vivado/ModelSim).  
3. Compile and simulate `top_module.vhdl`.  
4. Run testbench:  
   ```bash
   ghdl -a src/*.vhdl testbench/tb_top_module.vhdl
   ghdl -r tb_top_module --wave=wave.ghw
   ```
5. View results in GTKWave.  

---

## 👥 Contributors
- [Your Name] – Hardware & VHDL Design  
- [Your Name] – Documentation  
