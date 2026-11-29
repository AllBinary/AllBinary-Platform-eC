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
// package org.allbinary.logic.io.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"

public class AbPathData : JObject
{
public:
   JString EXTENSION_SEP;
   uint16 SEPARATORCHAR;
   JString SEPARATOR;

   void jfields_AbPathData()
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
    jtemp1 = CommonSeps_getInstance();
    this.EXTENSION_SEP = jtemp1.PERIOD;
    this.SEPARATORCHAR = ((uint16) '/');
    jtemp2 = CommonSeps_getInstance();
    this.SEPARATOR = jtemp2.FORWARD_SLASH;
   }
   AbPathData jinit_AbPathData_0()
   {
      jinit_JObject_0();
      jfields_AbPathData();
      {
      }
      return this;
   }
};

AbPathData AbPathData_instance;

void AbPathData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbPathData_instance = (AbPathData { }).jinit_AbPathData_0();
}

AbPathData AbPathData_getInstance()
{
        return (AbPathData_jclinit(), AbPathData_instance);
}


