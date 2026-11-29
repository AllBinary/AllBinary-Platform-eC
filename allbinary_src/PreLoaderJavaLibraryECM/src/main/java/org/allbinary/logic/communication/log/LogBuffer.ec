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
import "LogUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "Log"

public class LogBuffer : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList logEntryVector;

   void jfields_LogBuffer()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LogBuffer jinit_LogBuffer_0()
   {
      jinit_JObject_0();
      jfields_LogBuffer();
      {
        this.logEntryVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void add(Log log)
   {
        this.logEntryVector.add(log);
   }
   virtual void logAll()
   {
        int size;
        size = this.logEntryVector.size();
        { int index; for (index = 0; index < size; index++) {
            Log log;
            log = ((Log)(this.logEntryVector.get_(index)));
            this.logUtil.putL(log);
        } }
   }
};


void LogBuffer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


