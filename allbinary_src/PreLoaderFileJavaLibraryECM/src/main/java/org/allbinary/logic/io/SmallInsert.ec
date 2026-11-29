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

public class SmallInsert : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString fileName;
   JString string;

   void jfields_SmallInsert()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   SmallInsert jinit_SmallInsert_1(JString fileName)
   {
      AbFileSystem jtemp1;
      jinit_JObject_0();
      jfields_SmallInsert();
      {
        this.fileName = fileName;
        jtemp1 = AbFileSystem_getInstance();
        this.string = jtemp1.readAsString_1(fileName);
      }
      return this;
   }
   virtual bool atBeginning(JString text)
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            FileOutputStream idFile;
            DataOutputStream idOutData;
            idFile = (FileOutputStream { }).jinit_FileOutputStream_1(this.fileName);
            idOutData = (DataOutputStream { }).jinit_DataOutputStream_1_OutputStream2(idFile);
            idOutData.writeBytes(JR_concat(JR_ofString(text), JR_ofString(this.string)));
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.IDLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insertAtBeginning"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool after(JString text, JString after)
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            int index;
            JString start;
            JString end;
            FileOutputStream idFile;
            DataOutputStream idOutData;
            index = this.string.indexOf_1(after);
            if (index < 0) {
                JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("No such start: ")), JR_ofString(after))), JR_ofString(JR_lit(" in: ")))), JR_ofString(this.string))));
                { bool jreturnValue = false; JR_pop(&jtry2); return jreturnValue; }
            }
            index = index + after.length();
            start = this.string.substring_2(0, index);
            end = this.string.substring_2(index + 1, this.string.length());
            idFile = (FileOutputStream { }).jinit_FileOutputStream_1(this.fileName);
            idOutData = (DataOutputStream { }).jinit_DataOutputStream_1_OutputStream2(idFile);
            idOutData.writeBytes(JR_concat(JR_ofString(JR_concat(JR_ofString(start), JR_ofString(text))), JR_ofString(end)));
            idOutData.close();
            idFile.close();
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.IDLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("after"), e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual bool atEnd(JString text)
   {
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            FileOutputStream idFile;
            DataOutputStream idOutData;
            idFile = (FileOutputStream { }).jinit_FileOutputStream_1(this.fileName);
            idOutData = (DataOutputStream { }).jinit_DataOutputStream_1_OutputStream2(idFile);
            idOutData.writeBytes(JR_concat(JR_ofString(this.string), JR_ofString(text)));
            { bool jreturnValue = true; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.IDLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insertAtEnd"), e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void SmallInsert_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


