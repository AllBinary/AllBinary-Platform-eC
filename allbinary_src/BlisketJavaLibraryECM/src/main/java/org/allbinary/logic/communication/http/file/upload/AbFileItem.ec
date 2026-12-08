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
// package org.allbinary.logic.communication.http.file.upload
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FileItem"
import "LogUtil"
import "CommonStrings"
import "IOException"
import "InputStream"
import "UnsupportedEncodingException"
import "FileItemUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"
import "File"
import "AbFile"
import "ForcedLogUtil"
import "StringValidationUtil"
import "OutputStream"
import "FileItemHeaders"

public class AbFileItem : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString name;
   JString fieldName;
   char * byteArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "FileItem") || JObject::jimplements(jname);
   }

   void jfields_AbFileItem()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AbFileItem jinit_AbFileItem_3(JString name, JString fieldName, char * byteArray)
   {
      jinit_JObject_0();
      jfields_AbFileItem();
      {
        this.name = name;
        this.fieldName = fieldName;
        this.byteArray = byteArray;
      }
      return this;
   }
   virtual InputStream getInputStream()
   {
        JR_throw((IOException { }).jinit_IOException_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual JString getContentType()
   {
        return null;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual bool isInMemory()
   {
        return true;
   }
   virtual int64 getSize()
   {
        return ((int64) JR_len(this.byteArray));
   }
   virtual char * get_()
   {
        return this.byteArray;
   }
   virtual JString getString_1(JString encoding)
   {
        return JString_fromChars((void *)(this.byteArray), encoding);
   }
   virtual JString getString_0()
   {
      FileItemUtil jtemp1;
      LogConfigTypeFactory jtemp2;
      StringUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = FileItemUtil_getInstance();
            { JString jreturnValue = jtemp1.getString_1_byteA((void *)(this.byteArray)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.HTTPERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getString"), e);
            }
            jtemp3 = StringUtil_getInstance();
            return jtemp3.EMPTY_STRING;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void write_1_File(File file)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void write_1_AbFile(AbFile file)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void delete_()
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, JR_lit("delete()"));
   }
   virtual JString getFieldName()
   {
        return this.fieldName;
   }
   virtual void setFieldName(JString name)
   {
        this.fieldName = name;
   }
   virtual bool isFormField()
   {
      StringValidationUtil jtemp4;
        jtemp4 = StringValidationUtil_getInstance();
        if (jtemp4.isEmpty(this.fieldName)) {
            return false;
        } else {
            return true;
        }
   }
   virtual void setFormField(bool state)
   {
   }
   virtual OutputStream getOutputStream()
   {
        JR_throw((IOException { }).jinit_IOException_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual FileItemHeaders getHeaders()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void setHeaders(FileItemHeaders fih)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_1(this.commonStrings.NOT_IMPLEMENTED));
   }
};


void AbFileItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


