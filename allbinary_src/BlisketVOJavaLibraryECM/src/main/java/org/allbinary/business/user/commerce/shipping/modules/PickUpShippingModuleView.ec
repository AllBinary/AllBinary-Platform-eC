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
import "PickUpShippingModule"
import "DomNodeInterface"
import "LogUtil"
import "Document"
import "Node"
import "ShippingMethodData"
import "ModDomHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class PickUpShippingModuleView : PickUpShippingModule
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || PickUpShippingModule::jimplements(jname);
   }

   void jfields_PickUpShippingModuleView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PickUpShippingModuleView jinit_PickUpShippingModuleView_0()
   {
      jinit_PickUpShippingModule_0();
      jfields_PickUpShippingModuleView();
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
   virtual Document toXmlDoc()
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
   virtual JString validationInfo()
   {
        return null;
   }
   virtual JString view()
   {
        return null;
   }
};


void PickUpShippingModuleView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


