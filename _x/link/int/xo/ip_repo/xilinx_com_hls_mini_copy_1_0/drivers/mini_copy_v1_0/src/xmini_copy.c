// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
// Tool Version Limit: 2025.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xmini_copy.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XMini_copy_CfgInitialize(XMini_copy *InstancePtr, XMini_copy_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XMini_copy_Start(XMini_copy *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL) & 0x80;
    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XMini_copy_IsDone(XMini_copy *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XMini_copy_IsIdle(XMini_copy *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XMini_copy_IsReady(XMini_copy *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XMini_copy_Continue(XMini_copy *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL) & 0x80;
    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XMini_copy_EnableAutoRestart(XMini_copy *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XMini_copy_DisableAutoRestart(XMini_copy *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_AP_CTRL, 0);
}

void XMini_copy_Set_n(XMini_copy *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_N_DATA, Data);
}

u32 XMini_copy_Get_n(XMini_copy *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_N_DATA);
    return Data;
}

void XMini_copy_Set_in_r(XMini_copy *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IN_R_DATA, (u32)(Data));
    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IN_R_DATA + 4, (u32)(Data >> 32));
}

u64 XMini_copy_Get_in_r(XMini_copy *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IN_R_DATA);
    Data += (u64)XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IN_R_DATA + 4) << 32;
    return Data;
}

void XMini_copy_Set_out_r(XMini_copy *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_OUT_R_DATA, (u32)(Data));
    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_OUT_R_DATA + 4, (u32)(Data >> 32));
}

u64 XMini_copy_Get_out_r(XMini_copy *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_OUT_R_DATA);
    Data += (u64)XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_OUT_R_DATA + 4) << 32;
    return Data;
}

void XMini_copy_InterruptGlobalEnable(XMini_copy *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_GIE, 1);
}

void XMini_copy_InterruptGlobalDisable(XMini_copy *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_GIE, 0);
}

void XMini_copy_InterruptEnable(XMini_copy *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IER);
    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IER, Register | Mask);
}

void XMini_copy_InterruptDisable(XMini_copy *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IER);
    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IER, Register & (~Mask));
}

void XMini_copy_InterruptClear(XMini_copy *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XMini_copy_WriteReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_ISR, Mask);
}

u32 XMini_copy_InterruptGetEnabled(XMini_copy *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_IER);
}

u32 XMini_copy_InterruptGetStatus(XMini_copy *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XMini_copy_ReadReg(InstancePtr->Control_BaseAddress, XMINI_COPY_CONTROL_ADDR_ISR);
}

