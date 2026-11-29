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
// package org.allbinary.logic.io.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "CommonSeps"
import "AbPathData"
import "PathUtil"
import "StringValidationUtil"
import "FilePathData"
import "StringMaker"
import "FilePathUtil"

public class AbPath : JObject
{
public:
   CommonSeps commonSeps;
   AbPathData abPathData;
   PathUtil abPathUtil;
   JString EMPTY_STRING;
   JString schema;
   JString path;
   JString nameP;
   bool hasSchemaP;
   int numberOfSeps;

   void jfields_AbPath()
   {
      StringUtil jtemp2;
    this.commonSeps = CommonSeps_getInstance();
    this.abPathData = AbPathData_getInstance();
    this.abPathUtil = PathUtil_getInstance();
    jtemp2 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp2.EMPTY_STRING;
    this.schema = this.EMPTY_STRING;
    this.path = this.EMPTY_STRING;
    this.nameP = this.EMPTY_STRING;
    this.hasSchemaP = false;
    this.numberOfSeps = 0;
   }
   AbPath jinit_AbPath_2(JString aPath, JString name)
   {
      jinit_JObject_0();
      jfields_AbPath();
      {
        StringValidationUtil stringValidationUtil;
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isEmpty(aPath)) {
            this.schema = this.getSchema(aPath);
            this.nameP = name;
            this.path = this.abPathUtil.adjustEnd(this.abPathUtil.adjust(this.getPathFromPath(aPath)));
        } else {
            this.init();
            if (!stringValidationUtil.isEmpty(name)) {
                this.nameP = name;
            }
        }
      }
      return this;
   }
   void init()
   {
        this.schema = this.EMPTY_STRING;
        this.setPath(this.abPathData.SEPARATOR);
        this.nameP = this.EMPTY_STRING;
   }
   virtual JString getSchema(JString aPath)
   {
        int beginIndex;
        beginIndex = aPath.indexOf_1(this.commonSeps.COLON);
        if (beginIndex >= 0) {
            this.hasSchemaP = true;
            return aPath.substring_2(0, beginIndex);
        }
        this.hasSchemaP = false;
        return this.EMPTY_STRING;
   }
   virtual bool hasSchema()
   {
        return this.hasSchemaP;
   }
   virtual JString getPathFromPath(JString aPath)
   {
        FilePathData filePathData;
        JString tempPath;
        filePathData = FilePathData_getInstance();
        tempPath = aPath;
        if (!this.hasSchema()) {
            tempPath = this.abPathUtil.adjustStart(tempPath);
        } else {
            int beginIndex;
            beginIndex = tempPath.indexOf_1(this.commonSeps.COLON);
            if (beginIndex >= 0) {
                beginIndex++;
                while (tempPath.charAt(beginIndex) == this.abPathData.SEPARATORCHAR || tempPath.charAt(beginIndex) == filePathData.SEPARATORCHAR) {
                    beginIndex++;
                    this.numberOfSeps++;
                    if (this.numberOfSeps > 2) {
                        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Should Not Have More Than Two Seps")));
                    }
                }
                tempPath = tempPath.substring_2(beginIndex, tempPath.length());
            }
        }
        return tempPath;
   }
   virtual void setName(JString name)
   {
        this.nameP = name;
   }
   virtual JString getName()
   {
        return this.nameP;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (this.hasSchema()) {
            stringBuffer.append(this.schema);
            stringBuffer.append((AbPath_jclinit(), AbPath_NETWORK_SEP));
        }
        stringBuffer.append(this.getPath());
        stringBuffer.append(this.nameP);
        return stringBuffer.toString();
   }
   virtual JString toFileSystemString()
   {
        if (this.hasSchema()) {
            FilePathData filePathData;
            StringMaker stringBuffer;
            filePathData = FilePathData_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.schema);
            stringBuffer.append(this.commonSeps.COLON);
            stringBuffer.append(filePathData.PATH_START);
            stringBuffer.append(FilePathUtil_adjust(this.getPath()));
            stringBuffer.append(this.nameP);
            return stringBuffer.toString();
        } else {
            return JR_concat(JR_ofString(FilePathUtil_adjust(this.getPath())), JR_ofString(this.nameP));
        }
   }
   virtual JString getPath()
   {
        return this.path;
   }
   virtual void setPath(JString path)
   {
        this.path = path;
   }
};

JString AbPath_NETWORK_SEP;

void AbPath_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbPath_NETWORK_SEP = JR_lit(":/");
}

AbPath AbPath_createAbPath()
{
      StringUtil jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString EMPTY_STRING;
            jtemp1 = StringUtil_getInstance();
            EMPTY_STRING = jtemp1.EMPTY_STRING;
            { AbPath jreturnValue = (AbPath { }).jinit_AbPath_2(EMPTY_STRING, EMPTY_STRING); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception ex = (Exception)jcaught1;
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


