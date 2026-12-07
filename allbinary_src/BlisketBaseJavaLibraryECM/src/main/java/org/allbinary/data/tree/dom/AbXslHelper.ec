/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbFile"
import "AbPath"
import "ByteArrayOutputStream"
import "XslHelper"
import "StreamSource"
import "StreamResult"

public class AbXslHelper : JObject
{
public:

   AbXslHelper jinit_AbXslHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString translate_2_AbFileAbFile(AbFile xslFile, AbFile xmlFile)
   {
        return this.translate_2_StringString(xslFile.getAbsolutePath(), xmlFile.getAbsolutePath());
   }
   virtual JString translate_2_AbPathAbPath(AbPath xslPath, AbPath xmlPath)
   {
        return this.translate_2_StringString(xslPath.getPath(), xmlPath.getPath());
   }
   virtual JString translate_2_StringString(JString xsltFilePath, JString xmlFilePath)
   {
      OutputStream jtemp1;
      XslHelper jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ByteArrayOutputStream outputStream;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            jtemp2 = XslHelper_getInstance();
            jtemp1 = jtemp2.translate_3_StreamSourceStreamSourceStreamResult((StreamSource { }).jinit_StreamSource_1(xsltFilePath), (StreamSource { }).jinit_StreamSource_1(xmlFilePath), (StreamResult { }).jinit_StreamResult_1(outputStream));
            { JString jreturnValue = jtemp1.toString(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

AbXslHelper AbXslHelper_instance;

void AbXslHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbXslHelper_instance = (AbXslHelper { }).jinit_AbXslHelper_0();
}

AbXslHelper AbXslHelper_getInstance()
{
        return (AbXslHelper_jclinit(), AbXslHelper_instance);
}


