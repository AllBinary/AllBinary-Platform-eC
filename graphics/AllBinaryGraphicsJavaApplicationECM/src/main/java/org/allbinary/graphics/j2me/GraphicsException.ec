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
// package org.allbinary.graphics.j2me
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GuiLog"

public class GraphicsException : Exception
{
public:
   LogUtil logUtil;
   GuiLog guiLog;

   void jfields_GraphicsException()
   {
    this.logUtil = LogUtil_getInstance();
    this.guiLog = GuiLog_getInstance();
   }
   GraphicsException jinit_GraphicsException_3_StringObjectString(JString msg, JObject obj, JString method)
   {
      {
        jinit_Exception_1(msg);
        jfields_GraphicsException();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.guiLog.showDialog(msg);
            this.logUtil.put(msg, obj, method, this);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   GraphicsException jinit_GraphicsException_3_StringStringString(JString msg, JString className, JString method)
   {
      {
        jinit_Exception_1(msg);
        jfields_GraphicsException();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.guiLog.showDialog(msg);
            this.logUtil.put(msg, className, method, this);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
      }
      return this;
   }
};


void GraphicsException_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


