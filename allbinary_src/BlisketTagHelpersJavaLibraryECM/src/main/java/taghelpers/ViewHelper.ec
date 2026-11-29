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
// package taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInterface"
import "LogUtil"
import "CommonStrings"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "TransformFactory"
import "HashMap"
import "PageContext"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"
import "TransformInfoInterface"
import "TransformDocumentInterface"

public class ViewHelper : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject abeClientInformation;
   JObject componentInterface;
   int NO_TYPE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || JObject::jimplements(jname);
   }

   void jfields_ViewHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
    this.NO_TYPE = 0;
   }
   ViewHelper jinit_ViewHelper_2(HashMap hashMap, PageContext pageContext)
   {
      TransformFactory jtemp1;
      jinit_JObject_0();
      jfields_ViewHelper();
      {
        jtemp1 = TransformFactory_getInstance();
        this.componentInterface = jtemp1.getInstance3(this.abeClientInformation, hashMap, pageContext);
      }
      return this;
   }
   virtual int getTypeId()
   {
        return this.NO_TYPE;
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JString jreturnValue = ((JString)((void * (*)(void *))JR_method(this.componentInterface, "view"))(this.componentInterface)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to View: ");
            if (this.componentInterface != null) {
                
            error = JR_concat(JR_ofString(error), JR_ofString(JR_getClass(this.componentInterface).getName()));
            } else {
                error = JR_concat(JR_ofString(error), JR_ofString(JR_lit("Unknown")));
            }
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Document toXmlDoc()
   {
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Hmm: ")), JR_ofObject(((Document)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(this.componentInterface, "getTransformDocumentInterface"))(this.componentInterface)), "getDoc"))(((JObject)((void * (*)(void *))JR_method(this.componentInterface, "getTransformDocumentInterface"))(this.componentInterface))))))));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to View: ");
            if (this.componentInterface != null) {
                
            error = JR_concat(JR_ofString(error), JR_ofString(JR_getClass(this.componentInterface).getName()));
            } else {
                error = JR_concat(JR_ofString(error), JR_ofString(JR_lit("Unknown")));
            }
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getViewObject()
   {
        return this.componentInterface;
   }
   virtual JObject getTransformInfoInterface()
   {
        return ((JObject)((void * (*)(void *))JR_method(this.componentInterface, "getTransformInfoInterface"))(this.componentInterface));
   }
   virtual JObject getTransformDocumentInterface()
   {
        return null;
   }
   virtual void setTransformDocumentInterface(JObject viewDocumentInterface)
   {
        return;
   }
};


void ViewHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


