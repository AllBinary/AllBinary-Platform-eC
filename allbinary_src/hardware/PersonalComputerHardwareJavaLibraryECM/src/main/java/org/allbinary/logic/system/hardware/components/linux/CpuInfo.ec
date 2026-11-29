/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CpuInfo : JObject
{
public:
   JString name;
   CpuInfo jinit_CpuInfo_1(JString name)
   {
      jinit_JObject_0();
      {
        this.name = name;
      }
      return this;
   }
   virtual JString toString()
   {
        return this.name;
   }
};

CpuInfo CpuInfo_PROCESSOR;
CpuInfo CpuInfo_VENDORID;
CpuInfo CpuInfo_CPUFAMILY;
CpuInfo CpuInfo_MODEL;
CpuInfo CpuInfo_MODELNAME;
CpuInfo CpuInfo_STEPPING;
CpuInfo CpuInfo_CPUMHZ;
CpuInfo CpuInfo_CACHESIZE;
CpuInfo CpuInfo_FDIVBUG;
CpuInfo CpuInfo_HLTBUG;
CpuInfo CpuInfo_F00FBUG;
CpuInfo CpuInfo_COMABUG;
CpuInfo CpuInfo_FPU;
CpuInfo CpuInfo_FPUEXCEPTION;
CpuInfo CpuInfo_CPUIDLEVEL;
CpuInfo CpuInfo_WP;
CpuInfo CpuInfo_FLAGS;
CpuInfo CpuInfo_BOGOMIPS;

void CpuInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CpuInfo_PROCESSOR = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("processor"));
   
   CpuInfo_VENDORID = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("vendor_id"));
   
   CpuInfo_CPUFAMILY = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("cpu family"));
   
   CpuInfo_MODEL = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("model"));
   
   CpuInfo_MODELNAME = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("model name"));
   
   CpuInfo_STEPPING = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("stepping"));
   
   CpuInfo_CPUMHZ = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("cpu MHz"));
   
   CpuInfo_CACHESIZE = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("cache size"));
   
   CpuInfo_FDIVBUG = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("fdiv_bug"));
   
   CpuInfo_HLTBUG = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("hlt_bug"));
   
   CpuInfo_F00FBUG = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("f00f_bug"));
   
   CpuInfo_COMABUG = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("coma_bug"));
   
   CpuInfo_FPU = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("fpu"));
   
   CpuInfo_FPUEXCEPTION = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("fpu_exception"));
   
   CpuInfo_CPUIDLEVEL = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("cache size"));
   
   CpuInfo_WP = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("yes"));
   
   CpuInfo_FLAGS = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("flags"));
   
   CpuInfo_BOGOMIPS = (CpuInfo { }).jinit_CpuInfo_1(JR_lit("bogomips"));
}


