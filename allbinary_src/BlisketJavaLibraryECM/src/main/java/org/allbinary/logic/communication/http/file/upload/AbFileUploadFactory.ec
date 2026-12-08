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
import "LogUtil"
import "AbFileUpload"
import "AbFileItemFactory"
import "FileItemIterator"
import "ArrayList"
import "List"
import "FileItemStream"
import "HttpFileUploadUtil"
import "AbFileItem"
import "FileItemUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "HttpServletRequest"

public class AbFileUploadFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_AbFileUploadFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AbFileUploadFactory jinit_AbFileUploadFactory_0()
   {
      jinit_JObject_0();
      jfields_AbFileUploadFactory();
      {
      }
      return this;
   }
   virtual List getFileItemStreamList(HttpServletRequest httpServletRequest)
   {
      FileItemUtil jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbFileUpload fileUpload;
            FileItemIterator iterator;
            List items;
            fileUpload = (AbFileUpload { }).jinit_AbFileUpload_1((AbFileItemFactory { }).jinit_AbFileItemFactory_0());
            iterator = fileUpload.getItemIterator(httpServletRequest);
            items = (ArrayList { }).jinit_ArrayList_0();
            while (iterator.hasNext()) {
                FileItemStream fileItemStream;
                AbFileItem fileItem;
                fileItemStream = iterator.next();
                HttpFileUploadUtil_log_1_FileItemStream(fileItemStream);
                jtemp1 = FileItemUtil_getInstance();
                fileItem = (AbFileItem { }).jinit_AbFileItem_3(fileItemStream.getName(), fileItemStream.getFieldName(), (void *)(jtemp1.getBytes(fileItemStream)));
                items.add_1(fileItem);
            }
            { List jreturnValue = items; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.HTTPERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("get()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual List getFileItemList(HttpServletRequest httpServletRequest)
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbFileUpload abFileUpload;
            abFileUpload = (AbFileUpload { }).jinit_AbFileUpload_1((AbFileItemFactory { }).jinit_AbFileItemFactory_0());
            { List jreturnValue = abFileUpload.parseRequest(httpServletRequest); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.HTTPERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("get()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

AbFileUploadFactory AbFileUploadFactory_instance;

void AbFileUploadFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbFileUploadFactory_instance = (AbFileUploadFactory { }).jinit_AbFileUploadFactory_0();
}

AbFileUploadFactory AbFileUploadFactory_getInstance()
{
        return (AbFileUploadFactory_jclinit(), AbFileUploadFactory_instance);
}


