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

public class JvmStatisticsData : JObject
{
public:
   JvmStatisticsData jinit_JvmStatisticsData_0()
   {
      {
        jinit_JObject_0();
      }
      return this;
   }
};

JString JvmStatisticsData_JVM_STATISTICS;
JString JvmStatisticsData_NAME;
JString JvmStatisticsData_TOTAL_MEMORY_BYTES;
JString JvmStatisticsData_TOTAL_MEMORY_KILOBYTES;
JString JvmStatisticsData_TOTAL_MEMORY_MEGABYTES;
JString JvmStatisticsData_FREE_MEMORY_BYTES;
JString JvmStatisticsData_FREE_MEMORY_KILOBYTES;
JString JvmStatisticsData_FREE_MEMORY_MEGABYTES;
JString JvmStatisticsData_MAX_MEMORY_BYTES;
JString JvmStatisticsData_MAX_MEMORY_KILOBYTES;
JString JvmStatisticsData_MAX_MEMORY_MEGABYTES;
JString JvmStatisticsData_NUMBER_OF_THREADS;

void JvmStatisticsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   JvmStatisticsData_JVM_STATISTICS = JR_lit("JVM_STATISTICS_");
   
   JvmStatisticsData_NAME = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("NAME")));
   
   JvmStatisticsData_TOTAL_MEMORY_BYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("TOTAL_MEMORY_BYTES")));
   
   JvmStatisticsData_TOTAL_MEMORY_KILOBYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("TOTAL_MEMORY_KILOBYTES")));
   
   JvmStatisticsData_TOTAL_MEMORY_MEGABYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("TOTAL_MEMORY_MEGABYTES")));
   
   JvmStatisticsData_FREE_MEMORY_BYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("FREE_MEMORY_BYTES")));
   
   JvmStatisticsData_FREE_MEMORY_KILOBYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("FREE_MEMORY_KILOBYTES")));
   
   JvmStatisticsData_FREE_MEMORY_MEGABYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("FREE_MEMORY_MEGABYTES")));
   
   JvmStatisticsData_MAX_MEMORY_BYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("MAX_MEMORY_BYTES")));
   
   JvmStatisticsData_MAX_MEMORY_KILOBYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("MAX_MEMORY_KILOBYTES")));
   
   JvmStatisticsData_MAX_MEMORY_MEGABYTES = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("MAX_MEMORY_MEGABYTES")));
   
   JvmStatisticsData_NUMBER_OF_THREADS = JR_concat(JR_ofString((JvmStatisticsData_jclinit(), JvmStatisticsData_JVM_STATISTICS)), JR_ofString(JR_lit("NUMBER_OF_THREADS")));
}


