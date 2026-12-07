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
import "TransformInfoInterface"
import "RequestParams"
import "HashMap"
import "DownloadItemData"
import "StringValidationUtil"
import "InventoryEntityFactory"
import "InventoryEntity"
import "DownloadItemsEntityFactory"
import "DownloadItemsEntity"
import "BasicArrayList"
import "Document"
import "Node"
import "StringMaker"

public class DeleteFileValidationView : DownloadableInventoryItemView
{
public:
   JString downloadItemId;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || DownloadableInventoryItemView::jimplements(jname);
   }
   DeleteFileValidationView jinit_DeleteFileValidationView_1(JObject transformInfoInterface)
   {
      StringUtil jtemp1;
      {
        jtemp1 = StringUtil_getInstance();
        jinit_DownloadableInventoryItemView_2(transformInfoInterface, jtemp1.EMPTY_STRING);
        this.getFormData();
      }
      return this;
   }
   virtual void getFormData()
   {
      RequestParams jtemp2;
        HashMap hashMap;
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(this.request);
        hashMap = jtemp2.toHashMap();
        if (hashMap == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Request Params Found")));
        }
        this.id = ((JString)(hashMap.get_(this.basicItemData.ID)));
        this.downloadItemId = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_ID))));
   }
   virtual Boolean isValid()
   {
      StringValidationUtil jtemp3;
      InventoryEntityFactory jtemp4;
      DownloadItemsEntityFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InventoryEntity inventoryEntity;
            DownloadItemsEntity downloadItemsEntity;
            BasicArrayList vector;
            jtemp3 = StringValidationUtil_getInstance();
            if (this.id == null || !jtemp3.isNumber(this.id)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp4 = InventoryEntityFactory_getInstance();
            inventoryEntity = jtemp4.getInventoryEntityInstance();
            this.itemInterface = inventoryEntity.getItem(this.id);
            if (this.itemInterface == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp5 = DownloadItemsEntityFactory_getInstance();
            downloadItemsEntity = jtemp5.getDownloadItemsEntityInstance();
            vector = downloadItemsEntity.getForItem_2(this.id, this.downloadItemId);
            if (vector.size() != 1) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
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
      StringValidationUtil jtemp6;
      InventoryEntity jtemp7;
      InventoryEntityFactory jtemp8;
      DownloadItemsEntityFactory jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            DownloadItemsEntity downloadItemsEntity;
            BasicArrayList vector;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp6 = StringValidationUtil_getInstance();
            if (this.id == null || !jtemp6.isNumber(this.id)) {
                stringBuffer.append(JR_lit("Id is not valid.<br />"));
            }
            jtemp8 = InventoryEntityFactory_getInstance();
            jtemp7 = jtemp8.getInventoryEntityInstance();
            if (jtemp7.getItem(this.id) == null) {
                stringBuffer.append(JR_lit("Item does not exist.<br />"));
            }
            jtemp9 = DownloadItemsEntityFactory_getInstance();
            downloadItemsEntity = jtemp9.getDownloadItemsEntityInstance();
            vector = downloadItemsEntity.getForItem_2(this.id, this.downloadItemId);
            if (vector.size() == 0) {
                stringBuffer.append(JR_lit("DownloadItem does not exist.<br />"));
            }
            if (vector.size() > 1) {
                stringBuffer.append(JR_lit("To Many DownloadItems exist.<br />"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            return JR_lit("Unkown Validation Error.<br />");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return DownloadableInventoryItemView::getTransformInfoInterface();
   }
};


void DeleteFileValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


