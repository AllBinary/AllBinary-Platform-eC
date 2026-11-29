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
// package views.generic.payment
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaymentView"
import "ValidationComponentInterface"
import "TransformInfoInterface"
import "Document"
import "Node"
import "MESSAGES"

public class ValidationView : PaymentView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || PaymentView::jimplements(jname);
   }
   ValidationView jinit_ValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_PaymentView_1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
        return true;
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
        return (MESSAGES_jclinit(), MESSAGES_CONTACTADMIN);
   }
   virtual JObject getTransformInfoInterface()
   {
        return PaymentView::getTransformInfoInterface();
   }
};


void ValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


