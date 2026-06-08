---
title: "Deebul Nair"
author: "Senior Linux SPS & Robotics Automation Engineer"
geometry: margin=0.5in
fontfamily: libertinus
fontsize: 10pt
---

\begin{center}
\faEnvelope\ \href{mailto:deebuls@gmail.com}{deebuls@gmail.com} \quad
\faPhone\ \href{tel:+4917676949162}{(+49) 176 76949162} \quad
\faMapMarker\ \href{tel:+4917676949162}{Germany} \quad
\faLinkedin\ \href{https://linkedin.com/in/deebulnair}{linkedin.com/in/deebulnair} \quad
\faGithub\ \href{https://github.com/deebuls}{github.com/deebuls}
\end{center}

# Professional Summary
Results-driven **Senior Linux SPS & Robotics Automation Engineer** with 10+ years of expertise designing, developing, and deploying real-time industrial software architectures. Expert in bridging traditional industrial automation with modern robotics infrastructure, specializing in custom **Linux-based PLC driver development, fieldbus interfaces (CAN, Modbus, Profinet), and ROS/ROS2 architectures**. Proactive developer with deep hands-on expertise spanning multiple hardware ecosystems, including **Wago, Phoenix Contact PLCnext, and Siemens TIA Portal**, enabling robust control loops and scalable software integration for autonomous mobile systems.

---

# Technical Skills

**SPS & Industrial Automation:** Wago PLC, Phoenix Contact PLCnext, Siemens TIA Portal, Step 7, IEC 61131-3 (ST, LD), CODESYS, Fieldbus Protocols (CAN, CANopen, Profinet, Modbus TCP)  
**Robotics Frameworks:** ROS/ROS2, ros\_navigation/nav2, MoveIt, SMACH, Behaviour Tree  
**Programming Languages:** C, C++11/14/17, Python, Structured Text (ST)  
**Linux Embedded & Drivers:** Kernel Module Development, Custom Linux Drivers, Real-time Patches (PREEMPT_RT), Wind River Linux, ARM, PowerPC, I2C, SPI  
**Computer Vision & ML:** PyTorch, Tensorflow, OpenVINO, OpenCV, Point Cloud Library (PCL)  
**Tools & DevOps:** Docker, Kubernetes, Git, GitHub Actions, CMake, IBM Rational DOORS, Jira  
**Safety & Standards:** ISO 26262, DO-178B/C, FMEA Reliability Engineering, ARINC 822

---

# Professional Experience

## Senior Linux SPS & Robotics Programmer | ST Engineering Applied Solutions | 2022 – Present

### Overview
Core member of an agile robotics team responsible for architecting and deploying the real-time Linux middleware and industrial PLC interfaces enabling autonomous navigation of heavy mobile robot platforms.

### Key Responsibilities
- Architect and maintain real-time Linux base images and low-level drivers bridging onboard hardware controllers with modern ROS2 stacks.
- Establish high-speed, reliable fieldbus communication pipelines and hardware-in-the-loop (HIL) testing workflows to ensure low-latency control loops.
- Refactor legacy systems to modern real-time paradigms, reducing system overhead and stabilizing hardware timing constraints.

### Key Projects & Technical Contributions
**Autonomous Robot SPS Integration**
- Integrated **Wago Linux-based SPS/PLC controllers** to govern physical safety, power systems, and physical execution on an autonomous mobile robot.
- Developed and maintained custom **SPS software modules** written in Structured Text (ST) for rapid, deterministic digital/analog I/O conversion.
- Designed and implemented a low-level **CAN/CANopen interface** to seamlessly transmit high-frequency motor feedback and actuation data to the host controller.

**Industrial ROS2 Driver Architecture**
- Architected and implemented a high-performance **SPS-to-ROS2 hardware driver** from scratch, exposing low-level PLC register states directly to ROS2 nodes.
- Reduced communications latency between the industrial PLC layer and autonomous navigation stacks (Nav2) via asynchronous socket communication and message serialization.

**Infrastructure Modernization & Drivers**
- Implemented custom Linux-based communication libraries for system controllers, enabling reliable serial, I2C, and network connectivity.
- Orchestrated the migration of distributed robot infrastructure from ROS1 to ROS2, refactoring core hardware abstract layers.
- Built custom AWS VPN-based fleet management infrastructure supporting secure remote telemetry, diagnostics, and containerized over-the-air updates.

---

## Senior Automation & Robotics Developer | Bonn-Rhein-Sieg University of Applied Sciences | 2018 – 2022

### Overview
Technical lead and software developer for the Sesame Project, responsible for architecting advanced perception and industrial interface solutions for autonomous research and industrial mobile platforms.

### Key Responsibilities
- Led cross-functional engineering teams from technical requirements gathering through to final multi-platform deployment.
- Managed system architecture reviews, codebase maintenance, and edge-device hardware configurations for heterogeneous fleets.

### Key Projects & Technical Contributions
**PLCnext & ROS Interface Engineering**
- Integrated **Phoenix Contact PLCnext** controllers running Linux to act as the real-time control layer for autonomous robotic arms and mobile bases.
- Engineered a custom interface layer bridging **PLCnext eHMI / Global Data Space (GDS)** with **ROS architecture**, allowing deterministic motion execution commands to bypass typical OS jitter.
- Configured real-time execution environments on the PLCnext platform to monitor safety fields and handle fast-fail conditions.

**Embedded AI & Uncertainty-Aware Perception**
- Architected an end-to-end pipeline for compiling and optimizing deep learning models (YOLOv8, ResNet) on edge TPUs and spatial cameras (Google Coral, Movidius, OAK-D).
- Developed deterministic uncertainty estimation architectures for deep neural networks to safely inform robot behavioral state-machines (SMACH, Behavior Trees) under ambiguous environmental conditions.
- Maintained university open-source repositories, acting as an administrator for distributed multi-robot testing platforms.

---

## Embedded Systems & PLC Engineer | Rockwell Collins | 2010 – 2014

### Overview
Embedded software engineer responsible for developing safety-critical communication infrastructure and deterministic integration components for the Airbus A350 smart router system.

### Key Responsibilities
- Developed certified, high-reliability software modules compliant with strict DO-178B/DO-178C aviation software engineering standards.
- Authored traceably linked requirements in IBM Rational DOORS and modeled object architectures utilizing UML.

### Key Projects & Technical Contributions
**Industrial Siemens TIA Integration**
- Configured and deployed **Siemens TIA Portal PLCs** (S7-1200/S7-1500) within test stands to automate physical hardware-in-the-loop (HIL) testing of avionics router systems.
- Programmed custom diagnostic logic block segments within TIA Portal to stress-test communication interfaces and simulate edge-case network constraints.

**Linux Embedded Development & Driver Design**
- Developed custom Linux device drivers for FPGA-mapped interfaces targeting the PowerPC MPC8572 hardware architecture.
- Implemented core I2C protocol handlers for PCA9555 GPIO expanders and established custom Board Support Packages (BSPs) utilizing Wind River Linux.
- Engineered protocol handlers and robust state-machines to manage multiple data interfaces (LAN, WLAN, GSM, SATCOM) requiring automatic high-speed failovers.

---

# Education

### Master of Science in Autonomous Systems
**Bonn-Rhein-Sieg University of Applied Sciences** | Sankt Augustin, Germany | 2017

### Post Graduate Diploma in Embedded Systems Design
**Centre for Development of Advanced Computing** | Hyderabad, India | 2010

### Bachelor of Technology in Electronics and Communication Engineering
**Xavier's Institute of Technology (Mumbai University)** | Mumbai, India | 2009

---

# Publications & Open Source

## **Publications:**
- **D. Nair**, N. Hochgeschwender, M. Olivares-Mendez, "**Maximum Likelihood Uncertainty Estimation: Robustness to Outliers**", in SafeAI 2022 (AAAI 2022).
- A. Padalkar, ... **D. Nair**, et al., "**b-it-bots: Our Approach for Autonomous Robotics in Industrial Environments**", RoboCup International Symposium, 2019.
- K. Jeeveswaran, M. Muthuraja, **D. Nair**, and P. G. Plöger, "**Using Active Learning for Assisted Short Answer Grading**" in ICML Workshop, 2020.

## **Open Source Contributions:**
- **b-it-bots** (ROS-based software architecture for youBot industrial mobile robot) - Contributor and Administrator.
- **sa\_tool\_python** (Python-based tool for fault diagnosis in robots) - Contributor and Maintainer.

---

# Awards & Recognition

- **1st place** in Robocup@work: RoboCup 2019, Sydney, Australia
- **1st place** in Robocup@work: German Open 2019, Magdeburg, Germany
