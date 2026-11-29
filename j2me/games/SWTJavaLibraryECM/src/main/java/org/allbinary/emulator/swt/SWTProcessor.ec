/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.emulator.swt
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullRunnable"
import "EclipseDisplay"

public class SWTProcessor : JObject
{
public:
   JObject runnable;

   void jfields_SWTProcessor()
   {
    this.runnable = NullRunnable_getInstance();
   }
   SWTProcessor jinit_SWTProcessor_0()
   {
      jinit_JObject_0();
      jfields_SWTProcessor();
      {
      }
      return this;
   }
   virtual void process(EclipseDisplay display)
   {
        display.sleep();
   }
};

SWTProcessor SWTProcessor_instance;

void SWTProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SWTProcessor_instance = (SWTProcessor { }).jinit_SWTProcessor_0();
}

SWTProcessor SWTProcessor_getInstance()
{
        return (SWTProcessor_jclinit(), SWTProcessor_instance);
}


