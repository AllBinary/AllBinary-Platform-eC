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
// package org.allbinary.logic.java.exception
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

//ActualPlatform
public class ExceptionUtil : JObject
{
public:
   JString NONE;

   void jfields_ExceptionUtil()
   {
    this.NONE = JR_lit("No Stack Trace");
   }
   ExceptionUtil jinit_ExceptionUtil_0()
   {
      jinit_JObject_0();
      jfields_ExceptionUtil();
      {
      }
      return this;
   }
   virtual JString getStackTrace(Throwable e)
   {
        e.printStackTrace();
        return this.NONE;
   }
};

ExceptionUtil ExceptionUtil_instance;
Exception ExceptionUtil_PRETEND_EXCEPTION;

void ExceptionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ExceptionUtil_instance = (ExceptionUtil { }).jinit_ExceptionUtil_0();
   
   ExceptionUtil_PRETEND_EXCEPTION = (Exception { }).jinit_Exception_1(JR_lit("Not Really An Exception"));
}

ExceptionUtil ExceptionUtil_getInstance()
{
        return (ExceptionUtil_jclinit(), ExceptionUtil_instance);
}


