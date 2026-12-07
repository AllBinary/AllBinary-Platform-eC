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
import "ShippingAddressesView"
import "ValidationComponentInterface"
import "TransformInfoInterface"
import "ShippingAddressesEntity"
import "StreetAddress"
import "Document"
import "Node"

public class ValidationView : ShippingAddressesView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ShippingAddressesView::jimplements(jname);
   }
   ValidationView jinit_ValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_ShippingAddressesView_1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      WeblisketSession jtemp1;
        ShippingAddressesEntity billingAddressesEntity;
        int size;
        jtemp1 = this.getWeblisketSession();
        billingAddressesEntity = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp1.getUserName());
        this.streetAddressList = billingAddressesEntity.get__0();
        if (this.streetAddressList == null) {
            return false;
        }
        size = this.streetAddressList.size();
        { int index; for (index = 0; index < size; index++) {
            StreetAddress streetAddress;
            streetAddress = ((StreetAddress)(this.streetAddressList.get_(index)));
            if (streetAddress.isValid() == false) {
                this.streetAddressList.remove(streetAddress);
            }
        } }
        if (this.streetAddressList.size() < 1) {
            return false;
        }
        return true;
   }
   virtual JString validationInfo()
   {
        return JR_lit("No Shipping Addresses to display.<br />");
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
        return ShippingAddressesView::getTransformInfoInterface();
   }
};


void ValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


