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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class MESSAGES : JObject
{
public:
   MESSAGES jinit_MESSAGES_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString MESSAGES_CONTACTADMIN;

void MESSAGES_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MESSAGES_CONTACTADMIN = JR_lit("Please contact the administrator.");
}


