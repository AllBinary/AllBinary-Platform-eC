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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "OutputStream"
import "InputStream"
import "ByteArrayOutputStream"
import "CommonStrings"
import "Closeable"

public class StreamUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_StreamUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StreamUtil jinit_StreamUtil_0()
   {
      jinit_JObject_0();
      jfields_StreamUtil();
      {
      }
      return this;
   }
   virtual OutputStream get_(InputStream inputStream, OutputStream outputStream, char * buffer)
   {
        int len;
        len = 0;
        while (true) {
            len = inputStream.readBytes((void *)(buffer), 0, JR_len(buffer));
            if (len != -1) {
            } else {
                break;
            }
            outputStream.writeBytes((void *)(buffer), 0, len);
        }
        return outputStream;
   }
   virtual char * getByteArray(InputStream inputStream, ByteArrayOutputStream outputStream2, char * byteArray)
   {
        ByteArrayOutputStream outputStream;
        outputStream = outputStream2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.get_(inputStream, outputStream, (void *)(byteArray));
            { char * jreturnValue = outputStream.toByteArray(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            this.close(outputStream);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool close(JObject closeable)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (closeable != null) {
                ((void (*)(void *))JR_method(closeable, "close"))(closeable);
            }
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CLOSE, e);
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

StreamUtil StreamUtil_instance;

void StreamUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StreamUtil_instance = (StreamUtil { }).jinit_StreamUtil_0();
}

StreamUtil StreamUtil_getInstance()
{
        return (StreamUtil_jclinit(), StreamUtil_instance);
}


