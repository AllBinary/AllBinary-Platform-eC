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
import "ShippingAddressesEntity"
import "BasicArrayList"
import "StreetAddress"
import "ShippingAddressData"
import "StringUtil"
import "Document"
import "Node"

public class TaxValidationView : ShippingAddressView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ShippingAddressView::jimplements(jname);
   }
   TaxValidationView jinit_TaxValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_ShippingAddressView_1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      WeblisketSession jtemp1;
      JString jtemp2;
        ShippingAddressesEntity billingAddressesEntity;
        BasicArrayList streetAddressList;
        int size;
        jtemp1 = this.getWeblisketSession();
        billingAddressesEntity = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp1.getUserName());
        streetAddressList = billingAddressesEntity.get__0();
        if (streetAddressList == null) {
            return false;
        }
        size = streetAddressList.size();
        { int index; for (index = 0; index < size; index++) {
            StreetAddress aStreetAddress;
            aStreetAddress = ((StreetAddress)(streetAddressList.get_(index)));
            jtemp2 = aStreetAddress.getName();
            if (jtemp2.compareTo((ShippingAddressData_jclinit(), ShippingAddressData_TAX)) == 0) {
                this.streetAddress = aStreetAddress;
                return true;
            }
        } }
        return false;
   }
   virtual JString validationInfo()
   {
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        return jtemp3.EMPTY_STRING;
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


void TaxValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


