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
import "LogFormatUtil"

//ActualPlatform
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

JString PreLogUtil_LABEL;

void PreLogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PreLogUtil_LABEL = JR_lit("org.allbinary");
}

void PreLogUtil_put(JString specialMessage, JObject anyType, JString functionName)
{
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        PreLogUtil_putOE(specialMessage, anyType, functionName, jtemp1.NULL_OBJECT);
}

void PreLogUtil_putOE(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
      LogFormatUtil jtemp3;
        JString className;
        JString actualClassName;
        JString message;
        className = (PreLogUtil_jclinit(), PreLogUtil_LABEL);
        
        actualClassName = JR_getClass(anyType).getName();
        if (actualClassName != null) {
            className = actualClassName;
        }
        jtemp3 = LogFormatUtil_getInstance();
        message = jtemp3.get_(className, functionName, specialMessage, exception);
        android_util.Log.i((PreLogUtil_jclinit(), PreLogUtil_LABEL), message);
}

void PreLogUtil_putS(JString specialMessage, JString className, JString functionName)
{
      NullUtil jtemp4;
        jtemp4 = NullUtil_getInstance();
        PreLogUtil_putSE(specialMessage, className, functionName, jtemp4.NULL_OBJECT);
}

void PreLogUtil_putSE(JString specialMessage, JString className, JString functionName, JObject exception)
{
      LogFormatUtil jtemp5;
        JString message;
        jtemp5 = LogFormatUtil_getInstance();
        message = jtemp5.get_(className, functionName, specialMessage, exception);
        android_util.Log.i(className, message);
}


