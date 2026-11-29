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
// package org.allbinary.logic.java.number
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LongData : JObject
{
public:
   LongData jinit_LongData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int LongData_MAX_LONG_LENGTH;

void LongData_jclinit()
{
   static bool jdone = false;
      JString jtemp1;
      Long jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp2 = (Long { }).jinit_Long_1((Long_jclinit(), Long_MAX_VALUE));
    jtemp1 = jtemp2.toString();
    
   LongData_MAX_LONG_LENGTH = jtemp1.length();
}


