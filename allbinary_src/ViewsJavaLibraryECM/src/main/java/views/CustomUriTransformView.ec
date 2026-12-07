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
// package views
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
import "TransformInfoInterface"
import "TransformDocumentInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformDocumentFactory"
import "Document"
import "Node"
import "XmlDocumentHelper"
import "TransformInfoCustomUriTransformer"

public class CustomUriTransformView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject abeClientInformation;
   JObject transformInfoInterface;
   JObject transformDocumentInterface;
   int NO_TYPE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || JObject::jimplements(jname);
   }

   void jfields_CustomUriTransformView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
    this.NO_TYPE = 0;
   }
   CustomUriTransformView jinit_CustomUriTransformView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_CustomUriTransformView();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformInfoInterface(transformInfoInterface);
        this.setTransformDocumentInterface(TransformDocumentFactory_getInstance());
      }
      return this;
   }
   virtual int getTypeId()
   {
        return this.NO_TYPE;
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.transformInfoInterface;
   }
   virtual void setTransformInfoInterface(JObject transformInfoInterface)
   {
        this.transformInfoInterface = transformInfoInterface;
   }
   virtual JObject getTransformDocumentInterface()
   {
        return this.transformDocumentInterface;
   }
   virtual void setTransformDocumentInterface(JObject transformDocumentInterface)
   {
        this.transformDocumentInterface = transformDocumentInterface;
   }
   virtual Document toXmlDoc()
   {
        return ((Document)((void * (*)(void *))JR_method(this.transformDocumentInterface, "getDoc"))(this.transformDocumentInterface));
   }
   virtual Document getDoc()
   {
      JObject jtemp2;
      Document jtemp3;
      JObject jtemp4;
      Node jtemp5;
      JObject jtemp6;
      JObject jtemp7;
        Document document;
        Node dataNode;
        jtemp2 = this.getTransformInfoInterface();
        document = ((Document)((void * (*)(void *))JR_method(jtemp2, "getDataDocument"))(jtemp2));
        jtemp4 = this.getTransformDocumentInterface();
        jtemp3 = ((Document)((void * (*)(void *))JR_method(jtemp4, "getDoc"))(jtemp4));
        dataNode = jtemp3.importNode(document.getFirstChild(), true);
        if (dataNode != null) {
            jtemp6 = this.getTransformDocumentInterface();
            jtemp5 = ((Node)((void * (*)(void *))JR_method(jtemp6, "getBaseNode"))(jtemp6));
            jtemp5.appendChild(dataNode);
        }
        jtemp7 = this.getTransformDocumentInterface();
        return ((Document)((void * (*)(void *))JR_method(jtemp7, "getDoc"))(jtemp7));
   }
   virtual JString view()
   {
      TransformInfoCustomUriTransformer jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            JString result;
            success = XmlDocumentHelper_toString1(this.getDoc());
            jtemp8 = (TransformInfoCustomUriTransformer { }).jinit_TransformInfoCustomUriTransformer_2(this.abeClientInformation, this.getTransformInfoInterface());
            result = jtemp8.translate(success);
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.VIEWERROR)) {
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


void CustomUriTransformView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


