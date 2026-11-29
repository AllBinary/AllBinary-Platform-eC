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
// package views.business.context
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpComponentView"
import "LogUtil"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformHttpRequestDocumentFactory"
import "TransformInfoInterface"
import "XmlDocumentHelper"
import "ContextTransformer"

public class HttpContextView : HttpComponentView
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_HttpContextView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   HttpContextView jinit_HttpContextView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HttpComponentView_1(transformInfoInterface);
        jfields_HttpContextView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformDocumentInterface(TransformHttpRequestDocumentFactory_getInstance2(this.getPageContext(), this.getWeblisketSession()));
      }
      return this;
   }
   virtual JString view()
   {
      ContextTransformer jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JString result;
            this.toXmlDoc();
            success = XmlDocumentHelper_toString1(this.getDoc());
            jtemp2 = (ContextTransformer { }).jinit_ContextTransformer_2(this.abeClientInformation, this.getTransformInfoInterface());
            result = jtemp2.translate(success);
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void HttpContextView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


