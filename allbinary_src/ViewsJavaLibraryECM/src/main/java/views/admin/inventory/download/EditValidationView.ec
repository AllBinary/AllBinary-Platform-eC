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
import "DownloadItemsEntityFactory"
import "DownloadItemsEntity"
import "BasicArrayList"
import "DownloadableItem"
import "Document"
import "Node"
import "StringMaker"
import "MoneyException"

public class EditValidationView : DownloadableInventoryItemView
{
public:
   JString downloadItemId;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || DownloadableInventoryItemView::jimplements(jname);
   }
   EditValidationView jinit_EditValidationView_1(JObject transformInfoInterface)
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
      InventoryEntity jtemp4;
      InventoryEntityFactory jtemp5;
      DownloadItemsEntityFactory jtemp6;
        int downloadable;
        jtemp3 = StringValidationUtil_getInstance();
        if (this.id == null || !jtemp3.isNumber(this.id)) {
            return false;
        }
        jtemp5 = InventoryEntityFactory_getInstance();
        jtemp4 = jtemp5.getInventoryEntityInstance();
        this.itemInterface = jtemp4.getItem(this.id);
        if (this.itemInterface == null) {
            return false;
        }
        downloadable = Integer_parseInt(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)));
        if (downloadable != 0) {
            DownloadItemsEntity downloadItemsEntity;
            BasicArrayList vector;
            jtemp6 = DownloadItemsEntityFactory_getInstance();
            downloadItemsEntity = jtemp6.getDownloadItemsEntityInstance();
            vector = downloadItemsEntity.getForItem_2(this.id, this.downloadItemId);
            if (vector.size() != 1) {
                return false;
            }
            this.downloadableItem = ((DownloadableItem)(vector.get_(0)));
        } else {
            return false;
        }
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
      StringValidationUtil jtemp7;
      InventoryEntity jtemp8;
      InventoryEntityFactory jtemp9;
        StringMaker stringBuffer;
        int downloadable;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = StringValidationUtil_getInstance();
        if (this.id == null || !jtemp7.isNumber(this.id)) {
            stringBuffer.append(JR_lit("Id is not valid.<br />"));
        }
        jtemp9 = InventoryEntityFactory_getInstance();
        jtemp8 = jtemp9.getInventoryEntityInstance();
        if (jtemp8.getItem(this.id) == null) {
            stringBuffer.append(JR_lit("Item does not exist.<br />"));
        }
        downloadable = Integer_parseInt(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)));
        if (downloadable != 0) {
            if (this.downloadableItem == null) {
                stringBuffer.append(JR_lit("DownloadableItem does not exist for item.<br />"));
            }
        } else {
            stringBuffer.append(JR_lit("Item should not have DownloadableItem.<br />"));
        }
        return stringBuffer.toString();
   }
   virtual JObject getTransformInfoInterface()
   {
        return DownloadableInventoryItemView::getTransformInfoInterface();
   }
};


void EditValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


