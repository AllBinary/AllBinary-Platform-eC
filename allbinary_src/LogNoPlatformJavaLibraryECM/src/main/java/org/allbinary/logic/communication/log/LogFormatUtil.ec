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

//NoPlatform
public class LogFormatUtil : JObject
{
public:
   LogFormatUtil jinit_LogFormatUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JString get_(JString className, JString functionName, JString specialMessage, JObject exception)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getS(JString className, JString functionName, JString specialMessage)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getO(JObject exception)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

LogFormatUtil LogFormatUtil_instance;

void LogFormatUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogFormatUtil_instance = (LogFormatUtil { }).jinit_LogFormatUtil_0();
}

LogFormatUtil LogFormatUtil_getInstance()
{
        return (LogFormatUtil_jclinit(), LogFormatUtil_instance);
}


