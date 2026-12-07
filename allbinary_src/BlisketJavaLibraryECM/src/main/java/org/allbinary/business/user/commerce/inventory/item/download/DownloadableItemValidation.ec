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
      JString jtemp1;
      JString jtemp2;
      StringValidationUtil jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp7;
      JString jtemp8;
      JString jtemp9;
      JString jtemp10;
      JString jtemp11;
      JString jtemp12;
      JString jtemp13;
      Long jtemp14;
      Long jtemp15;
      JString jtemp16;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = this.downloadableItem.getId();
            jtemp2 = this.downloadableItem.getId();
            if (this.downloadableItem.getId() == null || jtemp1.length() < 1 || jtemp2.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp3 = StringValidationUtil_getInstance();
            if (this.downloadableItem.getId() != null && !jtemp3.isNumber(this.downloadableItem.getId())) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp4 = this.downloadableItem.getSystem();
            jtemp5 = this.downloadableItem.getSystem();
            if (this.downloadableItem.getSystem() == null || jtemp4.length() < 1 || jtemp5.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp6 = this.downloadableItem.getPlatform();
            jtemp7 = this.downloadableItem.getPlatform();
            if (this.downloadableItem.getPlatform() == null || jtemp6.length() < 1 || jtemp7.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp8 = this.downloadableItem.getSpecialName();
            jtemp9 = this.downloadableItem.getSpecialName();
            if (this.downloadableItem.getSpecialName() == null || jtemp8.length() < 0 || jtemp9.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp10 = this.downloadableItem.getVersion();
            jtemp11 = this.downloadableItem.getVersion();
            if (this.downloadableItem.getVersion() == null || jtemp10.length() < 1 || jtemp11.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp12 = this.downloadableItem.getChanges();
            jtemp13 = this.downloadableItem.getChanges();
            if (this.downloadableItem.getChanges() == null || jtemp12.length() < 1 || jtemp13.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (this.downloadableItem.getSize() == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JString size;
                jtemp14 = this.downloadableItem.getSize();
                size = jtemp14.toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            if (this.downloadableItem.getValidTime() == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JString size;
                jtemp15 = this.downloadableItem.getValidTime();
                size = jtemp15.toString();
                if (size.length() < 1 || size.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            if (this.downloadableItem.getRetries() == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                JString size;
                jtemp16 = this.downloadableItem.getRetries();
                size = jtemp16.toString();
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
      JString jtemp18;
      JString jtemp19;
      StringValidationUtil jtemp20;
      JString jtemp21;
      JString jtemp22;
      JString jtemp23;
      JString jtemp24;
      JString jtemp25;
      JString jtemp26;
      JString jtemp27;
      JString jtemp28;
      JString jtemp29;
      JString jtemp30;
      Long jtemp31;
      Long jtemp32;
      JString jtemp33;
      LogConfigTypeFactory jtemp34;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp18 = this.downloadableItem.getId();
            jtemp19 = this.downloadableItem.getId();
            if (this.downloadableItem.getId() == null || jtemp18.length() < 1 || jtemp19.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_lit("Id is invalid. Must be number < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXNUM));
                stringBuffer.append(JR_lit(" and > 0 digits.<br/>"));
            }
            jtemp20 = StringValidationUtil_getInstance();
            if (this.downloadableItem.getId() != null && !jtemp20.isNumber(this.downloadableItem.getId())) {
                stringBuffer.append(JR_lit("Id is invalid. Must be > 0.<br/>"));
            }
            jtemp21 = this.downloadableItem.getSystem();
            jtemp22 = this.downloadableItem.getSystem();
            if (this.downloadableItem.getSystem() == null || jtemp21.length() < 1 || jtemp22.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("System value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            jtemp23 = this.downloadableItem.getPlatform();
            jtemp24 = this.downloadableItem.getPlatform();
            if (this.downloadableItem.getPlatform() == null || jtemp23.length() < 1 || jtemp24.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("Platform value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            jtemp25 = this.downloadableItem.getSpecialName();
            jtemp26 = this.downloadableItem.getSpecialName();
            if (this.downloadableItem.getSpecialName() == null || jtemp25.length() < 0 || jtemp26.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("Special Name value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            jtemp27 = this.downloadableItem.getVersion();
            jtemp28 = this.downloadableItem.getVersion();
            if (this.downloadableItem.getVersion() == null || jtemp27.length() < 1 || jtemp28.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_lit("Version value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXSTRING));
                stringBuffer.append(JR_lit(" and > 0 characters long.<br/>"));
            }
            jtemp29 = this.downloadableItem.getChanges();
            jtemp30 = this.downloadableItem.getChanges();
            if (this.downloadableItem.getChanges() == null || jtemp29.length() < 0 || jtemp30.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_lit("Changes value is invalid. Must be < "));
                stringBuffer.appendint((AbSqlData_jclinit(), AbSqlData_MAXBLOB));
                stringBuffer.append(JR_lit(" and >= 0 characters long.<br/>"));
            }
            if (this.downloadableItem.getSize() == null) {
                stringBuffer.append(JR_lit("File Size is null"));
            } else {
                JString size;
                jtemp31 = this.downloadableItem.getSize();
                size = jtemp31.toString();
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
                jtemp32 = this.downloadableItem.getValidTime();
                size = jtemp32.toString();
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
                jtemp33 = this.downloadableItem.getRetries();
                size = jtemp33.toString();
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


