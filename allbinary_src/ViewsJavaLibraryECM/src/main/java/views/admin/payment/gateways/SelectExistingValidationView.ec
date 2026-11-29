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
// package views.admin.payment.gateways
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "ValidationComponentInterface"
import "TransformInfoInterface"
import "Document"
import "Node"
import "SelectExistingView"

public class SelectExistingValidationView : HttpStoreComponentView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || HttpStoreComponentView::jimplements(jname);
   }
   SelectExistingValidationView jinit_SelectExistingValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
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
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("validationInfo")));
   }
   virtual Document toXmlDoc()
   {
        return null;
   }
   virtual Node toXmlNode(Document document)
   {
        return null;
   }
   virtual JString view()
   {
      SelectExistingView jtemp1;
        jtemp1 = (SelectExistingView { }).jinit_SelectExistingView_1(this.getTransformInfoInterface());
        return jtemp1.view();
   }
   virtual JObject getTransformInfoInterface()
   {
        return HttpStoreComponentView::getTransformInfoInterface();
   }
};


void SelectExistingValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


