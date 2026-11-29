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
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ARunnable"

public class NullRunnable : ARunnable
{
public:
   NullRunnable jinit_NullRunnable_0()
   {
      jinit_ARunnable_0();
      {
      }
      return this;
   }
};

NullRunnable NullRunnable_instance;

void NullRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRunnable_instance = (NullRunnable { }).jinit_NullRunnable_0();
}

NullRunnable NullRunnable_getInstance()
{
        return (NullRunnable_jclinit(), NullRunnable_instance);
}


