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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbeClientInformation"

public class TestClientInformation : AbeClientInformation
{
public:
   TestClientInformation jinit_TestClientInformation_0()
   {
      {
        jinit_AbeClientInformation_4(JR_lit("Test App Name"), JR_lit("0.0.1"), JR_lit("Test App Name 0.0.1"), JR_lit("TA"));
      }
      return this;
   }
};


void TestClientInformation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


