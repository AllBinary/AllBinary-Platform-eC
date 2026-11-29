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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"

//NoPlatform
public class PreLogUtil : JObject
{
public:
   PreLogUtil jinit_PreLogUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void PreLogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void PreLogUtil_put(JString specialMessage, JObject anyType, JString functionName)
{
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        PreLogUtil_putOE(specialMessage, anyType, functionName, jtemp1.NULL_OBJECT);
}

void PreLogUtil_putOE(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
}

void PreLogUtil_putSE(JString specialMessage, JString className, JString functionName, JObject exception)
{
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
}


