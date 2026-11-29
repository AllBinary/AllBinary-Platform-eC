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
// package org.allbinary.logic.io.file.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AbPathData"
import "FilePathData"
import "AbFilePath"
import "AbPath"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "StringUtil"

//Used to correct user input for paths
public class AbPathUtilOld : JObject
{
public:
   LogUtil logUtil;
   AbPathData abPathData;
   FilePathData filePathData;

   void jfields_AbPathUtilOld()
   {
    this.logUtil = LogUtil_getInstance();
    this.abPathData = AbPathData_getInstance();
    this.filePathData = FilePathData_getInstance();
   }
   AbPathUtilOld jinit_AbPathUtilOld_0()
   {
      jinit_JObject_0();
      jfields_AbPathUtilOld();
      {
      }
      return this;
   }
   virtual JString getExtension_1_AbFilePath(AbFilePath abFilePath)
   {
        return this.getExtension_1_String(abFilePath.toString());
   }
   virtual JString getExtension_1_AbPath(AbPath abPath)
   {
        return this.getExtension_1_String(abPath.toString());
   }
   virtual JString getExtension_1_String(JString filePath)
   {
      LogConfigTypeFactory jtemp1;
        int beginIndex;
        JString extension;
        if (filePath.length() < AbPathUtilOld_MIN) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Could not be a file path since its less that 4 characters")));
        }
        beginIndex = filePath.length() - AbPathUtilOld_MIN;
        extension = filePath.substring_1(beginIndex + 1);
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("FileExtension: ")), JR_ofString(extension)), this, JR_lit("getExtension()"));
        }
        return extension;
   }
   virtual JString getWithoutExtension_1_AbFilePath(AbFilePath abFilePath)
   {
        return this.getWithoutExtension_1_String(abFilePath.toString());
   }
   virtual JString getWithoutExtension_1_AbPath(AbPath abPath)
   {
        return this.getWithoutExtension_1_String(abPath.toString());
   }
   virtual JString getWithoutExtension_1_String(JString filePath)
   {
      LogConfigTypeFactory jtemp2;
        int endIndex;
        JString pathWithoutExtension;
        if (filePath.length() < AbPathUtilOld_MIN) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Could not be a file path since its less that 4 characters")));
        }
        endIndex = filePath.length() - AbPathUtilOld_MIN;
        pathWithoutExtension = filePath.substring_2(0, endIndex);
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("FileWithoutExtension: ")), JR_ofString(pathWithoutExtension)), this, JR_lit("getWithoutExtension()"));
        }
        return pathWithoutExtension;
   }
   virtual bool isValid(JString path)
   {
        if (this.isValidStart(path)) {
            if (this.isValidEnd(path)) {
                return true;
            }
        }
        return false;
   }
   bool isValidStart(JString path)
   {
        if (path.charAt(0) == this.abPathData.SEPARATORCHAR) {
            return true;
        } else {
            return false;
        }
   }
   bool isValidEnd(JString path)
   {
      StringValidationUtil jtemp3;
        jtemp3 = StringValidationUtil_getInstance();
        if (jtemp3.isEmpty(path)) {
            return false;
        }
        if (path.charAt(path.length() - 1) == this.abPathData.SEPARATORCHAR) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString adjustStart(JString path)
   {
        if (!this.isValidStart(path)) {
            path = JR_concat(JR_ofString(this.abPathData.SEPARATOR), JR_ofString(path));
        }
        return path;
   }
   virtual JString adjustEnd(JString path)
   {
        if (!this.isValidEnd(path)) {
            path = JR_concat(JR_ofString(path), JR_ofString(this.abPathData.SEPARATOR));
        }
        return path;
   }
   virtual JString adjust(JString path)
   {
      StringValidationUtil jtemp4;
        jtemp4 = StringValidationUtil_getInstance();
        if (jtemp4.isEmpty(path)) {
            return this.abPathData.SEPARATOR;
        }
        if (path.indexOf_1(JR_lit("\\")) >= 0) {
            path = path.replaceChar(((uint16) '\\'), this.abPathData.SEPARATORCHAR);
        }
        return path;
   }
   virtual JString getNameFromPath(JString categoryPath)
   {
        int endIndex;
        endIndex = categoryPath.lastIndexOf_1(this.abPathData.SEPARATOR);
        if (endIndex < 0) {
            endIndex = categoryPath.lastIndexOfChar_1(this.filePathData.SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return categoryPath;
        }
        if (categoryPath.length() == endIndex + 1) {
            JString categoryName;
            categoryName = categoryPath.substring_2(0, endIndex);
            return this.getNameFromPath(categoryName);
        } else {
            JString categoryName;
            categoryName = categoryPath.substring_1(endIndex + 1);
            return categoryName;
        }
   }
   virtual AbPath removeNameFromPath(JString categoryPath)
   {
      StringUtil jtemp5;
        int endIndex;
        endIndex = categoryPath.lastIndexOf_1(this.abPathData.SEPARATOR);
        if (endIndex < 0) {
            endIndex = categoryPath.lastIndexOfChar_1(this.filePathData.SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return AbPath_createAbPath();
        }
        if (categoryPath.length() == endIndex + 1) {
            return this.removeNameFromPath(categoryPath.substring_2(0, endIndex - 1));
        } else {
            JString categoryName;
            categoryName = categoryPath.substring_2(0, endIndex);
            jtemp5 = StringUtil_getInstance();
            return (AbPath { }).jinit_AbPath_2(categoryName, jtemp5.EMPTY_STRING);
        }
   }
};

AbPathUtilOld AbPathUtilOld_instance;
int AbPathUtilOld_MIN = 4;

void AbPathUtilOld_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbPathUtilOld_instance = (AbPathUtilOld { }).jinit_AbPathUtilOld_0();
}

AbPathUtilOld AbPathUtilOld_getInstance()
{
        return (AbPathUtilOld_jclinit(), AbPathUtilOld_instance);
}


