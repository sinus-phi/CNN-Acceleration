// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
// Tool Version Limit: 2025.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xhls_sobel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XHls_sobel_CfgInitialize(XHls_sobel *InstancePtr, XHls_sobel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XHls_sobel_Start(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XHls_sobel_IsDone(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XHls_sobel_IsIdle(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XHls_sobel_IsReady(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XHls_sobel_Continue(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XHls_sobel_EnableAutoRestart(XHls_sobel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XHls_sobel_DisableAutoRestart(XHls_sobel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_AP_CTRL, 0);
}

void XHls_sobel_Set_W(XHls_sobel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_W_DATA, Data);
}

u32 XHls_sobel_Get_W(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_W_DATA);
    return Data;
}

void XHls_sobel_Set_H(XHls_sobel *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_H_DATA, Data);
}

u32 XHls_sobel_Get_H(XHls_sobel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_H_DATA);
    return Data;
}

void XHls_sobel_Set_img_in(XHls_sobel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_IN_DATA, (u32)(Data));
    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_IN_DATA + 4, (u32)(Data >> 32));
}

u64 XHls_sobel_Get_img_in(XHls_sobel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_IN_DATA);
    Data += (u64)XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_IN_DATA + 4) << 32;
    return Data;
}

void XHls_sobel_Set_img_out(XHls_sobel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_OUT_DATA, (u32)(Data));
    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_OUT_DATA + 4, (u32)(Data >> 32));
}

u64 XHls_sobel_Get_img_out(XHls_sobel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_OUT_DATA);
    Data += (u64)XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IMG_OUT_DATA + 4) << 32;
    return Data;
}

void XHls_sobel_InterruptGlobalEnable(XHls_sobel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_GIE, 1);
}

void XHls_sobel_InterruptGlobalDisable(XHls_sobel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_GIE, 0);
}

void XHls_sobel_InterruptEnable(XHls_sobel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IER);
    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IER, Register | Mask);
}

void XHls_sobel_InterruptDisable(XHls_sobel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IER);
    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IER, Register & (~Mask));
}

void XHls_sobel_InterruptClear(XHls_sobel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_sobel_WriteReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_ISR, Mask);
}

u32 XHls_sobel_InterruptGetEnabled(XHls_sobel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_IER);
}

u32 XHls_sobel_InterruptGetStatus(XHls_sobel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XHls_sobel_ReadReg(InstancePtr->Control_BaseAddress, XHLS_SOBEL_CONTROL_ADDR_ISR);
}

