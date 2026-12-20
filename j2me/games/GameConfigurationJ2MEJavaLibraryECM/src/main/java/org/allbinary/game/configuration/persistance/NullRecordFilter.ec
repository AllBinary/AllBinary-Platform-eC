/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.configuration.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RecordFilter"

public class NullRecordFilter : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RecordFilter") || JObject::jimplements(jname);
   }

   NullRecordFilter jinit_NullRecordFilter_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool matches_1_byteA(char * candidate)
   {
        return true;
   }
};

NullRecordFilter NullRecordFilter_NULL_RECORD_FILTER;

void NullRecordFilter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRecordFilter_NULL_RECORD_FILTER = (NullRecordFilter { }).jinit_NullRecordFilter_0();
}


