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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbPathData"

public class LogData : JObject
{
public:
   int64 MAX;
   JString extension;
   JString backupFileExt;
   JString ALLBINARY;
   JString NAME;
   JString DESCRIPTION;

   void jfields_LogData()
   {
      AbPathData jtemp1;
      AbPathData jtemp2;
    this.MAX = 5000000LL;
    this.extension = JR_lit("log");
    jtemp1 = AbPathData_getInstance();
    jtemp2 = AbPathData_getInstance();
    this.backupFileExt = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp1.EXTENSION_SEP), JR_ofString(JR_lit("bak")))), JR_ofString(jtemp2.EXTENSION_SEP))), JR_ofString(JR_lit("txt")));
    this.ALLBINARY = JR_lit("allbinary");
    this.NAME = JR_lit("LOG_NAME");
    this.DESCRIPTION = JR_lit("LOG_DESCRIPTION");
   }

   LogData jinit_LogData_0()
   {
      jinit_JObject_0();
      jfields_LogData();
      return this;
   }
};


void LogData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


