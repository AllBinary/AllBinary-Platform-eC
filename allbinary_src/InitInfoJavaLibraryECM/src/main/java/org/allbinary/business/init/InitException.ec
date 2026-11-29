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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class InitException : Exception
{
public:
   InitException jinit_InitException_0()
   {
      jinit_Exception_0();
      {
      }
      return this;
   }
   InitException jinit_InitException_1(JString msg)
   {
      {
        jinit_Exception_1(msg);
      }
      return this;
   }
};


void InitException_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


