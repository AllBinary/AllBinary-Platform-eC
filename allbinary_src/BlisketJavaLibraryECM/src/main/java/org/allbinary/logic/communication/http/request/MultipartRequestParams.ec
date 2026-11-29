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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RequestParams"
import "LogUtil"
import "HttpServletRequest"
import "PageContext"
import "StdUtil"
import "HashMap"
import "AbFileUploadFactory"
import "List"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "FileItem"
import "StringValidationUtil"
import "InvalidContentTypeException"

public class MultipartRequestParams : RequestParams
{
public:
   LogUtil logUtil;
   bool special;

   void jfields_MultipartRequestParams()
   {
    this.logUtil = LogUtil_getInstance();
    this.special = false;
   }
   MultipartRequestParams jinit_MultipartRequestParams_1_HttpServletRequest(HttpServletRequest request)
   {
      {
        jinit_RequestParams_0();
        jfields_MultipartRequestParams();
        this.processMultipartRequest(request);
      }
      return this;
   }
   MultipartRequestParams jinit_MultipartRequestParams_1_PageContext(PageContext pageContext)
   {
      {
        jinit_RequestParams_0();
        jfields_MultipartRequestParams();
        this.processMultipartRequest(((HttpServletRequest)(pageContext.getRequest())));
      }
      return this;
   }
   virtual void setSpecial()
   {
        this.special = true;
   }
   void processMultipartRequest(HttpServletRequest request)
   {
      StdUtil jtemp1;
      AbFileUploadFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      StringValidationUtil jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap specialRequest;
            List multipartRequestList;
            jtemp1 = StdUtil_getInstance();
            specialRequest = jtemp1.createHashMap();
            jtemp2 = AbFileUploadFactory_getInstance();
            multipartRequestList = jtemp2.getFileItemStreamList(request);
            if (multipartRequestList != null) {
                JObject * fileItemArray;
                int size;
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.HTTPREQUEST)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("FileItem List Size: ")), JR_ofInt(multipartRequestList.size())), this, JR_lit("processMultipartRequest()"));
                }
                fileItemArray = multipartRequestList.toArray();
                size = JR_len(fileItemArray);
                { int index; for (index = 0; index < size; index++) {
                    FileItem fileItem;
                    JString name;
                    fileItem = ((FileItem)(fileItemArray[index]));
                    name = fileItem.getName();
                    jtemp4 = StringValidationUtil_getInstance();
                    if (jtemp4.isEmpty(name)) {
                        specialRequest.put(fileItem.getFieldName(), fileItem.getString());
                    } else {
                        specialRequest.put(fileItem.getFieldName(), fileItem);
                    }
                } }
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.HTTPREQUEST)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Special Request Data: ")), JR_ofString(specialRequest.toString())), this, JR_lit("processMultipartRequest()"));
                }
                this.setSpecial();
                this.setMap(specialRequest);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(InvalidContentTypeException))) {
            InvalidContentTypeException e = (InvalidContentTypeException)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.HTTPREQUEST)) {
                this.logUtil.putF(JR_lit("Using Normal RequestParams"), this, JR_lit("processMultipartRequest()"));
            }
            RequestParams::setMap(request.getParameterMap());
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.HTTPREQUESTERROR)) {
                this.logUtil.putF(JR_lit("Should Not Occur"), this, JR_lit("processMultipartRequest()"));
            }
            RequestParams::setMap(request.getParameterMap());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual HashMap toHashMap()
   {
        if (this.special) {
            return ((HashMap)(this.getMap()));
        } else {
            return RequestParams::toHashMap();
        }
   }
};


void MultipartRequestParams_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


