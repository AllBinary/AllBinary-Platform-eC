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
import "CommonStrings"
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

JString PreLogUtil_LOG_SUCCESS;

void PreLogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PreLogUtil_LOG_SUCCESS = JR_lit("org.allbinary: ");
}

void PreLogUtil_put(JString specialMessage, JObject anyType, JString functionName)
{
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        PreLogUtil_putOE(specialMessage, anyType, functionName, jtemp1.NULL_OBJECT);
}

void PreLogUtil_putOE(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
      CommonStrings jtemp2;
      LogFormatUtil jtemp5;
        JString className;
        JString message;
        jtemp2 = CommonStrings_getInstance();
        className = jtemp2.EMPTY;
        
        if (JR_getClass(anyType).getName() != null) {
            
            className = JString_copy(JR_getClass(anyType).getName());
        }
        jtemp5 = LogFormatUtil_getInstance();
        message = jtemp5.get_(className, functionName, specialMessage, exception);
        JR_print(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)));
        JR_println(JR_ofString(message));
}

void PreLogUtil_putS(JString specialMessage, JString className, JString functionName)
{
      NullUtil jtemp6;
        jtemp6 = NullUtil_getInstance();
        PreLogUtil_putSE(specialMessage, className, functionName, jtemp6.NULL_OBJECT);
}

void PreLogUtil_putSE(JString specialMessage, JString className, JString functionName, JObject exception)
{
      LogFormatUtil jtemp7;
        JString message;
        jtemp7 = LogFormatUtil_getInstance();
        message = jtemp7.get_(className, functionName, specialMessage, exception);
        JR_print(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)));
        JR_println(JR_ofString(message));
}

JString PreLogUtil_getClassName(JObject anyType)
{
        
        return JR_getClass(anyType).getName();
}


