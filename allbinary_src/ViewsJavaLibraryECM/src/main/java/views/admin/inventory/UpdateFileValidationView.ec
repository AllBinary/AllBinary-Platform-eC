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
import "InventoryItemView"
import "ValidationComponentInterface"
import "LogUtil"
import "CommonStrings"
import "TransformInfoInterface"
import "GLOBALS2"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicItemValidation"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "StringMaker"
import "URLGLOBALS"
import "AbFile"
import "InventoryEntityFactory"
import "InventoryEntity"
import "HttpFileUploadUtil"
import "FileItem"
import "Document"
import "Node"
import "CommonSeps"
import "MoneyException"
import "FileData"
import "StringValidationUtil"

public class UpdateFileValidationView : InventoryItemView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || InventoryItemView::jimplements(jname);
   }

   void jfields_UpdateFileValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UpdateFileValidationView jinit_UpdateFileValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_InventoryItemView_1(transformInfoInterface);
        jfields_UpdateFileValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      HashMap jtemp2;
      LogConfigTypeFactory jtemp3;
      BasicItemValidation jtemp4;
      LogConfigTypeFactory jtemp5;
      WeblisketSession jtemp6;
      LogConfigTypeFactory jtemp7;
      InventoryEntityFactory jtemp8;
      HashMap jtemp9;
      HttpFileUploadUtil jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString command;
            JObject storeFrontInterface;
            StringMaker stringBuffer;
            JString fullCategory;
            AbFile categoryFile;
            InventoryEntity inventoryEntity;
            JObject anyType;
            jtemp2 = this.getRequestHashMap();
            command = ((JString)(jtemp2.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
            if (command == null || command.compareTo((UpdateFileValidationView_jclinit(), UpdateFileValidationView_UPDATEPRODUCT)) != 0) {
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Invalid AdminCommand=")), JR_ofString(command)), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp4 = (BasicItemValidation { }).jinit_BasicItemValidation_1(this.itemInterface);
            if (jtemp4.isValid() == false) {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                    this.logUtil.putF(JR_lit("BasicItem is not valid"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp6 = this.getWeblisketSession();
            storeFrontInterface = StoreFrontFactory_getInstance1(jtemp6.getStoreName());
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(URLGLOBALS_getWebappPath());
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
            fullCategory = stringBuffer.toString();
            categoryFile = AbFile_createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Category Does Not Exist: ")), JR_ofString(fullCategory)), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp8 = InventoryEntityFactory_getInstance();
            inventoryEntity = jtemp8.getInventoryEntityInstance();
            if (inventoryEntity.getItem(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface))) == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp9 = this.getRequestHashMap();
            anyType = jtemp9.get_(this.basicItemData.IMAGE);
            jtemp10 = HttpFileUploadUtil_getInstance();
            if (jtemp10.isValid(anyType)) {
                FileItem fileItem;
                int64 size;
                JString fileName;
                fileItem = ((FileItem)(anyType));
                size = fileItem.getSize();
                fileName = fileItem.getName();
                HttpFileUploadUtil_log_1_FileItem(fileItem);
                if (this.isValid_2(fileName, size) == false) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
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
      HashMap jtemp12;
      CommonSeps jtemp13;
      BasicItemValidation jtemp14;
      WeblisketSession jtemp15;
      LogConfigTypeFactory jtemp16;
      InventoryEntity jtemp17;
      InventoryEntityFactory jtemp18;
      LogConfigTypeFactory jtemp19;
      HashMap jtemp20;
      HttpFileUploadUtil jtemp21;
        StringMaker stringBuffer;
        JString command;
        JObject storeFrontInterface;
        JString fullCategory;
        JObject anyType;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = this.getRequestHashMap();
        command = ((JString)(jtemp12.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
        if (command == null || command.compareTo((UpdateFileValidationView_jclinit(), UpdateFileValidationView_UPDATEPRODUCT)) != 0) {
            jtemp13 = CommonSeps_getInstance();
            return jtemp13.SPACE;
        }
        jtemp14 = (BasicItemValidation { }).jinit_BasicItemValidation_1(this.itemInterface);
        stringBuffer.append(jtemp14.validationInfo());
        jtemp15 = this.getWeblisketSession();
        storeFrontInterface = StoreFrontFactory_getInstance1(jtemp15.getStoreName());
        fullCategory = JR_concat(JR_ofString(JR_concat(JR_ofObject(((JString)(URLGLOBALS_getWebappPath()))), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface))))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface))));
        jtemp16 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Category: ")), JR_ofString(fullCategory)), this, JR_lit("validationInfo()"));
        }
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp18 = InventoryEntityFactory_getInstance();
            jtemp17 = jtemp18.getInventoryEntityInstance();
            if (jtemp17.getItem(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface))) == null) {
                stringBuffer.append(JR_lit("Item does not exist.<br>"));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(MoneyException))) {
            MoneyException e = (MoneyException)jcaught2;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.VIEW)) {
                this.logUtil.putF(JR_lit("Existing Item With MoneyException"), this, JR_lit("validationInfo()"));
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        jtemp20 = this.getRequestHashMap();
        anyType = jtemp20.get_(this.basicItemData.IMAGE);
        jtemp21 = HttpFileUploadUtil_getInstance();
        if (jtemp21.isValid(anyType)) {
            FileItem fileItem;
            int64 size;
            JString fileName;
            JString fileItemFieldName;
            fileItem = ((FileItem)(anyType));
            size = fileItem.getSize();
            fileName = fileItem.getName();
            fileItemFieldName = fileItem.getFieldName();
            this.validationInfo_4(stringBuffer, fileName, fileItemFieldName, size);
        }
        return stringBuffer.toString();
   }
   Boolean isValid_2(JString fileName, int64 size)
   {
      LogConfigTypeFactory jtemp22;
      StringValidationUtil jtemp23;
        FileData fileData;
        fileData = FileData_getInstance();
        if (size > ((int64) fileData.MINIMAGEFILESIZE)) {
            if (size < ((int64) fileData.MAXIMAGEFILESIZE)) {
                jtemp23 = StringValidationUtil_getInstance();
                if (!jtemp23.isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    return false;
                }
            } else {
                jtemp22 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.VIEW)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("File Size To Large: "));
                    stringBuffer.appendlong(size);
                    stringBuffer.append(JR_lit(">"));
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
                    this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.processImageFiles();
        }
        return true;
   }
   void validationInfo_4(StringMaker stringBuffer, JString fileName, JString fileItemFieldName, int64 size)
   {
      StringValidationUtil jtemp24;
        FileData fileData;
        fileData = FileData_getInstance();
        if (size > ((int64) fileData.MINIMAGEFILESIZE)) {
            if (fileItemFieldName.compareTo(this.basicItemData.IMAGE) == 0) {
                if (size < ((int64) fileData.MAXIMAGEFILESIZE)) {
                    jtemp24 = StringValidationUtil_getInstance();
                    if (!jtemp24.isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                        stringBuffer.append(JR_lit("FileName must be >"));
                        stringBuffer.appendint(fileData.MINLEN);
                        stringBuffer.append(JR_lit("and <"));
                        stringBuffer.appendint(fileData.MAXLEN);
                        stringBuffer.append(JR_lit("<br />"));
                    }
                } else {
                    stringBuffer.append(JR_lit("Image File Is Not The Right Size. "));
                    stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
                    stringBuffer.append(JR_lit("< > "));
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
                    stringBuffer.append(JR_lit("<br />"));
                }
            }
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return InventoryItemView::getTransformInfoInterface();
   }
};

JString UpdateFileValidationView_UPDATEPRODUCT;

void UpdateFileValidationView_jclinit()
{
   static bool jdone = false;
      CommonStrings jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = CommonStrings_getInstance();
    
   UpdateFileValidationView_UPDATEPRODUCT = jtemp1.UPDATE;
}


