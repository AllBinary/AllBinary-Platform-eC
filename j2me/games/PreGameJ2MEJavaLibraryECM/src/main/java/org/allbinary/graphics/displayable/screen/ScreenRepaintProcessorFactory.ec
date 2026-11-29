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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "J2MEUtil"
import "Processor"
import "ScreenRepaintProcessor"
import "Displayable"

public class ScreenRepaintProcessorFactory : JObject
{
public:
   ScreenRepaintProcessorFactory jinit_ScreenRepaintProcessorFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Processor create(Displayable displayable)
   {
        if (!J2MEUtil_isJ2ME()) {
            return (ScreenRepaintProcessor { }).jinit_ScreenRepaintProcessor_1(displayable);
        } else {
            return Processor_getInstance();
        }
   }
};

ScreenRepaintProcessorFactory ScreenRepaintProcessorFactory_instance;

void ScreenRepaintProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScreenRepaintProcessorFactory_instance = (ScreenRepaintProcessorFactory { }).jinit_ScreenRepaintProcessorFactory_0();
}

ScreenRepaintProcessorFactory ScreenRepaintProcessorFactory_getInstance()
{
        return (ScreenRepaintProcessorFactory_jclinit(), ScreenRepaintProcessorFactory_instance);
}


