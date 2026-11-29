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
// package org.allbinary.logic.communication.java.vm.stats
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class JvmStatistics : JObject
{
public:
   Runtime runtime;
   JvmStatistics jinit_JvmStatistics_0()
   {
      jinit_JObject_0();
      {
        this.runtime = Runtime_getRuntime();
      }
      return this;
   }
   virtual int64 getFreeMemoryBytes()
   {
        return this.runtime.freeMemory();
   }
   virtual int64 getFreeMemoryKilobytes()
   {
        return this.getFreeMemoryBytes() / 1024LL;
   }
   virtual int64 getFreeMemoryMegabytes()
   {
        return this.getFreeMemoryKilobytes() / 1024LL;
   }
   virtual int64 getMaxMemoryBytes()
   {
        return this.runtime.maxMemory();
   }
   virtual int64 getMaxMemoryKilobytes()
   {
        return this.getMaxMemoryBytes() / 1024LL;
   }
   virtual int64 getMaxMemoryMegabytes()
   {
        return this.getMaxMemoryKilobytes() / 1024LL;
   }
   virtual int64 getTotalMemoryBytes()
   {
        return this.runtime.totalMemory();
   }
   virtual int64 getTotalMemoryKilobytes()
   {
        return this.getTotalMemoryBytes() / 1024LL;
   }
   virtual int64 getTotalMemoryMegabytes()
   {
        return this.getTotalMemoryKilobytes() / 1024LL;
   }
   virtual Long getFreeMemoryBytesLong()
   {
        return (Long { }).jinit_Long_1(this.getFreeMemoryBytes());
   }
   virtual Long getFreeMemoryKilobytesLong()
   {
        return (Long { }).jinit_Long_1(this.getFreeMemoryKilobytes());
   }
   virtual Long getFreeMemoryMegabytesLong()
   {
        return (Long { }).jinit_Long_1(this.getFreeMemoryMegabytes());
   }
   virtual Long getMaxMemoryBytesLong()
   {
        return (Long { }).jinit_Long_1(this.getMaxMemoryBytes());
   }
   virtual Long getMaxMemoryKilobytesLong()
   {
        return (Long { }).jinit_Long_1(this.getMaxMemoryKilobytes());
   }
   virtual Long getMaxMemoryMegabytesLong()
   {
        return (Long { }).jinit_Long_1(this.getMaxMemoryMegabytes());
   }
   virtual Long getTotalMemoryBytesLong()
   {
        return (Long { }).jinit_Long_1(this.getTotalMemoryBytes());
   }
   virtual Long getTotalMemoryKilobytesLong()
   {
        return (Long { }).jinit_Long_1(this.getTotalMemoryKilobytes());
   }
   virtual Long getTotalMemoryMegabytesLong()
   {
        return (Long { }).jinit_Long_1(this.getTotalMemoryMegabytes());
   }
   virtual JString getFreeMemoryBytesString()
   {
      Long jtemp1;
        jtemp1 = this.getFreeMemoryBytesLong();
        return jtemp1.toString();
   }
   virtual JString getFreeMemoryKilobytesString()
   {
      Long jtemp2;
        jtemp2 = this.getFreeMemoryKilobytesLong();
        return jtemp2.toString();
   }
   virtual JString getFreeMemoryMegabytesString()
   {
      Long jtemp3;
        jtemp3 = this.getFreeMemoryMegabytesLong();
        return jtemp3.toString();
   }
   virtual JString getMaxMemoryBytesString()
   {
      Long jtemp4;
        jtemp4 = this.getMaxMemoryBytesLong();
        return jtemp4.toString();
   }
   virtual JString getMaxMemoryKilobytesString()
   {
      Long jtemp5;
        jtemp5 = this.getMaxMemoryKilobytesLong();
        return jtemp5.toString();
   }
   virtual JString getMaxMemoryMegabytesString()
   {
      Long jtemp6;
        jtemp6 = this.getMaxMemoryMegabytesLong();
        return jtemp6.toString();
   }
   virtual JString getTotalMemoryBytesString()
   {
      Long jtemp7;
        jtemp7 = this.getTotalMemoryBytesLong();
        return jtemp7.toString();
   }
   virtual JString getTotalMemoryKilobytesString()
   {
      Long jtemp8;
        jtemp8 = this.getTotalMemoryKilobytesLong();
        return jtemp8.toString();
   }
   virtual JString getTotalMemoryMegabytesString()
   {
      Long jtemp9;
        jtemp9 = this.getTotalMemoryMegabytesLong();
        return jtemp9.toString();
   }
   virtual int64 getNumberOfThreads()
   {
        return ((int64) Thread_activeCount());
   }
   virtual Long getNumberOfThreadsLong()
   {
        return (Long { }).jinit_Long_1(this.getNumberOfThreads());
   }
   virtual JString getNumberOfThreadsString()
   {
      Long jtemp10;
        jtemp10 = this.getNumberOfThreadsLong();
        return jtemp10.toString();
   }
   virtual void collectGarbage()
   {
        this.runtime.gc();
   }
};


void JvmStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


