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
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"
import "CommonPhoneStrings"

public class MathData : JObject
{
public:
   JString EQUALS;
   JString PLUS;
   JString GREATER_THAN;
   JString MINUS;
   JString DIVIDE;
   JString MULTIPLY;

   void jfields_MathData()
   {
    this.PLUS = JR_lit("+");
    this.GREATER_THAN = JR_lit(">");
   }
   MathData jinit_MathData_0()
   {
      CommonPhoneStrings jtemp1;
      jinit_JObject_0();
      jfields_MathData();
      {
        CommonSeps commonSeps;
        commonSeps = CommonSeps_getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.MINUS = commonSeps.DASH;
        this.DIVIDE = commonSeps.FORWARD_SLASH;
        jtemp1 = CommonPhoneStrings_getInstance();
        this.MULTIPLY = jtemp1.STAR;
      }
      return this;
   }
};

MathData MathData_instance;

void MathData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MathData_instance = (MathData { }).jinit_MathData_0();
}

MathData MathData_getInstance()
{
        return (MathData_jclinit(), MathData_instance);
}


