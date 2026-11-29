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
// package org.allbinary.logic.system.hardware
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HardwareInterface"
import "NoHardwareComponent"
import "HardwareComponentInterface"
import "StdUtil"
import "ABHashtable"

public class NoHardware : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareInterface") || JObject::jimplements(jname);
   }

   NoHardware jinit_NoHardware_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getComponent(int index)
   {
        return NoHardwareComponent_getInstance();
   }
   virtual JString toString()
   {
        return JR_lit("No Hardware");
   }
   virtual bool compareTo(JObject hardwareInterface)
   {
        return true;
   }
   virtual ABHashtable difference(JObject hardwareInterface)
   {
      StdUtil jtemp1;
        jtemp1 = StdUtil_getInstance();
        return jtemp1.NULL_TABLE;
   }
};

JObject NoHardware_instance;

void NoHardware_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoHardware_instance = (NoHardware { }).jinit_NoHardware_0();
}

JObject NoHardware_getInstance()
{
        return (NoHardware_jclinit(), NoHardware_instance);
}


