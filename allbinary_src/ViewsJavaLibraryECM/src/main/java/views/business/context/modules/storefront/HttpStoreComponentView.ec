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
// package views.business.context.modules.storefront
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
import "TransformStoreDocumentFactory"
import "TransformInfoInterface"
import "XmlDocumentHelper"
import "StoreTransformer"

public class HttpStoreComponentView : HttpComponentView
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_HttpStoreComponentView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   HttpStoreComponentView jinit_HttpStoreComponentView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HttpComponentView_1(transformInfoInterface);
        jfields_HttpStoreComponentView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformDocumentInterface(TransformStoreDocumentFactory_getInstance2(this.getPageContext(), this.getWeblisketSession()));
      }
      return this;
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp2;
      StoreTransformer jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JString result;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("view"));
            }
            this.toXmlDoc();
            success = XmlDocumentHelper_toString1(this.getDoc());
            jtemp3 = (StoreTransformer { }).jinit_StoreTransformer_2(this.abeClientInformation, this.getTransformInfoInterface());
            result = jtemp3.translate(success);
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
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


void HttpStoreComponentView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


