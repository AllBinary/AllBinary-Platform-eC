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
import "JvmStatistics"
import "TableMappingInterface"
import "StdUtil"
import "HashMap"
import "JvmStatisticsData"
import "BasicArrayListD"
import "BasicArrayList"

public class JvmStatisticsMapping : JvmStatistics
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JvmStatistics::jimplements(jname);
   }
   JvmStatisticsMapping jinit_JvmStatisticsMapping_0()
   {
      {
        jinit_JvmStatistics_0();
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_FREE_MEMORY_BYTES), this.getFreeMemoryBytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_FREE_MEMORY_KILOBYTES), this.getFreeMemoryKilobytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_FREE_MEMORY_MEGABYTES), this.getFreeMemoryMegabytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_MAX_MEMORY_BYTES), this.getMaxMemoryBytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_MAX_MEMORY_KILOBYTES), this.getMaxMemoryKilobytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_MAX_MEMORY_MEGABYTES), this.getMaxMemoryMegabytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_NUMBER_OF_THREADS), this.getNumberOfThreadsString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_TOTAL_MEMORY_BYTES), this.getTotalMemoryBytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_TOTAL_MEMORY_KILOBYTES), this.getTotalMemoryKilobytesString());
        hashMap.put((JvmStatisticsData_jclinit(), JvmStatisticsData_TOTAL_MEMORY_MEGABYTES), this.getTotalMemoryMegabytesString());
        return hashMap;
   }
   virtual JObject getKey()
   {
        return (JvmStatisticsData_jclinit(), JvmStatisticsData_NAME);
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(this.getFreeMemoryBytesString());
        vector.add(this.getFreeMemoryKilobytesString());
        vector.add(this.getFreeMemoryMegabytesString());
        vector.add(this.getMaxMemoryBytesString());
        vector.add(this.getMaxMemoryKilobytesString());
        vector.add(this.getMaxMemoryMegabytesString());
        vector.add(this.getNumberOfThreadsString());
        vector.add(this.getTotalMemoryBytesString());
        vector.add(this.getTotalMemoryKilobytesString());
        vector.add(this.getTotalMemoryMegabytesString());
        return vector;
   }
};


void JvmStatisticsMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


