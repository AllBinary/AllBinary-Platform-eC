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
import "HttpStoreComponentView"
import "RequestMapInterface"
import "LogUtil"
import "BasicItemData"
import "HttpServletRequest"
import "ItemInterface"
import "DownloadableItem"
import "HashMap"
import "TransformInfoInterface"
import "MultipartRequestParams"
import "BasicArrayListD"
import "BasicArrayList"
import "DownloadableItemView"
import "BasicItemView"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbFile"
import "StringMaker"
import "FileUtil"
import "ByteArrayInputStream"
import "FileItem"
import "ZipFileUtil"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "FilePathData"
import "URLGLOBALS"

public class DownloadableInventoryItemView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   HttpServletRequest request;
   JString id;
   JObject itemInterface;
   DownloadableItem downloadableItem;
   HashMap requestHashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RequestMapInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_DownloadableInventoryItemView()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   DownloadableInventoryItemView jinit_DownloadableInventoryItemView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_DownloadableInventoryItemView();
        jtemp1 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp1.getRequest()));
        this.getFormData();
      }
      return this;
   }
   DownloadableInventoryItemView jinit_DownloadableInventoryItemView_2(JObject transformInfoInterface, JString empty)
   {
      PageContext jtemp2;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_DownloadableInventoryItemView();
        jtemp2 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp2.getRequest()));
      }
      return this;
   }
   virtual int getTypeId()
   {
        return DownloadableInventoryItemView_TYPE_ID;
   }
   void getFormData()
   {
      MultipartRequestParams jtemp3;
      HashMap jtemp4;
        jtemp3 = (MultipartRequestParams { }).jinit_MultipartRequestParams_1_HttpServletRequest(this.request);
        this.setRequestHashMap(jtemp3.toHashMap());
        jtemp4 = this.getRequestHashMap();
        this.id = ((JString)(jtemp4.get_(this.basicItemData.ID)));
   }
   virtual void addDomNodeInterfaces()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        if (this.downloadableItem != null) {
            vector.add((DownloadableItemView { }).jinit_DownloadableItemView_1(this.downloadableItem));
        }
        this.addDomNodeInterface((BasicItemView { }).jinit_BasicItemView_2(this.itemInterface, vector));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp5;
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
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void processFile(FileItem fileItem)
   {
      FileUtil jtemp6;
        JString fileName;
        JString fullPath;
        AbFile itemResourceFile;
        StringMaker stringBuffer;
        AbFile file;
        char * byteArray;
        fileName = fileItem.getName();
        fullPath = this.getItemFilePath();
        itemResourceFile = AbFile_createAbFile(fullPath);
        itemResourceFile.mkdir();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(fullPath);
        stringBuffer.append(fileName);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("FileName: ")), JR_ofString(fileName)), this, JR_lit("processFile()"));
        file = AbFile_createAbFile(stringBuffer.toString());
        this.logUtil.putF(file.getPath(), this, JR_lit("processFiles()"));
        file.createNewFile();
        byteArray = fileItem.get_();
        jtemp6 = FileUtil_getInstance();
        jtemp6.write_2_InputStreamAbFile((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(byteArray)), file);
   }
   virtual void unzip(FileItem fileItem)
   {
      ZipFileUtil jtemp7;
        JString fileName;
        JString fullPath;
        StringMaker stringBuffer;
        AbFile file;
        fileName = fileItem.getName();
        fullPath = this.getItemFilePath();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(fullPath);
        stringBuffer.append(fileName);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("FileName: ")), JR_ofString(fileName)), this, JR_lit("unzip()"));
        file = AbFile_createAbFile(stringBuffer.toString());
        this.logUtil.putF(file.getPath(), this, JR_lit("unzip()"));
        jtemp7 = ZipFileUtil_getInstance();
        jtemp7.unzip(fullPath, file, fileName);
   }
   JString getItemFilePath()
   {
      WeblisketSession jtemp8;
        JObject storeFrontInterface;
        FilePathData filePathData;
        StringMaker stringBuffer;
        jtemp8 = this.getWeblisketSession();
        storeFrontInterface = StoreFrontFactory_getInstance1(jtemp8.getStoreName());
        filePathData = FilePathData_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getWebappPath());
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
        stringBuffer.appendchar(filePathData.SEPARATORCHAR);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)));
        stringBuffer.appendchar(filePathData.SEPARATORCHAR);
        stringBuffer.append(this.downloadableItem.getId());
        stringBuffer.appendchar(filePathData.SEPARATORCHAR);
        return stringBuffer.toString();
   }
   void setRequestHashMap(HashMap requestHashMap)
   {
        this.requestHashMap = requestHashMap;
   }
   virtual HashMap getRequestHashMap()
   {
        return this.requestHashMap;
   }
   virtual DownloadableItem getDownloadableItem()
   {
        return this.downloadableItem;
   }
};

int DownloadableInventoryItemView_TYPE_ID = 11;

void DownloadableInventoryItemView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


