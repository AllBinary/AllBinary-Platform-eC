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
// package org.allbinary.business.user.commerce.shipping.modules
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicWeightShippingModule"
import "DomNodeInterface"
import "LogUtil"
import "Document"
import "Node"
import "ShippingMethodData"
import "ModDomHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "DomDocumentHelper"

public class BasicWeightShippingModuleView : BasicWeightShippingModule
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || BasicWeightShippingModule::jimplements(jname);
   }

   void jfields_BasicWeightShippingModuleView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicWeightShippingModuleView jinit_BasicWeightShippingModuleView_0()
   {
      jinit_BasicWeightShippingModule_0();
      jfields_BasicWeightShippingModuleView();
      {
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return null;
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JString validationInfo()
   {
        return null;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node shippingMethodNode;
            shippingMethodNode = document.createElement((ShippingMethodData_jclinit(), ShippingMethodData_NAME));
            shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodData_jclinit(), ShippingMethodData_NAME), this.getName()));
            shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodData_jclinit(), ShippingMethodData_DESCRIPTION), this.getDescription()));
            { Node jreturnValue = shippingMethodNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlNode"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Document toXmlDoc()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Document document;
            document = DomDocumentHelper_create_0();
            { Document jreturnValue = document; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("toXmlDoc"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { JString jreturnValue = this.commonStrings.NOT_IMPLEMENTED; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void BasicWeightShippingModuleView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


