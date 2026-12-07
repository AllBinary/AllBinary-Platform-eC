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
// package views.generic.address.shipping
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
import "HttpServletRequest"
import "BasicArrayList"
import "TransformInfoHttpInterface"
import "TransformInfoInterface"
import "ShippingAddressData"
import "Node"
import "StreetAddress"
import "ModDomHelper"
import "StreetAddressData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class ShippingAddressesView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   HttpServletRequest request;
   BasicArrayList streetAddressList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_ShippingAddressesView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ShippingAddressesView jinit_ShippingAddressesView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      {
        JObject httpTransformInfoInterface;
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_ShippingAddressesView();
        httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
        jtemp1 = ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface));
        this.request = ((HttpServletRequest)(jtemp1.getRequest()));
      }
      return this;
   }
   virtual HttpServletRequest getRequest()
   {
        return this.request;
   }
   virtual Node toXmlNode(Document document)
   {
      Integer jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node billingAddressesNode;
            int size;
            billingAddressesNode = document.createElement((ShippingAddressData_jclinit(), ShippingAddressData_MULTIPLE));
            size = this.streetAddressList.size();
            { int index; for (index = 0; index < size; index++) {
                StreetAddress streetAddress;
                streetAddress = ((StreetAddress)(this.streetAddressList.get_(index)));
                billingAddressesNode.appendChild(streetAddress.toXmlNode(document));
            } }
            jtemp2 = (Integer { }).jinit_Integer_1(this.streetAddressList.size());
            billingAddressesNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (StreetAddressData_jclinit(), StreetAddressData_NUMBEROFADDRESSES), jtemp2.toString()));
            { Node jreturnValue = billingAddressesNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void ShippingAddressesView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


