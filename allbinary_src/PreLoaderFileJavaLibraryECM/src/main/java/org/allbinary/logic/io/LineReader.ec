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
import "CommonStrings"
import "AbFileInputStream"
import "DataInputStream"
import "CommonSeps"

public class LineReader : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString fileName;
   JString string;
   int index;
   AbFileInputStream idFile;
   DataInputStream idData;

   void jfields_LineReader()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.index = 0;
   }
   LineReader jinit_LineReader_1(JString fileName)
   {
      jinit_JObject_0();
      jfields_LineReader();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            char * bytes;
            bytes = ((char *) JR_newArray(sizeof(char), 100000));
            this.fileName = fileName;
            this.idFile = (AbFileInputStream { }).jinit_AbFileInputStream_1(fileName);
            this.idFile.read((void *)(bytes));
            this.string = JString_fromBytes((void *)(bytes), 0, JR_len((void *)(bytes)));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_concat(JR_ofString(JR_lit("File: ")), JR_ofString(fileName)), this, JR_lit("LineReader"), e);
            {
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual bool hasNext()
   {
      CommonSeps jtemp1;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            int nextIndex;
            jtemp1 = CommonSeps_getInstance();
            nextIndex = this.string.indexOf_2(jtemp1.NEW_LINE, this.index);
            if (nextIndex == -1) {
                { bool jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("hasNext"), e);
            {
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString next()
   {
      CommonSeps jtemp2;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            int nextIndex;
            JString temp;
            jtemp2 = CommonSeps_getInstance();
            nextIndex = this.string.indexOf_2(jtemp2.NEW_LINE, this.index);
            if (nextIndex == -1) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("next() should have been called first")));
            }
            temp = this.string.substring_2(this.index, nextIndex);
            this.index = nextIndex + 1;
            { JString jreturnValue = temp; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("next"), e);
            {
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void LineReader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


