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
// package org.allbinary.emulator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class InitEmulatorFactory : JObject
{
public:
   bool initEmulator;

   void jfields_InitEmulatorFactory()
   {
    this.initEmulator = false;
   }

   InitEmulatorFactory jinit_InitEmulatorFactory_0()
   {
      jinit_JObject_0();
      jfields_InitEmulatorFactory();
      return this;
   }
   virtual void setInitEmulator(bool initEmulator)
   {
        this.initEmulator = initEmulator;
   }
   virtual bool isInitEmulator()
   {
        return this.initEmulator;
   }
};

InitEmulatorFactory InitEmulatorFactory_instance;

void InitEmulatorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InitEmulatorFactory_instance = (InitEmulatorFactory { }).jinit_InitEmulatorFactory_0();
}

InitEmulatorFactory InitEmulatorFactory_getInstance()
{
        return (InitEmulatorFactory_jclinit(), InitEmulatorFactory_instance);
}


