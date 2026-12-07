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
import "ShippingAddressView"
import "ValidationComponentInterface"
import "LogUtil"
import "TransformInfoInterface"
import "StreetAddress"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "TaxFactory"
import "TaxModuleInterface"
import "ShippingAddressesEntity"
import "BasicArrayList"
import "ShippingAddressData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class AddTaxValidationView : ShippingAddressView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ShippingAddressView::jimplements(jname);
   }

   void jfields_AddTaxValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AddTaxValidationView jinit_AddTaxValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_ShippingAddressView_1(transformInfoInterface);
        jfields_AddTaxValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      JObject jtemp1;
      TaxFactory jtemp2;
      WeblisketSession jtemp3;
      JString jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject storeFrontInterface;
            JObject taxInterface;
            ShippingAddressesEntity billingAddressesEntity;
            BasicArrayList streetAddressList;
            int size;
            this.streetAddress = (StreetAddress { }).jinit_StreetAddress_1_HttpServletRequest(this.getRequest());
            jtemp1 = this.getTransformInfoInterface();
            storeFrontInterface = StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(jtemp1, "getStoreName"))(jtemp1)));
            jtemp2 = TaxFactory_getInstance();
            taxInterface = jtemp2.getInstance2(this.abeClientInformation, storeFrontInterface);
            if (taxInterface == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((Boolean)((void * (*)(void *, void *, void *))JR_method(taxInterface, "isValid"))(taxInterface, this.streetAddress, storeFrontInterface)) == false) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp3 = this.getWeblisketSession();
            billingAddressesEntity = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp3.getUserName());
            streetAddressList = billingAddressesEntity.get__0();
            if (streetAddressList == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            size = streetAddressList.size();
            { int index; for (index = 0; index < size; index++) {
                StreetAddress aStreetAddress;
                aStreetAddress = ((StreetAddress)(streetAddressList.get_(index)));
                jtemp4 = aStreetAddress.getName();
                if (jtemp4.compareTo((ShippingAddressData_jclinit(), ShippingAddressData_TAX)) == 0) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            } }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      JObject jtemp6;
      TaxFactory jtemp7;
      WeblisketSession jtemp8;
      JString jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            JObject storeFrontInterface;
            JObject taxInterface;
            ShippingAddressesEntity billingAddressesEntity;
            BasicArrayList streetAddressList;
            int size;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp6 = this.getTransformInfoInterface();
            storeFrontInterface = StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(jtemp6, "getStoreName"))(jtemp6)));
            jtemp7 = TaxFactory_getInstance();
            taxInterface = jtemp7.getInstance2(this.abeClientInformation, storeFrontInterface);
            if (taxInterface == null) {
                stringBuffer.append(JR_lit("Unable to Load Tax Component<br/>"));
            } else {
                if (((Boolean)((void * (*)(void *, void *, void *))JR_method(taxInterface, "isValid"))(taxInterface, this.streetAddress, storeFrontInterface)) == false) {
                    stringBuffer.append(JR_lit("Unable to validate address with Tax Component<br/>"));
                }
            }
            jtemp8 = this.getWeblisketSession();
            billingAddressesEntity = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp8.getUserName());
            streetAddressList = billingAddressesEntity.get__0();
            size = streetAddressList.size();
            { int index; for (index = 0; index < size; index++) {
                StreetAddress aStreetAddress;
                aStreetAddress = ((StreetAddress)(streetAddressList.get_(index)));
                jtemp9 = aStreetAddress.getName();
                if (jtemp9.compareTo((ShippingAddressData_jclinit(), ShippingAddressData_TAX)) == 0) {
                    stringBuffer.append(JR_lit("Not a valid tax location<br/>"));
                }
            } }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to create validateInfo"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Creating ValidationInfo");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JObject getTransformInfoInterface()
   {
        return ShippingAddressView::getTransformInfoInterface();
   }
};


void AddTaxValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


