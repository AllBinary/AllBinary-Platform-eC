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
// package org.allbinary.business
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class DynamicObjectData : JObject
{
public:
   DynamicObjectData jinit_DynamicObjectData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString DynamicObjectData_NAME;

void DynamicObjectData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DynamicObjectData_NAME = JR_lit("DYNAMICCOMPONENT_NAME");
}


