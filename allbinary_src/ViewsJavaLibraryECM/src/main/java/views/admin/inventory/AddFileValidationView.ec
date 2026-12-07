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
import "BasicItemData"
import "CommonLabels"
import "TransformInfoInterface"
import "GLOBALS2"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "BasicItemValidation"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "URLGLOBALS"
import "AbFile"
import "InventoryEntityFactory"
import "HttpFileUploadUtil"
import "FileItem"
import "Document"
import "Node"
import "StringUtil"
import "MoneyException"
import "FileData"
import "AbPathData"
import "UploadMediaSingleton"

public class AddFileValidationView : InventoryItemView
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || InventoryItemView::jimplements(jname);
   }

   void jfields_AddFileValidationView()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   AddFileValidationView jinit_AddFileValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_InventoryItemView_1(transformInfoInterface);
        jfields_AddFileValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      HashMap jtemp2;
      StringValidationUtil jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      WeblisketSession jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      LogConfigTypeFactory jtemp11;
      InventoryEntity jtemp12;
      InventoryEntityFactory jtemp13;
      LogConfigTypeFactory jtemp14;
      HashMap jtemp15;
      HttpFileUploadUtil jtemp16;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString command;
            BasicItemValidation basicItemValidation;
            JObject storeFrontInterface;
            JString fullCategory;
            AbFile categoryFile;
            JObject imageFileItemObject;
            jtemp2 = this.getRequestHashMap();
            command = ((JString)(jtemp2.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
            jtemp3 = StringValidationUtil_getInstance();
            if (jtemp3.isEmpty(command) || (command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_ADDPRODUCT)) != 0 && command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_NEXTSTEP)) != 0)) {
                jtemp4 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Invalid AdminCommand: "));
                    stringBuffer.append(command);
                    stringBuffer.append(JR_lit(" must be: "));
                    stringBuffer.append((AddFileValidationView_jclinit(), AddFileValidationView_ADDPRODUCT));
                    stringBuffer.append(JR_lit(" or "));
                    stringBuffer.append((AddFileValidationView_jclinit(), AddFileValidationView_NEXTSTEP));
                    this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            basicItemValidation = (BasicItemValidation { }).jinit_BasicItemValidation_1(this.itemInterface);
            if (basicItemValidation.isValid() == false) {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                    this.logUtil.putF(basicItemValidation.validationInfo(), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp6 = this.getWeblisketSession();
            storeFrontInterface = StoreFrontFactory_getInstance1(jtemp6.getStoreName());
            ((void (*)(void *, void *))JR_method(this.itemInterface, "setCategory"))(this.itemInterface, JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCategoryPath"))(storeFrontInterface))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)))));
            jtemp10 = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = jtemp10.append(URLGLOBALS_getWebappPath());
            jtemp8 = jtemp9.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
            jtemp7 = jtemp8.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
            fullCategory = jtemp7.toString();
            categoryFile = AbFile_createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                jtemp11 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Category Does Not Exist: ")), JR_ofString(fullCategory)), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp13 = InventoryEntityFactory_getInstance();
            jtemp12 = jtemp13.getInventoryEntityInstance();
            if (jtemp12.getItem(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface))) != null) {
                jtemp14 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.VIEW)) {
                    this.logUtil.putF(JR_lit("Item Already Exists"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp15 = this.getRequestHashMap();
            imageFileItemObject = jtemp15.get_(this.basicItemData.IMAGE);
            jtemp16 = HttpFileUploadUtil_getInstance();
            if (jtemp16.isValid(imageFileItemObject)) {
                FileItem fileItem;
                JString fileName;
                int64 size;
                fileItem = ((FileItem)(imageFileItemObject));
                fileName = fileItem.getName();
                size = fileItem.getSize();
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
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.VIEWERROR)) {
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
      HashMap jtemp18;
      StringValidationUtil jtemp19;
      StringUtil jtemp20;
      WeblisketSession jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      LogConfigTypeFactory jtemp26;
      InventoryEntity jtemp27;
      InventoryEntityFactory jtemp28;
      LogConfigTypeFactory jtemp29;
      HashMap jtemp30;
      HttpFileUploadUtil jtemp31;
      LogConfigTypeFactory jtemp32;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            JString command;
            BasicItemValidation basicItemValidation;
            JObject storeFrontInterface;
            JString fullCategory;
            AbFile categoryFile;
            JObject anyType;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp18 = this.getRequestHashMap();
            command = ((JString)(jtemp18.get_((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND))));
            jtemp19 = StringValidationUtil_getInstance();
            if (jtemp19.isEmpty(command) || (command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_ADDPRODUCT)) != 0 && command.compareTo((AddFileValidationView_jclinit(), AddFileValidationView_NEXTSTEP)) != 0)) {
                jtemp20 = StringUtil_getInstance();
                { JString jreturnValue = jtemp20.EMPTY_STRING; JR_pop(&jtry2); return jreturnValue; }
            }
            basicItemValidation = (BasicItemValidation { }).jinit_BasicItemValidation_1(this.itemInterface);
            if (basicItemValidation.isValid() == false) {
                stringBuffer.append(basicItemValidation.validationInfo());
                stringBuffer.append(JR_lit("<br/>"));
            }
            jtemp21 = this.getWeblisketSession();
            storeFrontInterface = StoreFrontFactory_getInstance1(jtemp21.getStoreName());
            jtemp25 = (StringMaker { }).jinit_StringMaker_0();
            jtemp24 = jtemp25.append(URLGLOBALS_getWebappPath());
            jtemp23 = jtemp24.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface)));
            jtemp22 = jtemp23.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
            fullCategory = jtemp22.toString();
            jtemp26 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp26.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Category: ")), JR_ofString(fullCategory)), this, JR_lit("validationInfo()"));
            }
            categoryFile = AbFile_createAbFile(fullCategory);
            if (!categoryFile.isDirectory()) {
                stringBuffer.append(JR_lit("Category "));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
                stringBuffer.append(JR_lit(" does not exist.<br />"));
            }
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                jtemp28 = InventoryEntityFactory_getInstance();
                jtemp27 = jtemp28.getInventoryEntityInstance();
                if (jtemp27.getItem(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface))) != null) {
                    stringBuffer.append(JR_lit("Id is already in use. Refresh the page for a valid id.<br/>"));
                }
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(MoneyException))) {
                MoneyException e = (MoneyException)jcaught3;
                jtemp29 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.VIEW)) {
                    this.logUtil.putF(JR_lit("Existing Item With MoneyException"), this, JR_lit("validationInfo()"));
                }
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
            jtemp30 = this.getRequestHashMap();
            anyType = jtemp30.get_(this.basicItemData.IMAGE);
            jtemp31 = HttpFileUploadUtil_getInstance();
            if (jtemp31.isValid(anyType)) {
                FileItem fileItem;
                JString fileName;
                JString fileItemFieldName;
                int64 size;
                fileItem = ((FileItem)(anyType));
                fileName = fileItem.getName();
                fileItemFieldName = fileItem.getFieldName();
                size = fileItem.getSize();
                this.validationInfo_4(stringBuffer, fileName, fileItemFieldName, size);
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp32 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Getting Validation Info");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   Boolean isValid_2(JString fileName, int64 size)
   {
      LogConfigTypeFactory jtemp33;
      LogConfigTypeFactory jtemp34;
      StringValidationUtil jtemp35;
        FileData fileData;
        fileData = FileData_getInstance();
        if (size > ((int64) fileData.MINIMAGEFILESIZE)) {
            if (size < ((int64) fileData.MAXIMAGEFILESIZE)) {
                jtemp35 = StringValidationUtil_getInstance();
                if (!jtemp35.isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    return false;
                } else {
                    AbPathData pathData;
                    JString extension;
                    UploadMediaSingleton uploadMedia;
                    pathData = AbPathData_getInstance();
                    extension = pathData.getExtension(fileName);
                    uploadMedia = UploadMediaSingleton_getInstance();
                    if (!uploadMedia.isWriterSupported(extension) && !uploadMedia.isReaderSupported(extension)) {
                        return false;
                    }
                }
            } else {
                jtemp34 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.VIEW)) {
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
        } else {
            jtemp33 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp33.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("File Size To Small: "));
                stringBuffer.appendlong(size);
                stringBuffer.append(JR_lit(">"));
                stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
                this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            }
            return false;
        }
        return true;
   }
   void validationInfo_4(StringMaker stringBuffer, JString fileName, JString fileItemFieldName, int64 size)
   {
      StringValidationUtil jtemp36;
        FileData fileData;
        fileData = FileData_getInstance();
        if (size > ((int64) fileData.MINIMAGEFILESIZE)) {
            if (fileItemFieldName.compareTo(this.basicItemData.IMAGE) == 0) {
                if (size < ((int64) fileData.MAXIMAGEFILESIZE)) {
                    jtemp36 = StringValidationUtil_getInstance();
                    if (!jtemp36.isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                        stringBuffer.append(JR_lit("FileName must be >"));
                        stringBuffer.appendint(fileData.MINLEN);
                        stringBuffer.append(JR_lit(" and <"));
                        stringBuffer.appendint(fileData.MAXLEN);
                        stringBuffer.append(JR_lit("<br/>"));
                    } else {
                        AbPathData pathData;
                        JString extension;
                        UploadMediaSingleton uploadMedia;
                        pathData = AbPathData_getInstance();
                        extension = pathData.getExtension(fileName);
                        uploadMedia = UploadMediaSingleton_getInstance();
                        if (!uploadMedia.isWriterSupported(extension) && !uploadMedia.isReaderSupported(extension)) {
                            stringBuffer.append(JR_lit("Image type: "));
                            stringBuffer.append(extension);
                            stringBuffer.append(JR_lit(" not supported.<br />"));
                        }
                    }
                } else {
                    stringBuffer.append(JR_lit("Image File Is To Large. "));
                    stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
                    stringBuffer.append(JR_lit(" < > "));
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
                    stringBuffer.append(JR_lit("<br/>"));
                }
            }
        } else {
            stringBuffer.append(JR_lit("Image File Is To Small. "));
            stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
            stringBuffer.append(JR_lit(" < > "));
            stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
            stringBuffer.append(JR_lit("<br/>"));
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return InventoryItemView::getTransformInfoInterface();
   }
};

JString AddFileValidationView_ADDPRODUCT;
JString AddFileValidationView_NEXTSTEP;

void AddFileValidationView_jclinit()
{
   static bool jdone = false;
      CommonLabels jtemp1;
   if (jdone) return;
   jdone = true;
   
   AddFileValidationView_ADDPRODUCT = JR_lit("Add Product");
   jtemp1 = CommonLabels_getInstance();
    
   AddFileValidationView_NEXTSTEP = JR_concat(JR_ofString(jtemp1.NEXT), JR_ofString(JR_lit(" Step")));
}


