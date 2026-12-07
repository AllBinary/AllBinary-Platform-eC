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
import "TransformInfoHttpComposite"
import "TransformInterface"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "BasicArrayList"
import "TransformDocumentInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayListD"
import "TransformHttpRequestDocumentFactory"
import "TransformInfoInterface"
import "DomNodeInterface"
import "Document"
import "DomNodeHelper"
import "Node"
import "XmlDocumentHelper"
import "BasicTransformer"

public class HttpComponentView : TransformInfoHttpComposite
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   BasicArrayList domNodeInterfaceVector;
   JObject transformDocumentInterface;
   int NO_TYPE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || TransformInfoHttpComposite::jimplements(jname);
   }

   void jfields_HttpComponentView()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
    this.NO_TYPE = 0;
   }
   HttpComponentView jinit_HttpComponentView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_TransformInfoHttpComposite_1(transformInfoInterface);
        jfields_HttpComponentView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.domNodeInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.setTransformDocumentInterface(TransformHttpRequestDocumentFactory_getInstance2(this.getPageContext(), this.getWeblisketSession()));
      }
      return this;
   }
   virtual int getTypeId()
   {
        return this.NO_TYPE;
   }
   virtual JObject getTransformDocumentInterface()
   {
        return this.transformDocumentInterface;
   }
   virtual void setTransformDocumentInterface(JObject transformDocumentInterface)
   {
        this.transformDocumentInterface = transformDocumentInterface;
   }
   virtual void addDomNodeInterface(JObject domNodeInterface)
   {
        this.domNodeInterfaceVector.add(domNodeInterface);
   }
   virtual Document toXmlDoc()
   {
      Node jtemp2;
      JObject jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int size;
            size = this.domNodeInterfaceVector.size();
            { int index; for (index = 0; index < size; index++) {
                JObject domNodeInterface;
                domNodeInterface = ((JObject)(this.domNodeInterfaceVector.get_(index)));
                jtemp2 = ((Node)((void * (*)(void *))JR_method(this.transformDocumentInterface, "getBaseNode"))(this.transformDocumentInterface));
                jtemp2.appendChild(((Node)((void * (*)(void *, void *))JR_method(domNodeInterface, "toXmlNode"))(domNodeInterface, ((Document)((void * (*)(void *))JR_method(this.transformDocumentInterface, "getDoc"))(this.transformDocumentInterface)))));
            } }
            jtemp3 = this.getTransformDocumentInterface();
            { Document jreturnValue = ((Document)((void * (*)(void *))JR_method(jtemp3, "getDoc"))(jtemp3)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlDoc()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Document getDoc()
   {
      JObject jtemp5;
      Document jtemp6;
      JObject jtemp7;
      Node jtemp8;
      JObject jtemp9;
      JObject jtemp10;
        Document document;
        Node node;
        jtemp5 = this.getTransformInfoInterface();
        document = ((Document)((void * (*)(void *))JR_method(jtemp5, "getDataDocument"))(jtemp5));
        node = DomNodeHelper_getFirstChildElement(document);
        if (node != null) {
            Node dataNode;
            jtemp7 = this.getTransformDocumentInterface();
            jtemp6 = ((Document)((void * (*)(void *))JR_method(jtemp7, "getDoc"))(jtemp7));
            dataNode = jtemp6.importNode(node, true);
            if (dataNode != null) {
                jtemp9 = this.getTransformDocumentInterface();
                jtemp8 = ((Node)((void * (*)(void *))JR_method(jtemp9, "getBaseNode"))(jtemp9));
                jtemp8.appendChild(dataNode);
            }
        }
        jtemp10 = this.getTransformDocumentInterface();
        return ((Document)((void * (*)(void *))JR_method(jtemp10, "getDoc"))(jtemp10));
   }
   virtual JString view()
   {
      BasicTransformer jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            JString result;
            this.toXmlDoc();
            success = XmlDocumentHelper_toString1(this.getDoc());
            jtemp11 = (BasicTransformer { }).jinit_BasicTransformer_2(this.abeClientInformation, this.getTransformInfoInterface());
            result = jtemp11.translate(success);
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return TransformInfoHttpComposite::getTransformInfoInterface();
   }
};


void HttpComponentView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


