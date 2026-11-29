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
// package org.allbinary.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AppletUtil"
import "J2MEUtil"
import "MidletExitProcessor"
import "Processor"
import "MIDlet"

public class MidletExitProcessorFactory : JObject
{
public:

   MidletExitProcessorFactory jinit_MidletExitProcessorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Processor getExitInstance(MIDlet midlet)
   {
        if (AppletUtil_isAppletLoader(midlet) || J2MEUtil_isJ2ME()) {
            return Processor_getInstance();
        } else {
            return (MidletExitProcessor { }).jinit_MidletExitProcessor_1(midlet);
        }
   }
};

MidletExitProcessorFactory MidletExitProcessorFactory_instance;

void MidletExitProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MidletExitProcessorFactory_instance = (MidletExitProcessorFactory { }).jinit_MidletExitProcessorFactory_0();
}

MidletExitProcessorFactory MidletExitProcessorFactory_getInstance()
{
        return (MidletExitProcessorFactory_jclinit(), MidletExitProcessorFactory_instance);
}


