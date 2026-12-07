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
// package views.business.context.modules.storefront.customizer.bodies.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "DomNodeInterface"
import "LogUtil"
import "GenericBodyValidation"
import "TransformInfoInterface"
import "TransformTemplateCustomizerUtil"
import "StringValidationUtil"
import "ModDomHelper"
import "PageData"
import "Node"
import "Document"
import "XmlDocumentHelper"
import "StoreTransformer"
import "StringEscapeUtils"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class GenericBodyCustomizerView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   GenericBodyValidation body;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_GenericBodyCustomizerView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericBodyCustomizerView jinit_GenericBodyCustomizerView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_GenericBodyCustomizerView();
      }
      return this;
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this.body)));
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual Node toXmlNode(Document document)
   {
      TransformTemplateCustomizerUtil jtemp1;
      JObject jtemp2;
      WeblisketSession jtemp3;
      StringValidationUtil jtemp4;
      PageData jtemp5;
        JString pageName;
        jtemp2 = this.getTransformInfoInterface();
        jtemp3 = this.getWeblisketSession();
        jtemp1 = TransformTemplateCustomizerUtil_getInstance();
        pageName = jtemp1.getPageNameHack(((JString)((void * (*)(void *))JR_method(jtemp2, "getName"))(jtemp2)), jtemp3.getStoreName());
        jtemp4 = StringValidationUtil_getInstance();
        if (jtemp4.isEmpty(pageName)) {
            pageName = (GenericBodyCustomizerView_jclinit(), GenericBodyCustomizerView_NAME);
        }
        jtemp5 = PageData_getInstance();
        return ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp5.NAME, pageName);
   }
   virtual JString view()
   {
      StoreTransformer jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JString result;
            this.addDomNodeInterfaces();
            success = XmlDocumentHelper_toString1(this.getDoc());
            jtemp6 = (StoreTransformer { }).jinit_StoreTransformer_2(this.abeClientInformation, this.getTransformInfoInterface());
            result = jtemp6.translate(success);
            { JString jreturnValue = StringEscapeUtils_unescapeHtml3(result); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

JString GenericBodyCustomizerView_NAME;

void GenericBodyCustomizerView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericBodyCustomizerView_NAME = JR_lit("None");
}


