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
// package org.allbinary.logic.system.hardware.components.linux
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HardwareComponentInterface"
import "BridgeInterface"

public class Bridge : JObject
{
public:
   JString data;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareComponentInterface") || !strcmp(jname, "BridgeInterface") || JObject::jimplements(jname);
   }
   Bridge jinit_Bridge_1(JString data)
   {
      jinit_JObject_0();
      {
        this.data = data;
      }
      return this;
   }
   virtual bool compareTo(JObject componentInterface)
   {
        return true;
   }
   virtual JString toString()
   {
        return this.data;
   }
};


void Bridge_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


