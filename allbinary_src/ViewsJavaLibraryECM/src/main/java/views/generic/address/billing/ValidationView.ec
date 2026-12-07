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
// package views.generic.address.billing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BillingAddressesView"
import "ValidationComponentInterface"
import "TransformInfoInterface"
import "BillingAddressesEntity"
import "Document"
import "Node"

public class ValidationView : BillingAddressesView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || BillingAddressesView::jimplements(jname);
   }
   ValidationView jinit_ValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_BillingAddressesView_1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      WeblisketSession jtemp1;
        BillingAddressesEntity billingAddressesEntity;
        jtemp1 = this.getWeblisketSession();
        billingAddressesEntity = (BillingAddressesEntity { }).jinit_BillingAddressesEntity_1(jtemp1.getUserName());
        this.streetAddresses = billingAddressesEntity.get__0();
        if (this.streetAddresses == null) {
            return false;
        }
        if (this.streetAddresses.size() < 1) {
            return false;
        }
        return true;
   }
   virtual JString validationInfo()
   {
        return JR_lit("No Billing Addresses to display.<br />");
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
        return BillingAddressesView::getTransformInfoInterface();
   }
};


void ValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


