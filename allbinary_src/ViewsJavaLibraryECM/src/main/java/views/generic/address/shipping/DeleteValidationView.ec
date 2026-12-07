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
import "TransformInfoHttpInterface"
import "StreetAddressData"
import "TransformInfoInterface"
import "ShippingAddressesEntity"
import "Document"
import "Node"

public class DeleteValidationView : ShippingAddressView
{
public:
   JString value;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ShippingAddressView::jimplements(jname);
   }
   DeleteValidationView jinit_DeleteValidationView_1(JObject transformInfoInterface)
   {
      PageContext jtemp2;
      {
        JObject httpTransformInfoInterface;
        jinit_ShippingAddressView_1(transformInfoInterface);
        httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
        jtemp2 = ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface));
        
        this.value = jtemp2.getRequest().getParameter((StreetAddressData_jclinit(), StreetAddressData_ID));
      }
      return this;
   }
   virtual Boolean isValid()
   {
      WeblisketSession jtemp3;
      WeblisketSession jtemp4;
        ShippingAddressesEntity billingAddressesEntity;
        jtemp3 = this.getWeblisketSession();
        if (jtemp3.getUserName() != null) {
            return false;
        }
        jtemp4 = this.getWeblisketSession();
        billingAddressesEntity = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp4.getUserName());
        this.streetAddress = billingAddressesEntity.get__1((Integer { }).jinit_Integer_1_String(this.value));
        if (this.streetAddress == null) {
            return false;
        }
        return this.streetAddress.isValid();
   }
   virtual JString validationInfo()
   {
        return this.streetAddress.validationInfo();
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


void DeleteValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


