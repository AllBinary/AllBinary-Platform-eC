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
import "AbPathData"
import "FilePathData"
import "AbFilePath"
import "AbPath"
import "StringValidationUtil"
import "StringUtil"

//Used to correct user input for paths
public class PathUtil : JObject
{
public:
   AbPathData abPathData;
   FilePathData filePathData;

   void jfields_PathUtil()
   {
    this.abPathData = AbPathData_getInstance();
    this.filePathData = FilePathData_getInstance();
   }
   PathUtil jinit_PathUtil_0()
   {
      jinit_JObject_0();
      jfields_PathUtil();
      {
      }
      return this;
   }
   virtual JString getExtensionWithAbFilePath(AbFilePath abFilePath)
   {
        return this.abPathData.getExtension(abFilePath.toString());
   }
   virtual JString getExtensionWithAbPath(AbPath abPath)
   {
        return this.abPathData.getExtension(abPath.toString());
   }
   virtual JString getWithoutExtensionWithAbFilePath(AbFilePath abFilePath)
   {
        return this.getWithoutExtension(abFilePath.toString());
   }
   virtual JString getWithoutExtensionWithAbPath(AbPath abPath)
   {
        return this.getWithoutExtension(abPath.toString());
   }
   virtual JString getWithoutExtension(JString filePath)
   {
        int indexOfFileExtensionDelmiter;
        JString pathWithoutExtension;
        indexOfFileExtensionDelmiter = this.abPathData.getExtensionIndex(filePath);
        pathWithoutExtension = filePath;
        if (indexOfFileExtensionDelmiter >= 0) {
            pathWithoutExtension = filePath.substring_2(0, indexOfFileExtensionDelmiter);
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
        if (path.charAt(0) == this.abPathData.SEPARATORCHAR || path.charAt(0) == ((uint16) '.')) {
            return true;
        } else {
            return false;
        }
   }
   bool isValidEnd(JString path)
   {
        StringValidationUtil stringValidationUtil;
        stringValidationUtil = StringValidationUtil_getInstance();
        if (stringValidationUtil.isEmpty(path)) {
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
        StringValidationUtil stringValidationUtil;
        stringValidationUtil = StringValidationUtil_getInstance();
        if (stringValidationUtil.isEmpty(path)) {
            return this.abPathData.SEPARATOR;
        }
        if (path.indexOf_1(JR_lit("\\")) >= 0) {
            path = path.replaceChar(((uint16) '\\'), this.abPathData.SEPARATORCHAR);
        }
        return path;
   }
   virtual AbPath removeNameFromPath(JString path)
   {
      StringUtil jtemp1;
        int endIndex;
        endIndex = path.lastIndexOf_1(this.abPathData.SEPARATOR);
        if (endIndex < 0) {
            endIndex = path.lastIndexOfChar_1(this.filePathData.SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return AbPath_createAbPath();
        }
        if (path.length() == endIndex + 1) {
            return this.removeNameFromPath(path.substring_2(0, endIndex - 1));
        } else {
            JString pathWithoutName;
            pathWithoutName = path.substring_2(0, endIndex);
            jtemp1 = StringUtil_getInstance();
            return (AbPath { }).jinit_AbPath_2(pathWithoutName, jtemp1.EMPTY_STRING);
        }
   }
};

PathUtil PathUtil_instance;

void PathUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathUtil_instance = (PathUtil { }).jinit_PathUtil_0();
}

PathUtil PathUtil_getInstance()
{
        return (PathUtil_jclinit(), PathUtil_instance);
}


