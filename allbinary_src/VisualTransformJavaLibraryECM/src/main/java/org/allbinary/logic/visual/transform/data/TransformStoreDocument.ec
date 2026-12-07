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
// package org.allbinary.logic.visual.transform.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformHttpRequestDocument"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StoreFrontViewFactory"
import "RequestParams"
import "HttpServletRequest"
import "PageContext"
import "WeblisketSession"
import "SearchRequest"

public class TransformStoreDocument : TransformHttpRequestDocument
{
public:
   LogUtil logUtil;

   void jfields_TransformStoreDocument()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformStoreDocument jinit_TransformStoreDocument_2(PageContext pageContext, WeblisketSession weblisketSession)
   {
      LogConfigTypeFactory jtemp1;
      Node jtemp2;
      JObject jtemp3;
      Node jtemp4;
      RequestParams jtemp5;
      LogConfigTypeFactory jtemp6;
      {
        jinit_TransformHttpRequestDocument_2(pageContext, weblisketSession);
        jfields_TransformStoreDocument();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString storeName;
            storeName = weblisketSession.getStoreName();
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Using Session StoreName: ")), JR_ofString(storeName)), this, this.commonStrings.CONSTRUCTOR);
            }
            jtemp3 = StoreFrontViewFactory_getInstance1(storeName);
            jtemp2 = this.getBaseNode();
            jtemp2.appendChild(((Node)((void * (*)(void *, void *))JR_method(jtemp3, "toXmlNode"))(jtemp3, this.getDoc())));
            jtemp5 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(((HttpServletRequest)(pageContext.getRequest())));
            jtemp4 = this.getBaseNode();
            jtemp4.appendChild(jtemp5.toXmlNode(this.getDoc()));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   TransformStoreDocument jinit_TransformStoreDocument_1(SearchRequest searchRequest)
   {
      Node jtemp7;
      JObject jtemp8;
      JObject jtemp9;
      Node jtemp10;
      SearchParams jtemp11;
      LogConfigTypeFactory jtemp12;
      {
        jinit_TransformHttpRequestDocument_1(searchRequest);
        jfields_TransformStoreDocument();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp9 = searchRequest.getStoreFront();
            jtemp8 = StoreFrontViewFactory_getInstance1(((JString)((void * (*)(void *))JR_method(jtemp9, "getName"))(jtemp9)));
            jtemp7 = this.getBaseNode();
            jtemp7.appendChild(((Node)((void * (*)(void *, void *))JR_method(jtemp8, "toXmlNode"))(jtemp8, this.getDoc())));
            jtemp11 = searchRequest.getParams();
            jtemp10 = this.getBaseNode();
            jtemp10.appendChild(jtemp11.getParamsNode(this.getDoc()));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
      }
      return this;
   }
};


void TransformStoreDocument_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


