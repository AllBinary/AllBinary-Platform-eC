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
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfigGenerator"
import "LogUtil"
import "CommonStrings"
import "AbPath"
import "AbFile"
import "TransformInfoHttpInterface"
import "WeblisketSession"
import "StringMaker"
import "URLGLOBALS"
import "AbPathData"
import "StringUtil"
import "InputOutputTypeData"
import "StringValidationUtil"
import "TransformInfoHttpStoreInterface"
import "StdUtil"
import "HashMap"
import "TransformInfosData"
import "CommonSeps"
import "Replace"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "ByteArrayInputStream"
import "InputStream"
import "FileUtil"

public class StoreFileGenerator : TransformInfoObjectConfigGenerator
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString output;
   AbPath fileAbPath;
   AbFile file;

   void jfields_StoreFileGenerator()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   StoreFileGenerator jinit_StoreFileGenerator_1(JObject transformInfoInterface)
   {
      AbPathData jtemp1;
      StringUtil jtemp2;
      HashMap jtemp3;
      InputOutputTypeData jtemp4;
      JString jtemp5;
      JString jtemp6;
      StdUtil jtemp7;
      TransformInfosData jtemp8;
      TransformInfosData jtemp9;
      CommonSeps jtemp10;
      StringUtil jtemp11;
      HashMap jtemp12;
      InputOutputTypeData jtemp13;
      InputOutputTypeData jtemp14;
      AbPathData jtemp15;
      LogConfigTypeFactory jtemp16;
      jinit_TransformInfoObjectConfigGenerator_0();
      jfields_StoreFileGenerator();
      {
        JObject httpTransformInfoInterface;
        WeblisketSession weblisketSession;
        StringMaker stringBuffer;
        AbPath abPath;
        JString fileName;
        StringValidationUtil stringValidationUtil;
        JString tempOutput;
        httpTransformInfoInterface = ((JObject)(transformInfoInterface));
        weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface)), ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface)));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getWebappPath());
        stringBuffer.append(weblisketSession.getStoreName());
        jtemp1 = AbPathData_getInstance();
        stringBuffer.append(jtemp1.SEPARATOR);
        jtemp2 = StringUtil_getInstance();
        abPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp2.EMPTY_STRING);
        jtemp4 = InputOutputTypeData_getInstance();
        jtemp3 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
        fileName = ((JString)(jtemp3.get_(jtemp4.FILE_)));
        stringValidationUtil = StringValidationUtil_getInstance();
        if (stringValidationUtil.isEmpty(fileName)) {
            JObject transformInfoHttpStoreInterface;
            HashMap outputMappingHashMap;
            Replace replace;
            transformInfoHttpStoreInterface = ((JObject)(transformInfoInterface));
            jtemp6 = ((JString)((void * (*)(void *))JR_method(transformInfoHttpStoreInterface, "getStoreName"))(transformInfoHttpStoreInterface));
            jtemp5 = ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface));
            fileName = jtemp5.substring_1(jtemp6.length() + 1);
            jtemp7 = StdUtil_getInstance();
            outputMappingHashMap = jtemp7.createHashMap();
            jtemp8 = TransformInfosData_getInstance();
            outputMappingHashMap.put(jtemp8.PREVIEW, JR_lit("Preview"));
            jtemp9 = TransformInfosData_getInstance();
            outputMappingHashMap.put(jtemp9.SMALL_PREVIEW, JR_lit("SmallPreview"));
            jtemp10 = CommonSeps_getInstance();
            jtemp11 = StringUtil_getInstance();
            outputMappingHashMap.put(jtemp10.SPACE, jtemp11.EMPTY_STRING);
            replace = (Replace { }).jinit_Replace_1(outputMappingHashMap);
            fileName = replace.all(fileName);
        }
        if (stringValidationUtil.isEmpty(fileName)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("TransformInfoObjectConfigGenerator FileName Not Specified")));
        }
        jtemp13 = InputOutputTypeData_getInstance();
        jtemp12 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
        tempOutput = ((JString)(jtemp12.get_(jtemp13.NAME)));
        if (stringValidationUtil.isEmpty(tempOutput)) {
            jtemp14 = InputOutputTypeData_getInstance();
            tempOutput = jtemp14.DEFAULT;
        }
        this.output = tempOutput;
        if (stringValidationUtil.isEmpty(this.output)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("TransformInfoObjectConfigGenerator Output=extension Not Specified")));
        }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(fileName);
        jtemp15 = AbPathData_getInstance();
        stringBuffer.append(jtemp15.EXTENSION_SEP);
        stringBuffer.append(this.output);
        abPath = (AbPath { }).jinit_AbPath_2(abPath.toString(), stringBuffer.toString());
        this.fileAbPath = abPath;
        this.file = AbFile_createAbFileFromAbPath(this.fileAbPath);
        jtemp16 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("File: ")), JR_ofString(this.fileAbPath.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual JString process(JString input)
   {
      LogConfigTypeFactory jtemp17;
      FileUtil jtemp18;
      LogConfigTypeFactory jtemp19;
      StringUtil jtemp20;
        jtemp17 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.VIEW)) {
            this.logUtil.putF(JR_lit("Processing"), this, this.commonStrings.PROCESS);
        }
        if (!this.file.exists()) {
            this.file.createNewFile();
        }
        if (this.file.exists()) {
            InputStream inputStream;
            inputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1(input.getBytes());
            jtemp18 = FileUtil_getInstance();
            jtemp18.write_2_InputStreamAbFile(inputStream, this.file);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Could Not Create: ")), JR_ofString(this.fileAbPath.toString()))));
        }
        jtemp19 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.VIEW)) {
            this.logUtil.putF(JR_lit("Processed"), this, this.commonStrings.PROCESS);
        }
        jtemp20 = StringUtil_getInstance();
        return jtemp20.EMPTY_STRING;
   }
};


void StoreFileGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


