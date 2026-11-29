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
// package views.admin.inventory.download
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DownloadableInventoryItemView"
import "ValidationComponentInterface"
import "StringUtil"
import "BasicItem"
import "ItemInterface"
import "DownloadableItem"
import "TransformInfoInterface"
import "Document"
import "Node"

public class NewValidationView : DownloadableInventoryItemView
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || DownloadableInventoryItemView::jimplements(jname);
   }
   NewValidationView jinit_NewValidationView_1(JObject transformInfoInterface)
   {
      StringUtil jtemp1;
      {
        jtemp1 = StringUtil_getInstance();
        jinit_DownloadableInventoryItemView_2(transformInfoInterface, jtemp1.EMPTY_STRING);
        this.itemInterface = ((JObject)((BasicItem { }).jinit_BasicItem_0()));
        this.downloadableItem = (DownloadableItem { }).jinit_DownloadableItem_1_String(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)));
      }
      return this;
   }
   virtual Boolean isValid()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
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
   virtual JString validationInfo()
   {
        return JR_lit("Error Creating New Downloadable Item");
   }
   virtual JObject getTransformInfoInterface()
   {
        return DownloadableInventoryItemView::getTransformInfoInterface();
   }
};


void NewValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


