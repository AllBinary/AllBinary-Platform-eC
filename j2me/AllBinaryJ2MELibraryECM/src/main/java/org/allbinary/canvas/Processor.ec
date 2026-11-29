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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class Processor : JObject
{
public:

   Processor jinit_Processor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void process()
   {
   }
   virtual void processt(int64 timeDelta)
   {
   }
};

Processor Processor_SINGLETON;

void Processor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Processor_SINGLETON = (Processor { }).jinit_Processor_0();
}

Processor Processor_getInstance()
{
        return (Processor_jclinit(), Processor_SINGLETON);
}


