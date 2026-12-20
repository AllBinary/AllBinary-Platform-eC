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
import "RecordComparator"

public class NullRecordComparator : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RecordComparator") || JObject::jimplements(jname);
   }

   NullRecordComparator jinit_NullRecordComparator_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int compare_2_byteAbyteA(char * rec1, char * rec2)
   {
        return 0;
   }
};

NullRecordComparator NullRecordComparator_NULL_RECORD_COMPARATOR;

void NullRecordComparator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRecordComparator_NULL_RECORD_COMPARATOR = (NullRecordComparator { }).jinit_NullRecordComparator_0();
}


