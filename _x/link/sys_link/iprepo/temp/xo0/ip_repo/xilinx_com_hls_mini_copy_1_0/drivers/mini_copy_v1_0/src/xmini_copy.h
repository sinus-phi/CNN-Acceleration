// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.2 (64-bit)
// Tool Version Limit: 2025.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XMINI_COPY_H
#define XMINI_COPY_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xmini_copy_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XMini_copy_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XMini_copy;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XMini_copy_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XMini_copy_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XMini_copy_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XMini_copy_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XMini_copy_Initialize(XMini_copy *InstancePtr, UINTPTR BaseAddress);
XMini_copy_Config* XMini_copy_LookupConfig(UINTPTR BaseAddress);
#else
int XMini_copy_Initialize(XMini_copy *InstancePtr, u16 DeviceId);
XMini_copy_Config* XMini_copy_LookupConfig(u16 DeviceId);
#endif
int XMini_copy_CfgInitialize(XMini_copy *InstancePtr, XMini_copy_Config *ConfigPtr);
#else
int XMini_copy_Initialize(XMini_copy *InstancePtr, const char* InstanceName);
int XMini_copy_Release(XMini_copy *InstancePtr);
#endif

void XMini_copy_Start(XMini_copy *InstancePtr);
u32 XMini_copy_IsDone(XMini_copy *InstancePtr);
u32 XMini_copy_IsIdle(XMini_copy *InstancePtr);
u32 XMini_copy_IsReady(XMini_copy *InstancePtr);
void XMini_copy_Continue(XMini_copy *InstancePtr);
void XMini_copy_EnableAutoRestart(XMini_copy *InstancePtr);
void XMini_copy_DisableAutoRestart(XMini_copy *InstancePtr);

void XMini_copy_Set_n(XMini_copy *InstancePtr, u32 Data);
u32 XMini_copy_Get_n(XMini_copy *InstancePtr);
void XMini_copy_Set_in_r(XMini_copy *InstancePtr, u64 Data);
u64 XMini_copy_Get_in_r(XMini_copy *InstancePtr);
void XMini_copy_Set_out_r(XMini_copy *InstancePtr, u64 Data);
u64 XMini_copy_Get_out_r(XMini_copy *InstancePtr);

void XMini_copy_InterruptGlobalEnable(XMini_copy *InstancePtr);
void XMini_copy_InterruptGlobalDisable(XMini_copy *InstancePtr);
void XMini_copy_InterruptEnable(XMini_copy *InstancePtr, u32 Mask);
void XMini_copy_InterruptDisable(XMini_copy *InstancePtr, u32 Mask);
void XMini_copy_InterruptClear(XMini_copy *InstancePtr, u32 Mask);
u32 XMini_copy_InterruptGetEnabled(XMini_copy *InstancePtr);
u32 XMini_copy_InterruptGetStatus(XMini_copy *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
