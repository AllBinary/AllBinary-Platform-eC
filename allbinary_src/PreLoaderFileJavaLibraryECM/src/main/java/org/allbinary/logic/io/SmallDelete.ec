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
import "AbFileSystem"
import "FileOutputStream"
import "DataOutputStream"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class SmallDelete : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString fileName;
   JString string;

   void jfields_SmallDelete()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   SmallDelete jinit_SmallDelete_1(JString fileName)
   {
      AbFileSystem jtemp1;
      jinit_JObject_0();
      jfields_SmallDelete();
      {
        this.fileName = fileName;
        jtemp1 = AbFileSystem_getInstance();
        this.string = jtemp1.readAsString_1(fileName);
      }
      return this;
   }
   virtual bool deleteAtStart(JString start, JString end)
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int beginIndex;
            int endIndex;
            beginIndex = 0;
            endIndex = 0;
            beginIndex = this.string.indexOf_1(start);
            endIndex = this.string.indexOf_1(end);
            if (endIndex > beginIndex && beginIndex >= 0 && endIndex >= 0 && beginIndex < 10 && endIndex < 525) {
                JString text;
                FileOutputStream idFile;
                DataOutputStream idOutData;
                text = this.string.substring_2(endIndex, this.string.length());
                idFile = (FileOutputStream { }).jinit_FileOutputStream_1(this.fileName);
                idOutData = (DataOutputStream { }).jinit_DataOutputStream_1_OutputStream2(idFile);
                idOutData.writeBytes(text);
                { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            }
            { bool jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.IDLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("deleteAtStart"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool deleteBetween(JString start, JString end, JString newText)
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            int beginIndex;
            int endIndex;
            beginIndex = 0;
            endIndex = 0;
            beginIndex = this.string.indexOf_1(start);
            endIndex = this.string.indexOf_1(end);
            if (endIndex > beginIndex && beginIndex >= 0 && endIndex >= 0 && beginIndex < 50 && endIndex < 425) {
                JString newStart;
                JString text;
                FileOutputStream idFile;
                DataOutputStream idOutData;
                newStart = this.string.substring_2(0, beginIndex);
                text = this.string.substring_2(endIndex + end.length(), this.string.length());
                idFile = (FileOutputStream { }).jinit_FileOutputStream_1(this.fileName);
                idOutData = (DataOutputStream { }).jinit_DataOutputStream_1_OutputStream2(idFile);
                idOutData.writeBytes(JR_concat(JR_ofString(JR_concat(JR_ofString(newStart), JR_ofString(newText))), JR_ofString(text)));
                { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            }
            { bool jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.IDLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("deleteAtStart"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void SmallDelete_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


