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
        
        PlayN_log().debug(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)));
}

void PreLogUtil_putOE(JString specialMessage, JObject anyType, JString functionName, JObject exception)
{
      CommonStrings jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      CommonSeps jtemp15;
      StringUtil jtemp16;
      LogFormatUtil jtemp17;
        JString className;
        JString message;
        className = PreLogUtil_getClassName(anyType);
        if (className == null) {
            jtemp10 = CommonStrings_getInstance();
            className = jtemp10.EMPTY;
        }
        jtemp15 = CommonSeps_getInstance();
        jtemp14 = (StringMaker { }).jinit_StringMaker_0();
        jtemp16 = StringUtil_getInstance();
        jtemp13 = jtemp14.append(className);
        jtemp12 = jtemp13.append(jtemp15.FORWARD_SLASH);
        jtemp11 = jtemp12.append(jtemp16.toString1(anyType));
        className = jtemp11.toString();
        jtemp17 = LogFormatUtil_getInstance();
        message = jtemp17.get_(className, functionName, specialMessage, exception);
        
        PlayN_log().error(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)), ((Throwable)(exception)));
}

void PreLogUtil_putS(JString specialMessage, JString className, JString functionName)
{
      LogFormatUtil jtemp19;
        JString message;
        jtemp19 = LogFormatUtil_getInstance();
        message = jtemp19.getS(className, functionName, specialMessage);
        
        PlayN_log().debug(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)));
}

void PreLogUtil_putSE(JString specialMessage, JString className, JString functionName, JObject exception)
{
      LogFormatUtil jtemp21;
        JString message;
        jtemp21 = LogFormatUtil_getInstance();
        message = jtemp21.get_(className, functionName, specialMessage, exception);
        
        PlayN_log().error(JR_concat(JR_ofString((PreLogUtil_jclinit(), PreLogUtil_LOG_SUCCESS)), JR_ofString(message)), ((Throwable)(exception)));
}

JString PreLogUtil_getClassName(JObject anyType)
{
}


