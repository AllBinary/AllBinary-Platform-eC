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
import "FileItem"
import "ClassUtil"
import "CommonSeps"
import "StringMaker"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "FileItemStream"

public class HttpFileUploadUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_HttpFileUploadUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   HttpFileUploadUtil jinit_HttpFileUploadUtil_0()
   {
      jinit_JObject_0();
      jfields_HttpFileUploadUtil();
      {
      }
      return this;
   }
   virtual bool isValid(JObject anyType)
   {
      CommonSeps jtemp1;
        if (anyType != null && !(JR_isA(anyType, class(JString)))) {
            if (JR_isA(anyType, class(FileItem))) {
                return true;
            } else {
                jtemp1 = CommonSeps_getInstance();
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Object Not Instance Of FileItem but is: ")), JR_ofString(ClassUtil_viewAll_2_ObjectString(anyType, jtemp1.NEW_LINE)))));
            }
        }
        return false;
   }
};

HttpFileUploadUtil HttpFileUploadUtil_instance;

void HttpFileUploadUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HttpFileUploadUtil_instance = (HttpFileUploadUtil { }).jinit_HttpFileUploadUtil_0();
}

HttpFileUploadUtil HttpFileUploadUtil_getInstance()
{
        return (HttpFileUploadUtil_jclinit(), HttpFileUploadUtil_instance);
}

void HttpFileUploadUtil_log_1_FileItemStream(FileItemStream fileItem)
{
      LogConfigTypeFactory jtemp2;
        LogUtil logUtil;
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        logUtil = LogUtil_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        stringBuffer.append(JR_lit("FileItem Log:"));
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Content Type:"));
        stringBuffer.append(fileItem.getContentType());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Field Name:"));
        stringBuffer.append(fileItem.getFieldName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Name:"));
        stringBuffer.append(fileItem.getName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Size:"));
        stringBuffer.append(JR_lit(" Not Calculated Yet"));
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.HTTP)) {
            logUtil.putF(stringBuffer.toString(), HttpFileUploadUtil_getInstance(), JR_lit("log()"));
        }
}

void HttpFileUploadUtil_log_1_FileItem(FileItem fileItem)
{
      LogConfigTypeFactory jtemp3;
        LogUtil logUtil;
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        logUtil = LogUtil_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        stringBuffer.append(JR_lit("FileItem Log:"));
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Content Type:"));
        stringBuffer.append(fileItem.getContentType());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Field Name:"));
        stringBuffer.append(fileItem.getFieldName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Name:"));
        stringBuffer.append(fileItem.getName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(JR_lit("Size:"));
        stringBuffer.appendlong(((int64) fileItem.getSize()));
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.HTTPREQUEST)) {
            logUtil.putF(stringBuffer.toString(), HttpFileUploadUtil_getInstance(), JR_lit("log()"));
        }
}


