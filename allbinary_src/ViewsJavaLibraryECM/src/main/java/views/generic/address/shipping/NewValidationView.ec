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
import "Document"
import "Node"

public class NewValidationView : ShippingAddressView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || ShippingAddressView::jimplements(jname);
   }
   NewValidationView jinit_NewValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_ShippingAddressView_1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
        this.streetAddress = (StreetAddress { }).jinit_StreetAddress_0();
        return true;
   }
   virtual JString validationInfo()
   {
        return JR_lit("Please contact the administrator.");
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


void NewValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


