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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Validation"
import "DomNodeInterface"
import "LogUtil"
import "FileItem"
import "AbPath"
import "DomSearchHelper"
import "LogoData"
import "StringUtil"
import "Node"
import "HashMap"
import "HttpRequestUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "FileData"
import "StringValidationUtil"
import "Document"
import "StdUtil"
import "ModDomHelper"
import "LogoImageFileUtil"

public class LogoValidation : Validation
{
public:
   LogUtil logUtil;
   FileItem logoFileItem;
   AbPath logoAbPath;
   JString logoFile;
   bool isFile;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || Validation::jimplements(jname);
   }

   void jfields_LogoValidation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LogoValidation jinit_LogoValidation_0()
   {
      jinit_Validation_0();
      jfields_LogoValidation();
      {
        this.isFile = false;
        this.logoAbPath = null;
        this.logoFile = null;
      }
      return this;
   }
   LogoValidation jinit_LogoValidation_1_Node(Node node)
   {
      Node jtemp1;
      LogoData jtemp2;
      StringUtil jtemp3;
      Node jtemp4;
      LogoData jtemp5;
      jinit_Validation_0();
      jfields_LogoValidation();
      {
        this.isFile = false;
        jtemp2 = LogoData_getInstance();
        jtemp1 = DomSearchHelper_getNode(jtemp2.IMAGEPATH, node.getChildNodes());
        jtemp3 = StringUtil_getInstance();
        this.logoAbPath = (AbPath { }).jinit_AbPath_2(jtemp1.getNodeValue(), jtemp3.EMPTY_STRING);
        jtemp5 = LogoData_getInstance();
        jtemp4 = DomSearchHelper_getNode(jtemp5.IMAGEFILENAME, node.getChildNodes());
        this.logoFile = jtemp4.getNodeValue();
      }
      return this;
   }
   LogoValidation jinit_LogoValidation_1_HashMap(HashMap hashMap)
   {
      jinit_Validation_0();
      jfields_LogoValidation();
      {
        this.isFile = true;
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
      LogoData jtemp6;
      LogoData jtemp7;
      StringUtil jtemp8;
      HttpRequestUtil jtemp9;
      LogConfigTypeFactory jtemp10;
        jtemp6 = LogoData_getInstance();
        this.logoFileItem = ((FileItem)(hashMap.get_(jtemp6.IMAGE)));
        jtemp7 = LogoData_getInstance();
        jtemp8 = StringUtil_getInstance();
        this.logoAbPath = (AbPath { }).jinit_AbPath_2(((JString)(hashMap.get_(jtemp7.IMAGEPATH))), jtemp8.EMPTY_STRING);
        if (this.logoFileItem != null) {
            jtemp9 = HttpRequestUtil_getInstance();
            this.logoFile = jtemp9.generateFileName(this.logoFileItem.getName());
        }
        jtemp10 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("HashMap: "));
            stringBuffer.append(hashMap.toString());
            stringBuffer.append(JR_lit("\nLogoFileName: "));
            stringBuffer.append(this.logoFile);
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("getFormData()"));
        }
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp11;
      StringValidationUtil jtemp12;
      LogConfigTypeFactory jtemp13;
      StringValidationUtil jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
      LogConfigTypeFactory jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            FileData fileData;
            valid = true;
            fileData = FileData_getInstance();
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
                this.logUtil.putF(JR_lit("LogoValidation"), this, this.commonStrings.IS_VALID);
            }
            jtemp12 = StringValidationUtil_getInstance();
            if (!jtemp12.isValidRequired(this.logoAbPath.toString(), 0, 512)) {
                jtemp13 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("logoPath is invalid: ")), JR_ofString(this.logoAbPath.toString())), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp14 = StringValidationUtil_getInstance();
            if (!jtemp14.isValidRequired(this.logoFile, fileData.MINLEN, fileData.MAXLEN)) {
                jtemp15 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.VIEW)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("logoFile is invalid: ")), JR_ofString(this.logoFile)), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (this.isFile) {
                if (this.logoFileItem == null) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
                if (this.logoFileItem.getSize() > fileData.MAXIMAGEFILESIZE || this.logoFileItem.getSize() < fileData.MINIMAGEFILESIZE) {
                    jtemp16 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.VIEW)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Image File Is Not The Right Size. ")), JR_ofInt(fileData.MINIMAGEFILESIZE))), JR_ofString(JR_lit("< > ")))), JR_ofInt(fileData.MAXIMAGEFILESIZE)), this, this.commonStrings.IS_VALID);
                    }
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Logo Validation: ")), JR_ofObject(valid)), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGSERROR)) {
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
      LogConfigTypeFactory jtemp19;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Logo is not valid."));
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGSERROR)) {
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
   virtual HashMap toHashMap()
   {
      StdUtil jtemp20;
      LogoData jtemp21;
      LogoData jtemp22;
      LogoData jtemp23;
      LogoData jtemp24;
      LogoData jtemp25;
        StringUtil stringUtil;
        HashMap hashMap;
        stringUtil = StringUtil_getInstance();
        jtemp20 = StdUtil_getInstance();
        hashMap = jtemp20.createHashMap();
        jtemp21 = LogoData_getInstance();
        hashMap.put(jtemp21.IMAGE, stringUtil.EMPTY_STRING);
        if (this.logoFile != null) {
            jtemp24 = LogoData_getInstance();
            hashMap.put(jtemp24.IMAGEPATH, this.logoAbPath.toString());
            jtemp25 = LogoData_getInstance();
            hashMap.put(jtemp25.IMAGEFILENAME, this.logoFile);
        } else {
            jtemp22 = LogoData_getInstance();
            hashMap.put(jtemp22.IMAGEPATH, null);
            jtemp23 = LogoData_getInstance();
            hashMap.put(jtemp23.IMAGEFILENAME, this.logoFile);
        }
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      LogoData jtemp26;
        HashMap hashMap;
        hashMap = this.toHashMap();
        jtemp26 = LogoData_getInstance();
        return ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp26.NAME, hashMap);
   }
   virtual void processLogoFile()
   {
      LogConfigTypeFactory jtemp27;
      LogoImageFileUtil jtemp28;
        jtemp27 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Processing logoFile: "));
            stringBuffer.append(this.logoAbPath.toString());
            stringBuffer.append(this.logoFile);
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("processLogoFile()"));
        }
        jtemp28 = (LogoImageFileUtil { }).jinit_LogoImageFileUtil_2(this.logoAbPath, this.logoFile);
        jtemp28.saveFiles(this.logoFileItem);
   }
};


void LogoValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


