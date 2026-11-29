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
import "CommonStrings"
import "StringMaker"
import "CommonSeps"
import "StringUtil"
import "LogFormatUtil"
import "PlayN"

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
      CommonStrings jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonSeps jtemp6;
      StringUtil jtemp7;
      LogFormatUtil jtemp8;
      PlayN jtemp10;
        JString className;
        JString message;
        className = PreLogUtil_getClassName(anyType);
        if (className == null) {
            jtemp1 = CommonStrings_getInstance();
            className = jtemp1.EMPTY;
        }
        jtemp6 = CommonSeps_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = StringUtil_getInstance();
        jtemp4 = jtemp5.append(className);
        jtemp3 = jtemp4.append(jtemp6.FORWARD_SLASH);
        jtemp2 = jtemp3.append(jtemp7.toString1(anyType));
        className = jtemp2.toString();
        jtemp8 = LogFormatUtil_getInstance();
        message = jtemp8.getS(className, functionName, specialMessage);
        jtemp10 = PlayN_getInstance();
        
        jtemp10.log().debug(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)));
}

void PreLogUtil_putOE(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
      CommonStrings jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      CommonSeps jtemp16;
      StringUtil jtemp17;
      LogFormatUtil jtemp18;
      PlayN jtemp20;
        JString className;
        JString message;
        className = PreLogUtil_getClassName(anyType);
        if (className == null) {
            jtemp11 = CommonStrings_getInstance();
            className = jtemp11.EMPTY;
        }
        jtemp16 = CommonSeps_getInstance();
        jtemp15 = (StringMaker { }).jinit_StringMaker_0();
        jtemp17 = StringUtil_getInstance();
        jtemp14 = jtemp15.append(className);
        jtemp13 = jtemp14.append(jtemp16.FORWARD_SLASH);
        jtemp12 = jtemp13.append(jtemp17.toString1(anyType));
        className = jtemp12.toString();
        jtemp18 = LogFormatUtil_getInstance();
        message = jtemp18.get_(className, functionName, specialMessage, exception);
        jtemp20 = PlayN_getInstance();
        
        jtemp20.log().error(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)), ((Throwable)(exception)));
}

void PreLogUtil_putS(JString specialMessage, JString className, JString functionName)
{
      LogFormatUtil jtemp21;
      PlayN jtemp23;
        JString message;
        jtemp21 = LogFormatUtil_getInstance();
        message = jtemp21.getS(className, functionName, specialMessage);
        jtemp23 = PlayN_getInstance();
        
        jtemp23.log().debug(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)));
}

void PreLogUtil_putSE(JString specialMessage, JString className, JString functionName, JObject exception)
{
      LogFormatUtil jtemp24;
      PlayN jtemp26;
        JString message;
        jtemp24 = LogFormatUtil_getInstance();
        message = jtemp24.get_(className, functionName, specialMessage, exception);
        jtemp26 = PlayN_getInstance();
        
        jtemp26.log().error(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)), ((Throwable)(exception)));
}

JString PreLogUtil_getClassName(JObject anyType)
{
}


