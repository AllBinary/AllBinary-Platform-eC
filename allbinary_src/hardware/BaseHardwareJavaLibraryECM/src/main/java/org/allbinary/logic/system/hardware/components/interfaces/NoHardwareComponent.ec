/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.system.hardware.components.interfaces
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HardwareComponentInterface"
import "StringUtil"

public class NoHardwareComponent : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareComponentInterface") || JObject::jimplements(jname);
   }

   NoHardwareComponent jinit_NoHardwareComponent_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool compareTo(JObject componentInterface)
   {
        if (this == componentInterface) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.NULL_STRING;
   }
};

NoHardwareComponent NoHardwareComponent_instance;

void NoHardwareComponent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoHardwareComponent_instance = (NoHardwareComponent { }).jinit_NoHardwareComponent_0();
}

NoHardwareComponent NoHardwareComponent_getInstance()
{
        return (NoHardwareComponent_jclinit(), NoHardwareComponent_instance);
}


