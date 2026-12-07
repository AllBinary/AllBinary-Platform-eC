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
import "TransformInfoInterface"
import "StreetAddress"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "TaxFactory"
import "ShippingAddressesEntity"
import "BasicArrayList"
import "ShippingAddressData"
import "Document"
import "Node"

public class UpdateTaxValidationView : ShippingAddressView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ShippingAddressView::jimplements(jname);
   }
   UpdateTaxValidationView jinit_UpdateTaxValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_ShippingAddressView_1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      JObject jtemp1;
      TaxFactory jtemp2;
      TaxFactory jtemp3;
      WeblisketSession jtemp4;
      JString jtemp5;
        JObject storeFrontInterface;
        ShippingAddressesEntity billingAddressesEntity;
        BasicArrayList streetAddressList;
        int count;
        int size;
        this.streetAddress = (StreetAddress { }).jinit_StreetAddress_1_HttpServletRequest(this.getRequest());
        jtemp1 = this.getTransformInfoInterface();
        storeFrontInterface = StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(jtemp1, "getStoreName"))(jtemp1)));
        jtemp3 = TaxFactory_getInstance();
        jtemp2 = jtemp3.getInstance2(this.abeClientInformation, storeFrontInterface);
        if (jtemp2.isValid(this.streetAddress, storeFrontInterface) == false) {
            return false;
        }
        jtemp4 = this.getWeblisketSession();
        billingAddressesEntity = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp4.getUserName());
        streetAddressList = billingAddressesEntity.get__0();
        if (streetAddressList == null) {
            return false;
        }
        count = 0;
        size = streetAddressList.size();
        { int index; for (index = 0; index < size; index++) {
            StreetAddress aStreetAddress;
            aStreetAddress = ((StreetAddress)(streetAddressList.get_(index)));
            jtemp5 = aStreetAddress.getName();
            if (jtemp5.compareTo((ShippingAddressData_jclinit(), ShippingAddressData_TAX)) == 0) {
                count++;
            }
        } }
        if (count != 1) {
            return false;
        }
        return true;
   }
   virtual JString validationInfo()
   {
        return JR_lit("Unable to update tax location.");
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


void UpdateTaxValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


