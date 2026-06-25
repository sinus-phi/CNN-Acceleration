// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
// Tool Version Limit: 2025.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xmini_copy.h"

extern XMini_copy_Config XMini_copy_ConfigTable[];

#ifdef SDT
XMini_copy_Config *XMini_copy_LookupConfig(UINTPTR BaseAddress) {
	XMini_copy_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XMini_copy_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XMini_copy_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XMini_copy_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XMini_copy_Initialize(XMini_copy *InstancePtr, UINTPTR BaseAddress) {
	XMini_copy_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XMini_copy_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XMini_copy_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XMini_copy_Config *XMini_copy_LookupConfig(u16 DeviceId) {
	XMini_copy_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XMINI_COPY_NUM_INSTANCES; Index++) {
		if (XMini_copy_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XMini_copy_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XMini_copy_Initialize(XMini_copy *InstancePtr, u16 DeviceId) {
	XMini_copy_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XMini_copy_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XMini_copy_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

