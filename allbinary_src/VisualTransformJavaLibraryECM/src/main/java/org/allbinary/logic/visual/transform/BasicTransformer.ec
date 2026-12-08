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
// package org.allbinary.logic.visual.transform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbTransformer"
import "LogUtil"
import "StreamUtil"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "ByteArrayOutputStream"
import "AbFileInputStream"
import "AbCrypt"
import "KeySpecFactory"
import "AbKeys"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "ByteArrayInputStream"
import "InputStream"
import "BasicUriResolver"
import "TransformInfoTemplateData"
import "URIResolver"
import "StringMaker"
import "AbFile"
import "PathUtil"
import "AbPathData"

public class BasicTransformer : AbTransformer
{
public:
   LogUtil logUtil;
   StreamUtil streamUtil;
   JObject abeClientInformation;

   void jfields_BasicTransformer()
   {
    this.logUtil = LogUtil_getInstance();
    this.streamUtil = StreamUtil_getInstance();
   }
   BasicTransformer jinit_BasicTransformer_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      {
        jinit_AbTransformer_1(transformInfoInterface);
        jfields_BasicTransformer();
        this.abeClientInformation = abeClientInformation;
        this.setTemplateAsInputStream();
      }
      return this;
   }
   void setEncryptedTemplateFileAsInputStream(AbFile file)
   {
      AbKeys jtemp1;
      LogConfigTypeFactory jtemp2;
      TransformInfoTemplateData jtemp3;
      LogConfigTypeFactory jtemp4;
        ByteArrayOutputStream outputStream;
        AbFileInputStream inputStream;
        outputStream = null;
        inputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbCrypt abCrypt;
            char * decrypted;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            inputStream = AbFileInputStream_createFromAbFile(file);
            outputStream = ((ByteArrayOutputStream)(this.streamUtil.get_(inputStream, outputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
            jtemp1 = AbKeys_getInstance();
            abCrypt = (AbCrypt { }).jinit_AbCrypt_2((KeySpecFactory_jclinit(), KeySpecFactory_DESEDE), jtemp1.getKey(this.abeClientInformation, file.getAbsolutePath()));
            decrypted = abCrypt.decrypt(outputStream.toByteArray());
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Decrypted Template: \n")), JR_ofObject(JString_fromBytes((void *)(decrypted), 0, JR_len((void *)(decrypted))))), this, JR_lit("setEncryptedTemplateFileAsInputStream(file)"));
            }
            this.setInputStream(((InputStream)((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(decrypted)))));
            jtemp3 = TransformInfoTemplateData_getInstance();
            this.setURIResolver(((URIResolver)((BasicUriResolver { }).jinit_BasicUriResolver_1(jtemp3.ENCRYPTED_EXTENSION))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERFACTORYERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failed to get Encrypted File: "));
                stringBuffer.append(file.getPath());
                stringBuffer.append(JR_lit(" \nName:"));
                stringBuffer.append(file.getName());
                this.logUtil.put(stringBuffer.toString(), this, JR_lit("setEncryptedTemplateFileAsInputStream()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void setEncryptedTemplateAsInputStream()
   {
      JString jtemp5;
      JObject jtemp6;
      AbKeys jtemp7;
      JObject jtemp8;
      LogConfigTypeFactory jtemp9;
      TransformInfoTemplateData jtemp10;
      LogConfigTypeFactory jtemp11;
      JObject jtemp12;
        ByteArrayOutputStream outputStream;
        ByteArrayInputStream inputStream;
        outputStream = null;
        inputStream = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbCrypt abCrypt;
            char * decrypted;
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            jtemp6 = this.getTransformInfoInterface();
            jtemp5 = ((JString)((void * (*)(void *))JR_method(jtemp6, "getTemplate"))(jtemp6));
            inputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1(jtemp5.getBytes());
            outputStream = ((ByteArrayOutputStream)(this.streamUtil.get_(inputStream, outputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
            jtemp8 = this.getTransformInfoInterface();
            jtemp7 = AbKeys_getInstance();
            abCrypt = (AbCrypt { }).jinit_AbCrypt_2((KeySpecFactory_jclinit(), KeySpecFactory_DESEDE), jtemp7.getKey(this.abeClientInformation, ((JString)((void * (*)(void *))JR_method(jtemp8, "getName"))(jtemp8))));
            decrypted = abCrypt.decrypt(outputStream.toByteArray());
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.TAGHELPERFACTORY)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Decrypted Template: \n")), JR_ofString(decrypted.toString())), this, JR_lit("setEncryptedTemplateAsInputStream()"));
            }
            this.setInputStream(((InputStream)((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(decrypted)))));
            jtemp10 = TransformInfoTemplateData_getInstance();
            this.setURIResolver(((URIResolver)((BasicUriResolver { }).jinit_BasicUriResolver_1(jtemp10.ENCRYPTED_EXTENSION))));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.TAGHELPERFACTORYERROR)) {
                jtemp12 = this.getTransformInfoInterface();
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failed to set with template: ")), JR_ofObject(((AbPath)((void * (*)(void *))JR_method(jtemp12, "getTemplateFilePath"))(jtemp12)))), this, JR_lit("setEncryptedTemplateFileAsInputStream()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void setTemplateAsInputStream()
   {
      LogConfigTypeFactory jtemp13;
      JObject jtemp14;
      JObject jtemp15;
      JObject jtemp16;
      JObject jtemp17;
      LogConfigTypeFactory jtemp18;
      JObject jtemp19;
      JObject jtemp20;
      AbPathData jtemp21;
      AbPathData jtemp22;
      LogConfigTypeFactory jtemp23;
      JObject jtemp24;
      LogConfigTypeFactory jtemp25;
      JObject jtemp26;
      LogConfigTypeFactory jtemp27;
      JObject jtemp28;
      LogConfigTypeFactory jtemp29;
      LogConfigTypeFactory jtemp30;
      LogConfigTypeFactory jtemp31;
        AbFileInputStream inputStream;
        ByteArrayOutputStream outputStream;
        inputStream = null;
        outputStream = null;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            TransformInfoTemplateData transformInfoTemplateData;
            PathUtil pathUtil;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.TAGHELPERFACTORY)) {
                jtemp14 = this.getTransformInfoInterface();
                this.logUtil.putF(((JString)((void * (*)(void *))JR_method(jtemp14, "log"))(jtemp14)), this, JR_lit("setTemplateAsInputStream()"));
            }
            transformInfoTemplateData = TransformInfoTemplateData_getInstance();
            pathUtil = PathUtil_getInstance();
            jtemp15 = this.getTransformInfoInterface();
            if (((AbPath)((void * (*)(void *))JR_method(jtemp15, "getTemplateFilePath"))(jtemp15)) != null) {
                JString extension;
                JString filePath;
                jtemp16 = this.getTransformInfoInterface();
                extension = pathUtil.getExtensionWithAbPath(((AbPath)((void * (*)(void *))JR_method(jtemp16, "getTemplateFilePath"))(jtemp16)));
                jtemp17 = this.getTransformInfoInterface();
                filePath = pathUtil.getWithoutExtensionWithAbPath(((AbPath)((void * (*)(void *))JR_method(jtemp17, "getTemplateFilePath"))(jtemp17)));
                jtemp18 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.TAGHELPERFACTORY)) {
                    jtemp19 = this.getTransformInfoInterface();
                    this.logUtil.putF(((JString)((void * (*)(void *))JR_method(jtemp19, "log"))(jtemp19)), this, JR_lit("setTemplateAsInputStream()"));
                }
                if (extension.compareTo(transformInfoTemplateData.UNCRYPTED_EXTENSION) == 0) {
                    StringMaker stringBuffer;
                    AbFile encFile;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(filePath);
                    jtemp22 = AbPathData_getInstance();
                    stringBuffer.append(jtemp22.EXTENSION_SEP);
                    stringBuffer.append(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    encFile = AbFile_createAbFile(stringBuffer.toString());
                    jtemp23 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.TAGHELPERFACTORY)) {
                        jtemp24 = this.getTransformInfoInterface();
                        this.logUtil.putF(((JString)((void * (*)(void *))JR_method(jtemp24, "log"))(jtemp24)), this, JR_lit("setTemplateAsInputStream()"));
                    }
                    jtemp25 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.TAGHELPERFACTORY)) {
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("Encrypted Template File isFile="));
                        stringBuffer.appendboolean(encFile.isFile());
                        stringBuffer.append(JR_lit("\nEncTemplateFilePath: "));
                        stringBuffer.append(encFile.getPath());
                        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("setTemplateAsInputStream()"));
                    }
                    if (encFile.isFile()) {
                        this.setEncryptedTemplateFileAsInputStream(encFile);
                        JR_pop(&jtry3); return;
                    } else {
                        AbFile file;
                        jtemp26 = this.getTransformInfoInterface();
                        file = AbFile_createAbFileFromAbPath(((AbPath)((void * (*)(void *))JR_method(jtemp26, "getTemplateFilePath"))(jtemp26)));
                        jtemp27 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp27.TAGHELPERFACTORY)) {
                            jtemp28 = this.getTransformInfoInterface();
                            this.logUtil.putF(((JString)((void * (*)(void *))JR_method(jtemp28, "log"))(jtemp28)), this, JR_lit("setTemplateAsInputStream()"));
                        }
                        jtemp29 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.TAGHELPERFACTORY)) {
                            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Template File isFile=")), JR_ofBool(file.isFile())), this, JR_lit("setTemplateAsInputStream()"));
                        }
                        if (file.isFile()) {
                            inputStream = AbFileInputStream_createFromAbFile(file);
                            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
                            outputStream = ((ByteArrayOutputStream)(this.streamUtil.get_(inputStream, outputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
                            jtemp30 = LogConfigTypeFactory_getInstance();
                            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.TAGHELPERFACTORY)) {
                                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Template: ")), JR_ofString(outputStream.toString())), this, JR_lit("getTemplateAsInputStream()"));
                            }
                            this.setInputStream(((InputStream)((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1(outputStream.toByteArray()))));
                            this.setURIResolver(((URIResolver)((BasicUriResolver { }).jinit_BasicUriResolver_1(transformInfoTemplateData.UNCRYPTED_EXTENSION))));
                            JR_pop(&jtry3); return;
                        }
                    }
                } else if (extension.compareTo(transformInfoTemplateData.ENCRYPTED_EXTENSION) == 0) {
                    StringMaker stringBuffer;
                    AbFile file;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(filePath);
                    jtemp21 = AbPathData_getInstance();
                    stringBuffer.append(jtemp21.EXTENSION_SEP);
                    stringBuffer.append(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    file = AbFile_createAbFile(stringBuffer.toString());
                    if (file.isFile()) {
                        this.setEncryptedTemplateFileAsInputStream(file);
                    }
                } else {
                    jtemp20 = this.getTransformInfoInterface();
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("View Template File Type Is Not Recognized: ")), JR_ofObject(((AbPath)((void * (*)(void *))JR_method(jtemp20, "getTemplateFilePath"))(jtemp20))))));
                }
            } else {
                this.setEncryptedTemplateAsInputStream();
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp31 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(JR_lit("Failed to get Template Data"), this, JR_lit("setTemplateAsInputStream()"), e);
            }
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Error setTemplateAsInputStream()")));
   }
};


void BasicTransformer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


