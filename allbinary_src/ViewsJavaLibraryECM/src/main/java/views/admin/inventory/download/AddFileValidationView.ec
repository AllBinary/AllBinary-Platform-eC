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
import "LogUtil"
import "BasicItemData"
import "TransformInfoInterface"
import "GLOBALS2"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "InventoryEntityFactory"
import "InventoryEntity"
import "MoneyException"
import "BasicItemValidation"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "StringMaker"
import "URLGLOBALS"
import "AbFile"
import "DownloadItemData"
import "HttpFileUploadUtil"
import "FileItem"
import "HashMap"
import "StringUtil"
import "DownloadableItem"
import "DownloadableItemValidation"
import "Document"
import "Node"
import "FileData"

public class AddFileValidationView : DownloadableInventoryItemView
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || DownloadableInventoryItemView::jimplements(jname);
   }

   void jfields_AddFileValidationView()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   AddFileValidationView jinit_AddFileValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_DownloadableInventoryItemView_1(transformInfoInterface);
        jfields_AddFileValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      HashMap jtemp1;
      StringValidationUtil jtemp2;
      LogConfigTypeFactory jtemp3;
      InventoryEntityFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      BasicItemValidation jtemp7;
      LogConfigTypeFactory jtemp8;
      WeblisketSession jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      LogConfigTypeFactory jtemp14;
      HashMap jtemp15;
      HttpFileUploadUtil jtemp16;
      HashMap jtemp17;
      HashMap jtemp18;
      HashMap jtemp19;
      HttpFileUploadUtil jtemp20;
      HashMap jtemp21;
      HashMap jtemp22;
      HttpFileUploadUtil jtemp23;
      HashMap jtemp24;
      StringUtil jtemp25;
      StringUtil jtemp26;
      LogConfigTypeFactory jtemp27;
      LogConfigTypeFactory jtemp28;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString command;
            JObject storeFrontInterface;
            JString fullCategory;
            AbFile categoryFile;
            JObject downloadableFileObject;
            JObject licenseFileObject;
            JObject extraFilesObject;
            HashMap hashMap;
            JObject licenseObject;
            JObject fileObject;
            DownloadableItemValidation downloadableItemValidation;
            jtemp1 = this.getRequestHashMap();
            command = ((JString)(jtemp1.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
            jtemp2 = StringValidationUtil_getInstance();
            if (jtemp2.isEmpty(command) || (command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_ADDPRODUCT)) != 0 && command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_ADDANOTHERDOWNLOADABLE)) != 0)) {
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Invalid AdminCommand=")), JR_ofString(command)), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                InventoryEntity inventoryEntity;
                jtemp4 = InventoryEntityFactory_getInstance();
                inventoryEntity = jtemp4.getInventoryEntityInstance();
                this.itemInterface = inventoryEntity.getItem(this.id);
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(MoneyException))) {
                MoneyException e = (MoneyException)jcaught2;
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                    this.logUtil.put(JR_lit("Existing Item With MoneyException"), this, this.commonStrings.IS_VALID, e);
                }
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            if (this.itemInterface == null) {
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
                    this.logUtil.putF(JR_lit("Item Does Not Exist"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp7 = (BasicItemValidation { }).jinit_BasicItemValidation_1(this.itemInterface);
            if (jtemp7.isValid() == false) {
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                    this.logUtil.putF(JR_lit("BasicItem is not valid"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp9 = this.getWeblisketSession();
            storeFrontInterface = StoreFrontFactory_getInstance1(jtemp9.getStoreName());
            jtemp13 = (StringMaker { }).jinit_StringMaker_0();
            jtemp12 = jtemp13.append(URLGLOBALS_getWebappPath());
            jtemp11 = jtemp12.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
            jtemp10 = jtemp11.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
            fullCategory = jtemp10.toString();
            categoryFile = AbFile_createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                jtemp14 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Category Does Not Exist: ")), JR_ofString(fullCategory)), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp15 = this.getRequestHashMap();
            downloadableFileObject = jtemp15.get_((DownloadItemData_jclinit(), DownloadItemData_FILE_));
            jtemp16 = HttpFileUploadUtil_getInstance();
            if (jtemp16.isValid(downloadableFileObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(downloadableFileObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
                HttpFileUploadUtil_log_1_FileItem(fileItem);
                if (this.isValid_2(fileName, size) == false) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                } else {
                    this.processFile(fileItem);
                    jtemp18 = this.getRequestHashMap();
                    jtemp18.put((DownloadItemData_jclinit(), DownloadItemData_SIZE), JR_ofLong(size));
                }
            } else {
                jtemp17 = this.getRequestHashMap();
                jtemp17.remove((DownloadItemData_jclinit(), DownloadItemData_FILE_));
            }
            jtemp19 = this.getRequestHashMap();
            licenseFileObject = jtemp19.get_((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE));
            jtemp20 = HttpFileUploadUtil_getInstance();
            if (jtemp20.isValid(licenseFileObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(licenseFileObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
                HttpFileUploadUtil_log_1_FileItem(fileItem);
                if (this.isValid_2(fileName, size) == false) {
                } else {
                    this.processFile(fileItem);
                }
            } else {
                jtemp21 = this.getRequestHashMap();
                jtemp21.remove((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE));
            }
            jtemp22 = this.getRequestHashMap();
            extraFilesObject = jtemp22.get_((DownloadItemData_jclinit(), DownloadItemData_EXTRA_FILES));
            jtemp23 = HttpFileUploadUtil_getInstance();
            if (jtemp23.isValid(extraFilesObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(extraFilesObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
                HttpFileUploadUtil_log_1_FileItem(fileItem);
                if (this.isValid_2(fileName, size) == false) {
                } else {
                    this.processFile(fileItem);
                    this.unzip(fileItem);
                }
            } else {
                jtemp24 = this.getRequestHashMap();
                jtemp24.remove((DownloadItemData_jclinit(), DownloadItemData_EXTRA_FILES));
            }
            hashMap = this.getRequestHashMap();
            hashMap.put(this.basicItemData.ID, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)));
            licenseObject = hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE));
            if (licenseObject != null) {
                hashMap.put((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE), (((FileItem)(licenseObject))).getName());
            } else {
                jtemp25 = StringUtil_getInstance();
                hashMap.put((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE), jtemp25.EMPTY_STRING);
            }
            fileObject = hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_FILE_));
            if (fileObject != null) {
                hashMap.put((DownloadItemData_jclinit(), DownloadItemData_FILE_), (((FileItem)(fileObject))).getName());
            } else {
                jtemp26 = StringUtil_getInstance();
                hashMap.put((DownloadItemData_jclinit(), DownloadItemData_FILE_), jtemp26.EMPTY_STRING);
            }
            this.downloadableItem = (DownloadableItem { }).jinit_DownloadableItem_1_HashMap(hashMap);
            downloadableItemValidation = (DownloadableItemValidation { }).jinit_DownloadableItemValidation_1(this.downloadableItem);
            if (downloadableItemValidation.isValid() == false) {
                jtemp27 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.VIEW)) {
                    this.logUtil.putF(JR_lit("DownloadableItem is not valid"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.VIEWERROR)) {
                this.logUtil.put(JR_lit("Exception in validation"), this, this.commonStrings.IS_VALID, e);
            }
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
      HashMap jtemp29;
      StringValidationUtil jtemp30;
      StringUtil jtemp31;
      LogConfigTypeFactory jtemp32;
      WeblisketSession jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      LogConfigTypeFactory jtemp38;
      HashMap jtemp39;
      HttpFileUploadUtil jtemp40;
      HashMap jtemp41;
      HttpFileUploadUtil jtemp42;
      HashMap jtemp43;
      HttpFileUploadUtil jtemp44;
      LogConfigTypeFactory jtemp45;
      LogConfigTypeFactory jtemp46;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            StringMaker stringBuffer;
            JString command;
            BasicItemValidation basicItemValidation;
            JObject storeFrontInterface;
            JString fullCategory;
            AbFile categoryFile;
            JObject downloadableFileObject;
            JObject licenseFileObject;
            JObject extraFilesObject;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp29 = this.getRequestHashMap();
            command = ((JString)(jtemp29.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
            jtemp30 = StringValidationUtil_getInstance();
            if (jtemp30.isEmpty(command) || (command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_ADDPRODUCT)) != 0 && command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_ADDANOTHERDOWNLOADABLE)) != 0)) {
                jtemp31 = StringUtil_getInstance();
                { JString jreturnValue = jtemp31.EMPTY_STRING; JR_pop(&jtry3); return jreturnValue; }
            }
            if (this.itemInterface == null) {
                JString ITEM_NOT_FOUND;
                ITEM_NOT_FOUND = JR_lit("Item Does Not Exist");
                jtemp32 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.VIEW)) {
                    this.logUtil.putF(ITEM_NOT_FOUND, this, JR_lit("validationInfo()"));
                }
                { JString jreturnValue = ITEM_NOT_FOUND; JR_pop(&jtry3); return jreturnValue; }
            }
            basicItemValidation = (BasicItemValidation { }).jinit_BasicItemValidation_1(this.itemInterface);
            if (basicItemValidation.isValid() == false) {
                stringBuffer.append(basicItemValidation.validationInfo());
                stringBuffer.append(JR_lit("<br/>"));
            }
            jtemp33 = this.getWeblisketSession();
            storeFrontInterface = StoreFrontFactory_getInstance1(jtemp33.getStoreName());
            jtemp37 = (StringMaker { }).jinit_StringMaker_0();
            jtemp36 = jtemp37.append(URLGLOBALS_getWebappPath());
            jtemp35 = jtemp36.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
            jtemp34 = jtemp35.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
            fullCategory = jtemp34.toString();
            jtemp38 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp38.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Category: ")), JR_ofString(fullCategory)), this, JR_lit("validationInfo()"));
            }
            categoryFile = AbFile_createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                stringBuffer.append(JR_lit("Category "));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
                stringBuffer.append(JR_lit(" does not exist."));
                stringBuffer.append(JR_lit("<br />"));
            }
            jtemp39 = this.getRequestHashMap();
            downloadableFileObject = jtemp39.get_((DownloadItemData_jclinit(), DownloadItemData_FILE_));
            jtemp40 = HttpFileUploadUtil_getInstance();
            if (jtemp40.isValid(downloadableFileObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(downloadableFileObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
                this.validationInfo_3(stringBuffer, fileName, size);
            } else {
                stringBuffer.append(JR_lit("Download File Missing"));
                stringBuffer.append(JR_lit("<br/>"));
            }
            jtemp41 = this.getRequestHashMap();
            licenseFileObject = jtemp41.get_((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE));
            jtemp42 = HttpFileUploadUtil_getInstance();
            if (jtemp42.isValid(licenseFileObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(licenseFileObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
                this.validationInfo_3(stringBuffer, fileName, size);
            } else {
            }
            jtemp43 = this.getRequestHashMap();
            extraFilesObject = jtemp43.get_((DownloadItemData_jclinit(), DownloadItemData_EXTRA_FILES));
            jtemp44 = HttpFileUploadUtil_getInstance();
            if (jtemp44.isValid(extraFilesObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(extraFilesObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
                this.validationInfo_3(stringBuffer, fileName, size);
            } else {
            }
            if (this.downloadableItem != null) {
                DownloadableItemValidation downloadableItemValidation;
                downloadableItemValidation = (DownloadableItemValidation { }).jinit_DownloadableItemValidation_1(this.downloadableItem);
                if (downloadableItemValidation.isValid() == false) {
                    JString log;
                    log = downloadableItemValidation.validationInfo();
                    jtemp45 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp45.VIEW)) {
                        this.logUtil.putF(log, this, this.commonStrings.IS_VALID);
                    }
                    stringBuffer.append(log);
                    stringBuffer.append(JR_lit("<br/>"));
                }
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp46 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp46.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Getting Validation Info");
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   Boolean isValid_2(JString fileName, int64 size)
   {
      LogConfigTypeFactory jtemp47;
      LogConfigTypeFactory jtemp48;
      StringValidationUtil jtemp49;
      LogConfigTypeFactory jtemp50;
        FileData fileData;
        fileData = FileData_getInstance();
        if (size > ((int64) fileData.MINDOWNLOADABLEFILESIZE)) {
            if (size < ((int64) fileData.MAXDOWNLOADABLEFILESIZE)) {
                jtemp49 = StringValidationUtil_getInstance();
                if (!jtemp49.isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    jtemp50 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp50.VIEW)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("File name is not valid: "));
                        stringBuffer.append(fileName);
                        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                    }
                    return false;
                } else {
                }
            } else {
                jtemp48 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp48.VIEW)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("File Size To Large: "));
                    stringBuffer.appendlong(size);
                    stringBuffer.append(JR_lit(">"));
                    stringBuffer.appendint(fileData.MAXDOWNLOADABLEFILESIZE);
                    this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
        } else {
            jtemp47 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp47.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("File Size To Small: "));
                stringBuffer.appendlong(size);
                stringBuffer.append(JR_lit(">"));
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE);
                this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            }
            return false;
        }
        return true;
   }
   void validationInfo_3(StringMaker stringBuffer, JString fileName, int64 size)
   {
      StringValidationUtil jtemp51;
        FileData fileData;
        fileData = FileData_getInstance();
        if (size > ((int64) fileData.MINDOWNLOADABLEFILESIZE)) {
            if (size < ((int64) fileData.MAXDOWNLOADABLEFILESIZE)) {
                jtemp51 = StringValidationUtil_getInstance();
                if (!jtemp51.isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    stringBuffer.append(JR_lit("File Name must be more than "));
                    stringBuffer.appendint(fileData.MINLEN);
                    stringBuffer.append(JR_lit(" and less than "));
                    stringBuffer.appendint(fileData.MAXLEN);
                    stringBuffer.append(JR_lit(" characters in length: "));
                    stringBuffer.append(fileName);
                    stringBuffer.append(JR_lit("<br/>"));
                } else {
                }
            } else {
                stringBuffer.append(JR_lit("File Is Not The Right Size. "));
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE);
                stringBuffer.append(JR_lit("< >"));
                stringBuffer.appendint(fileData.MAXDOWNLOADABLEFILESIZE);
                stringBuffer.append(JR_lit("<br/>"));
            }
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return DownloadableInventoryItemView::getTransformInfoInterface();
   }
};

JString AddFileValidationView_ADDPRODUCT;
JString AddFileValidationView_ADDANOTHERDOWNLOADABLE;

void AddFileValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AddFileValidationView_ADDPRODUCT = JR_lit("Finish");
   
   AddFileValidationView_ADDANOTHERDOWNLOADABLE = JR_lit("Add Another");
}


