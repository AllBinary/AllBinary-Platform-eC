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
// package org.allbinary.business.user.commerce.inventory.item.download
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Validation"
import "LogUtil"
import "DownloadableItem"
import "AbSqlData"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class DownloadableItemValidation : Validation
{
public:
   LogUtil logUtil;
   DownloadableItem downloadableItem;

   void jfields_DownloadableItemValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DownloadableItemValidation jinit_DownloadableItemValidation_1(DownloadableItem downloadableItem)
   {
      jinit_Validation_0();
      jfields_DownloadableItemValidation();
      {
        this.downloadableItem = downloadableItem;
      }
      return this;
   }
   virtual Boolean isValid()
   {
      StringValidationUtil jtemp3;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            
            
            if (this.downloadableItem.getId() == null || this.downloadableItem.getId().length() < 1 || this.downloadableItem.getId().length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp3 = StringValidationUtil_getInstance();
            if (this.downloadableItem.getId() != null && !jtemp3.isNumber(this.downloadableItem.getId())) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (this.downloadableItem.getSystem() == null || this.downloadableItem.getSystem().length() < 1 || this.downloadableItem.getSystem().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (this.downloadableItem.getPlatform() == null || this.downloadableItem.getPlatform().length() < 1 || this.downloadableItem.getPlatform().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (this.downloadableItem.getSpecialName() == null || this.downloadableItem.getSpecialName().length() < 0 || this.downloadableItem.getSpecialName().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (this.downloadableItem.getVersion() == null || this.downloadableItem.getVersion().length() < 1 || this.downloadableItem.getVersion().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            
            
            if (this.downloadableItem.getChanges() == null || this.downloadableItem.getChanges().length() < 1 || this.downloadableItem.getChanges().length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (this.downloadableItem.getSize() == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JString size;
                
                size = this.downloadableItem.getSize().toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            if (this.downloadableItem.getValidTime() == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JString size;
                
                size = this.downloadableItem.getValidTime().toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            if (this.downloadableItem.getRetries() == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JString size;
                
                size = this.downloadableItem.getRetries().toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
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
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      StringValidationUtil jtemp20;
      LogConfigTypeFactory jtemp34;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            
            
            if (this.downloadableItem.getId() == null || this.downloadableItem.getId().length() < 1 || this.downloadableItem.getId().length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_lit("Id is invalid. Must be number < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXNUM));
                stringBuffer.append(JR_lit(" and > 0 digits.<br/>"));
            }
            jtemp20 = StringValidationUtil_getInstance();
            if (this.downloadableItem.getId() != null && !jtemp20.isNumber(this.downloadableItem.getId())) {
                stringBuffer.append(JR_lit("Id is invalid. Must be > 0.<br/>"));
            }
            
            
            if (this.downloadableItem.getSystem() == null || this.downloadableItem.getSystem().length() < 1 || this.downloadableItem.getSystem().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("System value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            
            
            if (this.downloadableItem.getPlatform() == null || this.downloadableItem.getPlatform().length() < 1 || this.downloadableItem.getPlatform().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("Platform value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            
            
            if (this.downloadableItem.getSpecialName() == null || this.downloadableItem.getSpecialName().length() < 0 || this.downloadableItem.getSpecialName().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("Special Name value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            
            
            if (this.downloadableItem.getVersion() == null || this.downloadableItem.getVersion().length() < 1 || this.downloadableItem.getVersion().length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("Version value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            
            
            if (this.downloadableItem.getChanges() == null || this.downloadableItem.getChanges().length() < 0 || this.downloadableItem.getChanges().length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_lit("Changes value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXBLOB));
                stringBuffer.append(JR_lit(" and >= 0 characters long.<br/>"));
            }
            if (this.downloadableItem.getSize() == null) {
                stringBuffer.append(JR_lit("File Size is null"));
            } else {
                JString size;
                
                size = this.downloadableItem.getSize().toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    stringBuffer.append(JR_lit("File Size is invalid. Must be number < "));
                    stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXNUM));
                    stringBuffer.append(JR_lit(" and > 0 digits.<br/>"));
                }
            }
            if (this.downloadableItem.getValidTime() == null) {
                stringBuffer.append(JR_lit("Valid Time is null"));
            } else {
                JString size;
                
                size = this.downloadableItem.getValidTime().toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    stringBuffer.append(JR_lit("Valid Time is invalid. Must be number < "));
                    stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXNUM));
                    stringBuffer.append(JR_lit(" and > 0 digits.<br/>"));
                }
            }
            if (this.downloadableItem.getRetries() == null) {
                stringBuffer.append(JR_lit("Retries is null"));
            } else {
                JString size;
                
                size = this.downloadableItem.getRetries().toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    stringBuffer.append(JR_lit("Retries is invalid. Must be number < "));
                    stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXNUM));
                    stringBuffer.append(JR_lit(" and > 0 digits.<br/>"));
                }
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp34 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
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
};


void DownloadableItemValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


