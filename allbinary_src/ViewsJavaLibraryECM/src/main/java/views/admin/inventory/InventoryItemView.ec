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
// package views.admin.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "RequestMapInterface"
import "LogUtil"
import "BasicItemData"
import "HttpServletRequest"
import "MediaData"
import "ItemInterface"
import "BasicArrayList"
import "HashMap"
import "TransformInfoInterface"
import "MultipartRequestParams"
import "HttpFileUploadUtil"
import "FileItem"
import "HttpRequestUtil"
import "AbPathData"
import "PathUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "BasicItem"
import "BasicArrayListD"
import "DownloadableItem"
import "DownloadableItemView"
import "BasicItemView"
import "Set"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "InventoryUploadMediaUtil"

public class InventoryItemView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   HttpServletRequest request;
   JString imageFileName;
   MediaData mediaData;
   JObject itemInterface;
   BasicArrayList downloadableItemVector;
   HashMap requestHashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RequestMapInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_InventoryItemView()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   InventoryItemView jinit_InventoryItemView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_InventoryItemView();
        jtemp1 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp1.getRequest()));
        this.getFormData();
      }
      return this;
   }
   InventoryItemView jinit_InventoryItemView_2(JObject transformInfoInterface, JString empty)
   {
      PageContext jtemp2;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_InventoryItemView();
        jtemp2 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp2.getRequest()));
      }
      return this;
   }
   virtual int getTypeId()
   {
        return InventoryItemView_TYPE_ID;
   }
   void getFormData()
   {
      MultipartRequestParams jtemp3;
      HashMap jtemp4;
      HttpFileUploadUtil jtemp5;
      HttpRequestUtil jtemp6;
      LogConfigTypeFactory jtemp7;
        JObject imageFileItemObject;
        jtemp3 = (MultipartRequestParams { }).jinit_MultipartRequestParams_1_HttpServletRequest(this.request);
        this.setRequestHashMap(jtemp3.toHashMap());
        jtemp4 = this.getRequestHashMap();
        imageFileItemObject = jtemp4.get_(this.basicItemData.IMAGE);
        jtemp5 = HttpFileUploadUtil_getInstance();
        if (jtemp5.isValid(imageFileItemObject)) {
            FileItem fileItem;
            fileItem = ((FileItem)(imageFileItemObject));
            if (fileItem != null && fileItem.getSize() > 1) {
                AbPathData pathData;
                PathUtil pathUtil;
                jtemp6 = HttpRequestUtil_getInstance();
                this.imageFileName = jtemp6.generateFileName(fileItem.getName());
                pathData = AbPathData_getInstance();
                pathUtil = PathUtil_getInstance();
                this.mediaData = MediaData_get_(pathData.getExtension(this.imageFileName));
                this.imageFileName = pathUtil.getWithoutExtension(this.imageFileName);
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEWERROR)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Uploaded File Data: "));
                    stringBuffer.append(this.imageFileName);
                    stringBuffer.append(JR_lit(" Extension: "));
                    stringBuffer.append(this.mediaData.getName());
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("getFormData()"));
                }
            }
        }
        this.itemInterface = ((JObject)((BasicItem { }).jinit_BasicItem_1(this.getRequestHashMap())));
   }
   virtual void addDomNodeInterfaces()
   {
        BasicArrayList vector;
        DownloadableItem downloadableItem;
        int size;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        downloadableItem = null;
        size = this.downloadableItemVector.size();
        { int index; for (index = 0; index < size; index++) {
            downloadableItem = ((DownloadableItem)(this.downloadableItemVector.get_(index)));
            vector.add((DownloadableItemView { }).jinit_DownloadableItemView_1(downloadableItem));
        } }
        this.addDomNodeInterface((BasicItemView { }).jinit_BasicItemView_2(this.itemInterface, vector));
   }
   virtual JObject getItemInterface()
   {
        return this.itemInterface;
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void processImageFiles()
   {
      HashMap jtemp9;
      WeblisketSession jtemp10;
      HashMap jtemp11;
        JObject set_;
        JObject * fieldNameArray;
        int size;
        jtemp9 = this.getRequestHashMap();
        set_ = jtemp9.keySet();
        fieldNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(fieldNameArray);
        { int index; for (index = 0; index < size; index++) {
            JString fieldName;
            fieldName = ((JString)(fieldNameArray[index]));
            if (fieldName.compareTo(this.basicItemData.IMAGE) == 0) {
                JObject storeFrontInterface;
                InventoryUploadMediaUtil inventoryUploadMediaUtil;
                FileItem fileItem;
                jtemp10 = this.getWeblisketSession();
                storeFrontInterface = StoreFrontFactory_getInstance1(jtemp10.getStoreName());
                inventoryUploadMediaUtil = (InventoryUploadMediaUtil { }).jinit_InventoryUploadMediaUtil_2(storeFrontInterface, this.itemInterface);
                jtemp11 = this.getRequestHashMap();
                fileItem = ((FileItem)(jtemp11.get_(this.basicItemData.IMAGE)));
                this.itemInterface = inventoryUploadMediaUtil.saveFiles(fileItem.get_(), this.imageFileName, this.mediaData);
            }
        } }
   }
   void setRequestHashMap(HashMap requestHashMap)
   {
        this.requestHashMap = requestHashMap;
   }
   virtual HashMap getRequestHashMap()
   {
        return this.requestHashMap;
   }
};

int InventoryItemView_TYPE_ID = 10;

void InventoryItemView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


